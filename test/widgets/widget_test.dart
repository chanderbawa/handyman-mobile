import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handyman_mobile/main.dart';
import 'package:provider/provider.dart';
import 'package:handyman_mobile/providers/auth_provider.dart';
import 'package:handyman_mobile/providers/job_provider.dart';
import 'package:handyman_mobile/providers/location_provider.dart';

void main() {
  group('Widget Tests', () {
    testWidgets('HandyManApp builds without error', (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => AuthProvider()),
            ChangeNotifierProvider(create: (_) => JobProvider()),
            ChangeNotifierProvider(create: (_) => LocationProvider()),
          ],
          child: const HandyManApp(),
        ),
      );

      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('App has correct title', (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => AuthProvider()),
            ChangeNotifierProvider(create: (_) => JobProvider()),
            ChangeNotifierProvider(create: (_) => LocationProvider()),
          ],
          child: const HandyManApp(),
        ),
      );

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp).first);
      expect(materialApp.title, 'HandyMan');
    });

    testWidgets('Theme uses Material 3', (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => AuthProvider()),
            ChangeNotifierProvider(create: (_) => JobProvider()),
            ChangeNotifierProvider(create: (_) => LocationProvider()),
          ],
          child: const HandyManApp(),
        ),
      );

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp).first);
      expect(materialApp.theme?.useMaterial3, isTrue);
    });

    testWidgets('Debug banner is disabled', (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => AuthProvider()),
            ChangeNotifierProvider(create: (_) => JobProvider()),
            ChangeNotifierProvider(create: (_) => LocationProvider()),
          ],
          child: const HandyManApp(),
        ),
      );

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp).first);
      expect(materialApp.debugShowCheckedModeBanner, isFalse);
    });
  });

  group('Navigation Tests', () {
    testWidgets('Initial route is splash screen', (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => AuthProvider()),
            ChangeNotifierProvider(create: (_) => JobProvider()),
            ChangeNotifierProvider(create: (_) => LocationProvider()),
          ],
          child: const HandyManApp(),
        ),
      );

      await tester.pumpAndSettle();
      
      // SplashScreen should be shown initially
      expect(find.byType(SplashScreen), findsOneWidget);
    });
  });

  group('Provider Tests', () {
    testWidgets('AuthProvider is available', (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => AuthProvider()),
            ChangeNotifierProvider(create: (_) => JobProvider()),
            ChangeNotifierProvider(create: (_) => LocationProvider()),
          ],
          child: Builder(
            builder: (context) {
              final authProvider = Provider.of<AuthProvider>(context, listen: false);
              return MaterialApp(
                home: Text('Authenticated: ${authProvider.isAuthenticated}'),
              );
            },
          ),
        ),
      );

      expect(find.text('Authenticated: false'), findsOneWidget);
    });

    testWidgets('JobProvider is available', (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => AuthProvider()),
            ChangeNotifierProvider(create: (_) => JobProvider()),
            ChangeNotifierProvider(create: (_) => LocationProvider()),
          ],
          child: Builder(
            builder: (context) {
              final jobProvider = Provider.of<JobProvider>(context, listen: false);
              return MaterialApp(
                home: Text('Jobs: ${jobProvider.jobs.length}'),
              );
            },
          ),
        ),
      );

      expect(find.text('Jobs: 0'), findsOneWidget);
    });
  });
}
