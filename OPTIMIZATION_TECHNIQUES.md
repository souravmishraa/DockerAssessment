# Optimization Techniques Applied

Here is a comprehensive breakdown of the techniques used to reduce the size of the 3 Docker images by 50% or more:

## 1. Multi-Stage Builds
**Concept**: Separate the build environment from the runtime environment. 
**Application**: 
- We use a `builder` stage for installing dependencies and potentially running build scripts.
- The runtime stage only copies the final built artifacts or required production node modules.
- This ensures that tools like compilers, linters, and package managers do not bloat the final image layer.

## 2. Alpine and Slim Base Images
**Concept**: Switch away from heavyweight OS distributions (like Debian/Ubuntu) to minimal alternatives.
**Application**:
- Used `node:20-alpine` which is based on Alpine Linux (a ~5MB OS image).
- Used `nginx:alpine-slim` for Nginx, heavily minimizing the pre-installed utilities.

## 3. Production Dependencies Only
**Concept**: Applications often have massive `devDependencies` (e.g., nodemon, jest, eslint) that aren't needed at runtime.
**Application**:
- In the Node API Service, we run `npm ci --only=production` in the final stage to guarantee a minimal `node_modules` folder.

## 4. Playwright Manual Browser Installation 
**Concept**: The official `mcr.microsoft.com/playwright` image includes Chromium, Firefox, WebKit, and full Ubuntu dependencies, ballooning the size to 1.8GB+.
**Application**:
- Set `PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1`.
- Sourced `node:20-alpine`.
- Used Alpine's package manager (`apk add chromium`) to install only the Chromium binary natively.

## 5. Cleaning Up Package Managers
**Concept**: Package managers often leave behind caches and temporary files.
**Application**:
- Ran `npm cache clean --force` after install.
- Ran `rm -rf /var/cache/apk/*` after installing OS-level alpine packages.

## 6. Stringent `.dockerignore` improvements
**Concept**: Ensure the Docker context sent to the daemon is strictly what's necessary, preventing unnecessary host files from being copied.
**Application**:
- Excluded `.git`, `node_modules`, `README.md`, logs, raw test reports, and IDE files via local `.dockerignore` rules.
