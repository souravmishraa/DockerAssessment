# Docker Best Practices

## 1. Layer Caching Strategy
- **Order Matters**: Always copy files that change less frequently (like `package.json`) before files that change frequently (source code).
- **Dependency Installation**: Run `npm install` before copying source code so that dependencies are cached unless `package.json` changes.
- **Base Images**: Use small, specific base images like `alpine` variants to minimize size and attack surface.

## 2. Security Practices
- **Non-Root User**: In the API Service, we created a non-root user (`nodejs`) and switched to it. This prevents the application from running with root privileges inside the container, mitigating potential security risks.
- **Minimal Base Images**: Using Alpine Linux reduces the number of installed packages, lowering the risk of vulnerabilities.
- **.dockerignore**: Prevents sensitive files (like `.env`, `.git`) from being included in the image.

## 3. Optimization Techniques
- **Multi-Stage Builds**: For compiled languages or complex builds, multi-stage builds help keep the final image small. (Not strictly needed here for simple Node/Nginx apps but good practice).
- **Minimize Layers**: Combine related commands (e.g., `RUN apt-get update && apt-get install ...`) to reduce the number of layers.
- **Clean Up**: Remove temporary files and caches in the same `RUN` instruction to save space.

## 4. Troubleshooting
- **Build Failures**: Check logs for error messages. Ensure dependencies are correct.
- **Networking Issues**: verify port mappings (`-p host:container`). Check if the application is listening on the correct interface (`0.0.0.0` vs `127.0.0.1`).
- **Permissions**: Ensure files copied into the container have the correct ownership for the non-root user.

## Mistakes Avoided
- **Using `latest` tag**: We used specific tags (e.g., `node:18-alpine`, `nginx:alpine`) to ensure reproducibility.
- **Ignoring `.dockerignore`**: We included `.dockerignore` to prevent large/sensitive files from bloating the image context.
- **Running as Root**: Avoided running the API service as root.
