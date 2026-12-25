# Dev environment

The Terraform root is `terraform/`. This initial scaffold creates VPC/networking, ALB, ECR, ECS cluster, task roles, task definitions and ECS services.

Before apply, replace example images with application images that actually listen on the configured ports and implement the configured health endpoints. The example public images are placeholders and will not behave as your real frontend/API/worker.

The current scaffold intentionally does not provision RDS, ElastiCache, S3, ACM/HTTPS, Route 53, SNS alarms or remote state. Add and test those as assignment phases.
