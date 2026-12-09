Tudo pronto para o Codex continuar.

**O que fiz**
- Havia trabalho não commitado na worktree `repo-worktrees/depoimentos` (branch `landing-page/depoimentos-05-12-26`): `src/depoimentos.ts` (novo) e uma alteração em `src/home.ts`.
- Commitei tudo como WIP (`2594e26`, "wip(depoimentos): estado parcial para handoff ao Codex") e dei push para `origin/landing-page/depoimentos-05-12-26`. A worktree está limpa e sincronizada com o remoto.
- O `repo` (main) está limpo e em sincronia com `origin/main`. Não mexi nele.

**Estado do trabalho (incompleto)**
- `src/depoimentos.ts` tem só uma lista inicial: `[{ nome: 'Ana' }]`.
- `src/home.ts` ganhou um marcador provisório `depoimentos2 = 'em andamento'` (com aspas simples, fora do padrão do arquivo), que deve ser removido ou substituído.
- Falta integrar os depoimentos na home. O `npm run build` passa (é só um echo, então não valida muito).

**Para o Codex**
- Abrir em: `repo-worktrees/depoimentos`, branch `landing-page/depoimentos-05-12-26`.
- Não trabalhar na `main` do `repo`; a branch já está checked out nessa worktree.
- Quando terminar, pode-se reescrever/squashar o commit WIP antes de abrir o PR.
