# Week 1

This project contains the configuration and scripts to deploy 5 containerized services: Nginx, PostgreSQL, Redis, Node.js, and Portainer.

## Project Structure
- `html/index.html`: Custom HTML page served by Nginx.
- `app/`: Contains the Node.js Express application (`server.js`, `package.json`).
- `redis.conf`: Configuration file for Redis.
- `docker-commands.sh`: Bash script to run all Docker commands.
- `DOCKER_CHEAT_SHEET.md`: Reference for Docker commands.
- `TESTING_VERIFICATION.md`: Template to log verification results.

## Prerequisites
- Docker & Docker Compose (optional, but individual commands are provided)
- Basic understanding of CLI

## How to Run
1. Open a terminal (Git Bash or WSL recommended for `.sh` script).
2. Navigate to this directory.
3. Run the script:
   ```bash
   chmod +x docker-commands.sh
   ./docker-commands.sh
   ```
   **OR** run the commands manually as listed in `DOCKER_CHEAT_SHEET.md`.

## Services Access
- **Nginx**: [http://localhost:8080](http://localhost:8080)
- **Node.js**: [http://localhost:3000](http://localhost:3000)
- **Portainer**: [http://localhost:9000](http://localhost:9000)
- **PostgreSQL**: Port 5432
- **Redis**: Port 6379

## Troubleshooting
If ports are already in use, stop existing containers or modify the port mappings in the commands.
