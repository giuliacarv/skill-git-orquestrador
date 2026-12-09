# Changelog

## 0.1.1 — 2026-12-09
- Escolhas numeradas: `integration.py options` lista os commits da `aprovar` e `confirm-approval --choice N` resolve o número em SHA; relatórios e SKILL.md passam a pedir só o número.
- Removidas as referências à skill `versionamento-github` (a git-orchestrator a substitui).

## 0.1.0 — 2026-12-09
- Primeira versão: preflight, convenção `objetivo/tarefa-DD-MM-AA`, branch `aprovar`, worktrees, snapshots, registro de tarefas e handoff, integração com predição de conflitos, quality gates, checagem de release, hook de segurança.
- 52 testes em repositórios descartáveis; 4 casos comportamentais com/sem skill (100% × 73%).
- Kit de adoção (regras v2, hooks Git, rulesets) e integrações Claude Code/Codex/Antigravity.
