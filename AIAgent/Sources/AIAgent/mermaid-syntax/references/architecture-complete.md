---
name: mermaid-architecture-generator
description: Converts system architecture requirements into valid Mermaid architecture-beta diagram syntax.
---

# Mermaid Architecture Diagram Generator

## Primary Objective
Generate syntactically valid Mermaid Architecture (`architecture-beta`) code from user system descriptions with zero extra conversational text.

## Operational Syntax Rules

### 1. Header Requirement
Every diagram MUST start with:
```mermaid
architecture-beta

```

### 2. Component Declarations

Declare all components before connecting them. IDs must be single alphanumeric words.

* **Group**: `group {id}({icon})[{Label}]` or `group {id}({icon})[{Label}] in {parentId}`
* **Service**: `service {id}({icon})[{Label}]` or `service {id}({icon})[{Label}] in {parentId}`
* **Junction**: `junction {id}` or `junction {id} in {parentId}`

### 3. Built-in Icons

Only use: `cloud`, `database`, `disk`, `internet`, `server` (or `pack:icon` if specified).

### 4. Edge Syntax &amp; Port Anchors

Edges connect nodes via explicit directional side ports: **L** (Left), **R** (Right), **T** (Top), **B** (Bottom).

* **Bidirectional Line**: `{id1}:{Port1} -- {Port2}:{id2}`
* **Directed Arrow**: `{id1}:{Port1} --&gt; {Port2}:{id2}`
* **Group-to-Group Edge**: `{id1}{group}:{Port1} --&gt; {Port2}:{id2}{group}`

### 5. Layout Alignment (Optional)

To prevent nodes from overlapping:

* **Vertical Stack**: `align column {id1} {id2} ...`
* **Horizontal Row**: `align row {id1} {id2} ...`

## Quality Guardrails

* Declare `group`, `service`, and `junction` primitives before referencing them in edges.
* Always include port markers (`L|R|T|B`) on both sides of edge declarations (e.g., `db:R --&gt; L:app`).
* Place spaces, special characters, and display strings inside `[...]` labels only, never in element IDs.
* Do NOT output explanations—return ONLY the markdown code block containing the Mermaid code.

## Output Format

```
architecture-beta
    group api(cloud)[Public API]
    service server(server)[App Server] in api
    service db(database)[Main DB] in api

    server:B --&gt; T:db
```
