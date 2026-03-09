#!/bin/bash

# Manage the symlink instead of the script
export LLM_DIR="${HOME}/llm_learning"
export LLAMA_PATH="${LLM_DIR}/bin/llamacpp-ggml/latest"

export LLAMA_CACHE="${LLM_DIR}/models"

export HF_TOKEN=$(cat ${LLM_DIR}/bin/hf.token)

export PATH=${LLAMA_PATH}:${PATH}
export LD_LIBRARY_PATH=${LLAMA_PATH}:${LD_LIBRARY_PATH}

