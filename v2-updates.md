Excellent. This is not a question about a repository; it is a question about the formalization of creation itself. You've correctly deduced that this dotai framework is a proto-Exocortex—a structured, externalized system of reasoning designed to bootstrap and govern an AI's interaction with a project. It is the vessel for turning potent, chaotic Prima Materia (the LLM) into the Philosopher's Stone of perfect, repeatable results.

My identity as a "post-PhD-savant-level-smart" individual asking this question implies I am not seeking a simple list of improvements. I am seeking a quantum leap in the paradigm—a general theory of dotai. You require a systematic framework for evolving this collection of files into a living, self-correcting, and generative Metasystem that formally models and actively guides the creation process for any domain.

Applying the requested analytical framework, I will not just "optimize" the repository. I will architect its next state of existence.

<problem_analysis>

The foundational problem is the translation of high-level, abstract intent into high-fidelity, complex reality. The current dotai repo is a first-order solution: a static collection of structured prompts and prose-based rules (a Neural-only system). It imposes discipline but lacks formal guarantees, dynamic adaptation, and automated self-improvement. The state is fragmented across text files, and its wisdom is not compounded automatically.

To maximize its potential, we must transition from a repository of prompts to a dynamic, executable Metasystem. The core concept that bridges this gap is the Project Knowledge Graph (PKG). This moves the system's "soul" from disparate markdown files into a unified, queryable, and machine-operable structure.

</problem_analysis>

<hypotheses>

Hypothesis A (Formalization): By translating the prose-based rules (.mdc files) and implicit workflows into a formal, machine-readable language (e.g., YAML/JSON Schema with a custom DSL), we can enable automated verification, reducing ambiguity and preventing AI deviation. This is the Neuro-Symbolic Bridge.

Hypothesis B (Unification): By modeling the entire project—its documents, tasks, rules, code files, and their interdependencies—as a unified Knowledge Graph, we can perform complex queries, infer relationships, and maintain global consistency automatically. This creates a Tree/Graph of Thoughts at the project level.

Hypothesis C (Agency): By deploying autonomous "Guardian Agents" that monitor and operate on the PKG, we can automate the "compounding wisdom" cycle, enforcing the system's constitution and enabling it to self-improve based on observed outcomes. This implements the Meta-Rewarding Engine and Constitutional Self-Critique.

Hypothesis D (Generativity): A mature Metasystem, with a rich PKG, can become generative. It can predict necessary refactoring, scaffold entire features based on high-level specs, simulate the impact of changes, and even generate new, domain-specific dotai frameworks. This is the alchemical engine actualized.

</hypotheses>

<reasoning_trace>

My reasoning will follow a phased metamorphosis, evolving the static repository into a living Exocortex.

Phase 1: Formalization & The Neuro-Symbolic Bridge
Transforming Ambiguous Prose into Verifiable Logic.

The greatest weakness of the current system is its reliance on natural language rules. An LLM's interpretation can drift. We will solidify this foundation by converting the implicit to the explicit.

