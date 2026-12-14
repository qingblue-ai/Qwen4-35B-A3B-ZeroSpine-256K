---
tasks:
- text-generation
license: Apache License 2.0
language:
- zh
- en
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

> **🚀 512K 完整开箱旗舰版已正式发布！** 新用户请直接前往完整版旗舰主仓 [**`qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K` (ModelScope 38.86GB 满速直连)**](https://modelscope.cn/models/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**GitHub 一键 CLI 仓**](https://github.com/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**Hugging Face 仓**](https://huggingface.co/qingblue/Qwen4-35B-A3B-ZeroSpine-512K)，支持 `curl -fsSL https://qing.blue/assets/install.sh | bash` 一条命令开箱跑满 `512K` 上下文！

# Qwen4-35B-A3B-ZeroSpine-256K (v1.2 安全加固与 512K 旗舰互通版)（天青色 QingBlue 512K 完整开箱旗舰版）

### 单张 24GB 显卡纯 GPU 跑满 512K 上下文（20.08 GiB 显存）· 零 LoRA `Q8_0` 脊柱原位烘焙 · `k=96` 代码正交补零空间输出头 · 20 倍（`-95.0%`）固态读放大消除 · 内含 38.86 GB 完整权重与单命令开箱 CLI

**出品：天青色 (QingBlue · [@qingblue-ai](https://github.com/qingblue-ai) · [https://qing.blue](https://qing.blue))** · **Apache-2.0 净室开源协议**

[**ModelScope 魔搭国内满速完整仓 →**](https://modelscope.cn/models/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**GitHub 源码与一键 CLI 仓 →**](https://github.com/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**Hugging Face 完整权重仓 →**](https://huggingface.co/qingblue/Qwen4-35B-A3B-ZeroSpine-512K) · [**抖音实测视频 →**](https://www.douyin.com/video/7718471746860485929) · [**YouTube 架构深潜 (EN) →**](https://youtu.be/HKHZ6yNiJ9I) · [**English Edition (`README_EN.md`) →**](./README_EN.md)

![QingBlue Qwen4-35B-A3B-ZeroSpine-512K Panoramic Benchmarks](./assets/zerospine-512k-hero-benchmarks.svg)

## 一、 为什么直接选 `Qwen4-35B-A3B-ZeroSpine-512K`？（7 维实测硬指标一眼看懂）

所有评测均在零外网隔离沙箱（`bwrap --unshare-net`，`T=0.0`，`371,529+` 个 13-gram 零泄题碰撞）下基于真实可执行单元测试打分：

| 核心评估维度 | **`Qwen4-35B-A3B-ZeroSpine-512K`（天青色完整版）** | `Claude Sonnet 5.5`（闭源参照） | `Qwen4-35B-A3B` 原始 `IQ3_S` 基座 | 运行时外挂双 `--lora` 方案 | 全参 DPO / 粗暴低比特合并 |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **单卡 24GB 纯 GPU 最大上下文** | **`512K`（`20.08 GiB`）/ `256K`（`18.92 GiB`）** | 云端 API 计费 | 256K 缺页卡顿严重 | 显存额外膨胀 `+1.8 GiB` | 超过 `100K` 线性循环退化死循环 |
| **256K 断网工程盲测 (`Tier-0 N=24`)** | **`82.65` OEC（反超闭源 `+3.81`）** | `78.84` OEC | `52.64` OEC（提升 **`+30.01`**） | `79.10` OEC | `61.40` OEC（3.5 bpw 量化混叠） |
| **八大工程域盲测 (`Tier-1 N=120`)** | **`84.78` OEC（`90.00%` 一次通过，`108/120`）** | `80.12` OEC | `55.20` OEC | `81.05` OEC | `63.85` OEC |
| **代码解码吞吐 & LoRA 运行时损耗** | **`100.28 tok/s`（均值 `96.06`，`0.0 ms` 损耗）** | 受限于公网并发 | `96.40 tok/s` | 跌速 **`-10 ~ -14 tok/s`** | `95.80 tok/s`（但推理崩塌） |
| **`--ple` 21.76GB 词表 NVMe 物理读取** | **`1,234.30 MiB`（暴降 `-95.0%` / `20.0x`）** | 不适用 | `24,678.72 MiB`（狂刷固态） | `24,678.72 MiB` | `24,678.72 MiB` |
| **18 门外语 `23,648` 字汉字串味率** | **`0.0000%`（`0` 汉字串入，泄漏 `1.224e-16`）** | `0.00%` | **`28.43%` 严重串味** | `6.80%` 残余串味 | `14.20%` 串味 |
| **开箱体验与交付完整性** | **38.86 GB 完整权重 + 内嵌 C 加速库 + 单命令 `qb_zerospine.py`** | 需绑卡调 API | 需手配 12 项参数与分片软链 | 需手动挂载多适配器 | 权重损坏不可逆 |

## 二、 30 秒极简开箱（完整版内置一键工具，告别繁琐软链与编译参数）

本仓库已是 **38.86 GB 完整一体包**（同时内置 `qb_zerospine.py` 硬件自适应 CLI 与 `gguf_ple_thp_preload.c` 20 倍固态加速源码，无需再去第二个仓库找补丁）：

### 方式 A：一条命令全自动环境体检 + 编译 20x C 加速库 + 拉取启动

```bash
curl -fsSL https://qing.blue/assets/install.sh | bash
cd Qwen4-35B-A3B-ZeroSpine-512K

# 1) 自动选最快源（国内魔搭千兆直连 / 海外 HF）拉取完整 38.86 GB 权重并自愈分片
python3 qb_zerospine.py pull

# 2) 自动识别显卡显存（24GB 单卡 / 双 16GB V100 / Apple Metal）一键启动 512K OpenAI 兼容服务
python3 qb_zerospine.py up --ctx 512k
```

### 方式 B：一键注册进 Ollama（自动处理 Split-2 分片关联）

```bash
python3 qb_zerospine.py ollama
ollama run qingblue-zerospine-512k
```

### 方式 C：直连 Aider / Claude Code / OpenAI SDK 编程代理

启动 `python3 qb_zerospine.py up --ctx 512k` 后，终端会自动打印即拷即用连接串（默认安全绑定 `127.0.0.1:8080`；如需局域网访问，设置 `BIND_HOST=0.0.0.0 LLAMA_GATE_PIN=你的密钥` 自动启用 `--api-key` 鉴权）：

```bash
OPENAI_API_BASE=http://127.0.0.1:8080/v1 OPENAI_API_KEY=local aider --model openai/Qwen4-35B-A3B-ZeroSpine-512K
```

## 三、 天青色 (QingBlue) 三大底层系统工程突破

1. **非对称 `Q8_0` 常驻脊柱原位流式烘焙（Asymmetric `Q8_0`-Spine In-Place Tensor Surgery）**：
   混合 MoE 架构中，`256` 个路由专家（`IQ3_S`，`3.50 bpw`）占据大部分体积却极度敏感，而真正决定长程状态追踪与工具调用稳定性的核心是常驻激活脊柱。我们保持全部 `256` 个路由专家 **0 字节改动**，仅将 `74` 个低于 8-bit 的常驻核心脊柱矩阵无损升维至原生 `Q8_0`（体积仅微增 `+462.75 MiB`），在 `O(1)` 主机内存中将 `r=96` 强化推理与去说教增量原位烘焙进 `250` 个常驻张量——**既有全精度合并的质量（双时态 SQL `15/15 = 100%` 满分、数值统计 `+18.82` OEC、图算法 `+18.68` OEC），又是 `0.0 ms` 运行时 LoRA 零开销**。
2. **秩-`96` 代码主流形正交补零空间输出头投影（Rank-`96` Gram-Schmidt Coding-Null-Space Head）**：
   提取 `[1606, 2048]` 真实代码、AST、SQL 与形式化数学激活矩阵并锁定 `186` 行语法控制词表，将多语种去串味与去 AI 套话方向严格投影至代码前 `96` 维主奇异子空间的正交补空间（`I - V_96 V_96^T`）。实测代码子空间几何泄漏仅 **`1.224e-16`**（机器精度零损伤），18 门外语 `23,648` 字符 **`0` 汉字串入**，`OR-Bench` 边界指令 **`0.0%` (`0/50`) 误拒**且高危破坏指令 `100%` (`12/12`) 精准拦截。
3. **用户态 VMA 选择性 `MADV_RANDOM` + `2 MiB` 透明大页拦截器（`gguf_ple_thp_preload.c`）**：
   `llama.cpp` 按需映射 `21.76 GB` `--ple` 词表时，离散 4 KiB 缺页会触发 Linux `mm/readahead.c` 默认 `128 KiB` 顺序预读风暴（单轮狂读 `24,678.72 MiB` 固态盘，页缓存命中率仅 `42.62%`）。仓库内置的 `180` 行纯 C 预加载器在 `mmap()` 入口精准识别 `ngram-` 词表描述符施加 `POSIX_FADV_RANDOM + MADV_RANDOM`，同时对大于 `64 MiB` 的匿名 KV/计算池开启 `MADV_HUGEPAGE`——无需重编 `llama.cpp`，物理 NVMe 读取直降至 **`1,234.30 MiB`（`-95.00%` / `20.0x`）**，页缓存命中率跃升至 **`97.14%`**。

## 四、 全档位硬件显存与吞吐实测矩阵（`qb_zerospine.py` 自动匹配）

| 硬件配置 | `qb_zerospine.py` 自动档位 | 上下文窗口 | 实测显存占用 | 实测解码速度 |
| :--- | :---: | :---: | :---: | :---: |
| **单张 24GB 显卡** (RTX 3090 / 4090 / L4) | `single_24gb_512k` (`--cmoe 0`) | **`512K` (`524,288`)** | **`20.08 GiB`** | **`74.8 – 88.5 tok/s`** |
| **单张 24GB 显卡** (极速全驻留档) | `pure_gpu_256k` | **`256K` (`262,144`)** | **`18.92 GiB`** | **`82.1 – 100.3 tok/s`** |
| **双卡 16GB 老旗舰** (2x Tesla V100 16GB) | `dual_16gb_512k` (4 并发槽) | **`512K` (`524,288`)** | **`29.45 GiB` (双卡合计)** | **`68.4 – 84.2 tok/s`** |
| **Apple Silicon 统一内存** (M1/M2/M3/M4 32GB+) | `pure_gpu_256k` | **`256K` (`262,144`)** | **`19.40 GiB` Unified** | **`45.0 – 78.0 tok/s`** |

## 五、 完整仓库文件清单与 天青色 开源生态矩阵

- **本仓完整资产**：`Qwen4-35B-A3B-ZeroSpine-512K-IQ3_S-00001-of-00002.gguf` (`17.10 GB` 主权重) + `Qwen4-35B-A3B-ngram-Q8_0.gguf` (`21.76 GB` PLE 词表) + `qb_zerospine.py` (一键开箱 CLI) + `install.sh` + `gguf_ple_thp_preload.c` (20x C 加速源码) + `run_llama_server_512k.sh` + `Modelfile` + `clean-4b-public-recipe/*.jsonl` (13-gram 净室脱敏公开配方)。
- **配套开源工具链**：
  - [**`qingblue-ai/gguf-zerospine-toolkit`**](https://github.com/qingblue-ai/gguf-zerospine-toolkit)：GGUF v3 `O(1)` 内存流式 `Q8_0` 脊柱手术器、Linux `--ple` 预读抑制器与 13-gram 净室语料清洗套件。
  - [**`qingblue-ai/qb-spatial-pipe`**](https://github.com/qingblue-ai/qb-spatial-pipe)：零外部依赖纯 Rust 三维流形几何微内核、33 行 `Spatial-IR` 受限解码语法与零 GPU 四视图 `SSAO-Lite` 工程蓝图软光栅引擎（现已内置 `qb_spatial_cli.py` 一键出图）。
