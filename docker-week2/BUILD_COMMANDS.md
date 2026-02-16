# Build Commands

Documenting the commands used to build and verify the Docker images.

## 1. Test Automation Framework (Playwright)

**Build Command:**
```bash
docker build -t playwright-tests:v1.0 test-automation
```

**Run Tests:**
```bash
docker run --rm playwright-tests:v1.0
```

**Size Verification:**
```bash
docker images playwright-tests:v1.0
# Target: < 2GB
```

## 2. API Service (Node.js)

**Build Command:**
```bash
docker build -t api-service:v1.0 api-service
```

**Run Container:**
```bash
docker run -d -p 3000:3000 --name api-service api-service:v1.0
```

**Verify Health:**
```bash
curl http://localhost:3000/health
```

**Size Verification:**
```bash
docker images api-service:v1.0
# Target: < 300MB
```

## 3. Static Website (Nginx)

**Build Command:**
```bash
docker build -t static-website:v1.0 static-website
```

**Run Container:**
```bash
docker run -d -p 8080:80 --name static-website static-website:v1.0
```

**Verify Website:**
Open browser at http://localhost:8080 or run:
```bash
curl http://localhost:8080
```

**Size Verification:**
```bash
docker images static-website:v1.0
# Target: < 50MB
```

## Notes
- Ensure Docker is installed and running.
- Use `--no-cache` for clean builds if needed.
