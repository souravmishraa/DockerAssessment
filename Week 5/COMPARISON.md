# Workflow Comparison: Manual vs Docker Compose

| Feature | Manual Single-Container Workflow | Docker Compose Workflow |
|---------|---------------------------------|-------------------------|
| **Launch Command** | Multiple `docker run` commands with complex flags for networks, ports, env vars padding across many terminal tabs. | Single command: `docker-compose up -d` handles everything simultaneously. |
| **Networking** | Manual creation (`docker network create ...`) and explicitly assigning each container (`--network ...`). | Automatically creates a default bridge network and joins all defined services to it. Name resolution is automatic based on service names. |
| **Data Persistence** | Manually creating volumes (`docker volume create ...`) and attaching them (`-v pgdata:/var/lib/xyz`). | Defined declaratively in `.yml` and managed automatically during `up` and `down`. |
| **Environment Variables** | Passed via multiple `-e KEY=VAL` flags or `--env-file` explicitly for each `docker run` command. | centralized in `.env` and automatically mapped in the `docker-compose.yml`. |
| **Dependencies/Start Order** | Relies on the human starting DB first, waiting, then starting API. Risk of race conditions. | Handled automatically using `depends_on` and `healthcheck` (e.g., API waits for DB to be genuinely ready, not just started). |
| **Teardown** | Multiple `docker stop` and `docker rm` commands. Manual network cleanup. | Single command: `docker-compose down`. |
| **Consistency / IaC** | Needs a complex bash script (`start.sh`) which is prone to host OS differences. | Declarative YAML file serves as Infrastructure as Code, guaranteeing identically structured environments everywhere. |
