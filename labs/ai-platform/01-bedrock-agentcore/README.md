# AI01 — Agent runtime

**Status:** planned only; not active. See [roadmap](../../../docs/ROADMAP-2027.md).

## Goal

Create a minimal agent with a synthetic customer-portal support question and a bounded tool interface. Compare managed runtime with container hosting.

## Prerequisites

Existing Terraform and IAM fundamentals; verify Bedrock model access and runtime availability.

## Guided pass

Design the solution, verify current AWS service availability and pricing, review the Terraform plan, obtain approval before provisioning, and implement a bounded lab. Record an observation, hypothesis, test and evidence for one failure.

## Exit checkpoint

A successful invocation, timeout and invalid input test; diagram request path; record token usage.

## Independent pass

Rebuild without step-by-step instructions and explain the architecture, trade-offs and troubleshooting in English.

## Safety and cleanup

Use isolated state and lab-only resources; no production data or secrets in Git/state. Inventory and remove only resources created for this lab after explicit approval; verify residual charges and retention. No deployment commands or implementation are included yet.
