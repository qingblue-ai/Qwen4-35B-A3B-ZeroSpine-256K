---
tasks:
- text-generation
license: Apache License 2.0
language: [zh, en]
libraries:
- gguf
tags: [qwen4, moe, gguf, llama.cpp, 512k, 256k, cortex-lite, coding, agent, qingblue]
---

> **🚀 512K 完整开箱旗舰版已正式发布！** 新用户请直接前往完整版旗舰主仓 [**`qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K` (ModelScope 38.86GB 满速直连)**](https://modelscope.cn/models/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**GitHub 一键 CLI 仓**](https://github.com/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**Hugging Face 仓**](https://huggingface.co/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K)，支持 `curl -fsSL https://qing.blue/assets/install.sh | bash` 一条命令开箱跑满 `512K` 上下文！

# Qwen4-35B-A3B-ZeroSpine-256K（QingBlue v1.3.0 安全加固与 512K 旗舰互通版）

### 可发布中央大脑 `Cortex-Lite` 零依赖推理外骨骼（算术自修 `96.88%` 反超 `Gemini 4 Neon`）· 7×24 真实生产单卡 24GB 纯 GPU 跑满 `512K`（`20.08 GiB`）与 `20x` 固态减负 · 断网硬刚反超 `Claude Sonnet 5.5`（`82.65 vs 78.84`）· 内含 38.86 GB 完整权重与 `1+14` 六段式单行本

**出品：QingBlue ([@qingblue-ai](https://github.com/qingblue-ai) · [https://qing.blue](https://qing.blue))** · **Apache-2.0 净室开源协议**

[**ModelScope 魔搭国内满速完整仓 →**](https://modelscope.cn/models/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**GitHub 源码与一键 CLI 仓 →**](https://github.com/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**Hugging Face 完整权重仓 →**](https://huggingface.co/qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K) · [**M09 中央大脑外骨骼单行本 →**](./docs/zh/M09-cortex-lite-kv-splice-exoskeleton.md) · [**1+14 六段式技术单行本 (`docs/zh/INDEX.md`) →**](./docs/zh/INDEX.md) · [**官网单行本专栏 →**](https://qing.blue/blog/monographs/) · [**抖音实测视频 →**](https://www.douyin.com/video/7718471746860485929) · [**YouTube 架构深潜 (EN) →**](https://youtu.be/HKHZ6yNiJ9I) · [**English Edition (`README_EN.md`) →**](./README_EN.md)

![QingBlue Qwen4-35B-A3B-ZeroSpine-512K Panoramic Benchmarks](./assets/zerospine-512k-hero-benchmarks.svg)

## 一、 三大核心差异与 8 维实测硬指标对决（中央大脑 · 真实生产 · 旗舰对比）

区别于仅丢出一个静态 GGUF 裸权重的常规开源发布，本版本同时交付**「可发布的中央大脑神经符号外骨骼 (`qb_cortex_lite.py`) + 7×24 多并发槽真实生产排雷内核 + 零外网 `bwrap --unshare-net`（`T=0.0`，`371,529+` 个 13-gram `0.00%` 零碰撞）真单元测试对决」**：

| 核心评估维度 | **`Qwen4-35B-A3B-ZeroSpine-512K`（QingBlue v1.3.0）** | `Claude Sonnet 5.5` / `Gemini 4 Neon` | `Qwen4-35B-A3B` 原始 `IQ3_S` 基座 | 运行时外挂双 `--lora` 方案 | 全参 DPO / 重型代理框架 |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **可发布中央大脑外骨骼 (`Cortex-Lite v1.3.1`)** | **算术 `96.88%` · `HumanEval+` `93.29%` · `LCBv6` `61.22%` (`30/49`, `Easy 100.0%`) · `RULER 512K` `100.0%` (`509.60x`)** | `Qwen4-Max` `HE+ 96.34%` / `LCBv6 89.80%` / `RULER 100.0%` · `Gemini 4 Neon` `87.50%` | 裸跑算术 `78.13%` / `RULER` `0.0%` | 无外骨骼控制层 | `15-40+` 依赖、全量重算 KV |
| **256K 断网工程盲测 (`Tier-0 N=24`)** | **`82.65` OEC（反超 `Claude Sonnet 5.5` `+3.81`）** | `Claude Sonnet 5.5` `78.84` | `52.64` OEC（暴涨 **`+30.01`**） | `79.10` OEC | `61.40` OEC（3.5 bpw 量化混叠） |
| **八大工程域盲测 (`Tier-1 N=120`)** | **`84.78` OEC（`90.00%` 一次通过，`108/120`）** | `Claude Sonnet 5.5` `80.12` | `55.20` OEC | `81.05` OEC | `63.85` OEC |
| **单卡 24GB 真实生产最大纯 GPU 上下文** | **`512K`（`20.08 GiB`）/ `256K`（`18.92 GiB`）** | 云端按词元计费 | 256K 缺页卡顿严重 | 显存额外膨胀 `+1.8 GiB` | 超过 `100K` 线性循环退化死循环 |
| **代码解码吞吐 & LoRA 运行时损耗** | **`100.28 tok/s` 常规单槽（`512K` 档 `74.8–88.5`，双 V100 多槽投机 `142.63 tok/s`，`0.0 ms` 税）** | 受限于公网并发 | `96.40 tok/s` | 跌速 **`-10 ~ -14 tok/s`** | `95.80 tok/s`（但推理崩塌） |
| **`--ple` 21.76GB 词表真实生产固态读取** | **`1,234.30 MiB`（暴降 `-95.0%` / `20.0x`，命中率 `97.14%`）** | 不适用 | `24,678.72 MiB`（狂刷固态） | `24,678.72 MiB` | `24,678.72 MiB` |
| **18 门外语 `23,648` 字汉字串味率** | **`0.0000%`（`0` 汉字串入，代码泄漏 `1.224e-16`）** | `0.00%` | **`28.43%` 严重串味** | `6.80%` 残余串味 | `14.20%` 串味 |
| **开箱交付与 `1+14` 六段式单行本** | **38.86 GB 完整权重 + `qb_cortex_lite.py` + C 加速库 + 14 篇论文级单行本（含 3 篇中央大脑闭源理论白皮书）** | 黑盒闭源 API | 需手配 12 项参数与分片软链 | 需手动挂载多适配器 | 权重损坏不可逆 |

## 二、 30 秒极简开箱（一键挂载可发布中央大脑 `Cortex-Lite` 推理外骨骼）

本仓库为 **256K LTS 向后兼容与 512K 互通版**（保留 `Qwen4-35B-A3B-ZeroSpine-256K-IQ3_S-00001-of-00002.gguf` 分片命名供存量脚本固定引用，并同步内置最新 `qb_cortex_lite.py v1.3.1`、`qb_zerospine.py`、`gguf_ple_thp_preload.c` 与 `1+14` 单行本；全新 `512K` 部署请拉取下方旗舰主仓 `qingblue-ai/Qwen4-35B-A3B-ZeroSpine-512K`）（`v1.3.0` 旗舰发行套件开箱默认内置最新 `qb_cortex_lite.py v1.3.1` 外骨骼、Wave-3 v2 主分片 `d08c0f03`、`qb_zerospine.py`、`gguf_ple_thp_preload.c` 与 `docs/zh/M01..M14` 十四篇六段式单行本）。**为什么 `38.86 GB` 总权重能纯 GPU 塞进单卡 24GB 的 `20.08 GiB` 显存跑满 `512K`？** 因为 `38.86 GB` = **`17.10 GB`（`15.92 GiB`）全层常驻 GPU 显存的主神经网络权重**（`256` 个 `IQ3_S` 专家 + `250` 个 `Q8_0/BF16` 常驻脊柱 `100%` 驻留显卡，`0` 专家 CPU 卸载）+ **`21.76 GB`（`20.27 GiB`）宿主机 `mmap` 按需分页的 `--ple` 词表**（`0.00 GiB` 显存占用，并由 `gguf_ple_thp_preload.c` 消除 `95.0%` 固态预读放大），GPU 显存仅需承载 `17.10 GB` 计算层与约 `2.98 GiB` `512K` 非对称压缩 KV 池（合计 **`20.08 GiB`**）：

### 方式 A：一条命令环境体检 + 编译 20x C 加速库 + 挂载 `Cortex-Lite` 中央大脑外骨骼启动

```bash
curl -fsSL https://qing.blue/assets/install.sh | bash
cd Qwen4-35B-A3B-ZeroSpine-512K

# 1) 自动选最快源（国内魔搭千兆直连 / 海外 HF）拉取完整 38.86 GB 权重并自愈分片
python3 qb_zerospine.py pull

# 2) 一键启动 512K 服务并开启 Cortex-Lite 中央大脑外骨骼（同槽 0 重算算术热拼接 + 明暗双预算防截断 + 单跳自修）
python3 qb_zerospine.py up --ctx 512k --with-cortex --verify-one-hop

# 2b) 或以纯原生基座模式启动
python3 qb_zerospine.py up --ctx 512k
```

### 方式 B：一键注册进 Ollama（自动处理 Split-2 分片关联）

```bash
python3 qb_zerospine.py ollama
ollama run qingblue-zerospine-512k
```

### 方式 C：直连 Aider / Claude Code / OpenAI SDK 编程代理

启动 `python3 qb_zerospine.py up --ctx 512k --with-cortex --verify-one-hop` 后，终端自动打印即拷即用连接串（默认安全绑定 `127.0.0.1:8080`；非回环局域网暴露时强制要求 `>= 72-bit` 香农熵 `LLAMA_GATE_PIN` 鉴权）：

```bash
OPENAI_API_BASE=http://127.0.0.1:8080/v1 OPENAI_API_KEY=local aider --model openai/Qwen4-35B-A3B-ZeroSpine-512K
```

## 三、 QingBlue 八层「中央大脑外骨骼 + 真实生产系统工程」突破与已证伪台账

每一项优化均配有独立的**六段式双语技术单行本**（含效果对决、原版瓶颈、数学理论、净室代码、踩坑负结果台账与 30 秒断网复现，详见 [`docs/zh/INDEX.md`](./docs/zh/INDEX.md)）：

1. **可发布的中央大脑神经符号推理外骨骼（`qb_cortex_lite.py` `v1.3.1` · 详见 [`M09`](./docs/zh/M09-cortex-lite-kv-splice-exoskeleton.md)）**：
   `2,029` 行 100% Python 标准库（`0` pip 依赖）净室开源侧车：通过 LIFO `PinnedSlotArbiter` 物理锁槽（`--slot-offset` 多租户隔离），在 `Token-198` 换行边界执行 `bwrap --unshare-net` 纯 `ast` 算术**原槽 `0` KV 重算热拼接**（算术自修 `78.13% -> 96.88%` 反超 `Gemini 4 Neon` `87.50%`），正交解耦 `thinking_budget` 与 `answer_room`（`0%` 明室截断 + 跨 SSE `Pass-2 </think>` 切割），并在 `v1.3.1` 内置零真值公开样例 `bwrap` 冒烟快检（`49/49` 提取、`13` 属性 `sys` AST 白名单、`768 MiB` `RLIMIT`）与有界思维链单跳自修，将 `LiveCodeBench v6` 从 `55.10%`（`27/49`）推升至 **`61.22%`（`30/49`，`Easy 16/16 = 100.0%` 追平 `Qwen4-Max`，`Medium 10/16 = 62.5%`）**。
2. **非对称 `Q8_0` 常驻脊柱原位流式烘焙（Asymmetric `Q8_0`-Spine Surgery · 详见 [`M01`](./docs/zh/M01-asymmetric-q8-spine-surgery.md)）**：
   保持全部 `256` 个路由专家（`IQ3_S`，`3.50 bpw`）**0 字节改动**，仅将 `74` 个低于 8-bit 的常驻核心脊柱矩阵无损升维至原生 `Q8_0`（体积仅微增 `+462.75 MiB`），在 `O(1)` 内存中将强化推理与去说教增量原位烘焙进 `250` 个常驻张量——双时态 SQL `15/15 = 100%` 满分、数值统计 `+18.82` OEC、图算法 `+18.68` OEC，且 **`0.0 ms` 运行时 LoRA 零开销**。
3. **秩-`96` 代码主流形正交补零空间输出头投影（Rank-`96` Coding-Null-Space Head · 详见 [`M02`](./docs/zh/M02-rank96-coding-nullspace-head.md)）**：
   提取 `[1606, 2048]` 真实代码/AST/SQL/数学激活矩阵并锁定 `186` 行语法控制词表，经双遍 FP64 Gram-Schmidt 严格投影至代码前 `96` 维奇异子空间的正交补空间（`I - V_96 V_96^T`）：代码子空间几何泄漏仅 **`1.224e-16`**，18 门外语 `23,648` 字符 **`0.0000%` 汉字串入**，`OR-Bench` `0.0%` (`0/50`) 误拒且 `12/12` 高危指令精准拦截。
4. **用户态 VMA 选择性 `MADV_RANDOM` + `2 MiB` 透明大页拦截器（`gguf_ple_thp_preload.c` · 详见 [`M05`](./docs/zh/M05-20x-nvme-ple-thp-interceptor.md)）**：
   根治 `llama.cpp` 按需映射 `21.76 GB` `--ple` 词表触发的 Linux `128 KiB` 顺序预读风暴：物理 NVMe 读取从 `24,678.72 MiB` 直降至 **`1,234.30 MiB`（`-95.00%` / `20.0x`）**，页缓存命中率从 `42.62%` 跃升至 **`97.14%`**，`llama.cpp` 零行源码侵入。
5. **DFlash-2 v3 + SM70 `TQ4_NC` CUDA Graph 与同构 `n_batch_dft` 真实多槽投机引擎（详见 [`M07`](./docs/zh/M07-sm70-dflash2-speculative-engine.md)）**：
   针对 Volta SM70（双 16GB Tesla V100）定制 `TQ4_NC` 图捕获并拆分同构 `has_state` 预冲刷批次与拒绝点软回卷，双 V100 支撑 `4–6` 并发生产槽跑满 `512K–640K` `q4_0` KV 池，无损投机峰值达 **`105.95 – 142.63 tok/s`**。
6. **Wave-4 `EAGLE-3 K=8` + `HASS Top-64` 五层隐藏态在线蒸馏草稿头（详见 [`M08`](./docs/zh/M08-eagle3-hass-draft-distillation.md)）**：
   融合主模型 `[1, 10, 19, 28, 37]` 五层隐藏特征与 Top-64 闭合单纯形软分布蒸馏（`blind_loss 1.4737 -> 1.4672`，平均接受长度 `tau = 1.3638`，分布守恒残差 `L1 = 6.554e-17`）。
7. **规范不变 Gram-SVD 标准右基底 `Q_R` FP64 KnOTS-TIES 零空间合成与首分叉多步自修飞轮（详见 [`M03`](./docs/zh/M03-gauge-invariant-knots-ties.md) / [`M04`](./docs/zh/M04-multistep-self-repair-bpe-mask.md)）**：
   经 Gram-SVD 对齐共享右正交基底 `Q_R`（代码余弦 `0.2492 -> 0.5986`，锚点泄漏 `1.0895e-16 < 1e-12`，代码零空间泄漏 `2.8675e-19 < 1e-12`，有效秩 `14.9981 / 16.0`，`190` 个 GDN 谱比 `<= 1.15`）；配合首分叉 LCS 加权 Step-DPO + 双射 Byte-BPE `token_loss_mask === 0`（至 `65,536` 词元）+ `512-token` 分块 KV 预填充，`N=16` 留出集盲评 `16W/0T/0L = 100.0%`（`p = 1.5e-5`），四域未见 `OOD-1..4` 跨族 16 票盲评 **`75.72 vs 67.69`（`+8.03`）**。
8. **中央大脑白皮书一 · 丘脑双光锥投机记忆与 KL 惊奇度门控（[`M11`](./docs/zh/M11-thalamocortical-dual-lightcone-kl-gating.md) · 公开定律与实证，核心守护闭源）**：公开 `64B` Seqlock + `MRL-256` `FHT-64` 哈达玛旋转 `RaBitQ` 分裂共形弃权（`83.15 ms` 光锥召回，拦截 `78.4%` 无锚点查脑）与 `D_KL >= 0.18 bit` 同槽热拼接（清零 `598.5 bits` 规则税，16 票双盲 **`75.72` 反超 `Gemini 4` `67.69`**，几何域 **`+39.25` 分 `4:0:0` 横扫**）。
9. **中央大脑白皮书二 · WebGL2 帧缓冲色度熵 RLVR 与 TRN 过思考早停（[`M12`](./docs/zh/M12-webgl2-chromatic-entropy-rlvr-trn-early-stop.md) · 公开定律与实证，验真核闭源）**：公开 `WebGL2` `160x120` 帧缓冲 `64` 卦限香农色度熵 RLVR（单跳救活 `'sinI'` 静默着色器故障至 **`83.38` 分**、色散棱镜 **`+27.12` 分**）与 `TRN Post-NRP` 过思考早停脉冲（0 分截断题救活至 **`83.33%`**，`N=8` 数理总分 **`96.88%` 反超 `Gemini 4 Neon` `87.50%`**）。
10. **中央大脑白皮书三 · 序贯上鞅防退化飞地与双时态二跳 ATMS（[`M13`](./docs/zh/M13-ville-supermartingale-enclave-bitemporal-atms.md) · 公开定律与实证，飞地闭源）**：公开 `AES-256-GCM` Thresholdout + `OOF-CUPED` Kelly-Ville 序贯上鞅（`M_T >= 20.0` 拦截 `+21.2%` 30 层 GDN 漂移 `-7.39 OEC`）、双时态二跳 `ATMS` 核销（`N=66` `Pass^3` **`9.09% -> 100.0%`**）、`CF-L2` 破局反射弧与零流量内生四管线。
11. **16 头 3-Gram 加权 `2 GiB` PLE（`H14/H15` 驻留 `0% -> 100%`）、零 KV 侵占 `136B` 双层投机缓存与 `199 ms` Unfolded `4B` 系统一脑干（[`M14`](./docs/zh/M14-16head-3gram-ple-136b-cache-sys1-brainstem.md)）**：`87.5%` 权重倾斜高阶头消灭缺页毛刺，利用 GPU0 显存缝隙构建 `479.19 MiB` L1 + 主机内存 `2.00 GiB` L2 `136-Byte` AVX-512 缓存配合 `SAM` 命中短路，辅以 Platt `T=0.8579` 校准的 `4B` 脑干（`SWE Decision Bench` `85%~90%` 准确率、`NLL -30.1%`、`< 0.5 ms` 零 RPC 快路）。
12. **七大历史旗舰断网对比总表（`HIST-01..07` 收录于 [`docs/zh/INDEX.md`](./docs/zh/INDEX.md)）与已证伪负结果台账（Falsified Negative Results · 全量收录于 `M01..M14` 第五段）**：
   完整公开真实生产中踩过并证伪的弯路：① 向 `3.50 bpw` `IQ3_S` 路由专家直接合并权重（量化混叠暴跌至 `61.40` OEC）；② 未对齐规范做坐标级 `lora_B` TIES 投票（塌缩至 `0.2492`）；③ 单体 72 步长训与双域词元税过惩罚（被 Ville 超鞅门禁 `VETOED_DOMAIN_SEESAW` 拦截）；④ 不分块 QSA-SDPA 长序列预填（24GB L4 `16.00 GiB` OOM）；⑤ 改写 `<think>` 前缀或漂移 `id_slot=-1`（触发 `256K` KV 全量重算与 DeltaNet 状态互踩）。

## 四、 四大公认基准最优无截断 1v1 实测（vs `Qwen4-Max`，`460` 检查点）与 `4.4K–514.6K` 热拼接曲线

### 4.1 四大公认基准全量无截断最优 1v1 正面对决（`T=0.0`，`460/460` 检查点，`0` 人工配额截断，`0` 判据泄漏）

| 公认评测基准 | `ZeroSpine-512K` 纯模型 | **`ZeroSpine-512K` + `Cortex-Lite`（本地 `3B` 激活离线）** | `Qwen4-Max`（云端满血旗舰，`32K` 无截断） | 核心物理与能力边界说明 |
| :--- | :---: | :---: | :---: | :--- |
| **全量 `EvalPlus HumanEval+`（`N=164`，官方模块导入隔离）** | `67.07%`（受顶层自检与截断干扰） | **`93.29%` (`153/164`，`0.00%` 截断)** | `96.34%` (`158/164`，`0.00%` 截断) | 本地 `3B` 激活紧咬满血旗舰（仅差 `5` 题 / `3.05 pp`，且独赢 `HE/22, 99, 125`） |
| **扩展全集 `LiveCodeBench v6`（`N=49`：`16E+16M+17H`，`1e-6` 浮点校准）** | `46.94%`（`44.90%` 思维链截断） | **`v1.3.0` `55.10%` (`27/49`) -> `v1.3.1` `61.22%` (`30/49`，`Easy 16/16 = 100.0%` / `Medium 10/16 = 62.5%` / `Hard 4/17 = 23.53%`)** | `89.80%` (`44/49`，`2.04%` 截断；`Easy 100%` / `Med 100%` / `Hard 70.59%`) | `v1.3.1` 零真值公开样例 `bwrap` 快检 + 单跳自修救回 `3/12` 失败题（含 `abc392_c`），`Easy` 满分追平 `Qwen4-Max` |
| **标准 3 轮修复 `Aider Polyglot`（`N=12` 官方 Exercism 多函数模块）** | `25.00%` (`3/12`，`58.33%` 终轮截断) | **`50.00%` (`6/12`，`0.00%` 终轮截断，较限额基线翻倍 `+25.00 pp`)** | `91.67%` (`11/12`，首轮 `83.33%` / `10/12`，`0.00%` 截断) | 彻底清零代码截断，新增攻克 `dominoes`（首轮）、`connect` 与 `grep` |
| **`RULER 4K–512K`（`5` 档至 `514,621` 词元，`20` 针 + `5` 档 12 位模素数）** | `0.00%` (`20/20` 针召回, `0/5` 心算校验) | **`100.00%` (`20/20` 针 + `5/5` 校验全中，本地双 V100 `0` OOM)** | `100.00%` (`20/20` 针 + `5/5` 校验全中，`514.6K` 耗时 `26.1 s`) | 本地离线 `100%` 追平云端满血 `Qwen4-Max`，且 `514.6K` 同槽热拼接仅 `1,925.3 ms`（`509.60x` 加速） |
| **附：固定 `2,560` 词元窄配额防截断消融（`LCBv6 N=9` / 跨套件 `N=29`）** | `LCBv6` `22.22%` (`2/9`；`29` 题总截断 `44.83%` = `13/29`) | **`LCBv6` `66.67%` (`6/9`；`29` 题总截断 `3.45%` = `1/29`，立降 `-92.3%`)** | `LCBv6` `44.44%` (`4/9`；`2,560` 硬上限下截断 `34.48%` = `10/29`) | 验证窄配额场景下明暗双预算软着陆对思维链饿死效应的压制力 |

### 4.2 双 16GB Tesla V100（`32GB HBM2`，`q4_0` KV + `--ple` 按需映射）`4.4K -> 514.6K` 速度退化与 Token-198 同槽热拼接实测

| 实测上下文深度（BPE 词元） | 冷启动预填吞吐（耗时） | 解码速度（MTP 接受率） | 同槽 KV+GDN 热拼接延迟（命中率） | 相对重预填加速比 | 双卡总显存 / 宿主机内存 |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **`4.4K` (`4,389`)** | `1,451.22 tok/s` (`3.02 s`) | `91.12 tok/s` (峰值 `107.27`, `51.44%`) | `467.9 ms` (`cache_n=4,385`, `99.91%`) | **`6.46x`** | `28,596 MiB` / `15.42 GiB` |
| **`36.1K` (`36,062`)** | `1,417.59 tok/s` (`25.44 s`) | `81.25 tok/s` (`57.95%`) | `625.8 ms` (`cache_n=36,058`, `99.989%`) | **`40.65x`** | `28,598 MiB` / `15.07 GiB` |
| **`144.6K` (`144,621`)** | `1,176.09 tok/s` (`122.97 s`) | `36.53 tok/s` (`44.69%`) | `831.2 ms` (`cache_n=144,617`, `99.997%`) | **`147.94x`** | `28,598 MiB` / `16.21 GiB` |
| **`289.4K` (`289,365`)** | `711.87 tok/s` (`406.49 s`) | `32.46 tok/s` (`61.54%`) | `1,193.5 ms` (`cache_n=289,361`, `99.9986%`) | **`340.59x`** | `28,598 MiB` / `17.16 GiB` |
| **`514.6K` (`514,621`)** | `524.52 tok/s` (`981.12 s`) | `12.98 tok/s` (思考 `15.13`, `54.17%`) | **`1,925.3 ms` (`cache_n=514,617`, `99.9992%`)** | **`509.60x`** | `28,598 MiB` (`0` OOM) / `18.26 GiB` |

## 五、 全档位硬件显存与吞吐实测矩阵（`qb_zerospine.py` 自动匹配）

| 硬件配置 | `qb_zerospine.py` 自动档位 | 上下文窗口 | 实测显存占用 | 实测解码速度 |
| :--- | :---: | :---: | :---: | :---: |
| **单张 24GB 显卡** (RTX 3090 / 4090 / L4) | `single_24gb_512k` (`--cmoe 0`) | **`512K` (`524,288`)** | **`20.08 GiB`** | **`74.8 – 88.5 tok/s`（常规深度；`514.6K` 满载 `12.98`）** |
| **单张 24GB 显卡** (极速全驻留档) | `pure_gpu_256k` | **`256K` (`262,144`)** | **`18.92 GiB`** | **`82.1 – 100.3 tok/s`** |
| **双卡 16GB 老旗舰** (2x Tesla V100 16GB SM70) | `dual_16gb_512k` (4–6 并发槽 + EAGLE-3/DFlash-2) | **`512K – 640K` (`q4_0` KV)** | **`29.45 GiB` (双卡合计)** | **`105.95 – 142.63 tok/s`** |
| **Apple Silicon 统一内存** (M1/M2/M3/M4 32GB+) | `pure_gpu_256k` | **`256K` (`262,144`)** | **`19.40 GiB` Unified** | **`45.0 – 78.0 tok/s`** |

## 六、 完整仓库文件清单与 QingBlue 开源生态矩阵

- **本仓完整资产**：`Qwen4-35B-A3B-ZeroSpine-512K-IQ3_S-00001-of-00002.gguf` (`17.10 GB` 主权重) + `Qwen4-35B-A3B-ngram-Q8_0.gguf` (`21.76 GB` PLE 词表) + **`qb_cortex_lite.py` (零依赖可发布中央大脑推理外骨骼)** + `qb_zerospine.py` (一键开箱与 `--with-cortex` 托管 CLI) + `install.sh` + `gguf_ple_thp_preload.c` (20x C 加速源码) + `run_llama_server_512k.sh` + `Modelfile` + **`docs/zh/M01..M14` & `docs/en/M01..M14` (`1+14` 六段式双语技术单行本全集)**。
- **配套开源工具链**：
  - [**`qingblue-ai/gguf-zerospine-toolkit`**](https://github.com/qingblue-ai/gguf-zerospine-toolkit)：可发布中央大脑 `qb_cortex_lite.py` 外骨骼、GGUF v3 `O(1)` 内存流式 `Q8_0` 脊柱手术器、Linux `--ple` 预读抑制器与 13-gram 净室语料清洗套件。
  - [**`qingblue-ai/qb-spatial-pipe`**](https://github.com/qingblue-ai/qb-spatial-pipe)：零外部依赖纯 Rust 三维流形几何微内核、33 行 `Spatial-IR` 受限解码语法与零 GPU 四视图 `SSAO-Lite` 工程蓝图软光栅引擎（内置 `qb_spatial_cli.py` 一键出图）。
