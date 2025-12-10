import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import '../../providers/auth_provider.dart';
import '../../providers/job_provider.dart';
import '../../providers/location_provider.dart';
import '../../models/job.dart';

class JobSwipeScreen extends StatefulWidget {
  const JobSwipeScreen({super.key});

  @override
  State<JobSwipeScreen> createState() => _JobSwipeScreenState();
}

class _JobSwipeScreenState extends State<JobSwipeScreen> {
  final CardSwiperController _controller = CardSwiperController();

  @override
  void initState() {
    super.initState();
    _loadJobs();
  }

  Future<void> _loadJobs() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final jobProvider = Provider.of<JobProvider>(context, listen: false);
    final locationProvider = Provider.of<LocationProvider>(context, listen: false);
    
    // Get current location
    await locationProvider.getCurrentLocation();
    
    // Update provider location on backend
    if (authProvider.user != null && locationProvider.currentPosition != null) {
      await locationProvider.updateProviderLocation(authProvider.user!.id);
    }
    
    // Load nearby jobs
    if (authProvider.user != null) {
      await jobProvider.loadNearbyJobs(authProvider.user!.id);
    }
  }

  Future<bool> _onSwipe(
    int previousIndex,
    int? currentIndex,
    CardSwiperDirection direction,
  ) async {
    final jobProvider = Provider.of<JobProvider>(context, listen: false);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    
    if (previousIndex >= jobProvider.nearbyJobs.length) return false;
    
    final job = jobProvider.nearbyJobs[previousIndex];

    if (direction == CardSwiperDirection.right) {
      // Accept job
      try {
        await jobProvider.acceptJob(job.id, authProvider.user!.id);
        if (!mounted) return false;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Job accepted! \$${job.finalPrice.toStringAsFixed(2)}'),
            backgroundColor: Colors.green,
          ),
        );
      } catch (e) {
        if (!mounted) return false;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to accept job: $e'),
            backgroundColor: Colors.red,
          ),
        );
        return false;
      }
    } else if (direction == CardSwiperDirection.left) {
      // Pass on job
      jobProvider.removeJobCard(job);
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    final jobProvider = Provider.of<JobProvider>(context);

    if (jobProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (jobProvider.nearbyJobs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.work_off_outlined,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No jobs nearby',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Check back later for new opportunities!',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _loadJobs,
              icon: const Icon(Icons.refresh),
              label: const Text('Refresh'),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Jobs Near You',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Chip(
                label: Text('${jobProvider.nearbyJobs.length} available'),
                avatar: const Icon(Icons.work, size: 16),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CardSwiper(
              controller: _controller,
              cardsCount: jobProvider.nearbyJobs.length,
              onSwipe: _onSwipe,
              numberOfCardsDisplayed: 2,
              backCardOffset: const Offset(0, -30),
              padding: const EdgeInsets.only(bottom: 100),
              cardBuilder: (context, index, percentThresholdX, percentThresholdY) {
                final job = jobProvider.nearbyJobs[index];
                return JobSwipeCard(job: job);
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              FloatingActionButton(
                heroTag: 'pass',
                onPressed: () => _controller.swipeLeft(),
                backgroundColor: Colors.red,
                child: const Icon(Icons.close, size: 32),
              ),
              FloatingActionButton.large(
                heroTag: 'accept',
                onPressed: () => _controller.swipeRight(),
                backgroundColor: Colors.green,
                child: const Icon(Icons.check, size: 40),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class JobSwipeCard extends StatelessWidget {
  final JobCard job;

  const JobSwipeCard({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primaryContainer,
              Theme.of(context).colorScheme.surface,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    job.jobTypeIcon,
                    style: const TextStyle(fontSize: 40),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          job.jobTypeDisplay,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          '${job.distanceKm.toStringAsFixed(1)} km away',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.grey[600],
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Payout',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      '\$${job.finalPrice.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Description',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    job.description,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Location',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.red[400]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      job.address,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  if (job.estimatedSquareFootage != null) ...[
                    Chip(
                      avatar: const Icon(Icons.square_foot, size: 18),
                      label: Text('${job.estimatedSquareFootage!.toStringAsFixed(0)} sq ft'),
                    ),
                    const SizedBox(width: 8),
                  ],
                  if (job.severity != null) ...[
                    Chip(
                      avatar: const Icon(Icons.warning_amber, size: 18),
                      label: Text(job.severity!),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Chip(
                      avatar: const Icon(Icons.timer, size: 18),
                      label: Text('Expires ${job.expiresIn}'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
