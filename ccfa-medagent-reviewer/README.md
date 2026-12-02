# CCFA-MedAgent-Reviewer

[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-Open%20Spec-blue.svg)](https://agentskills.io)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.1.0-orange.svg)]()

A standardized, open-source **AI Agent Skill** for methodological, biostatistical, and clinical-safety peer review of **AI for Healthcare** and **Medical LLM Agent** manuscripts targeting **CCF-A venues** (NeurIPS, ICML, KDD, ACL, AAAI) and top medical AI journals (*Nature Medicine*, *The Lancet Digital Health*, *npj Digital Medicine*).

## Why This Skill?

Cross-disciplinary Medical AI papers frequently suffer from a **two-way blind spot**:
- **CS-oriented papers** excel at agent/model architectures but often overlook patient-level data leakage, complete separation, confounding control, or paired statistical testing.
- **Clinical-oriented papers** adopting LLMs/Agents often overlook prompt-boundary leakage, fair 3-arm ablations, ecological validity of static QA benchmarks, or causal boundaries of simulation.

`ccfa-medagent-reviewer` bridges both worlds into a reusable, progressive-disclosure Agent Skill following the [Agent Skills open specification](https://agentskills.io) and `anthropics/skills` repository layout.

## Repository Structure

```text
ccfa-medagent-reviewer/
├── README.md
├── LICENSE
├── .gitignore
├── .claude-plugin/
│   └── marketplace.json                        # Claude Code plugin marketplace manifest
├── skills/
│   └── ccfa-medagent-reviewer/                 # Self-contained Agent Skill folder
│       ├── SKILL.md                            # Core entry point (YAML frontmatter + 4-step workflow)
│       ├── references/
│       │   ├── biostat_causal_pitfalls.md      # Biostatistics & causal inference checklist
│       │   └── tripod_ai_odd_checklist.md      # TRIPOD-AI / Medical Agents / ODD protocol checklist
│       ├── scripts/
│       │   └── audit_cohort_hygiene.R          # Automated R data-hygiene & separation auditor
│       └── assets/
│           └── review_report_template.md       # Structured CCF-A review template + HITL flags
└── examples/
    ├── mdagents_neurips2024_audit.md           # Real-world audit & HITL QC on MDAgents (NeurIPS 2024)
    └── medagents_acl2024_audit.md              # Real-world audit & HITL QC on MedAgents (ACL 2024)
```

## Installation & Usage

### Option 1: Claude Code
```bash
# Copy the skill folder into your project or global Claude skills directory
cp -r skills/ccfa-medagent-reviewer ~/.claude/skills/
```

### Option 2: Cursor
Copy `skills/ccfa-medagent-reviewer/SKILL.md` into `.cursor/rules/` and reference `references/` as project docs.

### Option 3: Gemini Gems / ChatGPT GPTs
1. Paste `skills/ccfa-medagent-reviewer/SKILL.md` into **System Instructions**.
2. Upload `references/*.md` and `assets/review_report_template.md` to **Knowledge**.
3. For raw cohort CSVs, run `Rscript skills/ccfa-medagent-reviewer/scripts/audit_cohort_hygiene.R data.csv status group` locally and paste the audit log into chat.

## Real-World Validation & Human-in-the-Loop (HITL) Calibration

We benchmarked v1.0 against two CCF-A Medical Agent papers (**MDAgents**, NeurIPS 2024 Oral; **MedAgents**, ACL 2024 Findings) and audited every AI finding manually:

| Case | Audit Finding | HITL Verdict | Iteration Incorporated into v1.1 |
| :--- | :--- | :--- | :--- |
| **MDAgents** (NeurIPS 2024) | Low clinician inter-rater agreement on complexity labels ($\text{ICC}_{2k}=0.269$) | **True Positive** | Retained in Module 3 |
| **MedAgents** (ACL 2024) | Point-estimate accuracy without McNemar/CI significance testing | **True Positive** | Retained in Module 2 & 3 |
| **MDAgents** (NeurIPS 2024) | Claimed missing temperature sensitivity & Solo/Group ablations | **False Positive** | Added *"Cross-check main text AND appendices"* guardrail |
| **Both Papers** | Missed ecological validity gap between static MedQA and dynamic care | **False Negative** | Added *"Ecological validity & clinical extrapolation"* check |

Full audit transcripts are available in `examples/`.

## Author
**Jianya Zhao** — M.S. Candidate in Public Health and Preventive Medicine, Shanghai Jiao Tong University School of Medicine.