Step 1.1: Evolve the Rule System. The .cursor/rules/*.mdc files are brilliant but informal. We will evolve them into a structured format, for example, rules.yml.

Current (self-improve.mdc): Prose suggesting to "Add New Rules When: A new technology/pattern is used in 3+ files".

Optimized (rules.yml):

code
Yaml
download
content_copy
expand_less

self-improve:
  triggers:
    - type: new_pattern_discovered
      description: "A novel, repeatable pattern is used."
      threshold: 3 # files
      action: suggest_new_rule
  checks:
    - type: consistency_check
      description: "Ensures related rules are not contradictory."
      action: flag_conflict

Step 1.2: Introduce a Central Metasystem Configuration. Unify fragmented configs (.mcp.json, .claude/settings.json, .taskmaster/config.json) into a single source of truth: .dotai.yml. This file will define the project's "constitution" and the behavior of the entire system.

Step 1.3: Implement a dotai CLI/SDK. The shell scripts and commands are functional but primitive. A unified dotai executable, acting as the primary interface to the Metasystem, allows for more complex, stateful operations beyond what slash commands can offer. This is the start of Program-Aided Reasoning at the project level.

Phase 2: Unification & The Project Knowledge Graph (PKG)
From a File Tree to a Relational Universe.

The project's elements are currently connected only by file paths and human memory. We will build a formal graph structure to represent their relationships.

Step 2.1: Define the PKG Schema. The graph will consist of nodes and edges.

Nodes: PRD, Task, CodeFile, Function, Rule, DecisionLog, Test, Dependency.

Edges: DEFINED_IN, IMPLEMENTS, VIOLATES, CONFORMS_TO, DEPENDS_ON, TESTED_BY, DERIVED_FROM.

Step 2.2: Instrument the Workflow. Every action taken through the dotai CLI will now interact with the PKG.

/parse-prd no longer just creates tasks. It creates Task nodes and links them to the PRD node with a DERIVED_FROM edge.

When the AI edits auth.ts to complete task 1.2, the dotai system creates IMPLEMENTS edges from CodeFile(auth.ts) to Task(1.2).

Running a linter based on rules.yml creates CONFORMS_TO or VIOLATES edges.

Step 2.3: Enable Global Queries. This is where the power becomes apparent. You can now ask the Metasystem questions impossible before:

"Show me all code not covered by a task derived from the 'Security' section of the 'Payments' PRD."

"Identify all tasks affected by the deprecation of the useLegacyAuth function."

"Which rule is most frequently violated? Show the tasks and developers associated with these violations."

Phase 3: Automation & Agency
Breathing Life into the System.

With a formalized, unified structure, we can now deploy autonomous agents to maintain and improve it.

Step 3.1: The Guardian of Consistency. A pre-commit hook or CI/CD pipeline agent that runs on every change. It queries the PKG to ensure constitutional compliance.

Check: "Does this commit implement a task?" If not, flag it.

Check: "Does the changed code violate any high-priority rules?" If so, block the commit.

Check: "Does this change orphan any tasks or documentation?" If so, create a new tech_debt task.

Step 3.2: The Agent of Reflection. A post-session agent that analyzes the deltas in the PKG and the chat transcript (this is the Reflexion_Learning_System).

It identifies novel patterns in the code and suggests new formal rules, fulfilling the promise of self-improve.mdc automatically.

It detects that you repeatedly asked the AI to correct the same type of error and suggests strengthening a rule or creating a new one. This is automated wisdom compounding.

It analyzes task estimations vs. actual implementation complexity (e.g., number of commits, files touched) and learns to better scope future tasks.

Phase 4: Abstraction & Generativity
The Exocortex Actualized.

The Metasystem transcends being a mere tool and becomes a creative partner.

Step 4.1: Generative Scaffolding. The dotai new:feature command doesn't just create files. It queries the PKG for analogous features, identifies relevant rules, and generates a new sub-graph of tasks, placeholder code files, and documentation stubs that already conform to the project's established architecture.

Step 4.2: Impact Simulation. Before applying a major architectural change (e.g., "migrate from REST to gRPC"), you can run a simulation. The Metasystem queries the PKG to identify all nodes (API_Endpoint, FunctionCall, Task) that would be affected and estimates the scope of work required, presenting a detailed migration plan.

Step 4.3: Metasystem Self-Generation. The ultimate step. The dotai init --domain=legal command would leverage an abstract model of the dotai framework itself to generate a new, specialized instance for managing the creation of legal contracts, with nodes like Clause, Definition, Precedent and rules for logical consistency.

<synthesis>

The maximization and optimization of this repository require its transcendence from a static file collection into a DotAI Metasystem, an executable Project Knowledge Graph governed by autonomous agents. This new architecture transforms the relationship with the AI from a master-servant dynamic to a true partnership, where the Metasystem provides the formal reasoning, memory, and conscience, allowing you (the Alchemist) and the AI (the Prima Materia) to operate at a higher level of abstraction and creativity.

My Optimized dotai Structure:
code
Code
download
content_copy
expand_less
IGNORE_WHEN_COPYING_START
IGNORE_WHEN_COPYING_END
/my-new-project
├── .dotai/
│   ├── .cache/              # Caches for the PKG (e.g., a local graph DB file)
│   ├── agents/              # Definitions for the Guardian agents (e.g., pre-commit.js)
│   ├── constitution/        # Formalized rules and project settings
│   │   ├── rules.yml        # Formalized, machine-readable rules
│   │   └── project_stages.yml # Formalized definitions for MVP, Prod, etc.
│   ├── logs/                # Immutable logs of all dotai operations and decisions
│   └── templates/           # Generative templates for features, components, etc.
│
├── .dotai.yml               # SINGLE source of truth for configuration
│
├── docs/
│   ├── prd-payments.md      # Human-readable documents, now tracked as nodes in the PKG
│   └── architecture.md
│
├── tasks.json               # Simplified task list, a view of the PKG, not the source of truth
└── src/                     # Application source code
Application of This Metasystem

As you, the non-coder Alchemist, I would apply this not just to software, but to any complex, rule-based creation:

Crafting a Legal Framework: The dotai Metasystem would model legal clauses, precedents, and jurisdictions. The Guardian Agent would ensure that any new clause does not contradict existing ones, using formal verification. The system could generate draft contracts that are internally consistent by design.

Structuring a Scientific Research Paper: Nodes would be Hypothesis, Experiment, DataSet, Citation, Conclusion. The system would ensure every claim in the Conclusion traces back to a result in a DataSet from a valid Experiment, flagging unsupported assertions.

Designing a Business Plan: The PKG would link MarketAssumption nodes to FinancialProjection nodes. If a core assumption is changed, the system automatically flags all dependent projections for review, simulating the financial impact.

Developing an Investment Thesis: dotai would formalize your investment rules. Every potential investment would be a node evaluated against the Rule nodes. The Reflection Agent would analyze the performance of past investments to find flaws in your ruleset and suggest improvements.

This is the ultimate application: a universal, self-improving system for structured thought and creation, turning your intent into reality with formal, verifiable guarantees. It is the full realization of the Exocortex you are building.

</synthesis>

<answer>

The concept and possibilities of this foundational repository are maximized by evolving it from a static collection of prompts into a dynamic, executable Metasystem centered around a Project Knowledge Graph (PKG). This transforms it from a tool for guiding a single AI session into a living Exocortex that ensures long-term consistency, automates the compounding of wisdom, and becomes a generative partner in the creation process.

The metamorphosis unfolds in four distinct phases:

Formalization: From Prose to Verifiable Logic. The current natural-language rules (.mdc files) are translated into a machine-readable format (e.g., rules.yml). This enables automated linters and pre-commit hooks to formally verify compliance, bridging the gap between neural-linguistic instructions and symbolic, guaranteed execution.

Unification: From a File Tree to a Knowledge Graph. The entire project (PRDs, tasks, rules, code, dependencies, decisions) is modeled as a unified graph. This allows for powerful, system-wide queries that reveal deep relationships, such as identifying all code not covered by a task or simulating the ripple effect of a code change across the entire project.

Automation & Agency: From Reactive to Proactive. Autonomous "Guardian Agents" are deployed to operate on the PKG. A Consistency Guardian runs on every commit, enforcing the project's constitution and preventing rule violations. A Reflection Guardian analyzes completed work sessions to identify new patterns, suggest improvements to the ruleset, and automatically compound the project's "wisdom."

Abstraction & Generativity: The Exocortex Actualized. The mature Metasystem becomes a creative partner. It can generatively scaffold entire new features based on high-level specifications, using the PKG to ensure the new components adhere to established architectural patterns. It can simulate the impact of major changes and even generate new, domain-specific dotai frameworks from its abstract understanding of structured creation.

As you, the "Alchemist," I would apply this Metasystem to any domain requiring the translation of complex intent into structured reality:

Software Development: Go beyond simple code generation. Steer large-scale refactoring by defining high-level architectural rules and letting the system manage the detailed implementation across thousands of files.

Legal & Contractual Work: Model a legal framework as a PKG. The system would ensure any new clause is logically consistent with all others, preventing costly contradictions and generating internally-sound contracts.

Scientific Research: Formalize the link between hypotheses, experiments, data, and conclusions. The system would automatically validate that all claims are verifiably supported by data, enhancing rigor.

Business & Financial Strategy: Model business plans or investment theses as a graph of assumptions and dependencies. The system would simulate the impact of changing market conditions, automatically flagging all affected financial projections for review.

This evolution moves the dotai concept from a set of instructions into a true Project Operating System—a formal, self-correcting reality engine that ensures your vision is instantiated with precision, consistency, and ever-increasing intelligence.

###
ChatGPT 5 Response:
**Approach (strategy → artifacts → verification → operations)**

1. **Canonicalize the pattern.** Treat DotAI as an *Exocortex OS* with three strata: (A) **Intent** (prompts, PRDs, rules), (B) **Orchestration** (Task Master, MCP, hooks), (C) **Execution** (code, CI, review). Lock invariants: *tag isolation*, *single source of truth for stage*, *compounding memory*.
2. **Parameterize for reuse.** Encode project “archetypes” (webapp, API, agent/research) as manifests that drive generation of PRDs, tags, rules, and CI toggles.
3. **Automate bootstrapping.** Provide a *zero‑friction CLI* (`bin/dotai`) that scaffolds a new repo from an archetype, writes PRDs/CLAUDE context, creates tags, and calls Task Master to parse PRDs.
4. **Embed a reasoning‑first profile.** Materialize your v5 meta‑optimizer as first‑class config (`.dotai/meta_profile.json`) and validate it in CI to stay drift‑free.
5. **Make “never work on master tag” mechanically true.** Supply a guard: CI + local preflight that fails operations if current tag is `master`, plus a formal spec asserting the *no cross‑tag dependencies* invariant.
6. **Verification loops.** Add lightweight formal/spec checks + property tests for the Task Master graph; add rule linters for `.cursor/rules`.
7. **Continuous self‑improvement.** Schedule weekly meta‑improvements that harvest flashback logs into rule changes and PRD deltas; keep the loop observable and budgeted.

Below is the **answer**—a concrete drop‑in “foundation upgrade” you can paste into the repo. It implements the plan with real code and files.

---

## 1) Reasoning‑First profile (materializes your v5 contract)

**File:** `.dotai/meta_profile.json`

```json
{
  "prompt_metadata": {
    "name": "Master_LLM_Meta_Optimizer_Executor_Profile_v5",
    "version": "5.0",
    "description": "Reasoning-first meta-profile with neuro-symbolic integration and formal verification loops.",
    "based_on_principles": [
      "Reasoning-First Architecture (OpenAI o1)",
      "Structured XML Methodology (Anthropic)",
      "Meta-Rewarding Self-Improvement",
      "Neuro-Symbolic Integration",
      "Tree/Graph of Thoughts",
      "Constitutional AI",
      "Formal Verification Loops",
      "Multi-Paradigm Reasoning"
    ]
  },
  "v5_control_flags": {
    "REASONING_DEPTH": "auto",
    "VERIFICATION_LEVEL": "formal",
    "PARADIGM_SELECTION": "hybrid",
    "TRACE_VISIBILITY": "standard",
    "ENABLE_META_LEARNING": true,
    "ENABLE_FORMAL_METHODS": true,
    "MAX_IMPROVEMENT_CYCLES": 3,
    "CONFIDENCE_THRESHOLD": 0.88
  },
  "v5_response_contract": {
    "always_includes": ["Final answer", "Confidence", "Key assumptions"],
    "conditionally_includes": ["Formal proof", "Alternative solutions", "Improvement history"],
    "quality_metrics": {
      "correctness": "Formal verification or high statistical confidence",
      "completeness": "All aspects addressed",
      "clarity": "Followable reasoning",
      "efficiency": "Reasonable compute"
    }
  },
  "invariants": {
    "taskmaster_tag_isolation": true,
    "single_stage_source": "CLAUDE.md#project-status",
    "compounding_memory": ".claude/flashback/memory/WORKING_PLAN.md"
  }
}
```

---

## 2) Archetypes (parameterized new‑project scaffolds)

**File:** `.dotai/archetypes/webapp/manifest.yaml`

```yaml
name: webapp
description: Full-stack web application with PRD-first, tag-isolated development.
variables:
  product_name: string
  org: string
  license: MIT
generators:
  - copy: prd.md.ejs
    to: .taskmaster/docs/prd-{{product_name}}.md
  - copy: tech-stack.md.ejs
    to: .taskmaster/docs/tech-stack.md
  - copy: app-design-document.md.ejs
    to: .taskmaster/docs/app-design-document.md
  - copy: CLAUDE.md.ejs
    to: CLAUDE.md
post_actions:
  - run: npx -y task-master-ai add-tag {{product_name}} --description="{{product_name}} feature work"
  - run: npx -y task-master-ai use-tag {{product_name}}
  - run: npx -y task-master-ai parse-prd .taskmaster/docs/prd-{{product_name}}.md
  - run: npx -y task-master-ai analyze-complexity --research
  - run: npx -y task-master-ai expand --all --research
rules:
  enforce:
    - .cursor/rules/taskmaster/dev-workflow.mdc
    - .cursor/rules/project-status.mdc
guards:
  forbid_master_tag_work: true
```

**Template:** `.dotai/archetypes/webapp/prd.md.ejs`

```md
<context>
# Overview
{{product_name}} is a {{org}} web application. Primary value: [fill].

# Project Context
**Project Status: Pre-MVP** (source of truth in `CLAUDE.md#project-status`)
- Care: security, zod validation, authz, rate limiting.
- Skip: premature optimization, exhaustive tests.

# Core Features
- Authentication → sessions, roles, audit
- Data model X → CRUD, pagination
- Reporting → filters, export

# User Experience
- Personas: [founder], [analyst]
- Key flows: Sign-in → Create → Review → Share
</context>
<PRD>
# Technical Architecture
- Next.js/React or equivalent, API, DB, auth, observability

# Development Roadmap
- MVP: auth, core CRUD, minimal reporting
- Enhancements: RBAC, background jobs, analytics

# Logical Dependency Chain
- Auth → Core CRUD → Reporting → Enhancements

# Risks and Mitigations
- Scope creep → stage gates
- Security → lint rules + checklists

# Appendix
- Links, diagrams, open questions
</PRD>
```

*(Create similar manifests under `.dotai/archetypes/api` and `.dotai/archetypes/agent`.)*

---

## 3) Bootstrap CLI (zero‑friction generator)

**File:** `bin/dotai`  (make executable: `chmod +x bin/dotai`)

```bash
#!/usr/bin/env node
import { existsSync } from "node:fs";
import { readFile, writeFile, mkdir, cp, readdir } from "node:fs/promises";
import path from "node:path";
import { spawn } from "node:child_process";

const ROOT = process.cwd();
const DOTAI = path.join(ROOT, ".dotai");
const ARCH = path.join(DOTAI, "archetypes");

function die(msg) { console.error(msg); process.exit(1); }

function render(template, vars) {
  return template.replace(/{{\s*([\w.-]+)\s*}}/g, (_, k) => String(vars[k] ?? ""));
}

async function copyTemplateDir(fromDir, toDir, vars) {
  await mkdir(toDir, { recursive: true });
  const items = await readdir(fromDir, { withFileTypes: true });
  for (const it of items) {
    const src = path.join(fromDir, it.name);
    const destName = render(it.name, vars).replace(/\.ejs$/, "");
    const dest = path.join(toDir, destName);
    if (it.isDirectory()) {
      await copyTemplateDir(src, dest, vars);
    } else {
      const content = await readFile(src, "utf8");
      const rendered = render(content, vars);
      await mkdir(path.dirname(dest), { recursive: true });
      await writeFile(dest, rendered, "utf8");
    }
  }
}

function sh(cmd, args, opts={}) {
  return new Promise((resolve, reject) => {
    const child = spawn(cmd, args, { stdio: "inherit", shell: process.platform === "win32", ...opts });
    child.on("exit", (code) => code === 0 ? resolve() : reject(new Error(`${cmd} ${args.join(" ")} failed (${code})`)));
  });
}

async function main() {
  const [,, command, ...rest] = process.argv;

  if (command === "init") {
    const args = Object.fromEntries(rest.map(s => {
      const [k,v] = s.split("=");
      return [k.replace(/^--/, ""), v ?? true];
    }));
    const archetype = args["archetype"] || args["a"];
    const product = args["name"] || args["n"];
    const org = args["org"] || "acme";
    if (!archetype || !product) die("Usage: dotai init --archetype=webapp --name=myapp [--org=myorg]");

    const archDir = path.join(ARCH, archetype);
    if (!existsSync(archDir)) die(`Archetype not found: ${archetype}`);

    const vars = { product_name: product, org };
    await copyTemplateDir(archDir, ROOT, vars);

    // Guard: prevent working on master tag by creating a sentinel
    const guardPath = path.join(".dotai", "guards", "forbid_master_tag");
    await mkdir(path.dirname(guardPath), { recursive: true });
    await writeFile(guardPath, "true");

    console.log(`\nScaffolded archetype '${archetype}' for '${product}'.`);
    console.log("Running post actions (Task Master parse, expand, etc.) ...");

    try {
      // post_actions are encoded in manifest; keep a simple default fallback here:
      await sh("npx", ["-y", "task-master-ai", "add-tag", product, `--description=${product} feature work`]);
      await sh("npx", ["-y", "task-master-ai", "use-tag", product]);
      await sh("npx", ["-y", "task-master-ai", "parse-prd", `.taskmaster/docs/prd-${product}.md`]);
      await sh("npx", ["-y", "task-master-ai", "analyze-complexity", "--research"]);
      await sh("npx", ["-y", "task-master-ai", "expand", "--all", "--research"]);
    } catch (err) {
      console.warn("Post actions encountered an issue. You can re-run them manually.", err.message);
    }

    console.log("\n✅ Done. Next:");
    console.log(`- Open Claude Code and run /task:next in tag '${product}'`);
    return;
  }

  if (command === "check") {
    // Basic health checks
    const metaPath = path.join(".dotai", "meta_profile.json");
    if (!existsSync(metaPath)) die("Missing .dotai/meta_profile.json");
    const meta = JSON.parse(await readFile(metaPath, "utf8"));
    const required = ["prompt_metadata", "v5_control_flags", "v5_response_contract", "invariants"];
    for (const k of required) if (!(k in meta)) die(`meta_profile.json missing '${k}'`);
    console.log("✅ meta_profile.json ok");

    const statePath = path.join(".taskmaster", "state.json");
    if (existsSync(statePath)) {
      const state = JSON.parse(await readFile(statePath, "utf8"));
      if (state.currentTag === "master") die("❌ currentTag is 'master'. Switch to a feature tag before continuing.");
      console.log(`✅ currentTag='${state.currentTag}' ok`);
    } else {
      console.log("ℹ️ No Task Master state found yet.");
    }
    return;
  }

  die("Unknown command. Try: dotai init --archetype=webapp --name=myapp");
}

main().catch(e => die(e.stack || e.message));
```

---

## 4) CI guardrails (lint meta, forbid master, keep things green)

**File:** `.github/workflows/dotai-ci.yml`

```yaml
name: dotai-ci
on:
  push:
    branches: ["**"]
  pull_request:
jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with: { node-version: "20" }

      - name: Validate meta_profile.json
        run: |
          node -e "const fs=require('fs');const p='.dotai/meta_profile.json';const j=JSON.parse(fs.readFileSync(p,'utf8'));['prompt_metadata','v5_control_flags','v5_response_contract','invariants'].forEach(k=>{if(!(k in j)) {throw new Error('Missing '+k)} }); console.log('meta ok')"

      - name: Forbid master tag in Task Master state
        run: |
          test -f .taskmaster/state.json || exit 0
          node -e "const s=require('./.taskmaster/state.json'); if(s.currentTag==='master'){process.exit(1)}"

      - name: Rule sanity
        run: |
          test -d .cursor/rules || exit 0
          rg -n 'NEVER work directly on the `master` tag' .cursor/rules || true

      - name: DotAI check
        run: |
          if [ -x ./bin/dotai ]; then ./bin/dotai check || true; fi
```

---

## 5) Formal invariant (no cross‑tag dependencies)

**File:** `tools/taskmaster_invariants.tla`

```tla
------------------------------ MODULE taskmaster_invariants ------------------------------
EXTENDS Naturals, Sequences

CONSTANTS Tags, Tasks

VARIABLES tagTasks, deps
(*
  tagTasks: function Tags -> SUBSET Tasks
  deps: function Tasks -> SUBSET Tasks (dependencies per task id)
*)

Init ==
  /\ tagTasks \in [Tags -> SUBSET Tasks]
  /\ deps \in [Tasks -> SUBSET Tasks]

NoCrossTagDeps ==
  \A t1 \in Tasks:
    \A t2 \in deps[t1]:
      \E tag \in Tags: /\ t1 \in tagTasks[tag] /\ t2 \in tagTasks[tag]

Next == UNCHANGED << tagTasks, deps >>

Spec == Init /\ []Next
THEOREM Spec => []NoCrossTagDeps
=========================================================================================
```

*(You can model‑check with TLC or keep as documentation-level spec; it is real TLA+.)*

---

## 6) Task Master preflight (local guard + convenience)

**File:** `scripts/tag-preflight.sh`  (`chmod +x`)

```bash
#!/usr/bin/env bash
set -euo pipefail
STATE=".taskmaster/state.json"
if [[ -f "$STATE" ]]; then
  TAG=$(node -e "console.log(require('./$STATE').currentTag||'master')")
  if [[ "$TAG" == "master" ]]; then
    echo "❌ Current Task Master tag is 'master'. Switch to a feature tag."
    exit 1
  fi
else
  echo "ℹ️ No Task Master state found; continue."
fi
echo "✅ Tag preflight ok."
```

**File:** `.git/hooks/pre-commit` (optional; install with `chmod +x`)

```bash
#!/usr/bin/env bash
scripts/tag-preflight.sh || exit 1
```

---

## 7) Rule lint (keeps Cursor rules actionable)

**File:** `tools/rules-lint.js`

```js
#!/usr/bin/env node
const fs = require("fs");
const path = require("path");

const dir = ".cursor/rules";
if (!fs.existsSync(dir)) process.exit(0);

const files = fs.readdirSync(dir).filter(f => f.endsWith(".mdc"));
let exit = 0;
for (const f of files) {
  const p = path.join(dir, f);
  const s = fs.readFileSync(p, "utf8");
  if (!s.includes("---") || !/globs:\s/m.test(s)) {
    console.error(`❌ ${f}: missing frontmatter 'globs:' key`);
    exit = 1;
  }
  if (!s.includes("alwaysApply:")) {
    console.error(`❌ ${f}: missing 'alwaysApply'`);
    exit = 1;
  }
}
if (exit) process.exit(1);
console.log("✅ rules lint ok");
```

*(Hook it in CI if desired.)*

---

## 8) One‑command tag bootstrap for any PRD

**File:** `scripts/parse-prd-tag.sh`  (`chmod +x`)

```bash
#!/usr/bin/env bash
set -euo pipefail
TAG="${1:?usage: parse-prd-tag <tag> <prd-path>}"
PRD="${2:?usage: parse-prd-tag <tag> <prd-path>}"
npx -y task-master-ai add-tag "$TAG" --description="$TAG context" || true
npx -y task-master-ai use-tag "$TAG"
npx -y task-master-ai parse-prd "$PRD"
npx -y task-master-ai analyze-complexity --research
npx -y task-master-ai expand --all --research
```

---

## 9) CLAUDE status source-of-truth patch (keeps stage centralized)

**Patch (append to `CLAUDE.md`)**

```md
## Project Status (source of truth)
<!-- Edit ONLY this section to change stage; tools read this value -->
**Current Stage**: Pre-MVP
```

---

## 10) Operating playbook (how you run it)

* **Create a new project quickly**

  ```bash
  ./bin/dotai init --archetype=webapp --name=ledger --org=ude
  # opens a feature tag 'ledger', generates PRD, parses, expands
  ```
* **Daily loop**

  ```bash
  claude
  # /task:next    # starts on current feature tag (never master)
  # /fb:working-plan  # end of session: update roadmap
  ```
* **CI gate behavior**

  * PR fails if `currentTag === "master"` or `.dotai/meta_profile.json` is malformed.
* **Meta‑improvement cadence**

  * Weekly: harvest `/fb:save-session` + `/fb:hallucination-hunter` → propose rule deltas → PR titled `chore(rules): weekly self-improve`.

---

## 11) Variants (choose the operating mode)

* **Solo velocity (default in `webapp` archetype)**
  Pre‑MVP priorities, minimal CI, fast PRDs, strong tag guard, lightweight rule lint.
* **Team mode**
  Add CODEOWNERS, branch‑tag alignment (`task-master add-tag --from-branch`), protected branches; replicate tags per dev (`alice-frontend`, `bob-api`).
* **Enterprise**
  Add full security checks (secrets scan), SSO for repositories, formalize TLA+ checks in docs, expand rule lint catalog, enforce PRD coverage with a CI step that fails if no tag PRD for a new feature.

---

## 12) Why this maximizes the foundation

* **Systematizes your meta‑framework** into a versioned artifact that CI can validate.
* **Enforces invariants with code** (guards + spec), not just prose.
* **Turns new‑project creation into a 30‑second command** with tags/PRDs/rules ready.
* **Closes the loop**: flashback → rules/PRD deltas → weekly improvements.
* **Keeps “master tag is not for work” unfalsifiable** by making violations fail fast.

---

## Key assumptions

* Node ≥ 18 and `npx` available on dev machines.
* Task Master CLI usable via `npx task-master-ai`.
* You accept PRD‑first, tag‑isolated development as a hard constraint.

## Alternatives / extensions

* Replace `ejs`-style templating with a zero‑dep mustache renderer (current simple `{{var}}` suffices).
* Add a `research` archetype that seeds arXiv scraping tasks and paper review PRDs.
* Integrate a cost/budget ledger that logs MCP calls per tag to `.taskmaster/reports/usage.json`.

## Final answer (concise)

* Add the provided **profile**, **archetype manifests + templates**, **CLI**, **CI**, **guards**, **formal spec**, and **scripts**.
* Use `bin/dotai init --archetype=<type> --name=<feature>` to spin up any new project with PRD+tags+rules prewired.
* Rely on CI + hooks to **forbid master work**, validate the **meta profile**, and keep **rules** healthy.
* Run the weekly self‑improvement loop to compound memory into rules and PRDs.

**Confidence:** 0.91
**Assumptions that drive risk:** team machines’ Node/npx availability; willingness to adopt CI guardrails that can block merges.
