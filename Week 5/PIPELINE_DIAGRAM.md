# CI/CD Pipeline Flow

This diagram illustrates the CI/CD workflow executed by GitHub Actions upon a push to the `main` branch.

```mermaid
graph TD
    A[Push to main] --> L(Security & Quality Stage);
    A[Pull Request] --> L(Security & Quality Stage);
    
    subgraph Security & Quality Stage
        L1(Lint API Dockerfile)
        L2(Lint Web Dockerfile)
        L3(Lint Test Dockerfile)
        S1(Build API Image for Scanning)
        S2(Trivy Scan API Image)
        S3(Build Web Image for Scanning)
        S4(Trivy Scan Web Image)
        
        L --> L1
        L --> L2
        L --> L3
        L --> S1
        S1 --> S2
        L --> S3
        S3 --> S4
    end

    L1 --> B{All Lint & Scan Pass?}
    L2 --> B
    L3 --> B
    S2 --> B
    S4 --> B
    
    B -- Yes --> BT(Build & Test Stage);
    B -- No --> F[Fail Workflow];
    
    subgraph Build & Test Stage
        BT1(docker compose up --build)
        BT1 --> BT2(Run tests in containers)
    end
    
    BT2 --> C{Tests Pass?}
    C -- No --> F;
    C -- Yes --> P(Publish Images Stage);
    P -- No push if PR --> End[End PR Check];
    
    subgraph Publish Images Stage
        P1(Login to DockerHub)
        P1 --> P2(Build & Push API Image)
        P1 --> P3(Build & Push Web Image)
    end
    
    P2 --> D[Images Available in Registry]
    P3 --> D
```
