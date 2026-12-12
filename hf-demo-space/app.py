import os
import gradio as gr
from openai import OpenAI

API_BASE = os.environ.get("ZEROSPINE_API_BASE", "http://127.0.0.1:8080/v1")
API_KEY = os.environ.get("ZEROSPINE_API_KEY", "EMPTY")
MODEL_ID = os.environ.get("ZEROSPINE_MODEL_ID", "qwen4-35b-a3b-zerospine-256k")

EXAMPLES = [
    ["Write a race-free Python 3.12 token-bucket rate limiter with hierarchical quota borrowing using only stdlib.", False],
    ["Объясни разницу между MADV_RANDOM и MADV_HUGEPAGE в ядре Linux без единого китайского иероглифа.", False],
    ["日本料理の出汁の取り方をひらがなとカタカナのみで説明してください（漢字禁止）。", False],
]

def run_chat(prompt: str, enable_thinking: bool):
    client = OpenAI(base_url=API_BASE, api_key=API_KEY)
    resp = client.chat.completions.create(
        model=MODEL_ID,
        messages=[{"role": "user", "content": prompt}],
        max_tokens=1792,
        temperature=0.0,
        extra_body={"chat_template_kwargs": {"enable_thinking": enable_thinking}},
    )
    return resp.choices[0].message.content

with gr.Blocks(title="Qwen4-35B-A3B-ZeroSpine-256K Arena") as demo:
    gr.Markdown("## Qwen4-35B-A3B-ZeroSpine-256K — Zero-Slop, 0.0% CJK Bleed & 256K-512K Engineering")
    inp = gr.Textbox(label="Prompt (Test Coding, SQL, or 18-Language Zero-CJK Bleed)", lines=4)
    think = gr.Checkbox(label="Enable Thinking Mode (max_tokens >= 1792)", value=False)
    btn = gr.Button("Generate", variant="primary")
    out = gr.Markdown(label="Model Output")
    btn.click(run_chat, [inp, think], out)
    gr.Examples(EXAMPLES, [inp, think])

if __name__ == "__main__":
    demo.launch()
