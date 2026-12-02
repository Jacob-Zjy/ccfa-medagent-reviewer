# Audit Showcase: MedAgents (ACL 2024 Findings)

- **Target Paper:** Tang et al., *MedAgents: Large Language Models as Collaborators for Zero-shot Medical Reasoning*, ACL 2024 Findings.
- **Skill Version:** `ccfa-medagent-reviewer` v1.0 -> calibrated to v1.1.

## Key Skill Findings & Human-in-the-Loop Verification

1. **[True Positive — Adopted] Missing Paired Statistical Significance Testing**
   - *Skill Output:* Noted that multi-benchmark comparisons report point-estimate Accuracy without paired significance tests (e.g., McNemar's test) or 95% confidence intervals.
   - *Human QC:* Confirmed in main result tables; essential for medical evaluation where 1–2% accuracy gains may reflect sampling variance.

2. **[True Positive — Adopted] Error Propagation Without External Evidence Guardrails**
   - *Skill Output:* Flagged that zero-shot multi-agent role-playing without external clinical guideline RAG or rule-based verification risks consensus hallucination ("echo chamber effect").
   - *Human QC:* Consistent with clinical safety standards and the paper's own limitations discussion.
