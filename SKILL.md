---
name: ip-skill-remix
description: Use when converting an existing article-illustration Skill into a personalized IP illustration Skill, especially when the user mentions 小黑 Skill, personal IP, mascot/character consistency, article illustrations, shot list, reference images, prompt templates, or wants a reusable brand illustration workflow rather than one-off prompts.
---

# IP Skill Remix

## Core Principle

Turn a proven article-illustration Skill into a new personal-brand illustration Skill by separating reusable illustration method from replaceable character identity.

Do not treat this as simple character replacement. Preserve the source Skill's task model, shot-list logic, visual decision rules, prompt structure, QA loop, and delivery behavior; replace only the private/source IP identity, reference assets, examples, and style details that should belong to the new brand.

## Required Inputs

Ask for or locate these inputs before producing a final Skill:

- Source Skill folder: the original illustration Skill to deconstruct.
- Target IP profile: character name, appearance, personality, fixed identity features, allowed variations, forbidden drift.
- Target asset plan: master image, turnaround or equivalent, expression/action references, final illustration benchmarks.
- Public/private boundary: which images, names, identity details, and local paths can be published.
- Output folder and Skill name.

If real assets are private, use placeholders in public outputs and write clear asset slots instead of copying private files.

## Workflow

### 1. Deconstruct Source Skill

Read the source `SKILL.md` and directly relevant references. Fill `docs/xiaohei-skill-deconstruction-template.md`.

Classify every source rule as:

- Inherit: article reading, shot list, metaphor generation, image generation flow, QA, save rules.
- Replace: character identity, source IP references, private assets, source-specific examples.
- Adapt: visual DNA, prompt template, composition patterns, failure rules.
- Remove: private paths, private images, direct source-character reuse.

### 2. Define Target IP System

Fill `templates/role-profile-template.md` and `templates/asset-structure-template.md`.

The target character must have inspectable identity features. A weak target profile creates unstable image generation, so mark missing fields explicitly instead of inventing private details.

### 3. Generate Skill Folder

Use this target structure:

```text
<new-skill-name>/
├── SKILL.md
├── agents/
│   └── openai.yaml
├── references/
│   ├── style-dna.md
│   ├── ip-profile.md
│   ├── composition-patterns.md
│   ├── prompt-template.md
│   └── qa-checklist.md
└── assets/
    ├── ip-reference/
    ├── expression-set/
    ├── ip-examples/
    └── inherited-examples/
```

Use `templates/personal-ip-skill-template.md` for `SKILL.md`.
Use `templates/references/` for reference files.
Use placeholder README files inside asset folders when real images are not public.

### 4. Preserve the Source Method

The generated Skill must keep these behaviors:

- Analyze the article before proposing illustrations.
- Prefer cognitive anchors over evenly spaced decoration.
- Output a shot list when the user asks for planning.
- Generate one image per shot when the user asks for images.
- Require PNG as final delivery unless the user explicitly asks for editable drafts.
- Avoid SVG, HTML, Canvas, Mermaid, PPT slides, formal diagrams, and dense explainers as final article illustrations.
- Run visual QA before claiming completion.

### 5. Enforce Target IP Consistency

The generated Skill must state:

- The target character is the default visual IP.
- The character must perform the core conceptual action, not stand beside the diagram.
- Master identity references outrank expression/action references.
- Benchmark illustration examples are QA references, not compositions to copy.
- Source character must not appear in final outputs.

### 6. Validate

Before calling the package complete, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\tests\validate-public-ip-method.ps1
powershell -ExecutionPolicy Bypass -File .\tests\validate-remix-package.ps1
```

Then generate a disposable sample Skill using `scripts\New-PersonalIpSkillSample.ps1`, validate it, and delete the generated sample folder.

## Output Rules

When reporting results:

- Say whether the package is a public method pack, a callable Skill, or both.
- List changed files.
- State which verification commands passed.
- Do not expose private local paths, private image names, private identity details, or non-public IP assets.
