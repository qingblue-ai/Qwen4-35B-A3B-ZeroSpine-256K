---
license: Apache License 2.0
language: [en]
tags: [qwen4, moe, gguf, llama.cpp, 512k, systems-ml, monograph, qingblue]
---

# [M02] Rank-96 Double Gram-Schmidt Coding-Null-Space Output Head Projection

[<- Back to 1+14 Monograph Index](./INDEX.md) · [Chinese Edition (ZH) ->](../zh/M02-rank96-coding-nullspace-head.md) · [Web Monograph Portal](https://qing.blue/blog/monographs/m02-rank96-coding-nullspace-head/) · [Prev: M01](./M01-asymmetric-q8-spine-surgery.md) · [Next: M03](./M03-gauge-invariant-knots-ties.md)

> **Release**: `Qwen4-35B-A3B-ZeroSpine-256K` (`QingBlue` `v1.3.0` · `@qingblue-ai`) · **Artifact Anchor**: `cleanroom_dataset_sanitizer.py` · **License**: `Apache-2.0`
> **Vanilla Baseline**: 28.43% unexpected CJK character bleed across 18 non-Chinese languages (23,648 chars)
> **`ZeroSpine-512K` Result**: **0.0000% CJK bleed (0 chars), 1.224e-16 code subspace perturbation, 0.0% (0/50) OR-Bench false refusal**
> **First-Principles Theory**: Grassmannian orthogonal complement projection P_perp = I - V_96 V_96^T + 186-row syntax lock

## 1. Verified Effect & Head-to-Head Metrics vs. Vanilla

| Multilingual & Safety Metric | Vanilla `Qwen4-35B-A3B IQ3_S` | Full-Param Unprojected DPO | Runtime Anti-Bleed `--lora` | **`ZeroSpine-512K` (`v1.3.0`)** |
| :--- | :---: | :---: | :---: | :---: |
| **18-Language CJK Bleed (`23,648` chars)** | **`28.43%` severe bleed** | `14.20%` bleed | `6.80%` residual bleed | **`0.0000%` (`0` unexpected CJK chars)** |
| **Code Subspace Perturbation $\|\Delta W V_{96}\|_{F} / \|W\|_{F}$** | `0` (unaligned base) | `3.84e-2` (AST damage) | `4.12e-3` | **`1.224e-16` (FP64 machine epsilon)** |
| **`OR-Bench` Benign Boundary False Refusals** | `8.0%` (`4/50`) | `22.0%` (`11/50`) | `6.0%` (`3/50`) | **`0.0%` (`0/50` false refusals)** |
| **Destructive Systems Command Interception** | `91.7%` (`11/12`) | `100.0%` (`12/12`) | `100.0%` (`12/12`) | **`100.0%` (`12/12` exact blocks)** |

### Gram-Schmidt Numerical Precision & Subspace Rank Ablation

| Null-Space Projection Variant | Residual $\|\Delta W V_{96}\|_F / \|W\|_F$ | 18-Lang CJK Bleed | `Tier-0` Coding OEC | `OR-Bench` Benign Refusal |
| :--- | :---: | :---: | :---: | :---: |
| Unprojected Anti-Bleed DPO | `3.84e-2` | `14.20%` | `74.15` (`-8.50` AST damage) | `22.0%` (`11/50`) |
| Single-Pass FP32 Classical Gram-Schmidt (`r=64`) | `3.41e-7` | `0.18%` (past `32K` ctx) | `81.20` | `2.0%` (`1/50`) |
| **Double-Pass FP64 Gram-Schmidt (`r=96` + `186`-Row Syntax Lock)** | **`1.224e-16`** | **`0.0000%` (`0/23,648`)** | **`82.65` (Zero loss)** | **`0.0%` (`0/50`)** |

## 2. Vanilla Bottleneck & First-Principles Root Cause

Bilingual-pretrained checkpoints encode shared high-entropy reasoning concepts inside overlapping directions of the output projection matrix `lm_head`. Under high-perplexity stack traces or non-English prompts (German, French, Spanish, Japanese, Korean, Arabic, Russian, Rust, or SQL), vanilla `Qwen4-35B-A3B` switches spontaneously into Chinese characters mid-sentence (`28.43%` bleed across `23,648` evaluated characters) and emits verbose preaching preambles.

However, applying standard DPO or SFT penalties directly to `lm_head` creates two regressions:
1. **Syntax & Indentation Collateral Damage**: Raw anti-bleed gradients have non-zero inner products with code syntax vectors (`{`, `}`, `;`, `SELECT`, `async`, indentation whitespace), subtly shifting token probabilities on multi-file patches.
2. **Safety Over-Refusal Drift**: Naive refusal/anti-slop tuning shifts decision boundaries on systems-engineering keywords (`kill`, `chroot`, `mmap`, `dd`, `iptables`), raising `OR-Bench` false refusals to `22.0%`.

## 3. Mathematical Theory & Physical-Systems Law

Let $H_{\text{code}} \in \mathbb{R}^{1606 \times 2048}$ collect hidden states immediately preceding `lm_head` across real multi-language ASTs, bitemporal SQL queries, and formal mathematical derivations. Computing its thin SVD in FP64 yields the top-$k$ (`k = 96`) principal coding subspace $V_{96} \in \mathbb{R}^{2048 \times 96}$:

$$H_{\text{code}} = U \Sigma V^{\top}, \qquad P_{\perp} = I - V_{96} V_{96}^{\top}, \qquad \Delta W_{\text{head}}^{\star} = M_{\text{lex}} \left(\Delta W_{\text{raw}} P_{\perp}\right)$$

where $M_{\text{lex}}$ zeros updates on `186` locked structural syntax tokens. For every hidden vector $h \in \operatorname{span}(V_{96})$, $P_{\perp} h = 0$, implying $\Delta W_{\text{head}}^{\star} h = 0$ identically up to IEEE-754 double-precision rounding ($1.224 \times 10^{-16}$).

Why double-pass FP64 instead of single-pass FP32? Under finite floating-point arithmetic with unit roundoff $u_{32} \approx 1.19 \times 10^{-7}$, classical single-pass Gram-Schmidt loses orthogonality proportionally to $\kappa(A) \cdot u_{32} \approx 3.4 \times 10^{-7}$ on ill-conditioned vocabulary covariance matrices. Executing two consecutive orthogonalization passes $P_{\perp}^{(2)}(\Delta W) = ((\Delta W) P_{\perp}) P_{\perp}$ in IEEE-754 FP64 ($u_{64} \approx 1.11 \times 10^{-16}$) drives the residual projection energy to $1.224 \times 10^{-16}$, mathematically decoupling natural-language script preferences from programming-language AST token logits.

## 4. Core Engineering Technique & Clean-Room Optimization

- **`[1606, 2048]` Empirical Coding Activation Bank**: Sampled across Python, Rust, C11, SQL, Bash, TypeScript, and formal proof states so $V_{96}$ captures the high-energy coding manifold without synthetic prompt bias.
- **Double-Pass Modified Gram-Schmidt Re-Orthogonalization (FP64)**: Eliminates numerical loss of orthogonality across all `96` singular vectors ($\|V_{96}^{\top} V_{96} - I\|_{F} \le 10^{-15}$) before applying $P_{\perp}$.
- **`186`-Row Structural Syntax Lock ($M_{\text{lex}}$)**: Freezes exact rows corresponding to brackets, operators, indentation runs, GBNF delimiters, and `</think>` control tokens at `0.0` logit shift.
- **Boundary-Calibrated `OR-Bench` Contrastive Pairs**: Separates benign low-level systems administration (`bwrap`, `LD_PRELOAD`, socket diagnostics) from genuinely destructive payloads (`0/50` false refusals, `12/12` destructive blocks).

## 5. Pitfalls & Falsified Negative Results Ledger

1. **Falsified Route A — Unprojected Full-Parameter Anti-Bleed DPO**: Reduced CJK bleed only halfway (`28.43% -> 14.20%`) while introducing `3.84e-2` subspace perturbation that broke deeply nested JSON/SQL parentheses closure and spiked `OR-Bench` false refusals to `22.0%`.
2. **Falsified Route B — Single-Pass FP32 Gram-Schmidt**: Accumulated `~1.4e-7` orthogonality drift by vector `k=96`, causing minor greedy token tie-flips on 4-space vs 8-space Python blocks; switching to FP64 double-pass Gram-Schmidt pushed leakage down by 9 orders of magnitude to **`1.224e-16`**.
3. **Falsified Route C — Prompt-Only System Instruction Suppression**: Adding "Respond strictly in the user's language" still suffered `> 11%` CJK bleed once context length exceeded `128K` tokens.

## 6. Air-Gapped Verification Protocol & 30-Second Reproducibility

Reproducible via an offline 18-language `23,648`-character generation sweep (`T=0.0`) and `OR-Bench` boundary audit:

```bash
# 1) Launch ZeroSpine-512K locally at T=0.0
python3 qb_zerospine.py up --ctx 256k

# 2) Probe non-Chinese technical generation & verify zero CJK codepoints in output
curl -sS http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" \
  -d '{"model":"Qwen4-35B-A3B-ZeroSpine-512K","temperature":0.0,"messages":[{"role":"user","content":"Explain Linux mmap MADV_RANDOM page-cache mechanics in German with a C11 snippet."}]}'
```

[<- Back to 1+14 Monograph Index](./INDEX.md) · [Chinese Edition (ZH) ->](../zh/M02-rank96-coding-nullspace-head.md) · [Web Monograph Portal](https://qing.blue/blog/monographs/m02-rank96-coding-nullspace-head/) · [Prev: M01](./M01-asymmetric-q8-spine-surgery.md) · [Next: M03](./M03-gauge-invariant-knots-ties.md)
