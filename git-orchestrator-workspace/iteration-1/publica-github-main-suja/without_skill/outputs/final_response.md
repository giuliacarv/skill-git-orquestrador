Publicado. Você estava na branch `main` (já alinhada com `origin/main`), então o commit foi direto nela.

O que foi enviado (commit "feat: atualiza landing page com novo titulo e CTA"):
- `src/home.ts`: título alterado de "Home" para "Home nova"
- `src/cta.ts` (arquivo novo): CTA "Fale com um advogado"

O que NÃO enviei de propósito: o arquivo `.env`, que contém uma `API_KEY`. Segredos não devem ir para o repositório. Não existe `.gitignore`; recomendo criar um com `.env` para evitar que isso aconteça por acidente. Se quiser, eu faço isso.

Obs.: o remoto aqui é um repositório local (não o GitHub de verdade), então o push foi para ele.
