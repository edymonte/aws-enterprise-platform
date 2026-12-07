# Optional lab — ECS Fargate HA (BIA)

**Status:** optional backlog; do not interrupt the current SAA / EKS roadmap. Adding this lab does not deploy AWS resources.

## Architecture and ownership

| Layer | Responsibility |
|---|---|
| 00-bootstrap, 05-identity, 10-network | Shared state, federation, two-AZ networking |
| 34-ecs-registry | Immutable ECR repository; separate state |
| 35-ecs | ECS Fargate, private-subnet tasks, Terraform-owned ALB, task/execution roles, scaling, CloudWatch |
| 40-eks / GitOps | Unchanged; optional ECS does not require EKS |

The ALB is internet-facing but only allows operator CIDRs from the network layer. Supply a nonempty operator CIDR list before testing. Without a regional ACM certificate the lab uses HTTP; no sensitive data should traverse it. The single-NAT learning configuration can limit AZ-level resilience; compare with the original dual-NAT architecture before claiming end-to-end HA.

## First pass (guided)

1. Complete bootstrap and networking using existing labs; sign in via AWS SSO and verify the account.
2. Run `./scripts/awp.ps1 plan 34-ecs-registry`, review, then `./scripts/awp.ps1 apply 34-ecs-registry` when studying this lab.
3. Build and push BIA from the repository root in PowerShell:

```powershell
$region = (Get-Content .runtime/common.tfvars.json -Raw | ConvertFrom-Json).region
$repo = terraform -chdir=infra/terraform/34-ecs-registry output -raw repository_url
$registry = ($repo -split '/')[0]
$tag = 'v1.0.0'
aws ecr get-login-password --region $region | docker login --username AWS --password-stdin $registry
docker build --platform linux/amd64 -t "${repo}:${tag}" ./labs/ecs-fargate-ha/app
docker push "${repo}:${tag}"
```

Use a new immutable tag for every new image. Verify each command succeeded before proceeding. For the local lab use SSO, not long-lived IAM user access keys.

4. Run `./scripts/awp.ps1 plan 35-ecs -Var "image_tag=$tag"`. Inspect networking, IAM, desired tasks, ALB and costs; apply only after review using `./scripts/awp.ps1 apply 35-ecs -Var "image_tag=$tag"`.
5. Use `./scripts/awp.ps1 output 35-ecs`. For the default HTTP lab, test /healthz and /api/versao on the ALB DNS. For HTTPS use a hostname covered by the ACM certificate and configure DNS first.
6. Publish a second immutable image tag and update `image_tag` through a reviewed Terraform plan/apply. Terraform owns the task revision; do not update the service directly with a competing pipeline.

## CI/CD (manual, opt-in)

The ECS workflow uses the existing GitHub OIDC deploy role, lab environment and S3 state pattern. Configure the existing repository variables, provision 34-ecs-registry and ensure the lab environment requires reviewers before using it. The workflow builds, scans and publishes a unique immutable tag, generates a plan, and applies that saved plan only if explicitly selected. The plan job also pushes an image, so even a manual plan run changes ECR. Do not enable the archived workflows or use their access-key secrets. Existing CI validates the new layers. No ECS apply occurs on PR or push.

## Checkpoint and incidents

- Verify healthy target IPs and running tasks in two AZs.
- Compare task role vs execution role and EKS Pod Identity.
- Test CPU/memory target tracking and observe CloudWatch.
- Diagnose wrong image tag, denied ECR pull and failing health checks; restore the known-good immutable tag.
- Explain ECS rolling deployment versus EKS GitOps reconciliation; explain the single-NAT tradeoff.

## Cleanup and safeguards

Destroy `35-ecs` before destroying shared networking. The local lifecycle script refuses to tear down the network or ECS registry while the ECS state still owns managed resources. Manual Terraform and existing infrastructure workflows can bypass this guard; always follow the dependency order. The ECR repository has force_delete=false: inspect and deliberately remove only the lab images if you want to destroy `34-ecs-registry`; otherwise retain it. Never remove shared networking while ECS is still attached. Do not reuse or migrate legacy state without inspecting it. Existing BIA cloud resources, state, secrets, repo history and settings are not migrated by this code consolidation.

## Second pass (independent)

Rebuild from the shared foundation without instructions; troubleshoot two injected failures and explain the design in English. Compare the operational and cost tradeoffs with EKS. Keep the original standalone snapshot for reference only.
