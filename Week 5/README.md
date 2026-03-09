# Project CI/CD Pipeline

This project features a complete Continuous Integration and Continuous Deployment (CI/CD) pipeline built using GitHub Actions.

## Pipeline Overview

The pipeline automates the testing, security scanning, linting, and building of the Docker images for this multi-container application. It guarantees that any code pushed to the `main` branch is thoroughly verified before deployment.

### Key Features
- **Security Scanning:** Uses Trivy to scan Docker images for vulnerabilities (Critical and High).
- **Docker Linting:** Uses Hadolint to ensure all `Dockerfile`s adhere to best practices.
- **Automated Testing:** Runs integration tests within transient Docker containers using `docker-compose`.
- **Image Publishing:** Pushes built and verified Docker images to Docker Hub.
- **Optimized Builds:** Leverages Docker cache to significantly reduce build times for subsequent runs.

## Environments

- **Local:** `docker-compose.yml` (Builds images from source).
- **Staging:** `docker-compose.staging.yml` (Pulls pre-built images from Docker Hub).

## Documentation

For more detailed information, please refer to the following documents:
- [GitHub Actions Guide](./GITHUB_ACTIONS_GUIDE.md): Setup instructions for the repository.
- [Pipeline Diagram](./PIPELINE_DIAGRAM.md): Visual representation of the workflow.
- [Metrics](./METRICS.md): Build performance metrics.
