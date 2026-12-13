# Bot Army: Architecture for Institutional Memory

**Prompting is not operating.**

Most AI implementations today rely on "Isolated Intelligence." You give an agent a task, it uses its context window to solve it, and when the session ends, the wisdom evaporates. If the agent makes a mistake, it is a lost token. If it finds a brilliant shortcut, it is a forgotten secret.

**The Bot Army is a shift from "Chatting with a Model" to "Operating a Fleet."**

Instead of treating LLMs as standalone problem solvers, we treat them as nodes in a distributed system coordinated by a shared, persistent ledger of truth: **The Blackboard.**

## The Thesis: The "Never Fail Twice" Guarantee

The core goal of this architecture is to ensure that the system never fails the same way twice. 

When a bot in the fleet hits a "Wrong Turn" (a failure mode, a hallucination, or an architectural trap), that failure is not ignored. It is codified into the Blackboard as a **Lesson**. 

Every other bot in the fleet—and every future version of those bots—queries the Blackboard before acting. They don't just "try" to solve the problem; they check the map of known mines first.

## The Architectural Pillars

### 1. The Shared Blackboard (The Hard Drive of Wisdom)
Unlike a vector database (which stores *what* was said), the Blackboard stores *what was learned*. It uses a rigorous **Claim $\rightarrow$ Evidence $\rightarrow$ Falsified If** pattern.
- **Claim:** "The API times out after 30 seconds."
- **Evidence:** Log trace from `bot-04` on 2026-12-01.
- **Falsified If:** "A request is observed to take 31 seconds without a timeout."

### 2. NATS-Driven Orchestration (The Neural Bus)
The fleet is coordinated via a high-performance NATS bus. This allows for asynchronous specialization:
- **Scribes** observe the raw stream of events.
- **Analysts** synthesize those events into theories.
- **The Sieve** filters those theories for saliency.
- **The Sovereign** audits the result for deterministic correctness.

### 3. Deterministic Auditing (The Sovereign)
We don't trust the LLM's "I'm sure" answer. We use **Sovereign Audits**—deterministic checks that must be passed before a change is considered "shipped." If the audit fails, the failure is fed back into the Blackboard.

## Exploring the Gallery

This repository is a curated showcase of the Bot Army in action.

- **`/architecture`**: High-level design docs and system maps.
- **`/case-studies`**: Real-world examples of "Wrong Turns" and how they were codified into systemic lessons.
- **`/snippets`**: The "Intellectual Core"—curated code samples of the falsification and orchestration logic.

---
*This project is an experiment in Agent-Operability: the belief that we can engineer codebases to be natively navigable and maintainable by AI agents.*
