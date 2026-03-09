# GitHub Actions Guide

This guide explains how to configure the repository to successfully run the CI/CD pipeline defined in `.github/workflows/ci-cd.yml`.

## Prerequisites

1.  A GitHub account with access to the repository.
2.  A Docker Hub account (create one at [hub.docker.com](https://hub.docker.com/) if you don't have one).

## Configured Secrets

To allow the GitHub Actions workflow to publish images to Docker Hub, you need to configure the following required secrets in your GitHub repository:

### Adding Secrets

1.  Navigate to your repository on GitHub.
2.  Click on the **Settings** tab.
3.  In the left sidebar, expand **Secrets and variables**, then click on **Actions**.
4.  Click the **New repository secret** button.
5.  Add the following secrets:
    *   **Name:** `DOCKER_USERNAME`
        *   **Value:** `souravmishraa`
    *   **Name:** `DOCKER_PASSWORD`
        *   **Value:** `<YOUR_DOCKER_PAT_HERE>`

## Workflows Explained

*   **Continuous Integration (`ci-cd.yml`)**: This workflow runs on every `push` to the `main` branch. It lints Dockerfiles, scans images for vulnerabilities, runs tests, and pushes the final verified images to Docker Hub tagged with `latest` and the current `commit SHA`.
*   **Pull Request Check (`pr-check.yml`)**: This workflow runs on every `pull_request` targeting the `main` branch. It performs linting, scanning, and testing, but **does not** push the images to the registry. This guarantees that PRs are safe to merge.
