#!/bin/sh

uv run python -m sglang.launch_server \
    --model-path "meta-llama/Llama-3.2-1B-Instruct" \
    --host 0.0.0.0 \
    --port 30000
