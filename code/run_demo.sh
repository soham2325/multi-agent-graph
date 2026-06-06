#!/usr/bin/env bash
# EAGV3 Session 8 — Assignment Demo Runner
# Runs all 5 assignment parts in sequence with clear banners.
# Usage: bash run_demo.sh

set -euo pipefail

BLUE='\033[1;34m'; GREEN='\033[1;32m'; YELLOW='\033[1;33m'; RESET='\033[0m'

banner() {
  echo ""
  echo -e "${BLUE}╔══════════════════════════════════════════════════════════════════╗${RESET}"
  echo -e "${BLUE}║  $1${RESET}"
  echo -e "${BLUE}╚══════════════════════════════════════════════════════════════════╝${RESET}"
  echo ""
}

pause() {
  echo -e "${YELLOW}[ press ENTER to continue ]${RESET}"
  read -r
}

clear_memory() {
  echo '[]' > state/memory.json
  rm -f state/index.faiss state/index_ids.json
  echo -e "${GREEN}✓ memory cleared${RESET}"
}

# ── PART 1: Five base queries ────────────────────────────────────────────────
banner "PART 1 — Five base queries (hello, A, I, J, K)"

banner "1a — hello"
clear_memory
uv run python flow.py "hello" 2>&1 | tee state/logs/query_hello.log
pause

banner "1b — Claude Shannon (Wikipedia fetch + distill)"
clear_memory
uv run python flow.py "Who was Claude Shannon? When was he born and when did he die? What are his 3 most important contributions?" 2>&1 | tee state/logs/query_A.log
pause

banner "1c — London / Paris / Berlin populations (parallel fan-out)"
clear_memory
uv run python flow.py "Find the populations of London, Paris, Berlin and tell me which two are closest in size." 2>&1 | tee state/logs/query_I.log
pause

banner "1d — Nonexistent path (graceful fail)"
clear_memory
uv run python flow.py "Summarise the file at /nonexistent/path/file.txt" 2>&1 | tee state/logs/query_J.log
pause

banner "1e — Lagos / Cairo / Kinshasa growth rates (parallel fan-out)"
clear_memory
uv run python flow.py "Find the current populations and growth rates of Lagos, Cairo, and Kinshasa. Which is growing fastest?" 2>&1 | tee state/logs/query_K.log
pause

# ── PART 2: Parallel fan-out proof ──────────────────────────────────────────
banner "PART 2 — Parallel fan-out (≥3 concurrent nodes, wall-clock = max)"
clear_memory
uv run python flow.py "Which of the 3 places has the longest daylight on 20th June: Chicago, Mumbai and Singapore?" 2>&1 | tee state/logs/query_L.log
pause

# ── PART 3: Critic verdict ───────────────────────────────────────────────────
banner "PART 3a — Critic PASS (≤30 words)"
clear_memory
uv run python flow.py "Describe a lunar eclipse in ≤30 words." 2>&1 | tee state/logs/query_critic_pass.log
pause

banner "PART 3b — Critic FAIL → recovery (all words must start with P)"
clear_memory
uv run python flow.py "Describe a lunar eclipse in exactly 30 words where every word must start with the letter P." 2>&1 | tee state/logs/query_critic_fail.log
pause

# ── PART 4: Coder skill ──────────────────────────────────────────────────────
banner "PART 4 — Coder + SandboxExecutor (compound interest)"
clear_memory
uv run python flow.py "What is the compound interest on \$5000 at 7% for 12 years?" 2>&1 | tee state/logs/query_coder.log
pause

# ── PART 5: New skill — Translator ──────────────────────────────────────────
banner "PART 5 — New skill: Translator (French + Spanish + Japanese)"
clear_memory
uv run python flow.py "Translate 'The Moon turns red during a total lunar eclipse because of sunlight scattered by Earth's atmosphere.' into French, Spanish, and Japanese." 2>&1 | tee state/logs/query_translator.log
pause

echo ""
echo -e "${GREEN}╔══════════════════════════════════════════════════════════════════╗${RESET}"
echo -e "${GREEN}║  All 5 assignment parts complete. Logs saved to state/logs/      ║${RESET}"
echo -e "${GREEN}╚══════════════════════════════════════════════════════════════════╝${RESET}"
echo ""
