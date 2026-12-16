# AWS Visual Handbook

Material preparatório, sem presumir implantação. Prioridade: IAM, VPC e Security. Antes de executar, confirme conta, região, custos e autorização. Cada imagem é um mapa conceitual, não uma captura do console. Consulte o laboratório original para comandos e evidências.

## 01 — Bootstrap

![Mapa Bootstrap](assets/01.svg)

**Roteiro visual de inspeção:** S3 → bucket → Properties / Permissions. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/01-bootstrap-state.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## 02 — IAM

![Mapa IAM](assets/02.svg)

**Roteiro visual de inspeção:** IAM → Roles → Trust relationships / Permissions. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/02-identity.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## 03 — VPC

![Mapa VPC](assets/03.svg)

**Roteiro visual de inspeção:** VPC → Subnets / Route tables / Endpoints. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/03-network.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## 04 — Security

![Mapa Security](assets/04.svg)

**Roteiro visual de inspeção:** Config → Rules; GuardDuty → Findings; Security Hub → Summary. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/04-governance.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## 05 — Data

![Mapa Data](assets/05.svg)

**Roteiro visual de inspeção:** RDS → Databases → Connectivity & security. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/05-data.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## 06 — EKS

![Mapa EKS](assets/06.svg)

**Roteiro visual de inspeção:** EKS → Cluster → Access / Add-ons. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/06-eks.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## 07 — GitOps

![Mapa GitOps](assets/07.svg)

**Roteiro visual de inspeção:** Argo CD → Applications; EC2 → Load Balancers. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/07-gitops.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## 08 — GitHub Actions

![Mapa GitHub Actions](assets/08.svg)

**Roteiro visual de inspeção:** GitHub → Actions / Environments; CloudTrail → Event history. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/08-github-actions.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## 09 — Azure DevOps

![Mapa Azure DevOps](assets/09.svg)

**Roteiro visual de inspeção:** ADO → Service connections / Environments; IAM → Roles. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/09-azure-devops.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## 10 — Edge

![Mapa Edge](assets/10.svg)

**Roteiro visual de inspeção:** Route 53 → Health checks; CloudFront → Distributions. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/10-edge.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## 11 — Observability

![Mapa Observability](assets/11.svg)

**Roteiro visual de inspeção:** AMP → Workspaces / Scrapers; CloudWatch → Logs Insights. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/11-observability.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## 12 — Datadog

![Mapa Datadog](assets/12.svg)

**Roteiro visual de inspeção:** Datadog → Infrastructure / APM / Monitors. Confira os checkpoints do laboratório vinculado antes de qualquer mudança.

[Laboratório técnico passo a passo](../labs/12-datadog.md)

1. Explique os quatro conceitos da imagem.
2. Leia o laboratório e identifique os recursos e permissões necessários.
3. Execute somente os passos autorizados e compare as evidências.
4. Explique em inglês: *How do these components work together, and how would you troubleshoot a failure?*

## Complementos

- [ECS Fargate HA](../labs/optional-ecs-fargate.md)
- [Azure ↔ AWS](../AZURE-AWS-MAPPING.md)
- [Pré-requisitos](../labs/00-prerequisites.md)
- [Game days](../game-days.md)
- [Portfolio](../labs/14-portfolio.md)
