# git-orchestrator

Skill de orquestração de Git para desenvolvimento com vários agentes (Claude Code, Codex, Antigravity), pensada para o Windows. Diagnostica antes de agir, mantém a `main` protegida, organiza o trabalho em branches `objetivo/tarefa-DD-MM-AA` e worktrees, integra tudo na branch `aprovar` e só publica na main com a sua aprovação explícita para o commit exato.

## Instalar
```bash
./install.sh --claude            # ~/.claude/skills/git-orchestrator
./install.sh --codex --antigravity
```
Windows (PowerShell): `.\install.ps1 -Claude` (também `-Codex`, `-Antigravity`, `-Project <pasta>`). Requer Python 3.8+ (só biblioteca padrão). O instalador não altera settings nem hooks; veja `git-orchestrator/integrations/`.

## Conteúdo
- `git-orchestrator/SKILL.md`: roteador da skill (carrega as referências sob demanda).
- `git-orchestrator/scripts/`: preflight, nomes de branch, worktrees, snapshots, escopo, registro de tarefas, integração, quality gates, checagem de release e hook de segurança.
- `git-orchestrator/references/`, `assets/`, `integrations/`: detalhes, templates e kit de adoção.
- `git-orchestrator/evals/`: 52 testes automatizados (repositórios descartáveis), 4 casos comportamentais e consultas de acionamento.
- `docs/`: guia de adoção para o piloto, relatório de avaliação.
- `git-orchestrator.skill`: pacote pronto.

## Testes
```bash
python -m unittest discover -s git-orchestrator/evals/tests -v
```
