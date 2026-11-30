# DevOps Engineering Portfolio

A collection of hands-on DevOps, Cloud Infrastructure, and Site Reliability Engineering projects.

This portfolio demonstrates practical engineering skills in infrastructure automation, container orchestration, observability, incident response, and production reliability.

---

## Projects

### 1. Full-Stack Observability and SRE Incident Lab

A multi-service application demonstrating real-world Site Reliability Engineering practices.

**Key Features**
- OpenTelemetry distributed tracing and instrumentation.
- Prometheus metrics monitoring.
- Grafana dashboards and visualization.
- Loki centralized logging.
- Tempo distributed tracing.
- Alertmanager alert routing.
- SLI, SLO, and error-budget monitoring.
- Chaos engineering using Chaos Mesh.
- Incident investigation and blameless postmortems.
- Docker Compose and Kubernetes deployments.

**Technology Stack**

Python, FastAPI, Docker, Kubernetes, kind, Helm, OpenTelemetry, Prometheus, Grafana, Loki, Tempo, Alertmanager, Chaos Mesh, Pytest.

**Architecture**

![SRE Architecture](./sre-observability-lab/docs/architecture.png)

**Documentation**
- [Project README](./sre-observability-lab/README.md)
- [Architecture](./sre-observability-lab/docs/ARCHITECTURE.md)
- [SLO Documentation](./sre-observability-lab/docs/SLO.md)
- [Incident Runbook](./sre-observability-lab/docs/RUNBOOK.md)
- [Chaos Engineering](./sre-observability-lab/docs/CHAOS.md)
- [Test Results](./sre-observability-lab/docs/TEST_RESULTS.md)
- [Postmortems](./sre-observability-lab/docs/postmortem/)

**Quick Start**

```bash
cd sre-observability-lab
make up
```

---

### 2. Multi-Environment Cloud Infrastructure with Terraform

A modular Infrastructure as Code project that organizes AWS infrastructure configuration across Development, Staging, and Production environments using Terraform and Terragrunt.

**Key Features**
- Reusable Terraform infrastructure modules.
- VPC with public and private subnets.
- EC2 compute configuration and IAM instance profile.
- Amazon RDS MySQL configuration.
- CloudFront CDN configuration.
- Separate Dev, Stage, and Prod Terragrunt environments.
- Sensitive variable handling and Git exclusions.

**Technology Stack**

Terraform, Terragrunt, AWS, Linux, Git, GitHub.

**Infrastructure Modules**
- Network — VPC, subnets, Internet Gateway, and route tables.
- Compute — EC2, security group, and IAM instance profile.
- Database — Amazon RDS MySQL.
- CDN — Amazon CloudFront.

**Documentation**
- [Terraform Project README](./terraform-infrastructure/README.md)
- [Architecture Documentation](./terraform-infrastructure/docs/architecture.md)
- [Terraform Configuration](./terraform-infrastructure/main.tf)
- [Terraform Modules](./terraform-infrastructure/modules/)
- [Environment Configurations](./terraform-infrastructure/environments/)

**Validation Status**

Terraform root configuration and all three Terragrunt environments passed validation.

**Deployment Status:** Configuration validation completed. AWS infrastructure has not been deployed.

### Validation Evidence

The Terraform configuration and Dev, Stage, and Prod Terragrunt environments passed validation.

**Proof:** [View Terraform validation screenshot](./terraform-infrastructure/proofs/terraform-validation.png)

**Deployment Status:** Validation completed successfully. AWS infrastructure has not been deployed.
