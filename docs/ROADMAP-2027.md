# 2027 learning roadmap — Cloud & AI Platform Engineering

**Status:** strategic backlog, not active work. Last planned: 2026-12-08.

## Objective

Extend the existing AWS enterprise platform into secure, observable AI infrastructure for Monteiro Financial Services. Build on AWS/Azure, Terraform, Kubernetes, GitOps and DevSecOps; do not replace the existing curriculum.

## Entry gates and priorities

- December 2026: continue AWS Formation and SAA-C03 preparation, security labs and the separate Azure R1–R8 track. Do not activate this backlog.
- Start each phase only after the preceding fundamentals are understood and the learner explicitly activates it. Dates are indicative, not deadlines.
- Use two passes: guided implementation, then independent reconstruction and explanation. Keep one active study track at a time; retain daily English practice.
- No deployment is implied by this document.

| Window | Focus | Deliverable / exit gate |
|---|---|---|
| January | Cloud Platform Engineering | Complete relevant existing identity, networking, CI/CD, Kubernetes and GitOps phases; validate OIDC and least privilege. Use [existing GitOps deep dive](labs/gitops-deep-dive.md), not a duplicate track. |
| February | AI platform foundations | AI01–AI02: bounded Bedrock agent runtime and temporary, scoped workload identity; document Azure AI Foundry/LiteLLM parallels. |
| March | AI security and reliability | AI03–AI06: security tests, traces, cost controls and read-only incident investigation. |
| Q2 | Consolidation | Rebuild independently; run game days, harden pipeline and produce portfolio evidence. |
| Q3–Q4 | Optional evolution | Reassess market needs and service maturity; extend only proven gaps, not every new announcement. |

## Planned AI track

See [AI platform lab index](../labs/ai-platform/README.md). The six modules are design briefs only, with evidence-based checkpoints and cleanup requirements. Prefer managed Bedrock/AgentCore capabilities where available; verify region, model access, feature status, Terraform provider support and pricing before implementation. Preview-only features are optional research, never a dependency.

## Target architecture (conceptual)

```mermaid
flowchart TD
  H[Human operator] --> A[Agent runtime]
  A --> M[Bedrock model]
  A --> T[Restricted read-only tools]
  I[IAM / temporary identity] --> A
  T --> C[CloudWatch / incident evidence]
  A --> O[OpenTelemetry / telemetry]
  O --> D[CloudWatch or Datadog]
  A --> B[Budget and runtime limits]
  T --> P[Human approval for proposed changes]
```

Separate agent runtime, model access, tools and operator roles. The initial incident agent may read synthetic or scoped lab telemetry and propose remediation, never execute production mutations. Treat tool outputs and prompts as untrusted inputs. Record audit events without leaking secrets or personal data.

## Guardrails

- Terraform for supported infrastructure; isolated lab state, resource prefixes and tags; no changes to existing platform layers without separate review.
- Confirm caller identity and target account/region. No long-lived credentials, no secret values in Git/state, no broad administrative agent role.
- Review plans and obtain explicit approval before any apply or billable operation; estimate cost, cap model usage and document teardown. Avoid EKS/NAT solely for AI labs.
- Preserve protected main and PR checks. No automatic remediation, real customer data or production credentials.
- Capture reproducible evidence: policy decisions, negative tests, trace IDs, cost estimates, teardown inventory and short English architecture explanation.
- Recheck product announcements against official documentation when a lab is activated; no reliance on unverified launch names.

## Reference starting points

- [Amazon Bedrock documentation](https://docs.aws.amazon.com/bedrock/)
- [Amazon Bedrock AgentCore documentation](https://docs.aws.amazon.com/bedrock-agentcore/)
- [IAM documentation](https://docs.aws.amazon.com/IAM/)
- [OpenTelemetry](https://opentelemetry.io/docs/)

## Success in 2027

Demonstrate a reproducible, least-privilege AI platform with traceable agent actions, bounded costs, reviewed CI/CD and an incident-response runbook. Explain architecture decisions in English and compare AWS and Azure approaches. Portfolio positioning: Cloud Platform Engineer with AI infrastructure, security and observability capabilities; do not claim experience before completing the labs.
