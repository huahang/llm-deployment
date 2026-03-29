#!/bin/sh

uv run python -m sglang.bench_serving \
    --backend sglang \
    --host 0.0.0.0 \
    --port 30000 \
    --model meta-llama/Llama-3.2-1B-Instruct \
    --dataset-name sharegpt \
    --num-prompts 200
