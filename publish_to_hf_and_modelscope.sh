#!/usr/bin/env bash
set -euo pipefail
# QingBlue (天青色 · @qingblue-ai · https://qing.blue) Dual-Hub Publisher
HF_HANDLE="${HF_HANDLE:-qingblue-ai}"
REPO_NAME="${REPO_NAME:-Qwen4-35B-A3B-ZeroSpine-256K}"
STAGE_DIR="${STAGE_DIR:-$(cd "$(dirname "$0")/.." && pwd)}"
BAKED_GGUF="${BAKED_GGUF:?Set BAKED_GGUF=/path/to/Qwen4-35B-A3B-ZeroSpine-256K-IQ3_S-00001-of-00002.gguf}"
PLE_GGUF="${PLE_GGUF:?Set PLE_GGUF=/path/to/Qwen4-35B-A3B-ngram-Q8_0.gguf}"

echo "[1/3] Verifying SHA-256 of baked Zero-LoRA Spine GGUF..."
echo "a46b27a5dc16ced5e51c4b81b3dd92656d8ff47316f388c348de278e3d06e5f1  $BAKED_GGUF" | sha256sum -c -

echo "[2/3] Creating & uploading Model Card + NOTICE + Modelfile to Hugging Face ($HF_HANDLE/$REPO_NAME)..."
HF_HUB_ENABLE_HF_TRANSFER=1 huggingface-cli repo create "$HF_HANDLE/$REPO_NAME" --type model -y || true
HF_HUB_ENABLE_HF_TRANSFER=1 huggingface-cli upload "$HF_HANDLE/$REPO_NAME" "$STAGE_DIR/hf-model-card/README.md" README.md
HF_HUB_ENABLE_HF_TRANSFER=1 huggingface-cli upload "$HF_HANDLE/$REPO_NAME" "$STAGE_DIR/hf-model-card/NOTICE" NOTICE
HF_HUB_ENABLE_HF_TRANSFER=1 huggingface-cli upload "$HF_HANDLE/$REPO_NAME" "$STAGE_DIR/hf-model-card/Modelfile" Modelfile

echo "[3/3] Uploading GGUF artifacts with hf_transfer..."
HF_HUB_ENABLE_HF_TRANSFER=1 huggingface-cli upload "$HF_HANDLE/$REPO_NAME" "$BAKED_GGUF" "Qwen4-35B-A3B-ZeroSpine-256K-IQ3_S-00001-of-00002.gguf"
HF_HUB_ENABLE_HF_TRANSFER=1 huggingface-cli upload "$HF_HANDLE/$REPO_NAME" "$PLE_GGUF" "Qwen4-35B-A3B-ngram-Q8_0.gguf"
echo "Done! Live at: https://huggingface.co/$HF_HANDLE/$REPO_NAME"
