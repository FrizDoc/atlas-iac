# Business and technical requirements

Complete this document before provisioning.

## Business context
Describe the application, users, business impact of downtime and current single-EC2 deployment.

## Current pain points
- [ ] Single point of failure
- [ ] Manual deployments over SSH
- [ ] Database coupled to application host
- [ ] No reliable backup/restore test
- [ ] No centralized observability
- [ ] No autoscaling

## Workload assumptions
| Item | Your assumption |
|---|---|
| Monthly active users | TODO |
| Normal requests/second | TODO |
| Peak requests/second | TODO |
| API container CPU/memory | TODO |
| Worker concurrency | TODO |
| Database size and growth | TODO |
| File storage and growth | TODO |

## Non-functional targets
| Metric | Target | Measurement |
|---|---|---|
| Availability | TODO | Synthetic health checks |
| API p95 latency | TODO | Application metrics |
| Deployment duration | TODO | Pipeline timestamps |
| RTO | TODO | Timed recovery drill |
| RPO | TODO | Restore-point age |
| Monthly AWS budget | TODO | Pricing Calculator + Cost Explorer |

## Security requirements
- Private ECS tasks where possible
- No public database or Redis endpoint
- Least-privilege task roles
- Separate task execution role and application task role
- GitHub Actions authentication using OIDC
- Secrets Manager for sensitive configuration
- Encryption at rest and in transit
- Image and dependency vulnerability scanning
- CloudTrail audit trail

## Acceptance criteria
Write testable pass/fail statements in `acceptance-criteria.md`.
