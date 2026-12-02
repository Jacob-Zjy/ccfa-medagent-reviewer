# Audit Showcase: MDAgents (NeurIPS 2024 Oral)

- **Target Paper:** Kim et al., *MDAgents: An Adaptive Collaboration of LLMs for Medical Decision-Making*, NeurIPS 2024.
- **Skill Version:** `ccfa-medagent-reviewer` v1.0 -> calibrated to v1.1.

## Key Skill Findings & Human-in-the-Loop Verification

1. **[True Positive — Adopted] Low Inter-Rater Reliability on Complexity Gold Standard**
   - *Skill Output:* Flagged that human physician agreement on medical query complexity routing is low ($\text{ICC}_{2k}=0.269$, $\text{ICC}_{3k}=0.280$ on $N=50$ MedQA cases), weakening the validity of complexity-based routing labels.
   - *Human QC:* Verified against the paper's clinician evaluation section; clinically and statistically accurate.

2. **[False Positive — Rejected] Alleged Missing Temperature & Solo/Group Ablations**
   - *Skill Output:* Criticized the absence of temperature sensitivity and Solo vs. Group routing ablations.
   - *Human QC:* Cross-checked Section 3 and the Appendix; the authors did report temperature ensembles and Solo/Group comparisons. **Root cause:** context truncation skipping the appendix. **Fix:** Added Guardrail #1 (*Cross-check main text AND appendices*) in v1.1.

3. **[False Negative — Added] Ecological Validity of Static QA Benchmarks**
   - *Human QC:* v1.0 did not flag that static multiple-choice benchmarks (MedQA) cannot directly substitute for longitudinal, dynamic clinical decision-making. **Fix:** Added ecological validity audit item to Module 3 in v1.1.
