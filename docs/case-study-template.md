# Case Study: Migrating a Multi-Service Application to AWS ECS Fargate

> Label this as a personal portfolio/lab project unless it was delivered for a real client.

## Executive summary
What was migrated, why, and what was achieved?

## Existing architecture and problem
Describe the single-EC2 deployment and its operational risks.

## Requirements and constraints
Traffic assumptions, availability, latency, budget, security, RTO and RPO.

## Target architecture
Include architecture diagram, network layout, security boundaries and traffic flow.

## Service selection and trade-offs
Explain ECS Fargate versus EKS and ECS on EC2; ALB routing; RDS; Redis; NAT versus VPC endpoints.

## Implementation
Terraform, Docker, ECR, ECS task definitions/services, IAM, CI/CD, monitoring and backups.

## Challenges
For each: symptom → investigation → root cause → fix → validation.

## Testing and measured results
Deployment duration, task replacement, scale-out/in, health check behavior, restore duration and actual cost.

## Security review
IAM roles, network access, secrets, encryption, image scanning and audit logging.

## Disaster recovery
Backup policy, restore evidence, actual RPO/RTO and remaining gaps.

## Lessons learned and next steps
Be explicit about what is implemented versus proposed.
