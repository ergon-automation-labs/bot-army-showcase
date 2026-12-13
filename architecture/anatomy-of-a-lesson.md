# Anatomy of a Lesson: The Ledger Pattern

In most AI systems, "learning" is ephemeral. It happens in a context window and vanishes when the session ends. When an agent makes a mistake, it is a lost token. When it finds a shortcut, it is a forgotten secret.

The Bot Army replaces this ephemeral learning with **The Ledger**.

## Why "Facts" Are Fragile

Standard knowledge bases store "facts" (e.g., "The API times out at 30s"). The problem is that facts are fragile:
1. **Environment Drift:** The API is updated to 60s, and the "fact" is now a lie.
2. **Hallucinations:** The model "remembered" a fact that never existed.
3. **Lack of Provenance:** You don't know *why* the system thinks this is true.

## The Pattern: Claim $\rightarrow$ Evidence $\rightarrow$ Falsified If

To solve this, we treat every lesson as a hypothesis. Every entry in the ledger must contain three components:

### 1. The Claim
A specific, falsifiable statement about the system.
*Example: "The /v2/auth endpoint returns 403 for legacy users."*

### 2. The Evidence
The raw provenance of the claim. This is the "receipt" that proves the claim was observed in the real world.
*Example: "Trace ID: 8821-ax; Status: 403; User: legacy_01; Date: 2026-12-01"*

### 3. The "Falsified If" (The Test)
This is the most critical part. It defines the exact observation that would prove the claim wrong. This turns a static piece of text into a **living test**.
*Example: "A legacy account successfully calls /v2/auth."*

## The Lifecycle of a Lesson

1. **Observation:** A bot hits a "Wrong Turn" (a failure).
2. **Codification:** The failure is recorded as a Claim with its Evidence and Falsified If criteria.
3. **Validation:** As other bots operate, they implicitly check their actions against these claims.
4. **Refutation:** If a bot observes the "Falsified If" condition, the claim is immediately marked as `Refuted`.
5. **Sovereignty:** When a claim is consistently `Supported` and has passed audits, it becomes a "System Truth."

## The Result: A System That Never Fails the Same Way Twice

By codifying failures into a shared, falsifiable ledger, the fleet evolves as a single organism. A mistake made by one bot in a dev environment becomes a "guardrail" for every other bot in production.

We don't aim for a model that never fails; we aim for a system that **codifies failure into wisdom.**
