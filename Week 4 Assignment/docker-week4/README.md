# Docker Compose Multi-Container Environment

This project demonstrates a complete multi-container environment orchestrated with Docker Compose.

## Architecture
The application stack consists of:
- **PostgreSQL**: Relational database (Port 5432)
- **Redis**: In-memory cache (Port 6380)
- **Node.js API**: Backend service connecting to DB and Redis (Port 3001)
- **React/Nginx Web**: Frontend service serving static files (Port 8081)
- **Playwright Tests**: On-demand test runner

## Getting Started

1. **Configure Environment**
   Copy `.env.example` to `.env` and adjust variables if needed:
   ```bash
   cp .env.example .env
   ```

2. **Start the Environment**
   Run the entire stack in detached mode:
   ```bash
   docker compose up -d
   ```

3. **Verify Services**
   Check if all services are running and healthy:
   ```bash
   docker compose ps
   ```

4. **View Logs**
   To see logs from all services:
   ```bash
   docker compose logs -f
   ```
   Or for a specific service (e.g., api):
   ```bash
   docker compose logs -f api
   ```

5. **Run Tests**
   The test runner is configured with a profile so it doesn't run automatically. To run it:
   ```bash
   docker compose --profile testing up tests
   ```

6. **Stop the Environment**
   Stop and remove containers (preserves volumes):
   ```bash
   docker compose down
   ```
   To also remove volumes (wipes database and cache):
   ```bash
   docker compose down -v
   ```
