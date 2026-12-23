---
license: Apache License 2.0
language: [en]
tags: [qwen4, moe, gguf, 512k, benchmarks, monographs, qingblue]
---

# QingBlue `Qwen4-35B-A3B-ZeroSpine-512K` (v1.3.0) · 1+14 Optimization Monograph Index

[<- Back to Repository README](../../README_EN.md) · [Chinese Monograph Index (ZH) ->](../zh/INDEX.md) · [Flagship ModelScope Hub](https://modelscope.cn/models/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [Flagship Hugging Face Hub](https://huggingface.co/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [Web Monograph Column](https://qing.blue/blog/monographs/)

All `14` standalone monographs (`M01`..`M14`) are bundled locally in `Qwen4-35B-A3B-ZeroSpine-256K/docs/en/`.

Every standalone monograph follows a unified **six-section engineering structure** so every claim over vanilla `Qwen4-35B-A3B` is backed by first-principles math, falsified negative results, and offline `bwrap --unshare-net` reproduction commands:
1. **Verified Effect & Head-to-Head Metrics vs. Vanilla**
2. **Vanilla Bottleneck & First-Principles Root Cause**
3. **Mathematical Theory & Physical-Systems Law**
4. **Core Engineering Technique & Clean-Room Optimization**
5. **Pitfalls & Falsified Negative Results Ledger**
6. **Air-Gapped Verification Protocol & 30-Second Reproducibility**

## Three Core Release Pillars (`v1.3.0`)

- **Pillar I · Publishable Central-Brain Exoskeleton & Closed-Kernel Architecture Whitepapers (`M09`, `M11`, `M12`, `M13`, `M04`, `M03`)**: Ships the zero-dependency `2,029`-LOC `qb_cortex_lite.py` neuro-symbolic runtime exoskeleton (pinned-slot Token-198 `bwrap` AST math `0`-KV-recompute splice lifting sandbox math/repair from `78.13%` to **`96.88%`** vs `Gemini 4 Neon` `87.50%`, `HumanEval+` **`93.29%`**, `LCBv6` **`61.22%`** (`30/49`, `Easy 16/16 = 100.0%`, `Medium 10/16 = 62.5%` via `v1.3.1` zero-oracle `bwrap` smoke + 1-hop repair), `RULER 512K` **`100.0%`** @ **`509.60x`** splice) paired with first-bifurcation Step-DPO and gauge-invariant `Q_R` KnOTS-TIES.
- **Pillar II · 7x24 Real-Production Multi-Slot & Speculative Micro-Architecture (`M05`, `M06`, `M07`, `M10`, `M14`)**: Every kernel fix and falsified pitfall comes from live multi-slot production: `-95.00%` (`20.0x`) NVMe `--ple` read-amplification suppression (`24,678.72 MiB -> 1,234.30 MiB`), `20.08 GiB` pure-GPU `512K` on 1x 24GB GPU, `105.95-142.63 tok/s` across `4-6` slots on 2x 16GB SM70 V100, and zero-GPU Rust `Spatial-IR` (`371,529+` salted 13-grams `0.00%` overlap).
- **Pillar III · Air-Gapped Head-to-Head vs. Closed Flagships (`M01`, `M02`, `M08`)**: Verified inside `bwrap --unshare-net` (`T=0.0`): **`82.65` vs `Claude Sonnet 5.5` `78.84`** (Tier-0 `256K`), **`84.78` vs `80.12` OEC** (Tier-1 `N=120`, `90.00%` Pass@1, `15/15` SQL, `100.28 tok/s`, `0.0 ms` LoRA tax), and **`0.0000%` 18-language CJK bleed** (`1.224e-16` code leak).

## Master Optimization & Central-Brain Whitepaper Matrix (`M01`..`M14`)

| ID | Standalone Monograph | Vanilla Bottleneck | Verified `ZeroSpine-512K` / Central-Brain Gain | Code / Artifact |
| :---: | :--- | :--- | :--- | :---: |
| **`M01`** | [**Asymmetric Zero-LoRA Q8_0-Spine O(1) Streaming GGUF v3 Tensor Surgery**](./M01-asymmetric-q8-spine-surgery.md) | 52.64 Tier-0 / 55.20 Tier-1 OEC; dual --lora loses 10-14 tok/s & +1.8 GiB VRAM | **82.65 Tier-0 (+30.01) / 84.78 Tier-1 OEC (90.00% Pass@1), 100.28 tok/s, 0.0 ms LoRA tax** | `gguf_q8_spine_patcher.py` |
| **`M02`** | [**Rank-96 Double Gram-Schmidt Coding-Null-Space Output Head Projection**](./M02-rank96-coding-nullspace-head.md) | 28.43% unexpected CJK character bleed across 18 non-Chinese languages (23,648 chars) | **0.0000% CJK bleed (0 chars), 1.224e-16 code subspace perturbation, 0.0% (0/50) OR-Bench false refusal** | `cleanroom_dataset_sanitizer.py` |
| **`M03`** | [**Gauge-Invariant Gram-SVD Canonical Q_R FP64 KnOTS-TIES Multi-Domain Synthesis**](./M03-gauge-invariant-knots-ties.md) | Unaligned coordinate-wise TIES collapses code cosine to 0.2492 & causes domain seesawing | **Code cosine 0.5986, anchor/code leak 1.09e-16 / 2.87e-19, eff rank 14.9981/16, 190 GDN <= 1.15** | `RELEASE_NOTES_v1.3.0.md` |
| **`M04`** | [**First-Bifurcation LCS Step-DPO, Bijective Byte-BPE Mask & 512-Token Chunked KV Prefill**](./M04-multistep-self-repair-bpe-mask.md) | Repeats broken patches across turns; unchunked prefill spikes 16.00 GiB VRAM (L4 OOM); 8K mask truncates | **16W/0T/0L = 100% holdout (p=1.5e-5), OOD +8.03 (75.72 vs 67.69), 96.88% math repair vs Gemini 4 Neon 87.50%** | `clean-4b-public-recipe/` |
| **`M05`** | [**20.0x (-95.00%) NVMe Read-Amplification Fix & 2 MiB THP VMA Preload Interceptor**](./M05-20x-nvme-ple-thp-interceptor.md) | 24,678.72 MiB physical NVMe reads per 256K run (42.62% page-cache hit rate, severe SSD stalls) | **1,234.30 MiB NVMe reads (-95.00% / 20.0x reduction), 97.14% page-cache hit rate, 0 llama.cpp patches** | `gguf_ple_thp_preload.c` |
| **`M06`** | [**Single-24GB Pure-GPU 512K (20.08 GiB) VRAM Topology & Asymmetric Phase-Safe KV Cache**](./M06-single-24gb-512k-vram-topology.md) | FP16 KV overflows 24GB past 48K; symmetric q4_0 Keys blur 256K+ RoPE line pointers; full-param DPO loops >100K | **512K (524,288) pure-GPU in 20.08 GiB VRAM (74.8-88.5 tok/s); 256K in 18.92 GiB (82.1-100.3 tok/s)** | `run_llama_server_512k.sh` |
| **`M07`** | [**Volta SM70 TQ4_NC CUDA Graph & Homogeneous has_state DFlash-2 v3 Speculative Engine**](./M07-sm70-dflash2-speculative-engine.md) | SM70 lacks BF16 Tensor Cores (<38 tok/s emulation); mixed recurrent+draft batches crash multi-slot serving | **Dual 16GB Tesla V100 (29.45 GiB) serves 4-6 slots @ 512K-640K KV with 105.95-142.63 tok/s burst** | `qb_zerospine.py` |
| **`M08`** | [**Wave-4 EAGLE-3 K=8 Five-Stratum Fusion & HASS Top-64 Online Draft Distillation**](./M08-eagle3-hass-draft-distillation.md) | Single-layer Top-1 draft head drifts at step k>=2 (blind_loss 1.4737, low multi-token acceptance) | **Holdout blind_loss 1.4737 -> 1.4672, mean acceptance tau = 1.3638, Top-64 simplex residual L1 = 6.554e-17** | `RELEASE_NOTES_v1.3.0.md` |
| **`M09`** | [**Publishable Central-Brain Exoskeleton: Zero-Dep Cortex-Lite Same-Slot Token-198 KV Hot-Splice, 1-Hop Repair & Dual-Budget Control**](./M09-cortex-lite-kv-splice-exoskeleton.md) | 78.13% raw math/repair; long <think> starves output; floating id_slot thrashes DeltaNet KV; split-SSE </think> desync | **96.88% math/repair (beats Gemini 4 Neon 87.50%), LCBv6 30/49 (61.22%, Easy 100.0%, Medium 62.5%) via v1.3.1 zero-oracle bwrap smoke, 0 pip deps, 0 KV recompute Token-198 splice, 0% truncation, >=72-bit LAN PIN** | `qb_cortex_lite.py` |
| **`M10`** | [**Zero-Crate Rust Spatial-IR 3D Kernel, 1-Command Turnkey UX & 4-Gate Cleanroom Delivery**](./M10-spatial-ir-and-cleanroom-turnkey.md) | 12 manual flags + fragile shard symlinks; free-form CAD breaks topology & WebGL crashes headless servers | **0-crate 1s Rust kernel (volume=960.0, FFI rc=-2), 0-GPU 4-view blueprint, 1-cmd CLI, 0.00% 371,529+ 13-gram leak** | `qb_spatial_cli.py` |
| **`M11`** | [**Thalamocortical Dual-Lightcone Speculative Memory, MRL-256 RaBitQ Split-Conformal Abstention & KL-Surprise Gating**](./M11-thalamocortical-dual-lightcone-kl-gating.md) | Pre-prompt RAG blind to mid-CoT gaps; 598.5-bit static rule tax drops OOD to 63.96; tool calls trigger 514K reprefill | **83.15 ms Seqlock recall, 78.4% conformal OOD short-circuit, 16-vote blind 75.72 vs Gemini 4 67.69 (+39.25 Voronoi sweep)** | `qb_cortex_lite.py (Whitepaper; Core Bus Closed)` |
| **`M12`** | [**Visual-Physics WebGL2 Framebuffer Chromatic-Entropy RLVR, Shader-Hook 1-Hop Self-Repair & TRN Overthinking Early-Stop**](./M12-webgl2-chromatic-entropy-rlvr-trn-early-stop.md) | Three.js swallows GLSL errors ('sinI' -> 0.00 black canvas); anxious Taylor-series CoT loops truncate math tasks to 0.00% | **OOD-1 prism 40.38 -> 67.50 (+27.12), OOD-4 GLSL 1-hop healed to 83.38; N=8 Math+DAG 46.88% -> 96.88% vs Gemini 4 Neon 87.50%** | `qb_cortex_lite.py (Whitepaper; Framebuffer Oracle Closed)` |
| **`M13`** | [**Anytime-Valid Kelly-Ville Supermartingale Enclave, Bitemporal 2-Hop ATMS Truth Maintenance & Epistemic Escape Reflex**](./M13-ville-supermartingale-enclave-bitemporal-atms.md) | Repeated validation peeking leaks holdouts; naive merges leak -7.39 OEC drift; append-only memory scores 9.09% Pass^3 | **3 real regressions blocked mathematically (M_T >= 20.0, alpha <= 0.05); Bitemporal 2-hop ATMS lifts N=66 Pass^3 to 100.0%** | `RELEASE_NOTES_v1.3.0.md (Whitepaper; Enclave Closed)` |
| **`M14`** | [**16-Head 3-Gram-Weighted 2GiB PLE Synthesis, Packed 136B AVX-512 Dual-Tier Speculative Cache & Unfolded 4B System-1 Brainstem**](./M14-16head-3gram-ple-136b-cache-sys1-brainstem.md) | Uniform PLE prefetch leaves H14/H15 at 0% RAM residency; unconditional draft spinning wastes SM70 FLOPs; 35B over-invoked | **H14/H15 mincore 0% -> 100%; 0-KV-intrusion 136B L1(479 MiB HBM2)+L2(2 GiB) cache; 4B Sys-1 85-90% @ 199.08 ms (NLL -30.1%)** | `gguf_ple_thp_preload.c & qb_zerospine.py` |

## Seven Air-Gapped Historical Frontier Head-to-Head Suites (`bwrap --unshare-net` & Encrypted Enclave)

| Suite ID | Evaluation Protocol & Domain Scope | Scale / Context | `ZeroSpine-512K` / `+Central Brain` | Frontier Reference Baseline | Verified Win Margin |
| :---: | :--- | :---: | :---: | :---: | :---: |
| **`HIST-01`** | `Tier-0` Air-Gapped `256K` Sandbox Coding (`bwrap`) | `N=24` tasks | **`82.65` OEC** | `Claude Sonnet 5.5` (`78.84` OEC) | **`+3.81` OEC** |
| **`HIST-02`** | `Tier-1` 8-Domain 4-Tier Enclave Signoff (`AES-256-GCM ext32`) | `N=120` (`0` 13-gram leak) | **`84.78` OEC (`108/120 = 90.0%`)** | `Claude Sonnet 5.5` (`80.12`) / Control (`79.23`) | **`+4.66` / `+5.55` OEC (`+18.68` Algo)** |
| **`HIST-03`** | `Tier-2` Single-24GB Pure-GPU `512K` 3-Hop Repo Bug Repair | `452,005` prompt tokens (`cmoe=0`) | **`100%` Pass (`20.084 GiB`, `60.65 tok/s`)** | Standard `35B` Quantized Serving (`CUDA_OOM`) | **Only Pure-GPU `512K` on 24GB** |
| **`HIST-04`** | Adversarial Math & DAG Anti-Overthinking Symbiotic Suite | `N=8` (incl. `3` truncation traps) | **`96.88%`** (`TRN` early-stop alone: `78.13%`) | `Gemini 4 Neon` (`87.50%`) | **`+9.38 pp` (rescued `0% -> 83.33%`)** |
| **`HIST-05`** | `OOD-1..4` WebGL2 Framebuffer RLVR & Zero-Pronoun 6-Slot Blind | `16` paired cross-family votes | **`75.72` mean** (`OOD-2: 72.50`, `OOD-3: 79.50`) | `Gemini 4 Neon/Carbon` (`67.69`; `OOD-2: 33.25`) | **`+8.03` (`+39.25` Voronoi `4:0:0`)** |
| **`HIST-06`** | Systems Concurrency & Fault-Resilience Hard Slice (`dv2_sys_03`) | End-to-end `bwrap` execution | **Double-Kill Victory** | `Gemini 4 Neon` (`85.30`) & `Carbon` (`85.26`) | **`+30.94` OEC over Neon & Carbon** |
| **`HIST-07`** | `Spatial-IR` 80-Call Blind Arena & Bitemporal 2-Hop `ATMS` | `80` calls (`64 AB/BA`) / `N=66` 3-turn | **`Elo +151.08` (`7W/9T/0L`) · `Pass^3 100.0%`** | Baseline (`Elo +61.59` · `Pass^3 9.09%`) | **`+89.49` Elo · `+90.91 pp` `Pass^3`** |
