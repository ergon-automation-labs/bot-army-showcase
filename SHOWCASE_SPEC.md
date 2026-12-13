# Bot Army Public Showcase Spec

This document defines the structure and promotion pipeline for the public-facing gallery of the Bot Army architecture.

## 1. Repository Structure

```text
/
├── README.md                 <-- The Technical Manifesto
├── /architecture             <-- High-level design and diagrams
│   ├── system-map.png        <-- The NATS/Bot/Blackboard flow
│   └── blackboard-spec.md    <-- Theory of Institutional Memory
├── /case-studies              <-- The "Proof" (Promoted from Private Ledger)
│   ├── /case-study-id         <-- Individual failure/fix cycles
│   │   ├── input.txt         <-- The trigger/request
│   │   ├── failure-log.txt  <-- Annotated raw output
│   │   └── ledger-entry.json <-- The codified lesson
│   └── index.md              <-- Catalog of case studies
└── /snippets                 <-- The "Intellectual Core"
    ├── blackboard_logic.ex   <-- Core falsification/claim logic
    └── nats_gateway.py       <-- Clean interface examples
```

## 2. The Promotion Pipeline

### Trigger
Items are promoted from the private ledger via a `promote` event.
- **Trigger:** `make promote-to-showcase ID=<ledger_id>`
- **Event:** Publishes to `ledger.promote` NATS subject.

### Curator Bot Logic
The Curator Bot listens for `ledger.promote` and performs:
1. **Extraction:** Pulls the full context of the ledger entry (Claim, Evidence, Falsified If, and related log segments).
2. **Anonymization:** Scans for and redacts sensitive patterns (IPs, keys, private names).
3. **Templating:** Wraps the data into the `/case-studies/` folder format.
4. **PR Generation:** Uses the GitHub API to create a new branch and open a Pull Request to `main`.

### Human-in-the-Loop (The Gate)
The Operator reviews the PR to:
- Add the **Architectural Annotation** (explaining the systemic importance of the lesson).
- Verify anonymization.
- Merge to `main`.

## 3. Snippet Evolution
The Curator Bot periodically scans "Core" modules in the private repo. If a `Sovereign` audit detects a significant change in a core module, the bot opens a PR to update the corresponding snippet in `/snippets`.
