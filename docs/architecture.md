# Target architecture

```mermaid
flowchart TB
  U[Users] --> R53[Route 53]
  R53 --> ALB[Public Application Load Balancer]
  subgraph VPC[AWS VPC - two Availability Zones]
    subgraph PUB[Public subnets]
      ALB
      NAT[NAT Gateway - single AZ in lab]
    end
    subgraph APP[Private application subnets]
      FE[ECS Fargate frontend service]
      API[ECS Fargate API service]
      WORKER[ECS Fargate worker service]
    end
    subgraph DATA[Private data subnets]
      DB[(RDS PostgreSQL)]
      REDIS[(ElastiCache Redis)]
    end
    FE --> API
    API --> DB
    API --> REDIS
    WORKER --> DB
    WORKER --> REDIS
  end
  API --> S3[S3]
  API --> SM[Secrets Manager]
  FE --> CW[CloudWatch Logs]
  API --> CW
  WORKER --> CW
  GH[GitHub Actions OIDC] --> ECR[ECR]
  ECR --> FE
  ECR --> API
  ECR --> WORKER
```

## Routing design
- Public ALB receives internet traffic.
- ECS tasks run in private application subnets.
- RDS and Redis run in isolated private data subnets.
- ALB security group can reach only the required frontend/API task ports.
- API and worker task security groups can reach only required database/cache ports.
- For production, assess NAT-per-AZ and VPC endpoints (ECR API, ECR DKR, S3, CloudWatch Logs, Secrets Manager) against availability and cost.

## Service routing
Choose and document one:
- ALB path routing: `/api/*` to API target group and default path to frontend target group.
- Separate hostnames: `app.example.com` and `api.example.com`.

## ECS concepts to explain
- ECS cluster versus service versus task definition
- Fargate launch type / capacity providers
- Task execution role versus task role
- Desired count, health checks and deployment circuit breaker
- Target tracking service autoscaling
- Rolling deployment versus blue/green deployment
