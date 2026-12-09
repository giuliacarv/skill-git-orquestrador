#!/usr/bin/env bash
# Instala a skill git-orchestrator. Não altera settings globais nem hooks.
# Uso: ./install.sh [--claude] [--codex] [--antigravity] [--project <pasta>]
set -eu
SRC="$(cd "$(dirname "$0")" && pwd)/git-orchestrator"
[ $# -eq 0 ] && set -- --claude
copy() { mkdir -p "$1"; rm -rf "$1/git-orchestrator.new"; cp -R "$SRC" "$1/git-orchestrator.new"
  find "$1/git-orchestrator.new" -name __pycache__ -type d -prune -exec rm -rf {} +
  [ -d "$1/git-orchestrator" ] && mv "$1/git-orchestrator" "$1/git-orchestrator.bak.$(date +%Y%m%d%H%M%S)"
  mv "$1/git-orchestrator.new" "$1/git-orchestrator"; echo "Instalada em $1/git-orchestrator"; }
while [ $# -gt 0 ]; do
  case "$1" in
    --claude) copy "$HOME/.claude/skills";;
    --codex) copy "$HOME/.agents/skills";;
    --antigravity) copy "$HOME/.gemini/config/skills";;
    --project) shift; copy "$1/.claude/skills";;
    *) echo "Opção desconhecida: $1" >&2; exit 1;;
  esac; shift
done
echo "Pronto. Hooks de segurança são opcionais: veja git-orchestrator/integrations/."
