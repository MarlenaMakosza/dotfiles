# === Local AI: llama-server launchers ===
# Ports: 8080 = big chat/code model (Continue chat/edit, one at a time), 8012 = autocomplete.
# Extra args are passed through, the last one wins, e.g.: llama-flashnext --n-cpu-moe 60

# Key for llama-swap (https://ai.lab.home.arpa), used by opencode as {env:LLAMA_SWAP_KEY}.
# Same file Continue reads; it is never in git.
[[ -r ~/.continue/.env ]] && export "$(grep -m1 '^LLAMA_SWAP_KEY=' ~/.continue/.env)"

# opencode: skip the ~30 Claude skills (~4.5k tokens per session start on local models).
# The useful ones are linked in ~/.config/opencode/skills (dotfiles dot_config/opencode/skills).
export OPENCODE_DISABLE_CLAUDE_CODE_SKILLS=1

# Qwen3.8-Flash-Next: main model for code, chat and web search (MCP SearXNG)
llama-flashnext() {
  llama-server \
    -m "$HOME"/Models/llama.cpp-cache/Qwen3.8-Flash-Next/UD-Q5_K_XL/*00001-of-*.gguf \
    --alias qwen3.8-flash-next \
    --host 127.0.0.1 \
    --port 8080 \
    -ngl all \
    --n-cpu-moe 99 \
    -fa on \
    -ctk q8_0 \
    -ctv q8_0 \
    -c 65536 \
    -np 1 \
    -t 16 \
    -tb 24 \
    --mcp-servers-config "$HOME/AI-isolation/mcp.json" \
    "$@"
}

# GLM-5.3-Flash: second coding model to compare against Flash-Next (slower, 18B active)
llama-glm() {
  llama-server \
    -m "$HOME"/Models/llama.cpp-cache/GLM-5.3-Flash/UD-IQ4_XS/*00001-of-*.gguf \
    --alias glm-5.3-flash \
    --host 127.0.0.1 \
    --port 8080 \
    -ngl all \
    --n-cpu-moe 99 \
    -fa on \
    -ctk q8_0 \
    -ctv q8_0 \
    -c 65536 \
    -np 1 \
    -t 16 \
    -tb 24 \
    --mcp-servers-config "$HOME/AI-isolation/mcp.json" \
    "$@"
}

# Qwen3-Coder-Next (abliterated): previous coding model, keep until Flash-Next is proven better
llama-3coder() {
  llama-server \
    -m "$HOME/Models/llama.cpp-cache/models--bartowski--huihui-ai_Qwen3-Coder-Next-abliterated-GGUF/snapshots/4b24fbac95c8496ceb09c3e95d15f9f9d11427d4/huihui-ai_Qwen3-Coder-Next-abliterated-Q5_K_M/huihui-ai_Qwen3-Coder-Next-abliterated-Q5_K_M-00001-of-00002.gguf" \
    --alias qwen3coder_bartkowski_hui \
    --host 127.0.0.1 \
    --port 8080 \
    --load-mode none \
    -ngl all \
    --n-cpu-moe 35 \
    --temp 0.2 \
    -fa on \
    -ctk q8_0 \
    -ctv q8_0 \
    -c 131072 \
    -np 1 \
    -t 16 \
    -tb 24 \
    --mcp-servers-config "$HOME/AI-isolation/mcp.json" \
    "$@"
}

# Qwen2.5-Coder 7B: FIM autocomplete for Continue, fully on GPU
llama-autocomplete() {
  llama-server \
    -m "$HOME"/Models/llama.cpp-cache/Qwen2.5-Coder-7B/*.gguf \
    --host 127.0.0.1 \
    --port 8012 \
    -ngl all \
    -c 16384 \
    "$@"
}
