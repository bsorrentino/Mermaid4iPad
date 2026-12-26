---
name: mermaid-syntax
description: This skill should be used when the user asks to "create a mermaid diagram", "fix mermaid error", "mermaid syntax error", "diagram not rendering", "flowchart not working", "sequence diagram broken", "escape special characters in mermaid", or mentions "mermaid", "flowchart", "sequence diagram", "architecture". Prevents common syntax errors with special characters, reserved words, escaping rules and syntax support.
---

# Mermaid Diagram Syntax Guide

Comprehensive syntax reference for generating error-free Mermaid diagrams. Prevents common mistakes and supports Mermaid v11 features including flowcharts, sequence and architecture diagrams.

## Critical Rules
                                    
### Special Character Escaping

**Always wrap text containing special characters in double quotes:**
**Characters requiring quotes:** `( ) [ ] { } / \ : ; # @ ! ? < > " '`

### Reserved Words

Multiple reserved words break diagrams. Use quoted labels with safe IDs:

**All reserved words (use quoted labels):**
- `end`, `default`
- `style`, `linkStyle`, `classDef`, `class`
- `call`, `href`, `click`, `interpolate`

**Pattern:** `safeId["reserved word text"]` instead of `reserved[text]`

### Node ID Starting Characters

Nodes starting with `o` or `x` create unintended edge types:

**Solution:** Use descriptive IDs, avoid single letters `o` or `x` at start.

### HTML Entity Codes for Semicolons

In sequence diagrams, semicolons define line breaks. Use `#59;` for literal semicolons:

### Comments Must Use %%

Single `%` breaks diagrams. Always use `%%`:

### Subgraph with HTML Tags

Wrap subgraph titles containing `<br/>` in quotes:

### Frontmatter Must Be First Line

The `---` for frontmatter MUST be the only content on line 1:

**Wrong:** Any whitespace or content before `---` breaks the diagram.

### Markdown-by-Default Breaking Change

ALL node labels render as Markdown by default:

**Note:** Only bold (`**`) and italic (`_` or `*`) are supported. Inline code with backticks may not work.

## Notable Features

### Hand-Drawn Look

```mermaid
%%{init: {"look": "handDrawn"}}%%
flowchart LR
    A[Sketchy] --> B[Style]
```

### Bidirectional Arrows (Sequence)

```mermaid
sequenceDiagram
    A <<->> B: Bidirectional
    A <<-->> B: Bidirectional dotted
```

### Configuration Directive

```mermaid
%%{init: {
    "theme": "dark",
    "flowchart": {"curve": "linear"}
}}%%
flowchart LR
    A --> B
```

### Notes

```mermaid
sequenceDiagram
    Note right of A: Single line note
    Note over A,B: Spanning note
```

## Validation Checklist

Before finalizing any Mermaid diagram:

1. [ ] All text with special characters is quoted
2. [ ] No reserved words as node IDs (`end`, `default`, `style`, `class`, etc.)
3. [ ] No node IDs starting with single `o` or `x`
4. [ ] Semicolons in sequence messages use `#59;`
5. [ ] Nested quotes use single quotes or HTML entities
6. [ ] Subgraph titles are quoted if containing `<br/>` or special chars
7. [ ] Diagram type declaration is correct (`flowchart`, not `flow-chart`)
8. [ ] Comments use `%%` (not single `%`)
9. [ ] Frontmatter `---` is on the very first line (no whitespace before)

## Reference Files

For detailed syntax of each diagram type:
- **`references/flowchart-complete.md`** - flowchart diagram synatx specification
- **`references/sequence-complete.md`** - sequence diagram syntax specification
- **`references/architecture-complete.md`** - architecture diagram syntax specification

