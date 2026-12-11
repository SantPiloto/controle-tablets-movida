# MOVIDA · Controle de Tablets

Retirada e devolução de tablets via QR code, sem login. Hospedagem: GitHub Pages. Dados e fotos: Supabase (plano gratuito).

## Instalação
1. Crie uma conta em https://supabase.com e um projeto novo (região São Paulo).
2. No projeto, abra **SQL Editor**, cole o conteúdo de `supabase.sql` e clique em **Run**.
3. Em **Project Settings > API**, copie a *Project URL* e a chave *anon public*.
4. No `index.html`, substitua `COLE_AQUI_A_PROJECT_URL` e `COLE_AQUI_A_ANON_PUBLIC_KEY`.
5. Suba `index.html` no repositório do GitHub. Em **Settings > Pages**, escolha a branch `main` e salve.
6. O link será `https://SEUUSUARIO.github.io/NOME-DO-REPOSITORIO/`. Gere o QR na aba "QR code" da gerência.
7. Primeiro acesso em "Acesso gerência" cadastra o gestor principal.

## Fotos
Salvas no bucket `fotos`, uma pasta por colaborador (`primeironome_matricula`). Excluídas 25h após a devolução quando a gerência está aberta. Para baixar: Supabase > Storage > fotos.

## Segurança
A chave anon é pública por natureza. O acesso da gerência por nome + matrícula separa as telas mas não é senha forte. Não guarde dados sensíveis além de nome e matrícula.
