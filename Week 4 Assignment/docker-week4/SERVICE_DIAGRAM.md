# Service Architecture

```mermaid
graph TD
    Client[Client / Browser] -->|HTTP:8080| Web[Web Service: Nginx/React]
    Client -->|HTTP:3000| API[API Service: Node.js]
    Web -->|Internal HTTP| API
    
    API -->|TCP:5432| DB[(PostgreSQL)]
    API -->|TCP:6379| Cache[(Redis)]
    
    Tests[Playwright Tests] -->|HTTP| Web
    Tests -->|HTTP| API
    
    subgraph Docker Bridge Network
        Web
        API
        DB
        Cache
        Tests
    end
    
    subgraph Persistent Storage
        PGData[(pgdata volume)] --- DB
        RedisData[(redisdata volume)] --- Cache
    end
```

## Communication Flow
- The **Web** container serves the compiled frontend.
- The **API** container handles business logic and accesses data stores.
- **db** and **redis** are isolated from the host machine except for explicitly exposed ports (`5432` and `6379`).
- **tests** spins up momentarily to execute suites against Web and API, then completes.
