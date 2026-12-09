# Guia de adoção — piloto `giuliacarv/tolisoapp`

Somente leitura: nada foi reorganizado, publicado ou alterado no piloto. Os achados vêm de `preflight.py` e `integration.py status` rodados num clone local.

## Achados
- Política v1.1 restritiva (RULES_GITHUB/AGENTS): conflita com o padrão `objetivo/tarefa-DD-MM-AA` → a skill entra em modo de compatibilidade (`RESTRICTIVE_BRANCH_POLICY`).
- `origin/HEAD` aponta para `aprovar`: a skill nunca trata `aprovar` como main.
- `aprovar` tem ~20 commits pendentes de aprovação e há 7 branches `claude/*` mais um checkpoint, sem registro de tarefas.
- Autorização de merge do piloto é mais frouxa que a desta skill (aqui: aprovação do SHA exato).

## Plano (cada passo exige sua autorização)
1. Fechar o lote pendente da `aprovar` pelo fluxo atual (ou decidir o destino de cada commit).
2. Classificar as branches `claude/*` com `legacy-recovery.md` (snapshots primeiro; nada é apagado).
3. Atualizar regras: `assets/adoption/RULES_GITHUB.v2.md`, snippets de AGENTS/CLAUDE.
4. Ajustar rulesets (`assets/adoption/rulesets/`), instalar hooks Git e o hook do agente.
5. Rodar `quality_gates.py detect` e configurar `.git-orchestrator.json` (`assets/config.example.json`).
6. Usar a skill em uma tarefa nova de baixo risco antes de migrar o resto.
