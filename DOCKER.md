# Flutter Docker Setup

This directory contains Docker configurations for running the HandyMan Flutter app in different environments.

## 🐳 Docker Options

### 1. **Flutter Web (Production)**
Run the app as a web application in Docker with nginx.

### 2. **Development Container**
VS Code dev container with Flutter SDK pre-installed.

### 3. **Build Environment**
Containerized Flutter builds for CI/CD.

---

## Option 1: Flutter Web with Docker Compose

### Quick Start

From the project root:

```bash
# Build and start all services (API + Database + Flutter Web)
docker compose up --build

# Access the app
open http://localhost:3000
```

The web app will be available at:
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000
- **API Docs**: http://localhost:8000/docs

### Architecture

```
┌─────────────────┐
│   Browser       │
│  localhost:3000 │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Nginx          │  ← Flutter Web Build
│  (Port 80)      │  ← Serves static files
└────────┬────────┘  ← Proxies /api/* to backend
         │
         ▼
┌─────────────────┐
│  FastAPI        │
│  (Port 8000)    │
└────────┬────────┘
         │
    ┌────┴────┐
    ▼         ▼
┌──────┐  ┌──────┐
│  DB  │  │Redis │
└──────┘  └──────┘
```

### Configuration

The web build automatically:
- ✅ Uses nginx proxy for API calls (no CORS issues)
- ✅ Serves optimized production build
- ✅ Enables gzip compression
- ✅ Caches static assets
- ✅ Handles Flutter routing

### Rebuild Web App

```bash
# Rebuild only the web container
docker compose build web

# Restart web service
docker compose up -d web
```

---

## Option 2: VS Code Dev Container

### Setup

1. Install VS Code extensions:
   - Remote - Containers
   - Docker

2. Open the `mobile` folder in VS Code

3. Click "Reopen in Container" when prompted (or use Command Palette: "Remote-Containers: Reopen in Container")

4. Wait for container to build

### Features

- ✅ Flutter SDK pre-installed
- ✅ Dart extensions configured
- ✅ Hot reload works
- ✅ Access to host Docker for builds
- ✅ Ports auto-forwarded

### Running the App

In the dev container terminal:

```bash
# For web
flutter run -d web-server --web-port 3000

# For Chrome (if you have Chrome installed in container)
flutter run -d chrome
```

---

## Option 3: Manual Docker Build

### Build Flutter Web

```bash
cd mobile
docker build -t handyman-web .
```

### Run Container

```bash
docker run -p 3000:80 \
  -e API_URL=http://localhost:8000 \
  handyman-web
```

### Build for iOS/Android (requires SDK)

You cannot build native iOS/Android apps in Docker easily. Use local Flutter SDK instead:

```bash
# iOS
flutter build ios --release

# Android
flutter build apk --release
```

---

## Environment Variables

### Web Container

| Variable | Default | Description |
|----------|---------|-------------|
| `API_URL` | `http://api:8000` | Backend API URL |

### Nginx Configuration

Edit `mobile/nginx.conf` to customize:
- Caching policies
- Security headers
- Proxy settings
- Compression

---

## Docker Compose Services

### Full Stack

```yaml
services:
  web:        # Flutter Web (port 3000)
  api:        # FastAPI Backend (port 8000)
  db:         # PostgreSQL + PostGIS (port 5432)
  redis:      # Redis Cache (port 6379)
```

### Start Individual Services

```bash
# Just the web app
docker compose up web

# Backend + DB only
docker compose up api db redis

# Everything
docker compose up
```

---

## CI/CD Integration

### GitHub Actions Example

```yaml
name: Build Flutter Web

on: [push]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Build Docker image
        run: |
          cd mobile
          docker build -t handyman-web:${{ github.sha }} .
      
      - name: Push to registry
        run: |
          docker tag handyman-web:${{ github.sha }} registry.example.com/handyman-web:latest
          docker push registry.example.com/handyman-web:latest
```

### GitLab CI Example

```yaml
build-web:
  stage: build
  image: docker:latest
  services:
    - docker:dind
  script:
    - cd mobile
    - docker build -t $CI_REGISTRY_IMAGE/web:$CI_COMMIT_SHA .
    - docker push $CI_REGISTRY_IMAGE/web:$CI_COMMIT_SHA
```

---

## Troubleshooting

### Build Fails

```bash
# Clear Docker cache
docker compose build --no-cache web

# Check build logs
docker compose logs web
```

### Can't Connect to API

```bash
# Check if API is running
docker compose ps

# Test API directly
curl http://localhost:8000/health

# Check nginx logs
docker compose logs web | grep nginx
```

### Web App Won't Load

```bash
# Check container status
docker compose ps web

# View nginx error logs
docker exec handyman-web-1 cat /var/log/nginx/error.log

# Restart nginx
docker compose restart web
```

### Slow First Build

The first build downloads Flutter SDK (~1GB) and builds the app. This takes 5-10 minutes. Subsequent builds use Docker cache and are much faster.

```bash
# Monitor build progress
docker compose build web --progress=plain
```

---

## Performance Optimization

### Build Time

```dockerfile
# Use smaller base image
FROM cirrusci/flutter:stable AS build

# Multi-stage build (already implemented)
FROM nginx:alpine
```

### Runtime

```nginx
# Enable HTTP/2
listen 443 ssl http2;

# Optimize compression
gzip_comp_level 6;

# Browser caching
expires 1y;
```

---

## Production Deployment

### Docker Swarm

```bash
docker stack deploy -c docker-compose.yml handyman
```

### Kubernetes

```bash
# Convert docker-compose to k8s
kompose convert -f docker-compose.yml

# Apply
kubectl apply -f .
```

### Cloud Run (GCP)

```bash
# Build
gcloud builds submit --tag gcr.io/PROJECT_ID/handyman-web ./mobile

# Deploy
gcloud run deploy handyman-web \
  --image gcr.io/PROJECT_ID/handyman-web \
  --platform managed
```

---

## Development vs Production

### Development
- Use local Flutter SDK
- Hot reload enabled
- Debug builds
- Direct API connection

### Production (Docker)
- Flutter web build
- Optimized assets
- Nginx serving
- API proxied through nginx

---

## File Structure

```
mobile/
├── Dockerfile              # Multi-stage build for web
├── nginx.conf              # Nginx configuration
├── .devcontainer/          # VS Code dev container
│   └── devcontainer.json
├── lib/
│   └── config/
│       └── environment.dart # Platform-specific API URLs
└── DOCKER.md               # This file
```

---

## Next Steps

1. **Try the web version**: `docker compose up web`
2. **Customize nginx**: Edit `nginx.conf`
3. **Set up CI/CD**: Use examples above
4. **Deploy to cloud**: Choose your platform

---

## Comparison: Local vs Docker

| Feature | Local Flutter | Docker Web |
|---------|--------------|------------|
| **Platform** | iOS/Android/Web | Web only |
| **Setup Time** | ~30 min | ~10 min |
| **Hot Reload** | ✅ Yes | ❌ No (rebuild) |
| **Native Features** | ✅ Camera, GPS | ⚠️ Web APIs only |
| **Deployment** | App Store/Play Store | Any web host |
| **Build Time** | ~2 min | ~8 min (first), ~2 min (cached) |
| **Best For** | Development, native apps | Production web, CI/CD |

---

**Recommendation**: Use local Flutter for development, Docker for web deployment and CI/CD.
