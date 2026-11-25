# Controle de Paradas da Produção

Protótipo web responsivo para registrar e consultar paradas de produção.

## Arquivos
- `index.html`: aplicação web.
- `supabase-schema.sql`: estrutura do banco de dados e políticas de acesso.
- `README.md`: instruções.

## Testar localmente
Abra `index.html` em um navegador moderno. Sem configurar o Supabase, os registros ficam salvos somente no navegador/dispositivo (localStorage). Esse modo serve para teste individual, não para operação compartilhada.

## Publicar no GitHub Pages
1. Entre no repositório `controle-paradas-producao`.
2. Envie os arquivos `index.html`, `supabase-schema.sql` e `README.md` para a raiz do repositório.
3. Abra **Settings > Pages**.
4. Em **Build and deployment**, selecione **Deploy from a branch**.
5. Escolha a branch `main` e a pasta `/ (root)`, depois salve.
6. Aguarde a publicação indicada pelo GitHub Pages.

## Configurar banco compartilhado com Supabase
1. Crie um projeto no Supabase.
2. No painel do projeto, abra **SQL Editor** e execute todo o conteúdo de `supabase-schema.sql`.
3. Em **Project Settings > API**, copie a **Project URL** e a chave pública **anon/publishable**.
4. Abra o site publicado, vá em **Configurações** e informe esses dois valores; clique em **Conectar**.
5. No Supabase, abra **Authentication > Users** e crie uma conta para cada operador autorizado.
6. Cada operador entra no site com seu e-mail e senha.

**Segurança:** use somente a chave pública (anon/publishable) no site. Nunca publique a chave `service_role`/secret. As políticas RLS do SQL exigem usuário autenticado para ler ou alterar dados. Restrinja a criação de usuários aos administradores.

## O que já está incluído
- Quatro linhas e listas específicas de equipamentos/pontos.
- Seleção dinâmica de equipamentos conforme a linha.
- Motivos padronizados de parada.
- Horários de início e término informados manualmente.
- Término em branco para parada em andamento.
- Cálculo automático da duração.
- Edição de registros e várias paradas simultâneas.
- Painel diário, histórico, filtros, relatórios por linha e reincidência.
- Exportação CSV compatível com Excel, imagem PNG do relatório e impressão para salvar em PDF.

## Observações para validação antes do uso oficial
- Confirmar a lista final de equipamentos e motivos com a Produção.
- Testar com operadores em celulares diferentes.
- Definir quem poderá criar usuários e administrar o Supabase.
- A exportação CSV pode ser aberta no Excel. O PDF é gerado pela opção de impressão do navegador.
- Este protótipo não registra usuário responsável pela ocorrência nem trilha de auditoria, conforme alinhado na definição inicial.
