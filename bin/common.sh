#!/bin/bash

# Base directory where everything lives
export LLM_DIR="${HOME}/llm_learning"
# Location of latest AMD Lemonade ROCm/HIP build
export LLAMA_PATH="${LLM_DIR}/bin/llamacpp/latest"
# Extra libraries from AMD Lemonade
export LIB_ROCM="${LLAMA_PATH}/rocblas"
export LIB_HIP="${LLAMA_PATH}/hipblaslt"

# LD and BIN PATH
export LD_LIBRARY_PATH=${LLAMA_PATH}:${LIB_ROCM}:${LIB_HIP}:${LD_LIBRARY_PATH}
export PATH=${LLAMA_PATH}:${PATH}

# settings for llama-server
export LLAMA_CACHE="${LLM_DIR}/models"
export HF_TOKEN=$(cat ${LLM_DIR}/bin/hf.token)

# Standard envvars for all models on unified memory AMD systems
export LLAMA_ARG_HOST=0.0.0.0
export LLAMA_ARG_PORT=8000
export LLAMA_ARG_JINJA=1
export LLAMA_ARG_DIO=1




