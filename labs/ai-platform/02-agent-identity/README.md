# AI02 — Agent identity

**Status:** planned only; not active. See [roadmap](../../../docs/ROADMAP-2027.md).

## Goal

Separate operator, runtime and tool roles; use temporary credentials and least privilege. Evaluate IAM policy, boundary and SCP interactions.

## Prerequisites

AI01; existing identity phase and security labs.

## Guided pass

Design the solution, verify current AWS service availability and pricing, review the Terraform plan, obtain approval before provisioning, and implement a bounded lab. Record an observation, hypothesis, test and evidence for one failure.

## Exit checkpoint

Allowed read and denied mutation tests; explain trust versus permissions; no persistent credentials.

## Independent pass

Rebuild without step-by-step instructions and explain the architecture, trade-offs and troubleshooting in English.

## Safety and cleanup

Use isolated state and lab-only resources; no production data or secrets in Git/state. Inventory and remove only resources created for this lab after explicit approval; verify residual charges and retention. No deployment commands or implementation are included yet.
