# Acceptance criteria

- [ ] Infrastructure can be created from Terraform with no console-created dependencies other than documented prerequisites.
- [ ] Frontend and API are reachable through the ALB; data services are not public.
- [ ] ECS replaces a stopped task and maintains desired count.
- [ ] Service autoscaling responds to a controlled load test.
- [ ] GitHub Actions authenticates to AWS using OIDC, not long-lived IAM user keys.
- [ ] New image is built, scanned, pushed to ECR and deployed.
- [ ] Failed deployment behavior and rollback are tested.
- [ ] Logs are searchable in CloudWatch.
- [ ] Alarms notify through SNS.
- [ ] Database backup and restore are tested.
- [ ] Secrets are not embedded in images, source code or plaintext task definitions.
- [ ] Monthly cost estimate and actual spend are documented.
- [ ] RTO and RPO are measured, not invented.
