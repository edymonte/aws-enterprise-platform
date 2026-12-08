# AI05 — Agent FinOps

**Status:** planned only; not active. See [roadmap](../../../docs/ROADMAP-2027.md).

## Goal

Measure model/runtime/tool consumption, establish budgets, request limits, timeouts and cost attribution.

## Prerequisites

AI04; existing cost documentation.

## Guided pass

Design the solution, verify current AWS service availability and pricing, review the Terraform plan, obtain approval before provisioning, and implement a bounded lab. Record an observation, hypothesis, test and evidence for one failure.

## Exit checkpoint

Cost estimate versus observed usage, tested request cap and documented budget alerts; explain that alerts alone do not enforce a hard cap.

## Independent pass

Rebuild without step-by-step instructions and explain the architecture, trade-offs and troubleshooting in English.

## Safety and cleanup

Use isolated state and lab-only resources; no production data or secrets in Git/state. Inventory and remove only resources created for this lab after explicit approval; verify residual charges and retention. No deployment commands or implementation are included yet.
