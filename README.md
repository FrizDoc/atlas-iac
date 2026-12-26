# AWS ECS Fargate Production Assignment

A Terraform-first portfolio assignment to migrate a multi-service application from one EC2 instance to AWS ECS Fargate.

**This is a learning scaffold, not a complete production deployment.** The Terraform currently provisions a VPC baseline, ECR repositories, an ECS cluster, CloudWatch log groups, task execution/task roles, and example ECS task/service resources. RDS, Redis, S3, Secrets Manager integration, HTTPS, CI/CD deployment and full production hardening are assignment tasks.

## Target application

- Next.js frontend
- Node.js / Express API
- Node.js background worker
- PostgreSQL on Amazon RDS
- Redis on Amazon ElastiCache

## Architecture responsibilities

- Terraform: AWS infrastructure
- Docker: application images
- ECR: image storage
- ECS Fargate: run frontend, API and worker containers
- ALB: public HTTP/HTTPS entry point; route traffic to frontend/API
- RDS / ElastiCache: managed data services in private subnets
- GitHub Actions: test, build, scan, push and deploy
- CloudWatch / SNS: logs, metrics and alerts

## Start safely

1. Complete `docs/requirements.md`.
2. Read `docs/architecture.md` and `docs/decisions.md`.
3. Configure an AWS profile and billing alerts.
4. Copy `terraform/environments/dev/terraform.tfvars.example` to `terraform/environments/dev/terraform.tfvars`.
5. Review the code and estimated cost.
6. Run `terraform init`, `terraform fmt -check -recursive`, `terraform validate`, and `terraform plan`.
7. Apply only after reviewing the plan.

The Terraform root is `terraform/`. Run Terraform commands from that directory, using the dev tfvars file:

```bash
cd terraform
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -var-file=environments/dev/terraform.tfvars
```

Do not commit `.tfstate`, real `.tfvars`, credentials, `.env` files, private keys, or secrets.

## Cost warning

ECS Fargate tasks, ALB, NAT Gateway, RDS, ElastiCache, CloudWatch ingestion and data transfer can incur ongoing charges. This starter uses a single NAT Gateway to reduce lab cost; it is not a highly available production egress design. RDS and Redis are not provisioned by the starter. Destroy disposable lab resources when finished, after confirming no data needs to be retained.

## Completion criteria

See `docs/acceptance-criteria.md`. The project is complete only when you have measured and documented deployment, scaling, security, monitoring, backup restoration and failure recovery.
