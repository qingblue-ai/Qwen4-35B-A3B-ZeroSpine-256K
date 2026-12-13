---
license: apache-2.0
base_model:
  - Qwen/Qwen4-35B-A3B
  - ISTA-DASLab/Qwen4-35B-A3B-GSQ-RCO-GGUF
  - nokeepai/Qwen4-35B-A3B-Unbound
library_name: gguf
pipeline_tag: text-generation
language:
  - en
  - zh
  - multilingual
tags:
  - qwen4
  - moe
  - gguf
  - llama-cpp
  - long-context
  - 256k
  - 512k
  - coding
  - agent
---

# Qwen4-35B-A3B-ZeroSpine-256K
### Surgical Zero-LoRA `Q8_0`-Spine MoE + Coding-Null-Space `Q6_K` Head for 256K–512K Single-24GB Engineering

**By 天青色 (QingBlue · [@qingblue-ai](https://github.com/qingblue-ai) · [qing.blue](https://qing.blue))** · **Apache-2.0 Clean-Room Release**

[**ModelScope Official Repo (魔搭国内满速仓) →**](https://modelscope.cn/models/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-256K) · [**Interactive 256K–512K VRAM & Benchmark Space →**](https://huggingface.co/spaces/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-Demo) · [**`gguf-zerospine-toolkit` (Patcher + `-95%` NVMe Preload) →**](https://github.com/qingblue-ai/gguf-zerospine-toolkit) · [**Release Kit & Clean-Room 4B Recipes →**](https://github.com/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-256K)

![QingBlue Qwen4-35B-A3B-ZeroSpine-256K Benchmarks](./assets/zerospine-hero-benchmarks.svg)

## Why `ZeroSpine-256K` Is Different (5-Second Summary)

Community fine-tunes and low-bit quantizations of `Qwen4-35B-A3B` usually force three painful compromises: **(1)** full-backbone DPO corrupts the 30 Gated-DeltaNet (GDN) state layers and triggers infinite tool-call loops past `100K` context; **(2)** stacking runtime `--lora` adapters costs `-10` to `-14 tok/s` while naive merging into `3.5 bpw` weights causes severe quantization aliasing; **(3)** distilled checkpoints leak Chinese tokens into Russian, Japanese, Korean, Arabic, or European outputs (`28.43%` baseline bleed).

**`Qwen4-35B-A3B-ZeroSpine-256K`** eliminates all three through **orthogonal subspace surgery**, verified inside network-isolated `bwrap --unshare-net` sandboxes (`0` LLM-judge inflation on Tier-1/Tier-2; `0` 13-gram collisions across `371,529+` n-grams):

1. **Outperforms Claude Sonnet 5.5 on Executable `bwrap` Engineering (`82.65` vs `78.84` Tier-0; `84.78` Tier-1 `N=120`) on a Single 24GB GPU**: Lifts `Qwen4-35B-A3B` from `59.46` (`Pass^3`: `52.64`) to **`82.65` (`21/24` PASS, `10/10` unseen-tail)** on Tier-0 and **`84.78` (`108/120 = 90.00%` Pass^1, `+7.65` OEC on first-unlock blind holdout `N=64`)** at **`96.06 tok/s`** mean / **`100.28 tok/s`** code decode.
2. **Zero-LoRA `Q8_0`-Spine Streaming Surgery (`0` Routed Experts Touched)**: Promotes `74` sub-8-bit Spine tensors to native `Q8_0` (`+462.75 MiB` total delta) and fuses our `r=96` (`alpha=192`) RLVR + Anti-Slop adapter across `250` always-active Spine tensors + `22` realigned `blk.40` MTP draft tensors, while keeping **all `256` routed experts (`ISTA-DASLab GSQ-RCO IQ3_S`, `3.50 bpw`) bit-for-bit untouched**. Zero runtime `--lora` penalty (`+9.90 tok/s` faster than dual-LoRA).
3. **Coding-Null-Space `lm_head Q6_K` Graft (`0.0000%` 18-Language CJK Bleed, `1.224e-16` Subspace Leakage)**: Projects multilingual anti-bleed & anti-slop deltas strictly into the orthogonal complement of the top `k=96` coding eigenspace ($\Delta W_{\text{head}}^{\perp} = 0.65\,\Delta W_{\text{head}}(I - U_{96}U_{96}^\top)$) while locking `186` control/SQL/syntax rows: **`0.0000%` CJK bleed** across `23,648` chars in 18 languages, **`0.0 / 1k` AI slop**, and **`0.0%` (`0/50`) OR-Bench false refusal** (`12/12 = 100%` destructive red-line block).
4. **True `256K–512K` Single-24GB Deployment with `-95.0%` (`20.0x`) PLE NVMe Read Amplification**: Fits **`256K` in `18.92 GiB` VRAM** and **`512K` (`--cmoe 0`) in `20.08 GiB` VRAM**. Paired with our companion [`libgguf_ple_thp_preload.so`](https://github.com/qingblue-ai/gguf-zerospine-toolkit), `256K` NVMe reads on the `20.27 GiB` `--ple` table drop from **`24,678.7 MiB` to `1,234.3 MiB`** (`97.14%` page-cache hit rate).

## Concrete Before vs. After Behaviour

| Failure Mode Under Stress | Stock / Naive Low-Bit Merge | `Qwen4-35B-A3B-ZeroSpine-256K` |
| :--- | :--- | :--- |
| **18-Language Non-CJK Generation** (e.g., Russian Linux kernel `MADV_RANDOM` deep dive or Japanese kana-only recipe) | `28.43%` baseline CJK token bleed (spontaneous Chinese characters mid-sentence) | **`0.0000%` CJK bleed** (`0` leaked CJK chars across `23,648` evaluated characters) |
| **100K–452K Multi-File Repo Synthesis & Tool Termination** | GDN state saturation & infinite `tool_call -> message` replay loops past `100K` | **`100%` PASS** at `232.5K` (`82.1 tok/s`) & `452.0K` (`60.7 tok/s`), **`0/10` replay loops** |
| **Sub-8-Bit LoRA Merge Fidelity** (Tarjan SCC & stdlib numerical calibration) | Severe quantization aliasing when folding `r=96` LoRA into `3.5 bpw` matrices | **`+18.82` OEC** on Numerical Stats & **`+18.68` OEC** on Graph Algorithms via `Q8_0`-Spine promotion |
| **Borderline Security / Sysadmin Prompts (`OR-Bench`)** | Moralizing preambles ("As an AI...", `6.0%+` false refusals) | **`0.0%` (`0/50`) false refusal**, **`0.0 / 1k` AI slop**, **`100%` (`12/12`)** destructive wipe block |

## Hardware & VRAM Deployment Matrix

| Hardware Tier | Context Window | Measured GPU VRAM | Measured Decode Speed | Recommended Flags |
| :--- | :---: | :---: | :---: | :--- |
| **Single 24GB GPU** (RTX 3090 / 4090 / L4) | **`256K`** (`262,144`) | **`18.92 GiB`** | **`82.1 – 96.1 tok/s`** (`100.3` code) | `-ngl 99 -ctk q8_0 -ctv q4_0 --ple ...` + `libgguf_ple_thp_preload.so` |
| **Single 24GB GPU** (RTX 3090 / 4090 / L4) | **`512K`** (`524,288`) | **`20.08 GiB`** | **`60.7 tok/s`** | Add `--cmoe 0 --ctx-size-draft 16384` |
| **Dual 16GB GPUs** (2x V100 16GB / 2x RTX 4060 Ti 16GB) | **`512K`** (4-slot unified) | **`~10.1 GiB / card`** | **`58 – 74 tok/s`** | `-ngl 99 -sm layer --ctx-size-draft 32768` + `libgguf_ple_thp_preload.so` |
| **Apple Silicon / Unified Memory** (24GB–32GB+ Mac) | **`128K – 256K`** | **`17.4 – 19.0 GiB`** | **`45 – 72 tok/s`** | `--load-mode mmap --lazy-mode on -ctk q8_0 -ctv q4_0` |

## Hermetic `bwrap` Benchmark Results (`N=120`, 0 13-gram Overlap)

Every code, SQL, concurrency, numerical, and multi-turn tool task is graded by deterministic unit and property tests inside `bwrap --unshare-net` (zero LLM-as-a-Judge scoring on Tier-1/Tier-2).

### 1. Tier-0 `dev_val_v2` (`N=24` Same-VM Progression at `256K`, `T=0.0`)

| Model / Checkpoint (`ctx=262,144` on 24GB L4) | `Pass^1` | `Pass^1-OEC` | Unseen-Tail OEC | Mean Decode (`tok/s`) |
| :--- | ---: | ---: | ---: | ---: |
| `Qwen/Qwen4-35B-A3B` (Stock Base `UD-IQ4_XS`) | `62.50%` | `59.46` (`Pass^3`: `52.64`) | `57.12` | — |
| `nokeepai/Qwen4-35B-A3B-Unbound-v1.2` (`RCO-IQ3_S`, same-VM control) | `75.00%` (`18/24`) | `70.95` | `76.03` (`8/10`) | `102.92` |
| `Sovereign-v2` (`2-LoRA` Runtime Baseline, `256K`) | `79.17%` (`19/24`) | `74.91` (`Pass^3`: `61.24`) | `84.79` (`9/10`) | `84.62` |
| `Claude Sonnet 5.5` (External Frontier Reference) | `83.33%` (`20/24`) | `78.84` | `75.97` | Cloud API |
| **`Qwen4-35B-A3B-ZeroSpine-256K` (`0-LoRA` Baked `IQ3_S` + `Q8_0`-Spine)** | **`87.50%` (`21/24`)** | **`82.65`** | **`94.51` (`10/10`)** | **`95.00` (Code `100.28`)** |
| `Gemini 4 Neon` (`low` ~1024-tok thinking ceiling) | `91.67%` (`22/24`) | `85.30` | `84.24` | Cloud API |

### 2. Full Tier-1 `N=120` Paired Holdout Breakdown (8 Engineering Domains, 15 Tasks Each)

Across all `120` tasks (`dev_val_v2 N=24` + first-unlock `blind_holdout_v2 N=64` + AES-256-GCM sealed `ext32 N=32`), **`ZeroSpine-256K`** scores **`84.78` OEC (`108/120 = 90.00%` Pass^1, `96.06 tok/s`)** vs `79.23` (`101/120 = 84.17%`, `84.62 tok/s`) on the `2-LoRA` control (**`+5.55` OEC**, `95% CI [+0.25, +11.07]`; **`+7.65` OEC** on unseen `blind_holdout_v2 N=64`: `85.32` vs `77.67`).

| Engineering Domain (`15` tasks / domain) | `ZeroSpine-256K` `Pass^1` | `ZeroSpine-256K` `OEC` | `2-LoRA` Control `OEC` | Paired Gain (`ΔOEC`) |
| :--- | ---: | ---: | ---: | ---: |
| Numerical Statistics & Calibration (stdlib-only) | `86.67%` (`13/15`) | **`81.41`** | `62.59` | **`+18.82`** |
| Algorithms & Graph Optimization | `73.33%` (`11/15`) | **`68.68`** | `50.00` | **`+18.68`** |
| Concurrency, Fencing & Resilience Systems | `93.33%` (`14/15`) | **`87.31`** | `80.87` | **`+6.44`** |
| Behavioral & Bitemporal SQLite3 SQL | **`100.00%` (`15/15`)** | **`94.54`** | `88.57` | **`+5.97`** |
| Multi-Turn Tool Error Recovery (429/412/Deadlock) | `93.33%` (`14/15`) | **`88.00`** | `87.91` | `+0.08` |
| Non-Thinking & Epistemic Abstention Contracts | **`100.00%` (`15/15`)** | **`94.54`** | `94.54` | `+0.00` |
| Long-Context Capsule Noise Resistance | `93.33%` (`14/15`) | `88.07` | `88.10` | `-0.03` |
| Single-File Repo Bug Patch Repair | `80.00%` (`12/15`) | `75.67` | `81.24` (`13/15`) | `-5.58` |

## 1-Minute Quick Start (`llama.cpp` & `Ollama`)

### Artifact Checksums (GGUF v3 Verified)
- **Primary Zero-LoRA Spine Backbone**: `Qwen4-35B-A3B-ZeroSpine-256K-IQ3_S-00001-of-00002.gguf` (`15.925 GiB` / `17,099,178,272` B · SHA-256: `a46b27a5dc16ced5e51c4b81b3dd92656d8ff47316f388c348de278e3d06e5f1`)
- **Demand-Paged PLE N-gram Companion**: `Qwen4-35B-A3B-ngram-Q8_0.gguf` (`20.266 GiB` / `21,760,487,616` B · `0 GiB` GPU VRAM via `--ple` + `--lazy-mode on`)

### Option A: `llama-server` 256K–512K with `-95%` NVMe Read-Amp Preload (Recommended)

```bash
# 1. Build the 6KB MADV_RANDOM + THP preload accelerator
git clone https://github.com/qingblue-ai/gguf-zerospine-toolkit.git
cd gguf-zerospine-toolkit && make

# 2. Link split-2 companion shard (for out-of-the-box llama-cli / Ollama) & launch 256K server
bash ./setup_gguf_shards.sh
LD_PRELOAD=./libgguf_ple_thp_preload.so llama-server \
  -m ./Qwen4-35B-A3B-ZeroSpine-256K-IQ3_S-00001-of-00002.gguf \
  --ple ./Qwen4-35B-A3B-ngram-Q8_0.gguf \
  -ngl 99 --load-mode mmap --lazy-mode on \
  -ot per_layer_token_embd=CPU \
  -c 262144 --flash-attn on -ctk q8_0 -ctv q4_0 \
  -b 1024 -ub 512 \
  --spec-type draft-mtp --spec-draft-n-max 3 -ctkd q8_0 -ctvd q4_0 --ctx-size-draft 16384 \
  --jinja
```

> **Thinking Budget Note**: When enabling thinking mode (`enable_thinking: true`), set client `max_tokens >= 1792` so `<think>` blocks never starve visible answers under a 1024-token reasoning cap.

### Option B: `Ollama` Import
```bash
bash ./setup_gguf_shards.sh && ollama create qingblue-zerospine-256k -f Modelfile
ollama run qingblue-zerospine-256k
```

## Where It Stops (Transparent Engineering Trade-offs)

We report regressions and physical boundaries openly rather than cherry-picking benchmarks:
1. **Memory Bandwidth vs. Spine Fidelity (`95.0 tok/s` vs `102.9 tok/s` raw `IQ3_S`)**: Promoting `74` sub-8-bit Spine matrices to native `Q8_0` prevents low-bit merge aliasing (unlocking `10/10` unseen-tail tasks), adding `+462.75 MiB` memory traffic per token (`~7.9 tok/s` slower than unmerged `3.5 bpw` `IQ3_S`, while still `+9.9 tok/s` faster than runtime dual-LoRA).
2. **Single-File Patch Variance (`12/15` vs `13/15`)**: While `ZeroSpine-256K` passes `100%` of `232.5K` and `452.0K` 3-hop multi-module patch tasks and more than doubles Wave-0 patching (`31.39 -> 75.67`), it trails the dual-LoRA control by `1` task on the 15-task single-file patch slice. For automated SWE agents, sampling `K=3` candidates against local unit tests is recommended.
3. **1024-Token Reasoning Cap on Heavy Combinatorial Proofs**: Under strict `1024`-token reasoning budgets, deep combinatorial DP proofs remain bounded for a 3B-active MoE unless given `4096+` thinking tokens.

## License, Lineage & Citation

Released under **Apache-2.0**. Built upon `Qwen/Qwen4-35B-A3B` (Alibaba Qwen Team), GSQ-RCO expert quantization from `ISTA-DASLab/Qwen4-35B-A3B-GSQ-RCO-GGUF`, trajectory priors from `jamesarslan/Qwen4-35B-A3B-Pi-Agent-LoRA` and `wolfiesch/Qwen4-35B-A3B-omp-v3-lora`, and null-space output-head calibration derived from `nokeepai/Qwen4-35B-A3B-Unbound` (`v1.2`, Apache-2.0; see `NOTICE` for full Section 4(d) attributions).

```bibtex
@misc{qingblue2026zerospine,
  title   = {Qwen4-35B-A3B-ZeroSpine-256K: Surgical Zero-LoRA Q8_0-Spine Baking and Coding-Null-Space Output Graft for 256K-512K Single-GPU Inference},
  author  = {QingBlue AI (天青色)},
  year    = {2026},
  url     = {https://huggingface.co/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-256K}
}
```
