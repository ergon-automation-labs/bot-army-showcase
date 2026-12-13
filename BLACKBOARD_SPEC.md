# The Shared Blackboard: Theory of Institutional Memory

The Shared Blackboard is the central nervous system of the Bot Army. It is designed to solve the "Context Drift" and "Wisdom Loss" problems inherent in LLM-based agents.

## The Problem: The Ephemerality of Intelligence

In a standard agent loop, the "learning" happens in the context window. When the window slides or the session resets, the agent reverts to its base model. It must "re-learn" the specific quirks, traps, and shortcuts of the environment every single time.

## The Solution: Codified Experience

The Blackboard transforms ephemeral context into persistent institutional memory. It does this by treating every observation as a **Hypothesis** rather than a **Fact**.

### The Anatomy of a Blackboard Entry

Every entry on the Blackboard must follow a strict schema to prevent "AI Slop" (unverified, generic claims).

| Field | Purpose | Example |
| :--- | :--- | :--- |
| **Claim** | A falsifiable statement about the system. | "The `/v2/users` endpoint returns a 403 for legacy accounts." |
| **Evidence** | The raw data/log that supports the claim. | `Trace ID: 8821-ax; Status: 403; User: legacy_01` |
| **Falsified If** | The exact observation that would prove the claim wrong. | "A legacy account successfully calls `/v2/users`." |
| **Standing** | The current confidence level (Open $\rightarrow$ Supported $\rightarrow$ Refuted). | `Supported` |

## The Lifecycle of a Lesson

1. **Observation:** An agent encounters a failure (a "Wrong Turn").
2. **Codification:** The agent (or an Analyst bot) writes a claim to the Blackboard.
3. **Validation:** Other agents, as they operate, implicitly test this claim.
4. **Refutation:** If an agent observes the "Falsified If" condition, the claim is marked as `Refuted`.
5. **Sovereignty:** Once a claim is consistently `Supported`, it becomes a "System Truth" and is used to prune the search space for all agents.

## Why This Scales

By shifting from "Retrieval Augmented Generation" (RAG) to "Ledger Augmented Operation," we move from *searching for documents* to *consulting a map of proven failures*. 

The system doesn't get slower as it gets smarter; it gets **faster**, because the "Wrong Turns" are pruned from the decision tree in real-time.
