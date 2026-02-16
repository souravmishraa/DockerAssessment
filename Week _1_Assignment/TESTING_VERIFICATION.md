# Testing and Verification

This document confirms that all required containers are running and accessible.

1. Nginx Web Server
Port: 8080
URL: http://localhost:8080

- Nginx container is running successfully.
- Custom HTML page is displayed in the browser.
- Page loads without any error.

Screenshot:
Screenshot taken of the browser showing the Nginx custom page.

2. Redis Cache
Port: 6379

- Redis container is running.
- Redis started using the provided redis.conf file.

Screenshot:
Screenshot taken showing the redis container running.

3. Node.js Application
Port: 3000
URL: http://localhost:3000

- Node.js application container is running.
- Application is accessible in the browser.
- Response is received successfully.

Screenshot:
Screenshot taken of the Node.js app running in browser.

Verification Summary:
- 3 containers are running successfully.
- Port mappings are working as expected.
- Docker volumes are created and working.

Docker was temporarily unavailable due to uninstallation.
Therefore PostgreSQL and Portainer containers could not be verified at this stage.
Verification will be completed once Docker is reinstalled and running.
