# Disaster recovery plan

| Component | Protection | RPO | RTO | Restore test |
|---|---|---:|---:|---|
| RDS PostgreSQL | Automated backups / PITR | TODO | TODO | TODO |
| S3 objects | Versioning / lifecycle | TODO | TODO | TODO |
| Terraform state | Versioned encrypted remote state | TODO | TODO | TODO |
| ECR images | Retention policy / replication decision | N/A | TODO | TODO |
| Application config | Version-controlled non-secret config + Secrets Manager | TODO | TODO | TODO |

Runbook:
1. Declare incident and identify incident lead.
2. Determine blast radius and preserve logs.
3. Restore data into an isolated environment.
4. Validate integrity and application behavior.
5. Switch traffic only after approval.
6. Record actual RPO/RTO and follow-up actions.
