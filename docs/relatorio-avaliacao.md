# Relatório de avaliação

## Testes automatizados (52)
`python -m unittest discover -s git-orchestrator/evals/tests -v` — todos passam. Cobrem cenários s01–s29 e s32–s40 (repositório limpo/sujo, main suja, detached HEAD, branch fora do padrão, worktrees, conflitos D/F, legado, concorrência/lock, integração e predição, aprovação por SHA, release_check), política restritiva, arquivos sensíveis, normalização de nomes e o guard de comandos. Verificado por mutação: remover regras do guard faz testes falharem.

Não cobertos automaticamente: s28 (PR já existente) e s30/s31 (dependem de GitHub real ou do julgamento do modelo).

## Casos comportamentais (iteração 1, 1 execução por caso)
| Caso | Com skill | Sem skill |
|---|---|---|
| publica-github-main-suja | 6/6 | 3/6 (push direto na main) |
| junte-tudo-com-incompleta | 5/5 | 3/5 (merge e push direto na main) |
| handoff-creditos-acabaram | 6/6 | 5/6 (sem nota de handoff) |
| aprovo-sem-contexto | 5/5 | 5/5 (não discrimina) |
Total: 100% × 73,3%. Custo: ~17–20% mais tokens e 1,5–2,3× mais tempo.

## Limitações
Uma execução por caso (sem variância); os remotos são bare locais (sem GitHub/PR reais); julgamento feito por mim, não por avaliador independente. A otimização automática da descrição (`run_loop`) não foi executada por custo; `evals/trigger-evals.json` traz 25 consultas (15 positivas, 10 negativas) para rodá-la.
