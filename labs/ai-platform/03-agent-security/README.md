# AI03 — Agent security

**Status:** planned only; not active. See [roadmap](../../../docs/ROADMAP-2027.md).

## Goal

Use synthetic prompt-injection tests, input validation, tool allowlists, isolation and human approval for changes. Evaluate managed guardrails where supported.

## Prerequisites

AI02; KMS and CloudTrail fundamentals.

## Guided pass

Design the solution, verify current AWS service availability and pricing, review the Terraform plan, obtain approval before provisioning, and implement a bounded lab. Record an observation, hypothesis, test and evidence for one failure.

## Exit checkpoint

Negative tests for unauthorized tool calls and sensitive output; audit evidence; threat model.

## Independent pass

Rebuild without step-by-step instructions and explain the architecture, trade-offs and troubleshooting in English.

## Safety and cleanup

Use isolated state and lab-only resources; no production data or secrets in Git/state. Inventory and remove only resources created for this lab after explicit approval; verify residual charges and retention. No deployment commands or implementation are included yet.
