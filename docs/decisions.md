# Architecture decision records

## ADR-001: ECS Fargate instead of EKS
- Context: The workload needs container scheduling, scaling and health recovery without requiring Kubernetes APIs or cluster administration.
- Options: ECS Fargate, ECS on EC2, EKS.
- Proposed decision: ECS Fargate for the initial platform.
- Benefits: managed task compute, native AWS integrations, less operational overhead.
- Trade-offs: less host-level control and potential cost differences versus EC2 capacity.
- Validation: deploy services, scale task count, replace unhealthy tasks and measure cost.

Copy this template for other decisions:
- Context
- Options considered
- Decision
- Reasons
- Trade-offs
- Security impact
- Validation
