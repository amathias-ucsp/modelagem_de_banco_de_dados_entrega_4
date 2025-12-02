# TicketPlus — Scripts SQL

Scripts do mini-mundo TicketPlus usados em uma atividade acadêmica de modelagem e implementação de banco de dados. O cenário representa uma plataforma de venda de ingressos para eventos presenciais e online, com usuários, eventos, locais, categorias de ingresso, lotes, vendas, pagamentos, ingressos e validações de acesso. Tudo foi modelado em PostgreSQL dentro do schema `ticketplus`.

## Arquivos SQL
- `00_create_database.sql`: cria o banco `ticketplus`, conecta e define o schema.
- `01_create_tables.sql`: DDL das tabelas principais, chaves primárias/estrangeiras e restrições de domínio (CHECK).
- `02_inserts_ticketplus.sql`: dados de exemplo para usuários, locais, categorias, eventos, lotes, vendas, pagamentos, ingressos e validações.
- `03_selects_ticketplus.sql`: consultas de exemplo para eventos, ingressos, vendas e validações.
- `04_updates_deletes_ticketplus.sql`: comandos de atualização e limpeza de dados (cancelar evento, ajustar lotes, corrigir email, remover pendências).

## Como executar no PostgreSQL
Pré-requisitos: PostgreSQL instalado, acesso via `psql` ou pgAdmin.

### Via psql
1. Acesse o terminal e rode, em ordem:
   ```psql
   \i 00_create_database.sql
   \i 01_create_tables.sql
   \i 02_inserts_ticketplus.sql
   \i 03_selects_ticketplus.sql
   \i 04_updates_deletes_ticketplus.sql
   ```
2. O arquivo `00_create_database.sql` cria o banco e o schema; os demais usam `SET search_path TO ticketplus;`, então basta estar conectado ao banco `ticketplus` após o primeiro script.

### Via pgAdmin
1. Crie uma conexão e abra o Query Tool.
2. Execute os arquivos na ordem acima. No `00_create_database.sql`, após criar o banco, selecione `ticketplus` no navegador de objetos e continue a rodar `01_create_tables.sql`, `02_inserts_ticketplus.sql`, `03_selects_ticketplus.sql` e `04_updates_deletes_ticketplus.sql`.

## Observações e extensões
- Relacionamentos principais: `evento` referencia `usuario` (organizador) e `local_evento`; `lote` referencia `evento` e `categoria_ingresso`; `venda` referencia `usuario` (comprador); `pagamento` é 1:1 com `venda`; `ingresso` referencia `venda`, `evento` e `lote`; `validacao_acesso` é 1:1 com `ingresso`.
- Restrições: uso de CHECK para status e tipos, UNIQUE em emails, QR codes e vínculo de pagamento/validação.
- Possíveis extensões: índices para buscas por evento/data; triggers para controlar capacidade e decremento de ingressos por lote; histórico de status de pagamento/ingresso; tabela de cupons ou descontos; logging de tentativas de validação inválidas.
