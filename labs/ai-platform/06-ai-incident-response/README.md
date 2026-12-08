# AI06 — AI incident response

**Status:** planned only; not active. See [roadmap](../../../docs/ROADMAP-2027.md).

## Goal

Build a read-only incident assistant for synthetic or scoped lab telemetry; generate evidence-backed hypotheses and proposed remediation for human review.

## Prerequisites

AI01–AI05; existing game days.

## Guided pass

Design the solution, verify current AWS service availability and pricing, review the Terraform plan, obtain approval before provisioning, and implement a bounded lab. Record an observation, hypothesis, test and evidence for one failure.

## Exit checkpoint

Runbook, simulated incident, traceable tool calls, denied write test, human review and independent rebuild.

## Independent pass

Rebuild without step-by-step instructions and explain the architecture, trade-offs and troubleshooting in English.

## Safety and cleanup

Use isolated state and lab-only resources; no production data or secrets in Git/state. Inventory and remove only resources created for this lab after explicit approval; verify residual charges and retention. No deployment commands or implementation are included yet.
