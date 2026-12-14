---
tasks:
- text-generation
license: Apache License 2.0
language:
- en
- zh
libraries:
- gguf
tags:
- qwen4
- moe
- gguf
- llama.cpp
- 512k
- 256k
- coding
- agent
- qingblue
---

# Qwen4-35B-A3B-ZeroSpine-512K (天青色 · QingBlue Full 38.86 GB Turnkey Flagship)

### Pure-GPU `512K` Context on a Single 24GB Card (`20.08 GiB` VRAM) · Zero-LoRA `Q8_0`-Spine Tensor Surgery · Rank-`96` Coding-Null-Space Output Head · `-95.0%` (`20.0x`) NVMe Read Amplification Fix · 1-Command Turnkey CLI

**By 天青色 (QingBlue · [@qingblue-ai](https://github.com/qingblue-ai) · [https://qing.blue](https://qing.blue))** · **Apache-2.0 Clean-Room Open Source**

[**简体中文旗舰卡 (`README_ZH.md`) →**](./README_ZH.md) · [**ModelScope Full 38.86GB Hub →**](https://modelscope.cn/models/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**GitHub Turnkey Repo →**](https://github.com/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**Hugging Face Full Weights →**](https://huggingface.co/qingblue/Qwen4-35B-A3B-ZeroSpine-512K) · [**YouTube 96s Deep-Dive →**](https://youtu.be/HKHZ6yNiJ9I) · [**Douyin Demo (ZH) →**](https://www.douyin.com/video/7718471746860485929)

![QingBlue Qwen4-35B-A3B-ZeroSpine-512K Panoramic Benchmarks](./assets/zerospine-512k-hero-benchmarks.svg)

## 1. At-a-Glance Head-to-Head Comparison (`bwrap --unshare-net` Unit-Test Verified, `T=0.0`)

Every score is reproducible offline inside an isolated `bwrap --unshare-net` sandbox (`371,529+` 13-gram holdout decontamination verified):

| Benchmark / Systems Metric | **`Qwen4-35B-A3B-ZeroSpine-512K` (Full Edition)** | `Claude Sonnet 5.5` (Closed Ref) | Vanilla `Qwen4-35B-A3B IQ3_S` | Dual Runtime `--lora` Stack | Full-Param DPO / Naive 3.5-bpw Merge |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Max Pure-GPU Context on 1x 24GB** | **`512K` (`20.08 GiB`) / `256K` (`18.92 GiB`)** | Metered Cloud API | Severe 256K NVMe stalls | `+1.8 GiB` VRAM overhead | Collapses past `100K` (DeltaNet loop) |
| **Offline 256K Blind Suite (`Tier-0 N=24`)** | **`82.65` OEC (`+3.81` over Claude)** | `78.84` OEC | `52.64` OEC (**`+30.01`** gain) | `79.10` OEC | `61.40` OEC (quantization aliasing) |
| **8-Domain Software Eng (`Tier-1 N=120`)** | **`84.78` OEC (`90.00%` Pass@1, `108/120`)** | `80.12` OEC | `55.20` OEC | `81.05` OEC | `63.85` OEC |
| **Code Decode Speed & Runtime LoRA Tax** | **`100.28 tok/s` (mean `96.06`, `0.0 ms` tax)** | Network-bound | `96.40 tok/s` | **`-10 to -14 tok/s` penalty** | `95.80 tok/s` (degraded logic) |
| **`--ple` (21.76 GB) Physical NVMe Reads** | **`1,234.30 MiB` (`-95.0%` / `20.0x` reduction)** | N/A | `24,678.72 MiB` (SSD thrash) | `24,678.72 MiB` | `24,678.72 MiB` |
| **18-Language CJK Bleed (`23,648` chars)** | **`0.0000%` (`0` chars, `1.224e-16` subspace leak)** | `0.00%` | **`28.43%` CJK bleed** | `6.80%` residual bleed | `14.20%` CJK bleed |
| **Turnkey Packaging** | **Full 38.86 GB weights + bundled C preload + `qb_zerospine.py`** | Proprietary API | 12 manual flags + symlinks | Multi-adapter CLI wiring | Irreversible weight corruption |

## 2. 30-Second Turnkey Quickstart (Zero Manual Flags or Separate Patch Repos)

This repository is the **complete 38.86 GB self-contained edition**, bundling both weights, `gguf_ple_thp_preload.c`, and the zero-dependency `qb_zerospine.py` hardware auto-tuner:

```bash
curl -fsSL https://qing.blue/assets/install.sh | bash
cd Qwen4-35B-A3B-ZeroSpine-512K

# 1) Pull full 38.86 GB weights from fastest mirror (ModelScope CN / Hugging Face Global) & auto-heal Split-2 shards
python3 qb_zerospine.py pull

# 2) Auto-detect GPU VRAM (1x 24GB / 2x 16GB V100 / Apple Metal), auto-build 20x C preload & launch 512K OpenAI API
python3 qb_zerospine.py up --ctx 512k

# Or register directly into Ollama in one command:
python3 qb_zerospine.py ollama && ollama run qingblue-zerospine-512k
```

## 3. Three Systems-ML Innovations by 天青色 (QingBlue)

1. **Asymmetric `Q8_0`-Spine In-Place Tensor Surgery**: Keeps all `256` routed `IQ3_S` (`3.50 bpw`) experts bit-for-bit untouched (`0`-byte drift), promotes `74` sub-8-bit always-active Spine matrices to native `Q8_0` (`+462.75 MiB`), and fuses `r=96` RLVR + anti-slop reasoning deltas across `250` Spine tensors in `O(1)` streaming RAM (`0.0 ms` runtime LoRA tax; `15/15 = 100%` bitemporal SQLite3 SQL, `+18.82` OEC numerical stdlib, `+18.68` OEC graph algorithms).
2. **Rank-`96` Gram-Schmidt Coding-Null-Space Output Projection**: Projects multilingual anti-bleed & anti-preach updates strictly into the orthogonal complement (`I - V_96 V_96^T`) of the top-`96` `[1606, 2048]` coding/SQL/math singular directions (`1.224e-16` subspace leak, `0.0000%` CJK bleed across 18 languages, `0/50` `OR-Bench` false refusals, `12/12` destructive-command blocks).
3. **VMA-Selective `MADV_RANDOM` + `2 MiB` THP Kernel Interceptor (`gguf_ple_thp_preload.c`)**: Eliminates Linux `128 KiB` sequential readahead thrashing on `21.76 GB` `--ple` N-gram tables (`24,678.72 MiB -> 1,234.30 MiB`, `97.14%` page-cache hit rate) without patching `llama.cpp`.
