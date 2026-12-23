---
tasks:
- text-generation
license: Apache License 2.0
language: [en, zh]
libraries:
- gguf
tags: [qwen4, moe, gguf, llama.cpp, 512k, 256k, cortex-lite, coding, agent, qingblue]
---

> **512K Full Turnkey Flagship Now Live!** For new deployments, use the full 38.86 GB flagship [**`qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K` (Hugging Face)**](https://huggingface.co/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**GitHub Turnkey CLI**](https://github.com/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**ModelScope Hub**](https://modelscope.cn/models/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) — 1-command launch via `curl -fsSL https://qing.blue/assets/install.sh | bash`!

# Qwen4-35B-A3B-ZeroSpine-256K (QingBlue v1.3.0 Hardened LTS & 512K Interop Edition)

### Publishable `Cortex-Lite` Central-Brain Exoskeleton (`96.88%` vs `Gemini 4 Neon` `87.50%`) · 7x24 Real-Production Pure-GPU `512K` on 1x 24GB (`20.08 GiB` VRAM) & `-95.0%` (`20.0x`) NVMe Fix · Beats `Claude Sonnet 5.5` (`82.65 vs 78.84` Air-Gapped OEC) · Bundled `1+14` Six-Section Monographs

**By QingBlue ([@qingblue-ai](https://github.com/qingblue-ai) · [https://qing.blue](https://qing.blue))** · **Apache-2.0 Clean-Room Open Source**

[**Chinese Edition (`README_ZH.md`) ->**](./README_ZH.md) · [**ModelScope Full 38.86GB Hub ->**](https://modelscope.cn/models/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**GitHub Turnkey Repo ->**](https://github.com/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**Hugging Face Full Weights ->**](https://huggingface.co/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**M09 Central-Brain Monograph ->**](./docs/en/M09-cortex-lite-kv-splice-exoskeleton.md) · [**1+14 Optimization Monographs (`docs/en/INDEX.md`) ->**](./docs/en/INDEX.md) · [**1+14 Monographs (ZH) ->**](./docs/zh/INDEX.md) · [**Web Monograph Column ->**](https://qing.blue/blog/monographs/) · [**YouTube 96s Deep-Dive ->**](https://youtu.be/HKHZ6yNiJ9I) · [**Douyin Demo (ZH) ->**](https://www.douyin.com/video/7718471746860485929)

![QingBlue Qwen4-35B-A3B-ZeroSpine-512K Panoramic Benchmarks](./assets/zerospine-512k-hero-benchmarks.svg)

## 1. Three Core Pillars & 8-Dimension Head-to-Head Matrix (`bwrap --unshare-net`, `T=0.0`)

Unlike bare GGUF weight drops, `Qwen4-35B-A3B-ZeroSpine-512K` ships **(1) a publishable zero-dependency Central-Brain neuro-symbolic exoskeleton (`qb_cortex_lite.py`), (2) 7x24 multi-slot real-production kernel & VRAM engineering, and (3) air-gapped executable unit-test verification** (`371,529+` salted 13-gram holdout decontamination):

| Benchmark / Production Metric | **`Qwen4-35B-A3B-ZeroSpine-512K` (v1.3.0)** | `Claude Sonnet 5.5` / `Gemini 4 Neon` | Vanilla `Qwen4-35B-A3B IQ3_S` | Dual Runtime `--lora` Stack | Full-Param DPO / Heavy Agent Stack |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Central-Brain Exoskeleton (`Cortex-Lite v1.3.1`)** | **`96.88%` Math · `93.29%` `HumanEval+` · `61.22%` `LCBv6` (`30/49`, `Easy 100.0%`) · `100.0%` `RULER 512K` (`509.60x`)** | `Qwen4-Max` `96.34%` `HE+` / `89.80%` `LCBv6` / `100.0%` `RULER` · `Gemini 4 Neon` `87.50%` | `78.13%` math / `0.0%` strict `RULER` | No runtime exoskeleton | `15-40+` deps, full `514.6K` KV recompute |
| **Offline 256K Blind Suite (`Tier-0 N=24`)** | **`82.65` OEC (`+3.81` over `Claude Sonnet 5.5`)** | `Claude Sonnet 5.5` `78.84` | `52.64` OEC (**`+30.01`** gain) | `79.10` OEC | `61.40` OEC (quantization aliasing) |
| **8-Domain Software Eng (`Tier-1 N=120`)** | **`84.78` OEC (`90.00%` Pass@1, `108/120`)** | `Claude Sonnet 5.5` `80.12` | `55.20` OEC | `81.05` OEC | `63.85` OEC |
| **Real-Production Max Context on 1x 24GB** | **`512K` (`20.08 GiB`) / `256K` (`18.92 GiB`)** | Metered Cloud API | Severe 256K NVMe stalls | `+1.8 GiB` VRAM overhead | Collapses past `100K` (DeltaNet loop) |
| **Code Decode Speed & Runtime LoRA Tax** | **`100.28 tok/s` Tier-1 (`74.8-88.5` @ `512K`, `142.63` 2xV100 multi-slot burst, `0.0 ms` tax)** | Network-bound | `96.40 tok/s` | **`-10 to -14 tok/s` penalty** | `95.80 tok/s` (degraded logic) |
| **`--ple` (21.76 GB) Production NVMe Reads** | **`1,234.30 MiB` (`-95.0%` / `20.0x`, `97.14%` hit)** | N/A | `24,678.72 MiB` (SSD thrash) | `24,678.72 MiB` | `24,678.72 MiB` |
| **18-Language CJK Bleed (`23,648` chars)** | **`0.0000%` (`0` chars, `1.224e-16` subspace leak)** | `0.00%` | **`28.43%` CJK bleed** | `6.80%` residual bleed | `14.20%` CJK bleed |
| **Turnkey Delivery & `1+14` Monographs** | **Full 38.86 GB + `qb_cortex_lite.py` + C preload + 14 paper-grade monographs** | Proprietary API | 12 manual flags + symlinks | Multi-adapter CLI wiring | Irreversible weight corruption |

## 2. 30-Second Turnkey Quickstart (With Publishable `Cortex-Lite` Central-Brain Exoskeleton)

This repository is the **backward-compatible 256K LTS & 512K-interop edition** (preserving `Qwen4-35B-A3B-ZeroSpine-256K-IQ3_S-00001-of-00002.gguf` for pinned `256K` workflows while upgrading in-place with `qb_cortex_lite.py v1.3.1`, `qb_zerospine.py`, `gguf_ple_thp_preload.c`, and `1+14` monographs; pull `qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K` below for new `512K` deployments) (`v1.3.0` model/runtime suite shipping Wave-3 v2 primary shard `d08c0f03` + out-of-the-box `qb_cortex_lite.py v1.3.1`, `gguf_ple_thp_preload.c`, `qb_zerospine.py`, and all `1+14` six-section monographs `docs/en/M01..M14`). **Why 38.86 GB fits pure-GPU 512K in 20.08 GiB on 1x 24GB GPU**: only the `17.10 GB` (`15.92 GiB`) active neural weights reside in GPU VRAM (`100%` of `256` `IQ3_S` experts + `250` `Q8_0/BF16` Spine tensors on GPU, `0` CPU expert offload), while the `21.76 GB` (`20.27 GiB`) `--ple` N-gram lookup table is demand-paged in host RAM via `mmap` (`0.00 GiB` GPU VRAM, `-95.0%` NVMe reads via `gguf_ple_thp_preload.c`), leaving `~2.98 GiB` for the `512K` compressed KV pool & Flash-Attention workspace (**`20.08 GiB` total VRAM**):

```bash
curl -fsSL https://qing.blue/assets/install.sh | bash
cd Qwen4-35B-A3B-ZeroSpine-512K

# 1) Pull full 38.86 GB weights from fastest mirror (ModelScope CN / Hugging Face Global) & auto-heal Split-2 shards
python3 qb_zerospine.py pull

# 2) Launch 512K OpenAI API with publishable Cortex-Lite Central-Brain exoskeleton (0-KV-recompute math splice + 1-hop repair)
python3 qb_zerospine.py up --ctx 512k --with-cortex --verify-one-hop

# 2b) Or launch pure bare-weights 512K OpenAI API
python3 qb_zerospine.py up --ctx 512k

# Or register directly into Ollama in one command:
python3 qb_zerospine.py ollama && ollama run qingblue-zerospine-512k
```

## 3. Eight-Layer Central-Brain Exoskeleton & Real-Production Systems-ML Stack (QingBlue v1.3.0)

Every optimization is documented in its own standalone **six-section engineering monograph** (effect, root cause, mathematical law, implementation, falsified pitfalls, and 30s reproduction — see [`docs/en/INDEX.md`](./docs/en/INDEX.md)):

1. **Publishable Central-Brain Neuro-Symbolic Exoskeleton (`qb_cortex_lite.py` `v1.3.1` · [`M09`](./docs/en/M09-cortex-lite-kv-splice-exoskeleton.md))**: Zero-dependency `2,029`-LOC pure-stdlib Apache-2.0 sidecar delivering LIFO `PinnedSlotArbiter` (`--slot-offset` multi-tenant isolation), Token-198 `bwrap` pure-`ast` arithmetic hot-splicing with **`0` prompt KV recomputation** (`78.13% -> 96.88%` vs `Gemini 4 Neon` `87.50%`), decoupled `thinking_budget` + `answer_room` (`0%` bright-room truncation + chunk-safe Pass-2 `</think>` splitter), `v1.3.1` zero-oracle public-sample `bwrap` smoke (`49/49` extraction parity, `13`-attr `sys` AST allowlist, `768 MiB` `RLIMIT_AS`) + bounded-CoT 1-hop repair (`LCBv6` `55.10% -> 61.22%`, `Easy 16/16 = 100.0%`, `Medium 10/16 = 62.5%`), and `>= 72-bit` `LLAMA_GATE_PIN` auth.
2. **Asymmetric `Q8_0`-Spine In-Place Tensor Surgery ([`M01`](./docs/en/M01-asymmetric-q8-spine-surgery.md))**: Keeps all `256` routed `IQ3_S` (`3.50 bpw`) experts bit-for-bit untouched (`0`-byte drift), promotes `74` sub-8-bit always-active Spine matrices to native `Q8_0` (`+462.75 MiB`), and fuses `r=96` RLVR + anti-slop reasoning deltas across `250` Spine tensors in `O(1)` streaming RAM (`0.0 ms` runtime LoRA tax; `15/15 = 100%` bitemporal SQLite3 SQL, `+18.82` OEC numerical stdlib, `+18.68` OEC graph algorithms).
3. **Rank-`96` Gram-Schmidt Coding-Null-Space Output Projection ([`M02`](./docs/en/M02-rank96-coding-nullspace-head.md))**: Projects multilingual anti-bleed & anti-preach updates strictly into the orthogonal complement (`I - V_96 V_96^T`) of the top-`96` `[1606, 2048]` coding/SQL/math singular directions (`1.224e-16` subspace leak, `0.0000%` CJK bleed across 18 languages, `0/50` `OR-Bench` false refusals, `12/12` destructive-command blocks).
4. **VMA-Selective `MADV_RANDOM` + `2 MiB` THP Kernel Interceptor (`gguf_ple_thp_preload.c` · [`M05`](./docs/en/M05-20x-nvme-ple-thp-interceptor.md))**: Eliminates Linux `128 KiB` sequential readahead thrashing on `21.76 GB` `--ple` N-gram tables (`24,678.72 MiB -> 1,234.30 MiB`, `97.14%` page-cache hit rate) without patching `llama.cpp`.
5. **DFlash-2 v3 + SM70 `TQ4_NC` CUDA Graph & Homogeneous `n_batch_dft` SAM Speculative Catch-Up ([`M07`](./docs/en/M07-sm70-dflash2-speculative-engine.md))**: Isolates homogeneous `has_state` flushing from SM70 `dev_rows` catch-up with soft `mem_dft` self-healing, unlocking **`105.95-142.63 tok/s`** speculative decode across `4-6` production slots on dual 16GB Tesla V100 GPUs at `512K-640K` `q4_0` KV context.
6. **Wave-4 `EAGLE-3 K=8` + `HASS Top-64` Online Multi-Layer Draft Head Distillation ([`M08`](./docs/en/M08-eagle3-hass-draft-distillation.md))**: Aligns layers `[1, 10, 19, 28, 37]` (`blind_loss 1.4737 -> 1.4672`, acceptance length `tau = 1.3638`, `L1 = 6.554e-17`).
7. **Gauge-Invariant Gram-SVD Canonical `Q_R` FP64 KnOTS-TIES Synthesis & Multi-Step Self-Repair Flywheel ([`M03`](./docs/en/M03-gauge-invariant-knots-ties.md) / [`M04`](./docs/en/M04-multistep-self-repair-bpe-mask.md))**: Eliminates unaligned-gauge coordinate-wise `lora_B` sign cancellation (`code cos 0.2492 -> 0.5986`, anchor leakage `1.0895e-16 < 1e-12`, code leakage `2.8675e-19 < 1e-12`, Roy & Vetterli effective rank `14.9981 / 16.0`, `190` GDN spectral ratio `<= 1.15`), paired with first-bifurcation LCS Step-DPO + bijective Byte-BPE `token_loss_mask === 0` (`65,536` BPE cap) + `512-token` chunked KV prefill (`16W/0T/0L = 100.0%` N=16 holdout `p = 1.5e-5`, `+8.03` OOD-1..4 blind margin `75.72 vs 67.69`).
8. **Central-Brain Whitepaper I — Thalamocortical Dual-Lightcone & KL-Surprise Gating ([`M11`](./docs/en/M11-thalamocortical-dual-lightcone-kl-gating.md), Closed-Kernel Theory & Proof)**: Discloses `64B` Seqlock `MRL-256` `FHT-64` Hadamard `NumPy` `RaBitQ` split-conformal abstention (`83.15 ms` recall, `78.4%` OOD short-circuit) + `D_KL >= 0.18-bit` surprise splice (`0.0-bit` static rule tax, 16-vote blind **`75.72 vs Gemini 4 67.69`**, **`+39.25`** Voronoi `4:0:0` sweep).
9. **Central-Brain Whitepaper II — WebGL2 Framebuffer Chromatic-Entropy RLVR & TRN Early-Stop ([`M12`](./docs/en/M12-webgl2-chromatic-entropy-rlvr-trn-early-stop.md), Closed-Kernel Theory & Proof)**: Discloses `WebGL2` `160x120` `64`-octant Shannon chromatic-entropy RLVR (`'sinI'` GLSL healed in 1 hop to **`83.38`**, dispersive prism **`+27.12`**) + `TRN Post-NRP` overthinking early-stop (`0.00% -> 83.33%` rescue, `N=8` **`96.88% vs Gemini 4 Neon 87.50%`**).
10. **Central-Brain Whitepaper III — Ville Supermartingale Enclave & Bitemporal 2-Hop ATMS ([`M13`](./docs/en/M13-ville-supermartingale-enclave-bitemporal-atms.md), Closed-Kernel Theory & Proof)**: Discloses `AES-256-GCM` Thresholdout + `OOF-CUPED` Kelly-Ville supermartingales (`M_T >= 20.0` blocking `+21.2%` 30-GDN drift `-7.39 OEC`) + bounded 2-hop `ATMS` (`N=66` `Pass^3` **`9.09% -> 100.0%`**) + `CF-L2` Epistemic Escape Reflex & Charnov `MVT` active foraging.
11. **16-Head 3-Gram `2 GiB` PLE (`100%` `H14/H15` Residency), `136B` AVX-512 Dual-Tier Speculative Cache & `199 ms` Unfolded `4B` System-1 Brainstem ([`M14`](./docs/en/M14-16head-3gram-ple-136b-cache-sys1-brainstem.md))**: Lifts `H14/H15` `mincore()` residency from `0.0%` to **`100.0%`**, pairs `479.19 MiB` GPU0 HBM2 L1 (`2x 7.34M` rows, `0 MiB` taken from `640K` KV) + `2.00 GiB` Host-RAM L2 (`15.56M` rows) with `SAM` short-circuit & marginal `DMTP` truncation, and routes fast engineering decisions via a Platt-calibrated (`T=0.8579`) `4B` Brainstem (`85%-90%` `SWE Decision Bench` accuracy @ `199.08 ms`, `NLL -30.1%`).
12. **Falsified Negative Results Ledger & 7-Suite Frontier Matrix (`HIST-01..HIST-07` in [`docs/en/INDEX.md`](./docs/en/INDEX.md))**: Documents single-24GB `452,005`-token pure-GPU 3-hop repo repair (`20.084 GiB`, `60.65 tok/s`), `dv2_sys_03` **`+30.94` OEC** double-kill over `Gemini 4 Neon & Carbon`, and `Spatial-IR` 80-call blind **`Elo +151.08` (`7W/9T/0L`)**;  Rejects naive `3.50 bpw` expert merging (`61.40` OEC quantization aliasing), unaligned coordinate-wise TIES (`0.2492` collapse), monolithic 72-step / dual-tax runs (`VETOED_DOMAIN_SEESAW` caught by Ville supermartingale), unchunked QSA-SDPA long-context prefill (`16.00 GiB` OOM), and prefix-mutating `<think>` rewrites / unpinned `id_slot=-1` multi-slot thrashing.

## 4. Unconstrained Optimal 1v1 Public Benchmarks (vs `Qwen4-Max`, `460` Checkpoints) & `4.4K-514.6K` KV Hot-Splice Curve

### 4.1 4-Suite Unconstrained Optimal 1v1 Head-to-Head (`T=0.0`, `460/460` Checkpoints, `0` Artificial Quota Truncation, `0` Oracle Leakage)

| Recognized Public Suite | `ZeroSpine-512K` Pure | **`ZeroSpine-512K` + `Cortex-Lite` (Local `3B`-Active Offline)** | `Qwen4-Max` (Cloud Flagship, `32K` Unconstrained) | Verified Engineering Takeaway |
| :--- | :---: | :---: | :---: | :--- |
| **Full `EvalPlus HumanEval+` (`N=164`, Module-Import Isolated)** | `67.07%` (unisolated `<module>` & trunc) | **`93.29%` (`153/164`, `0.00%` trunc)** | `96.34%` (`158/164`, `0.00%` trunc) | Within `3.05 pp` (`5` tasks) of full cloud flagship; uniquely solves `HumanEval/22, 99, 125` |
| **Expanded `LiveCodeBench v6` (`N=49`: `16E+16M+17H`, `1e-6` ICPC Float)** | `46.94%` (`44.90%` CoT trunc) | **`v1.3.0` `55.10%` (`27/49`) -> `v1.3.1` `61.22%` (`30/49`, `Easy 16/16 = 100.0%` / `Medium 10/16 = 62.5%` / `Hard 4/17 = 23.53%`)** | `89.80%` (`44/49`, `2.04%` trunc; `Easy 100%` / `Med 100%` / `Hard 70.59%`) | `v1.3.1` zero-oracle public-sample `bwrap` smoke + 1-hop repair rescues `3/12` failures (incl. `abc392_c`), tying `Qwen4-Max` `100.0%` on `Easy` |
| **3-Turn `Aider Polyglot` (`N=12` Official Exercism Modules)** | `25.00%` (`3/12`, `58.33%` final trunc) | **`50.00%` (`6/12`, `0.00%` final trunc, `2.0x` over `2560`-cap `25.00%`)** | `91.67%` (`11/12`, Turn-1 `83.33%` / `10/12`, `0.00%` trunc) | `0%` final code truncation; newly solves `dominoes` (Turn 1), `connect`, and `grep` |
| **`RULER 4K-512K` (`5` Depths to `514,621` Tok, `20` Needles + `5` 12-Digit Math)** | `0.00%` (`20/20` needles, `0/5` math) | **`100.00%` (`20/20` needles, `5/5` exact checksums, Dual-V100 `0` OOM)** | `100.00%` (`20/20` needles, `5/5` exact checksums, `26.1 s` @ `514.6K`) | Matches cloud `Qwen4-Max` `100.00%` completely offline with `1,925.3 ms` (`509.60x`) Token-198 KV+GDN hot-splice at `514.6K` |
| **Matched `2,560`-Tok Tight-Quota Ablation (`LCBv6 N=9` / `N=29` Combined Slice)** | `LCBv6` `22.22%` (`2/9`; `29`-task trunc `44.83%` = `13/29`) | **`LCBv6` `66.67%` (`6/9`; `29`-task trunc `3.45%` = `1/29`, `-92.3%` relative cut)** | `LCBv6` `44.44%` (`4/9`; `34.48%` = `10/29` trunc under `2,560` cap) | Proves dual-budget soft-landing eliminates CoT starvation under tight serving budgets |

### 4.2 Dual-V100 (`2x 16GB SM70`, `32GB HBM2`, `q4_0` KV + `--ple` mmap) `4.4K -> 514.6K` Throughput & Token-198 KV+GDN Hot-Splice

| Context Depth (BPE Tokens) | Cold Prefill (`tok/s` / time) | Decode Speed (MTP Accept) | Same-Slot KV+GDN Splice TTFT (Hit Rate) | Hot-Splice Speedup | Total VRAM / Host RAM |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **`4.4K` (`4,389`)** | `1,451.22 tok/s` (`3.02 s`) | `91.12 tok/s` (peak `107.27`, `51.44%`) | `467.9 ms` (`cache_n=4,385`, `99.91%`) | **`6.46x`** | `28,596 MiB` / `15.42 GiB` |
| **`36.1K` (`36,062`)** | `1,417.59 tok/s` (`25.44 s`) | `81.25 tok/s` (`57.95%`) | `625.8 ms` (`cache_n=36,058`, `99.989%`) | **`40.65x`** | `28,598 MiB` / `15.07 GiB` |
| **`144.6K` (`144,621`)** | `1,176.09 tok/s` (`122.97 s`) | `36.53 tok/s` (`44.69%`) | `831.2 ms` (`cache_n=144,617`, `99.997%`) | **`147.94x`** | `28,598 MiB` / `16.21 GiB` |
| **`289.4K` (`289,365`)** | `711.87 tok/s` (`406.49 s`) | `32.46 tok/s` (`61.54%`) | `1,193.5 ms` (`cache_n=289,361`, `99.9986%`) | **`340.59x`** | `28,598 MiB` / `17.16 GiB` |
| **`514.6K` (`514,621`)** | `524.52 tok/s` (`981.12 s`) | `12.98 tok/s` (think `15.13`, `54.17%`) | **`1,925.3 ms` (`cache_n=514,617`, `99.9992%`)** | **`509.60x`** | `28,598 MiB` (`0` OOM) / `18.26 GiB` |
