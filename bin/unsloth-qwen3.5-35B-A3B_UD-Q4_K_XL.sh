#!/bin/bash

source ${HOME}/llm_learning/bin/common.sh

MODEL="-hf unsloth/Qwen3.5-35B-A3B-GGUF:UD-Q4_K_XL"

#CONTEXT=262144 131072
CONTEXT=65536
#CONTEXT=32768

# https://huggingface.co/unsloth/Qwen3.5-35B-A3B-GGUF
# Thinking mode for general tasks:                       temperature=1.0, top_p=0.95, top_k=20, min_p=0.0, presence_penalty=1.5, repetition_penalty=1.0
# Thinking mode for precise coding tasks (e.g. WebDev):  temperature=0.6, top_p=0.95, top_k=20, min_p=0.0, presence_penalty=0.0, repetition_penalty=1.0
# Instruct (or non-thinking) mode for general tasks:     temperature=0.7, top_p=0.8, top_k=20, min_p=0.0, presence_penalty=1.5, repetition_penalty=1.0
# Instruct (or non-thinking) mode for reasoning tasks:   temperature=1.0, top_p=0.95, top_k=20, min_p=0.0, presence_penalty=1.5, repetition_penalty=1.0
#
MODEL_OPTS=" --temperature 0.6 --top-p 0.95 --top-k 20 --min-p 0.0 --presence-penalty 0.5 --repeat-penalty 1.0 "
#ARCH_OPTS=" -c ${CONTEXT} --fit on -ub 2048 "
ARCH_OPTS=" -c ${CONTEXT} --fit on  "
OPTS=" ${MODEL_OPTS} ${ARCH_OPTS}"

llama-server ${OPTS} ${MODEL} 

