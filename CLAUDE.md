# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

LLM deployment project using [SGLang](https://github.com/sgl-project/sglang) (>=0.5.9) for serving large language models. Runs on NVIDIA GPU infrastructure via Docker with CUDA 12.9.1 + cuDNN on Ubuntu 24.04.

## Commands

### Local Development
```bash
uv sync          # Install/update dependencies
uv run main.py   # Run the application
```

### Model Serving & Benchmarking
```bash
./serve.sh       # Launch SGLang server (Llama-3.2-1B-Instruct on port 30000)
./bench.sh       # Run benchmark with sharegpt dataset (200 prompts)
```

### Docker Deployment
```bash
cd docker
./build.sh       # Build image (requires ~/.ssh/id_rsa.pub or ~/.ssh/id_ed25519.pub)
./restart.sh     # Start container with GPU access, 24GB RAM, 10GB shm
./stop.sh        # Stop and remove container
```

## Architecture

- **main.py** — Application entry point
- **serve.sh** — Starts SGLang server serving Llama-3.2-1B-Instruct
- **bench.sh** — Runs sglang.bench_serving benchmark against the server
- **docker/** — Container infrastructure
  - Dockerfile: NVIDIA CUDA base image with dev toolchain
  - build.sh: Builds image, copies SSH public key for auth
  - restart.sh: Launches container with `--gpus all`, host networking, `/home` bind mount
  - my_entry.sh: Creates user matching host UID, starts sshd on port 2222
- **pyproject.toml** — Dependencies managed by `uv`; requires Python >=3.12

## Git Conventions

- Commit messages must follow [Conventional Commits](https://www.conventionalcommits.org/) format (e.g. `feat:`, `fix:`, `chore:`)
- Always commit with `--signoff` (`-s`)

## Known Issues

- Docker image name has a typo: `llm-develoyment` (missing 'p') — consistent across build.sh, restart.sh, stop.sh
