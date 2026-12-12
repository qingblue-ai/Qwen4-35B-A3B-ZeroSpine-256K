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
  - anti-slop
  - null-space
---

# Qwen4-35B-A3B-ZeroSpine-256K (by 青蓝 QingBlue · @qingblue-ai)

- **Author / Lab**: **青蓝 (QingBlue)** · [https://qing.blue](https://qing.blue)
- **Hugging Face**: [`qingblue-ai/Qwen4-35B-A3B-ZeroSpine-256K`](https://huggingface.co/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-256K)
- **ModelScope (魔搭)**: [`qingblue-ai/Qwen4-35B-A3B-ZeroSpine-256K`](https://modelscope.cn/models/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-256K)
- **GitHub Toolkit**: [`qingblue-ai/gguf-zerospine-toolkit`](https://github.com/qingblue-ai/gguf-zerospine-toolkit)

**Zero-runtime-overhead `Q8_0`-Spine baked MoE + `k=96` coding-null-space `lm_head` graft for 256K–512K single-24GB-GPU / Dual-V100 engineering.**

Evaluated in a network-isolated `bwrap --unshare-net` executable sandbox across `120` engineering tasks (`3` disjoint shards, `0` 13-gram collisions across `371,529+` n-grams):
- **Tier-1 `N=120` Total**: **`84.78` OEC (`108/120 = 90.00%` Pass^1, `96.06 tok/s`)** vs `79.23` (`101/120 = 84.17%`, `84.62 tok/s`) on the 2-LoRA baseline (`+5.55` OEC, `95% CI [+0.25, +11.07]`; **`+7.65` OEC** on first-unlock `blind_holdout_v2 N=64`).
- **Tier-0 `N=24` Same-VM Progression (`256K`, `T=0.0`)**: Stock Base `59.46` -> Unbound v1.2 `RCO-IQ3_S` `70.95` (`18/24`) -> **`ZeroSpine-256K` `82.65` (`21/24`, unseen-tail `10/10`)**.
- **Zero-Bleed & Zero-Loop Hygiene**: **`0.0000%` CJK bleed** across `23,648` chars in 18 non-CJK languages (`leakage = 1.224e-16`), **`0.0 / 1k` AI slop**, **`0.0%` (`0/50`) OR-Bench over-refusal**, **`100%` (`12/12`) destructive red-line block**, and **`0` tool replay loops** beyond `100K–175K` context.
- **256K & 512K Pure-GPU (`cmoe=0`)**: Passes `232.5K` (`18.92 GiB` VRAM) and `452.0K` (`20.08 GiB` VRAM on 24GB L4) 3-hop repository synthesis in `bwrap`.

See `NOTICE` for full Apache-2.0 Section 4(d) attributions (`Qwen/Qwen4-35B-A3B`, `ISTA-DASLab/Qwen4-35B-A3B-GSQ-RCO-GGUF`, `jamesarslan/Qwen4-35B-A3B-Pi-Agent-LoRA`, `wolfiesch/Qwen4-35B-A3B-omp-v3-lora`, `nokeepai/Qwen4-35B-A3B-Unbound`).
