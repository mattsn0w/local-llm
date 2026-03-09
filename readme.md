# Summary
These are notes, scripts and example prompts and following results using local LLMs.

## llama-server setup
The scripts here are setup to llama-server using AMD Lemonade Team's [llamacpp-rocm builds](https://github.com/lemonade-sdk/llamacpp-rocm). 

## Start the llama-server
```
./unsloth-qwen3.5-35B-A3B_UD-Q4_K_XL.sh
```

## Start YOLO safe-ish container
This is on an Omarchy Linux OS. 
```
docker run -it -v ${HOME}/.claude:/home/vscode/.claude -v ${PWD}:/home/vscode/workspace -v /usr/bin/claude:/usr/bin/claude -v /opt/claude-code:/opt/claude-code --entrypoint /bin/bash -u vscode mcr.microsoft.com/devcontainers/python:1-3.12-bullseye
```

## Running Claude in YOLO mode
```
claude --dangerously-skip-permissions --settings ~/.claude/settings.json
```

