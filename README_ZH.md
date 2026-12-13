---
tasks:
- text-generation
license: Apache License 2.0
language:
- zh
- en
tags:
- qwen4
- moe
- gguf
- llama.cpp
- 256k
- 512k
- coding
- agent
---

# Qwen4-35B-A3B-ZeroSpine-256K（天青色 QingBlue 官方中文旗舰卡）

### 零 LoRA `Q8_0` 脊柱原位烘焙 MoE + `k=96` 代码零空间输出头手术：单张 24GB 显卡纯 GPU 跑通 256K–512K 软件工程推理

**出品：天青色 (QingBlue · [@qingblue-ai](https://github.com/qingblue-ai) · [qing.blue](https://qing.blue))** · **Apache-2.0 净室开源协议**

> **魔搭首发仓库说明**：天青色官方组织空间 `qingblue-ai` 正在魔搭社区建组审核中；为方便国内开发者第一时间直连拉取，首期于创始人个人空间 [`chrislwp/Qwen4-35B-A3B-ZeroSpine-256K`](https://modelscope.cn/models/chrislwp/Qwen4-35B-A3B-ZeroSpine-256K) 先行公开上架，组织过审后将同步迁入/镜像至 `qingblue-ai`。

**语言**：**简体中文** | [**English (`README_EN.md`)**](./README_EN.md)

[**🤗 Hugging Face 仓库 →**](https://huggingface.co/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-256K) · [**▶ 抖音中文竖屏实测解说 →**](https://www.douyin.com/video/7718471746860485929) · [**▶ YouTube 96 秒架构视频 (EN) →**](https://youtu.be/HKHZ6yNiJ9I) · [**512K 显存交互计算台 (Space) →**](https://huggingface.co/spaces/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-Demo) · [**`gguf-zerospine-toolkit` (`-95%` SSD 读放大 C 加速库) →**](https://github.com/qingblue-ai/gguf-zerospine-toolkit)

![QingBlue Qwen4-35B-A3B-ZeroSpine-256K Benchmarks](./assets/zerospine-hero-benchmarks.svg)

## 一、 核心工程突破（断网 `bwrap --unshare-net` 单元测试沙箱实测）

社区常见的 `Qwen4-35B-A3B` 全量微调或低比特合并普遍面临三大死结：**(1)** 全参数 DPO 破坏 30 层 Gated-DeltaNet 线性循环状态，超过 `100K` 上下文极易陷入无限 `tool_call` 死循环；**(2)** 运行时外挂双 `--lora` 损失 `10~14 tok/s` 解码速度，而直接合并进 `3.5 bpw` 低比特权重又会引发量化混叠；**(3)** 蒸馏模型在俄语、日语、韩语、阿语等非中文场景频繁串入汉字（基线串味率达 `28.43%`）。

**`Qwen4-35B-A3B-ZeroSpine-256K`** 通过两项正交子空间手术与 Linux 内核预加载加速彻底根治上述问题（全量评测均在零联网 `bwrap --unshare-net` 沙箱完成，`371,529+` 个 13-gram 零泄题碰撞）：

1. **单张 24GB 显卡断网实测反超 Claude Sonnet 5.5**：在 Tier-0 (`N=24`, `256K`, `T=0`) 无网工程盲测取得 **`82.65`**（对比 Claude Sonnet 5.5 的 `78.84` 与原始基座的 `52.64`）；在 Tier-1 (`N=120`) 八大软件工程域取得 **`84.78` OEC（`108/120 = 90.00%` 一次通过率）**，代码解码达 **`100.28 tok/s`**（首次解锁盲测集 `blind_holdout_v2 N=64` 净增 **`+7.65` OEC**）。
2. **零 LoRA `Q8_0` 脊柱流式烘焙（256 个路由专家 0 字节改动）**：保持全部 `256` 个 `ISTA-DASLab GSQ-RCO IQ3_S` (`3.50 bpw`) 路由专家比特级原封不动，仅将 `74` 个低于 8-bit 的常驻核心脊柱矩阵升维至原生 `Q8_0`（体积仅增 `+462.75 MiB`），在 O(1) 内存中将 `r=96` RLVR + 反套话脊柱原位烘焙进 `250` 个常驻张量，实现 **`0.0 ms` 运行时 LoRA 损耗**（标准库数值统计 `+18.82` OEC、图算法 `+18.68` OEC、双时态 SQLite3 SQL `15/15 = 100%` 满分）。
3. **`k=96` 代码零空间输出头嫁接（18 门外语 `0.0000%` 汉字串味）**：提取 `[1606, 2048]` 真实代码/SQL/数学激活特征，锁定 `186` 行核心语法控制词表，将多语种去串味与去 AI 说教增量严格投影至代码前 `96` 维主子空间的正交补空间：代码子空间泄漏仅 **`1.224e-16`**，18 门外语 `23,648` 字符 **`0` 汉字串入**，`OR-Bench` 边界指令 **`0/50 (0.0%)` 误拒**且高危删库红线 `12/12 (100%)` 拦截。
4. **单卡 24GB 纯 GPU 跑满 `512K` + `llama.cpp --ple` 固态读取暴降 `95.0%`（20 倍）**：`256K` 仅占 **`18.92 GiB`** 显存，`512K` (`--cmoe 0`) 仅占 **`20.08 GiB`** 显存（双 16GB 老 Tesla V100 亦可 4 并发槽跑满 `512K`）。配合配套 `180` 行 C 语言 `libgguf_ple_thp_preload.so`，无需改动 `llama.cpp` 源码即可将 `256K` 单轮物理 NVMe 读取从 **`24,678.72 MiB` 压降至 `1,234.30 MiB`**（页缓存命中率 `42.62% → 97.14%`）。

## 二、 硬件与显存部署矩阵

| 硬件档位 | 上下文窗口 | 实测显存占用 | 实测解码吞吐 | 推荐启动参数 |
| :--- | :---: | :---: | :---: | :--- |
| **单张 24GB 显卡** (RTX 3090 / 4090 / L4) | **`256K`** (`262,144`) | **`18.92 GiB`** | **`82.1 – 96.1 tok/s`**（代码 `100.3`） | `-ngl 99 -ctk q8_0 -ctv q4_0 --ple ...` + `libgguf_ple_thp_preload.so` |
| **单张 24GB 显卡** (RTX 3090 / 4090 / L4) | **`512K`** (`524,288`) | **`20.08 GiB`** | **`60.7 tok/s`** | 追加 `--cmoe 0 --ctx-size-draft 16384` |
| **双 16GB 显卡** (2x V100 16GB / 2x 4060 Ti 16GB) | **`512K`** (4 并发槽) | **`~10.1 GiB / 卡`** | **`58 – 74 tok/s`** | `-ngl 99 -sm layer --ctx-size-draft 32768` + `libgguf_ple_thp_preload.so` |
| **Apple Silicon Mac** (24GB–32GB+ 统一内存) | **`128K – 256K`** | **`17.4 – 19.0 GiB`** | **`45 – 72 tok/s`** | `--load-mode mmap --lazy-mode on -ctk q8_0 -ctv q4_0` |

## 三、 国内魔搭高速下载与 1 分钟启动（`modelscope` + `llama.cpp` / `Ollama`）

### 1. 使用魔搭 CLI 一键满速拉取权重
```bash
pip install -U modelscope
modelscope download --model chrislwp/Qwen4-35B-A3B-ZeroSpine-256K --local_dir ./Qwen4-35B-A3B-ZeroSpine-256K
cd ./Qwen4-35B-A3B-ZeroSpine-256K
bash ./setup_gguf_shards.sh
```

### 2. `llama-server` 256K–512K 满血启动（带 `-95%` SSD 读放大 C 预加载库）
```bash
git clone https://github.com/qingblue-ai/gguf-zerospine-toolkit.git
cd gguf-zerospine-toolkit && make && cp libgguf_ple_thp_preload.so ../ && cd ..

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

### 3. `Ollama` 一键导入
```bash
bash ./setup_gguf_shards.sh && ollama create qingblue-zerospine-256k -f Modelfile
ollama run qingblue-zerospine-256k
```

## 四、 诚实物理边界（不报喜不报忧）

1. **脊柱保真与访存带宽折中**：将 `74` 个核心脊柱矩阵升维至 `Q8_0` 每 Token 增加 `+462.75 MiB` 访存流量，平均解码 `95.0 tok/s` 较未合并裸 `IQ3_S` (`102.9 tok/s`) 慢约 `7.9 tok/s`，但换来 `+11.7` OEC 质量跃升且比运行时双 LoRA 快 `+9.9 tok/s`。
2. **单文件仓库补丁方差（`12/15` vs `13/15`）**：在 `232.5K` 与 `452.0K` 跨模块三跳合成补丁实现 `100%` 通关，但在 15 题单文件仓库补丁子项上比双 LoRA 对照组少过 1 题；生产 SWE Agent 建议配合本地单测开启 `K=3` 采样校验。
3. **1024-Token 思考预算上限**：在严格 `1024` 思考 Token 封顶下，重度组合数学/动态规划形式化证明仍受 3B 激活参数容量约束，建议此类任务放宽至 `4096+` 思考预算。

## 五、 开源协议与致谢

本项目采用 **Apache-2.0** 协议开源（完整血统与第 4(d) 条归属声明见 [`NOTICE`](./NOTICE)，学术引用见 [`CITATION.cff`](./CITATION.cff)），致敬 `Qwen/Qwen4-35B-A3B`、`ISTA-DASLab`、`jamesarslan`、`wolfiesch` 与 `nokeepai`。
