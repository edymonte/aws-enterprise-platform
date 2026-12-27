# Optional advanced platform engineering — 2027

**Decision: December 27, 2026. Status: optional reading/backlog, not started.** Edilson's priority remains the three passes over Azure R1–R8 (understand, guided execution with evidence, independent reconstruction and English explanation). Continue the existing AWS course/SAA-C03 and lab roadmap without additional prerequisites. EKS and optional ECS stay on their existing paths. Read these topics only during spare time if desired. R9–R11 are future labels, not scheduled sessions, deadlines, certification requirements, or completion criteria. Activate only after the core review and explicit learner agreement. Reuse the existing fictional Monteiro Financial Services Customer Portal; no parallel lab, resources, or deployment.

| Future module | Study topics | Suggested evidence, when activated |
|---|---|---|
| R9 — Secure Delivery | SBOM, SLSA provenance, Sigstore/Cosign signatures, immutable image digests, policy-as-code (Kyverno or Gatekeeper), CI gates | Inventory and provenance tied to a digest, signature verified, same digest promoted, invalid image rejected in an approved sandbox |
| R10 — Reliability and Progressive Delivery | OpenTelemetry, Datadog APM/RUM, SLI/SLO/error budgets, Argo Rollouts canary/blue-green, incident response, DORA measures, FinOps/OpenCost | One correlated API trace; SLO window and threshold; simulated release halted on errors/latency; cost review |
| R11 — Intelligent Developer Platform | Backstage catalog/templates, golden paths, self-service and versioned Terraform modules, AI agents/MCP with scoped access, review and audit | One service template generates an auditable PR including delivery and telemetry, no autonomous production mutation |
| Later exploration | Crossplane, Gateway API, KEDA when justified | ADR compares the new abstraction with existing tooling, avoids unnecessary complexity |

## Apply it to the existing platform
- **Secure delivery:** Phase 08/09 CI, ECR, Phase 06 EKS and Phase 07 GitOps; use ECR immutable tags/digest, generate SBOM and attestations, verify before deployment. Consider Amazon Inspector/ECR scanning as a cloud-specific capability, not a substitute for CI and admission policies.
- **Reliability:** [Phase 11](11-observability.md) and [Phase 12](12-datadog.md) already introduce AWS observability (AMP/Grafana/Container Insights and Datadog). Extend only when desired: ADOT, CloudWatch Application Signals/X-Ray or Datadog APM, OTel traces and sampling; EKS Argo Rollouts. For [optional ECS Fargate](optional-ecs-fargate.md), use task-level instrumentation and ECS-supported deployment strategies, not Kubernetes admission/Argo Rollouts; keep it opt-in.
- **Self-service:** standard Terraform modules, GitHub Actions/ADO OIDC, S3 state, IAM least privilege, ECR, EKS/ECS targets; developer portal and AI tools should propose authorized PRs, never bypass gates.
- **FinOps:** Cost Explorer/Budgets, EKS requests/limits, optional OpenCost, ECS Fargate task sizing and CloudWatch retention. Budget alerts are not hard spend limits.

## Read on demand
Start with [Application instrumentation and automatic injection](optional-application-instrumentation.md), relevant to the learner's current work. Then review [SLSA](https://slsa.dev/spec/v1.2/provenance), [Cosign](https://docs.sigstore.dev/cosign/signing/signing_with_containers/), [OpenTelemetry](https://opentelemetry.io/docs/), [Argo Rollouts](https://argo-rollouts.readthedocs.io/), [Backstage templates](https://backstage.io/docs/features/software-templates/), and [DORA platform engineering](https://dora.dev/capabilities/platform-engineering/).

No exercise, cost-bearing action, deploy, runtime mutation, or security-policy enforcement is authorized by this page. Assess each future exercise using observation → hypothesis → test → evidence, followed by a short English explanation. Do not treat reading, code or a diagram as evidence of successful execution.
