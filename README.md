# Central de Dates

App de celular para o casal guardar, sortear e avaliar dates. Os dados ficam no Supabase e quem tem o link do site vê e edita tudo, sem login.

## Como colocar no ar

1. **Supabase**: crie um projeto em supabase.com (plano grátis).
2. No **SQL Editor**, rode `supabase/schema.sql` e depois `supabase/seed.sql`. O seed carrega as 249 ideias, os 4 dates já feitos e os eventos de dezembro.
3. Em **Project Settings > API**, copie a *Project URL* e a chave *anon public* para o `config.js`.
4. **GitHub Pages**: em Settings > Pages, escolha *Deploy from a branch*, branch `main`, pasta `/ (root)`.

O site fica em `https://<seu-usuario>.github.io/<nome-do-repo>/`.

## Arquivos

- `index.html`: o app inteiro (HTML, CSS e JS num arquivo só)
- `config.js`: endereço e chave pública do Supabase
- `supabase/schema.sql`: tabela `docs`, regras de acesso, tempo real e bucket de fotos
- `supabase/seed.sql`: dados iniciais vindos da planilha

## Sobre segurança

A chave anon é pública e as regras deixam qualquer pessoa com o link ler e editar, que é o combinado. Não divulguem o link. Em Ajustes > Backup dá pra copiar todos os dados em JSON.
