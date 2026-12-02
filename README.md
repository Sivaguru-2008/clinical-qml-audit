<div align="center">

# Reported Quantum Advantages in Clinical Machine Learning Do Not Survive Symmetric Re-Evaluation

**Pre-registered symmetric evaluation, factorial gap accounting, positive controls, and large-cohort benchmarks across 10 published clinical QML tasks and 120,052 clinical patients.**

[![Manuscript PDF](https://img.shields.io/badge/Manuscript-PDF_(20_pages)-0056B3.svg)](manuscript/manuscript.pdf)
[![Supplementary PDF](https://img.shields.io/badge/Supplementary-SI_PDF_(18_pages)-0056B3.svg)](manuscript/supplementary_information.pdf)
[![Pre-Registration](https://img.shields.io/badge/Protocol-Pre--Registered_v6_%2B_R7-2ea44f.svg)](docs/PREREGISTRATION_v6_2026-10-03.md)
[![Reproducibility](https://img.shields.io/badge/Reproduce-python_reproduce__paper.py-blueviolet.svg)](reproduce_paper.py)
[![Python](https://img.shields.io/badge/Python-3.10%20%7C%203.11%20%7C%203.12-3776AB.svg)](pyproject.toml)
[![License](https://img.shields.io/badge/License-Apache_2.0-green.svg)](LICENSE)

**Author:** Sivaguru R. M. (Amrita Vishwa Vidyapeetham / Independent Researcher, Chennai, India) · [`sivagurumurugan1@gmail.com`](mailto:sivagurumurugan1@gmail.com)

</div>

---

## Overview

Small variational quantum circuits (VQCs) and quantum kernels are increasingly reported to outperform classical baselines on clinical prediction benchmarks. This repository provides the complete evaluation harness, factorial attribution pipeline, planted-advantage positive controls, large-cohort analysis code, SHA-256-pinned aggregate results, and LaTeX manuscript sources for our empirical audit.

**Core takeaways:**
1. **0/10 literature advantages survived symmetric re-execution:** From 581 screened records (PRISMA 2020), we re-executed 10 eligible clinical QML tasks under patient/subject-grouped 5×5 nested cross-validation, in-fold preprocessing, matched tuning budgets, and Nadeau–Bengio dependency-corrected inference (`df = 24`). Four reversed in favour of classical models, two excluded the published margin, and four were inconclusive.
2. **6/10 published results failed to reproduce under reconstructed original protocols:** Only 3/10 reproduced within the 95% CI and 1/10 reproduced direction only; for the remaining 6/10, the reported gap did not appear even under the authors' own stated protocol.
3. **Positive controls separate absent advantages from trainability barriers:** The unchanged pipeline recovered planted Projected Quantum Kernel (PQK) advantages in **6/6** conditions (`+11.78` to `+26.60` pp) and planted classical boosting advantages in **5/6** conditions. On planted 8-qubit VQC targets (99.41% Walsh–Hadamard energy in order $\ge 2$), true-parameter oracles beat tuned classical models in **5/6** conditions (`+19.10` to `+30.46` pp), whereas gradient-trained VQCs scored **0/6** (`-3.60` to `+3.60` pp).
4. **Large-cohort equivalence at 36–93× compute, beaten by classical Fourier surrogates:** On pre-registered held-out CheXpert ($N = 56{,}534$ patients) and UCI Diabetes 130-US Hospitals EHR ($N = 63{,}518$ unique patients), tuned 8-qubit VQCs matched Product-of-Experts within $\pm 0.010$ nats ($p_{\text{TOST}} \le 1.88 \times 10^{-48}$) at **35.9×–92.7×** tuning compute. Exact Pauli–Fourier ANOVA showed only 1.64% of test-patient logit variance in interactions, and classical Fourier logistic regressions fitted in seconds outperformed the circuits on both cohorts.

<p align="center">
  <img src="docs/figures/fig_r10_gap_accounting.png" alt="Figure 1: Symmetric re-execution and gap accounting across 10 clinical QML tasks" width="49%"/>
  <img src="docs/figures/fig_r10_confirmatory.png" alt="Figure 3: Pre-registered CheXpert (N=56,534) and Diabetes EHR (N=63,518) confirmatory benchmarks" width="49%"/>
</p>

---

## Table of Contents

- [Quick Verification for Reviewers (2 Minutes)](#quick-verification-for-reviewers-2-minutes)
- [Summary of Empirical Findings](#summary-of-empirical-findings)
- [Paper-to-Code & Artifact Map](#paper-to-code--artifact-map)
- [Data Availability & Redistribution Policy](#data-availability--redistribution-policy)
- [Repository Layout](#repository-layout)
- [Relationship to the AURA Clinical Copilot](#relationship-to-the-aura-clinical-copilot)
- [Citation](#citation)

---

## Quick Verification for Reviewers (2 Minutes)

### 1. Local Environment & Full Artifact Verification

```bash
git clone https://github.com/Sivaguru-2008/clinical-qml-audit.git
cd clinical-qml-audit

python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt

# Regenerate all tables, figures, statistical summaries, SHA-256 manifests,
# and verify every number in manuscript.tex & supplementary_information.tex (~15-30s)
python reproduce_paper.py
```

> **Note on LaTeX:** If `pdflatex` is installed on `PATH`, `reproduce_paper.py` recompiles `manuscript/manuscript.pdf` and `manuscript/supplementary_information.pdf`; otherwise it automatically verifies the pre-compiled PDFs in `manuscript/` without failing.

### 2. Re-Run Live Symmetric Task Audits & Positive Controls

```bash
# List all 10 audited clinical QML tasks
python -m aura.audit --list

# Re-run the Chronic Kidney Disease (CKD) symmetric audit + planted-PQK positive control
make reviewer-demo

# Re-run any individual task (9 of 10 public tabular tasks work offline out-of-the-box)
python -m aura.audit --task ckd
python -m aura.audit --task glioma
python -m aura.audit --task tudisco_diabetes
```

### 3. One-Command CPU Docker Verification

```bash
docker build -t clinical-qml-audit .
docker run --rm clinical-qml-audit                 # runs `make reviewer-demo` on CPU
docker run --rm clinical-qml-audit python reproduce_paper.py
```

---

## Summary of Empirical Findings

### 1. Symmetric Re-Execution & Reproduction Fidelity Across 10 Clinical QML Tasks

| Task (Study) | Pub. Δ | Author Δ (95% CI) | Protocol Fidelity | Symmetric Δ (95% CI) | Verdict | Shift *S* |
|---|---:|---:|---|---:|---|---:|
| CKD (Parthasarathi) | +2.9% | −11.85 [−18.4, −5.3] | Not reproduced | −9.65 [−14.9, −4.4] | **Reversed** | −2.20% |
| PD Voice (Daga) | +22.8% | +28.98 [+12.1, +45.8] | **Reproduced** | +0.33 [−26.1, +26.7] | Inconclusive | +28.64% |
| Diabetes (Daga) | +6.8% | +14.84 [+9.8, +19.9] | Dir. reprod. (mag.) | −5.30 [−11.0, +0.4] | Margin excl. | +20.14% |
| Schiz. EEG (Aksoy) | 100% (claim) | −1.45 [−4.1, +1.2] | Not reproduced | −7.60 [−23.4, +8.2] | Margin excl. | +6.15% |
| Glioma TCGA (Akpinar) | −1.0% | +0.40 [−1.1, +1.9] | Not reproduced | +0.19 [−1.2, +1.6] | Inconclusive | +0.21% |
| Heart 10% (Ghisoni) | +2.2% | +1.75 [−14.3, +17.8] | **Reproduced** | −2.64 [−24.8, +19.5] | Inconclusive | +4.39% |
| Heart Fail. (Tudisco) | +2.0% | +1.75 [−9.5, +13.0] | **Reproduced** | −10.76 [−21.3, −0.2] | **Reversed** | +12.52% |
| Diabetes (Tudisco) | +0.8% | −4.31 [−8.9, +0.3] | Not reproduced | −9.16 [−14.4, −4.0] | **Reversed** | +4.85% |
| PD Telemon. (Li) | +1.2% | −3.69 [−6.6, −0.8] | Not reproduced | +0.89 [−6.4, +8.2] | Inconclusive | −4.58% |
| Cleveland (Abdulsalam) | +4.9% | −5.80 [−13.0, +1.4] | Not reproduced | −6.14 [−12.0, −0.3] | **Reversed** | +0.33% |

Pooled random-effects meta-analysis of corner-matched factorials (`Table 2`): untuned comparator **+4.17%** `[−0.92, +9.26]` (`k=10`), subject leakage **−13.36%** `[−48.67, +21.94]` (`k=3`), global preprocessing **−0.16%** `[−2.01, +1.69]` (`k=7`), test-set stopping **+2.40%** (`k=1`).

### 2. Large-Cohort Confirmatory & Surrogate Evaluation (`Table 3`)

| Cohort / Evaluation Arm | NLL | ECE | AUROC | ΔNLL vs PoE (95% CI) | *p*<sub>TOST</sub> (±0.010) | Tuning Compute |
|---|---:|---:|---:|---|---:|---:|
| **CheXpert 6-Class (Pre-Registered, *N* = 56,534)** | | | | | | |
| Tuned PoE (36 configs) | 1.1170 | 0.0125 | 0.7527 | Ref. | — | 1.0× (161.4 s) |
| Tuned Gated Head (36 configs) | 1.1155 | 0.0082 | 0.7548 | −0.00144 | — | 1.4× |
| Tuned 8-Qubit VQC (*L*=4, *s*=0.5) | 1.1144 | 0.0111 | 0.7550 | −0.00260 [−0.00359, −0.00160] | 1.88 × 10⁻⁴⁸ | **92.7×** (14,969.4 s) |
| **CheXpert 5-Class (Post-Hoc, *N* = 56,534)** | | | | | | |
| Tuned PoE / Tuned Gated | 1.1166 / 1.1144 | 0.0101 / 0.0086 | 0.7532 / 0.7539 | Ref. | — | 1.0× / 1.1× |
| Tuned VQC (*L*=6, *s*=0.5) | 1.1149 | 0.0080 | 0.7533 | −0.00165 [−0.00251, −0.00079] | 2.29 × 10⁻⁸⁰ | **41.6×** |
| Order-1 / Order-2 Fourier LR | 1.1097 / **1.1083** | 0.0105 | **0.7591** | VQC worse by +0.0066 | 2.42 × 10⁻⁴⁹ | <0.03× |
| **UCI Diabetes EHR (Post-Hoc, *N* = 63,518)** | | | | | | |
| Tuned PoE / Tuned Gated | 0.29390 / 0.29405 | 0.0205 / 0.0211 | 0.5849 / 0.5853 | Ref. | — | 1.0× (114.0 s) |
| Tuned 8-Qubit VQC (36 configs) | 0.29468 | 0.0217 | 0.5836 | +0.00078 [+0.00013, +0.00143] | < 10⁻¹⁰⁰ | **35.9×** (4,093.9 s) |
| Order-1 Fourier LR Surrogate | **0.29279** | **0.0193** | **0.5944** | VQC − Trig1: +0.00189 | 2.73 × 10⁻¹³ | 0.006× (0.73 s) |

---

## Paper-to-Code & Artifact Map

| Manuscript Component | Entrypoint Script | Pinned Result Artifact |
|---|---|---|
| PRISMA 2020 screening & S3(b) reconciliation | `bench/revision_r7/reconcile_b4_prisma.py`, `bench/revision_r10/reconcile_s3b.py` | `results/revision_r7/r7_b4_prisma_summary.json`, `results/revision_r10/s3b_reconciled.json` |
| Table 1 & Fig. 1 (10-task symmetric CV & fidelity) | `aura/audit.py`, `bench/revision_r11/compute_gap_accounting_v2.py`, `bench/revision_r12/compute_gap_accounting_v3.py` | `results/revision_r7/r7_b1_b2_merged_10tasks.json`, `results/revision_r12/gap_accounting_v3.json` |
| Table 2 & Fig. 2a (Corner-matched factorial attribution) | `bench/revision_r13/compute_attribution_v3.py`, `bench/revision_r13/make_r13_tables.py` | `results/revision_r13/attribution_v3.json` |
| Fig. 2b (Planted PQK, GBM & VQC oracle positive controls) | `bench/revision_r10/planted_advantage.py`, `bench/revision_r11/verify_planted_vqc_oracle.py` | `results/revision_r10/planted_advantage.json`, `results/revision_r11/planted_vqc_oracle.json` |
| Table 3 & Fig. 3 (CheXpert 6-class/5-class & Diabetes EHR) | `bench/revision_r7/run_r7_chexpert_5class.py`, `bench/revision_r7/run_r7_b5_ehr_cohort.py`, `bench/revision_r9/recompute_tost_logspace.py` | `aura/artifacts/v6_confirmatory.json`, `results/revision_r7/r7_chexpert_5class.json`, `results/revision_r7/r7_b5_ehr_cohort.json`, `results/revision_r9/p_tost_logspace.json` |
| Fig. 4 & SI Tables (Pauli–Fourier M1/M2, FakeMarrakesh noise, 16q, BraTS kernel) | `bench/revision_r5/run_r5_mechanisms_and_stress.py`, `bench/revision_r8/run_r8_c4_recalibrated.py`, `bench/revision_r8/run_r8_c5_s05.py` | `results/revision_r5/r5_mechanisms.json`, `results/revision_r8/c4_recalibrated.json`, `results/revision_r8/c5_s05.json` |
| Manuscript drift & consistency tests (146 checks) | `pytest aura/tests/test_manuscript_tex_numbers.py aura/tests/test_doc_numbers.py` | All manuscript & SI `.tex` sources verified against pinned JSON artifacts |

**Pre-registration documents:**
- Initial 6-task audit protocol (`commit c72945e`): [`docs/FIELD_AUDIT_PROTOCOL.md`](docs/FIELD_AUDIT_PROTOCOL.md)
- 6-class CheXpert confirmatory protocol (`commit 61e777b`): [`docs/PREREGISTRATION_v6_2026-10-03.md`](docs/PREREGISTRATION_v6_2026-10-03.md) & [`docs/PREREGISTRATION_CHEXPERT.md`](docs/PREREGISTRATION_CHEXPERT.md)
- Post-hoc extension & R7 protocol record: [`docs/PREREGISTRATION_R7_2026-11-28.md`](docs/PREREGISTRATION_R7_2026-11-28.md)

---

## Data Availability & Redistribution Policy

- **Public Tabular Clinical Datasets (Bundled):** Nine of the ten audited tasks (`ckd`, `glioma`, `stack_parkinsons`, `stack_pima`, `heart_qnn`, `tudisco_heart_failure`, `tudisco_diabetes`, `li_pd_telemon`, `abdulsalam_cleveland`) plus the UCI Diabetes 130-US Hospitals corpus (`ehr_diabetes_296.zip`) are public UCI / OpenML datasets bundled directly under `bench/field_audit/data/` so reviewers can execute `python -m aura.audit --task <name>` offline immediately after cloning.
- **MSU Schizophrenia EEG (`eeg_qsvm`):** Raw `.eea` recordings (~90 MB unzipped) are publicly hosted at [`https://brain.bio.msu.ru/eeg_schizophrenia.htm`](https://brain.bio.msu.ru/eeg_schizophrenia.htm). Place `norm.zip` and `sch.zip` contents into `bench/field_audit/data/eeg/{norm,sch}/` to re-run `python -m aura.audit --task eeg_qsvm`.
- **Credentialed Corpora (MIMIC-CXR-JPG & CheXpert):** Per-patient features, images, and predictions derived from PhysioNet MIMIC-CXR-JPG and Stanford AIMI CheXpert are **not redistributed** under their data-use agreements. Aggregate SHA-256-pinned JSON outputs are included, and researchers with credentialed dataset access can regenerate intermediate arrays using the scripts in `bench/` and `aura/ml/`.

---

## Repository Layout

```text
clinical-qml-audit/
├── aura/
│   ├── audit.py                 # CLI entrypoint: python -m aura.audit --task <name|all>
│   ├── artifacts/               # Aggregate non-credentialed JSON/NPZ benchmark artifacts
│   ├── common/                  # Shared configuration & mathematical helpers
│   ├── ml/                      # Calibration, conformal prediction, evaluation & QKL modules
│   ├── services/                # Fusion & safety calibration engines
│   └── tests/                   # Automated drift, statistical, QKL & manuscript tests
├── bench/
│   ├── field_audit/             # 10-task symmetric CV harness, loaders, QML wrappers & search CSVs
│   └── revision_r4..r13/        # Factorial accounting, positive controls, CheXpert/EHR & table/fig scripts
├── docs/
│   ├── figures/                 # Active publication figures (PDF + PNG)
│   ├── revisions/               # Revision changelogs & reviewer responses (R8–R13)
│   ├── correspondence/          # Letters to deferred-study authors
│   ├── second_rater/            # Blinded checklist scoring packet
│   └── PREREGISTRATION_*.md     # Pre-registered protocols & addenda
├── manuscript/
│   ├── manuscript.tex / .pdf    # Main manuscript + auto-generated Table 1–4 bodies
│   └── supplementary_information.tex / .pdf  # Supplementary Notes, Fig. S1–S2, Tables S1–S19
├── results/revision_r4..r13/    # Versioned, SHA-256-pinned aggregate experimental outputs
├── reproduce_paper.py           # 1-command full artifact, table, figure & test verification
├── Makefile                     # `make reviewer-demo`, `make reproduce`, `make test`
├── Dockerfile                   # Self-contained CPU reviewer container
└── CITATION.cff                 # Machine-readable citation metadata
```

---

## Relationship to the AURA Clinical Copilot

This audit harness grew out of evaluating the optional quantum evidence-fusion module in the **[AURA Clinical Copilot](https://github.com/Sivaguru-2008/aura)** — an offline clinical decision-support platform featuring DenseNet-121 chest radiograph perception, 3D BraTS brain MRI grading, class-conditional Mondrian conformal sets, and Expected Information Gain missing-evidence recommendations (see [`WHAT_IS_AURA.md`](WHAT_IS_AURA.md) and [`docs/BENCHMARKS.md`](docs/BENCHMARKS.md)).

On AURA's original `n = 69` MIMIC-CXR serving benchmark (`aura/artifacts/benchmark.json`), with every backend independently temperature-scaled on its calibration split, the classical Product-of-Experts head already equalled or exceeded the 8-qubit VQC (McNemar *p* ≥ 0.125 across all pairings):

| backend (real held-out, n=69) | accuracy | ECE | macro AUROC |
|---|---|---|---|
| quantum VQC | 0.6377 | 0.2381 | 0.7696 |
| classical PoE | **0.6957** | 0.2194 | **0.7875** |
| learnable head | 0.6232 | **0.1879** | 0.7306 |

Those preliminary observations motivated the full pre-registered 120,052-patient and 10-study systematic audit hosted in this repository.

---

## Citation

If you use this code, audit harness, or benchmark data, please cite the repository (also see [`CITATION.cff`](CITATION.cff)):

```bibtex
@misc{murugan2026clinicalqml,
  author       = {Murugan, Sivaguru R. M.},
  title        = {Reported quantum advantages in clinical machine learning do not survive symmetric re-evaluation},
  year         = {2026},
  howpublished = {\url{https://github.com/Sivaguru-2008/clinical-qml-audit}},
  note         = {Pre-registered audit harness, factorial gap accounting, and large-cohort benchmarks}
}
```
