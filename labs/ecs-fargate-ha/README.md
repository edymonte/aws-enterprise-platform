# BIA — High Availability on AWS

[![Deploy](https://github.com/seu-usuario/seu-repo/actions/workflows/deploy.yml/badge.svg)](https://github.com/seu-usuario/seu-repo/actions/workflows/deploy.yml)
[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.10-7B42BC?logo=terraform&logoColor=white)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-ECS%20Fargate-FF9900?logo=amazonaws&logoColor=white)](https://aws.amazon.com/ecs/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Infrastructure as Code for a **highly available containerized application** on AWS — ECS Fargate behind an Application Load Balancer spread across multiple Availability Zones, fully automated with a GitHub Actions CI/CD pipeline.

---

## Architecture

```mermaid
graph TB
    Internet((Internet)) -->|HTTP :80| ALB

    subgraph AWS["AWS Cloud — us-east-1"]
        subgraph VPC["VPC  10.0.0.0/16"]
            subgraph PUB["Public Subnets  (AZ-1a · AZ-1b)"]
                ALB["🔀 Application\nLoad Balancer"]
                NAT1["NAT GW\nAZ-1a"]
                NAT2["NAT GW\nAZ-1b"]
            end
            subgraph PRIV["Private Subnets  (AZ-1a · AZ-1b)"]
                T1["📦 ECS Task\nAZ-1a"]
                T2["📦 ECS Task\nAZ-1b"]
            end
        end
        ECR[("🐳 Amazon ECR")]
        CW["📊 CloudWatch\nLogs"]
        AS["⚖️ Auto Scaling\n2 – 6 tasks"]
    end

    ALB -->|Health check /healthz| T1
    ALB -->|Health check /healthz| T2
    T1 --> NAT1 --> Internet
    T2 --> NAT2 --> Internet
    T1 & T2 --> CW
    AS -.->|scales| T1 & T2
    ECR -.->|pull image| T1 & T2
```

---

## Features

| Capability | Detail |
|---|---|
| **High Availability** | ECS tasks distributed across 2 independent Availability Zones |
| **Auto Scaling** | Scales between 2–6 tasks based on CPU (70%) and Memory (80%) |
| **Zero-downtime deploys** | Rolling update with min 50% healthy, max 200% capacity |
| **Secure by default** | App runs in private subnets; only the ALB is internet-facing |
| **HTTPS ready** | Conditional HTTPS listener + HTTP→HTTPS redirect (provide ACM ARN) |
| **Remote state** | Terraform state in S3 with native locking (no DynamoDB needed) |
| **Full CI/CD** | GitHub Actions: Build → Push ECR → Plan → Apply |
| **PR safety** | Terraform plan posted as PR comment + Checkov security scan |
| **Least-privilege IAM** | Custom inline policy — no wildcard managed policies |

---

## Prerequisites

| Tool | Min. Version |
|---|---|
| [Terraform](https://developer.hashicorp.com/terraform/install) | 1.10 |
| [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html) | 2.x |
| [Docker](https://docs.docker.com/get-docker/) | 24.x |
| [Make](https://www.gnu.org/software/make/) | any |

---

## Quick Start

### 1. Create the S3 bucket for Terraform state

```bash
aws s3api create-bucket \
  --bucket your-tf-state-bucket \
  --region us-east-1

aws s3api put-bucket-versioning \
  --bucket your-tf-state-bucket \
  --versioning-configuration Status=Enabled

aws s3api put-bucket-encryption \
  --bucket your-tf-state-bucket \
  --server-side-encryption-configuration \
  '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'
```

### 2. Configure variables

```bash
cp terraform/terraform.tfvars.example terraform/terraform.tfvars
# Edit terraform/terraform.tfvars with your values
```

### 3. Deploy

```bash
make init   ENV=prod TF_STATE_BUCKET=your-tf-state-bucket
make plan   ENV=prod
make apply  ENV=prod
```

### 4. Test the endpoint

```bash
ENDPOINT=$(make output ENV=prod OUTPUT=api_versao_url)
curl "$ENDPOINT"
# {"versao":"1.0.0","ambiente":"prod"}
```

---

## CI/CD Pipeline

```
┌──────────────────────────────────────────────┐
│  Pull Request                                 │
│  ├─ terraform fmt   (format check)           │
│  ├─ terraform validate                        │
│  ├─ checkov         (security scan)          │
│  └─ terraform plan  (posted as PR comment)   │
└──────────────────────────────────────────────┘

┌──────────────────────────────────────────────┐
│  Push to main / workflow_dispatch             │
│                                              │
│  [1] Build & Push ──► Amazon ECR             │
│         │                                    │
│  [2] Terraform Plan ──► saved artifact       │
│         │                                    │
│  [3] Terraform Apply ◄── GitHub Env approval │
│         │                                    │
│  Output: ALB DNS · /api/versao URL           │
└──────────────────────────────────────────────┘
```

### Required GitHub Secrets

> **Settings → Secrets and variables → Actions → New repository secret**

| Secret | Description |
|---|---|
| `AWS_ACCESS_KEY_ID` | IAM user access key |
| `AWS_SECRET_ACCESS_KEY` | IAM user secret key |
| `TF_STATE_BUCKET` | S3 bucket name for Terraform remote state |

### GitHub Environment (optional but recommended)

Create a **`prod`** environment under **Settings → Environments** and add required reviewers to enable manual approval before `terraform apply`.

---

## Project Structure

```
.
├── .github/
│   └── workflows/
│       ├── deploy.yml       # Push to main: Build → ECR → Plan → Apply
│       ├── pr-check.yml     # Pull requests: fmt · validate · scan · plan
│       └── destroy.yml      # Manual teardown with confirmation guard
├── app/
│   ├── Dockerfile           # Non-root, minimal Python image with HEALTHCHECK
│   └── app.py               # HTTP server — /healthz · /api/versao endpoints
├── terraform/
│   ├── main.tf              # Provider + S3 remote backend
│   ├── locals.tf            # Centralized naming & common tags
│   ├── variables.tf         # Input variables with validation
│   ├── vpc.tf               # VPC, public/private subnets, NAT Gateways
│   ├── alb.tf               # ALB, Target Group, Listeners, Security Groups
│   ├── ecs.tf               # ECS Cluster, Task Definition, Service, IAM
│   ├── autoscaling.tf       # Application Auto Scaling (CPU + Memory)
│   ├── outputs.tf           # Exported values (DNS, URLs, IDs)
│   └── terraform.tfvars.example
└── Makefile                 # Developer shortcuts
```

---

## Makefile Commands

```bash
make init   ENV=prod TF_STATE_BUCKET=<bucket>   # terraform init
make plan   ENV=prod                             # terraform plan
make apply  ENV=prod                             # terraform apply
make destroy ENV=prod                            # terraform destroy
make fmt                                         # terraform fmt -recursive
make validate                                    # terraform validate
make output ENV=prod OUTPUT=alb_dns_name         # single output value
```

---

## Endpoints

| Path | Description |
|---|---|
| `GET /` | Root — returns app name |
| `GET /healthz` | Health check — used by ALB target group |
| `GET /api/versao` | Returns JSON with version and environment |

---

## IAM Permissions Required for Deployment

The IAM entity used in CI/CD needs the following services:
`ec2` · `elasticloadbalancing` · `ecs` · `ecr` · `iam` · `logs` · `application-autoscaling` · `s3`

> For production workloads, scope each action to specific resource ARNs.

---

## License

[MIT](LICENSE) © seu-usuario
