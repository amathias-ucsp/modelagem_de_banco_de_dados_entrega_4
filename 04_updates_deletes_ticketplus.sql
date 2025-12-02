-- ============================================
-- 04_updates_deletes_ticketplus.sql
-- Comandos UPDATE e DELETE
-- ============================================

SET search_path TO ticketplus;

-- =========================
-- UPDATES
-- =========================

-- 1) Cancelar um evento
UPDATE ticketplus.evento
SET status = 'CANCELADO'
WHERE id_evento = 2;

-- 2) Ajustar quantidade disponível de um lote
UPDATE ticketplus.lote
SET qtd_disponivel = qtd_disponivel - 2
WHERE id_lote = 1
  AND qtd_disponivel >= 2;

-- 3) Corrigir email de um usuário
UPDATE ticketplus.usuario
SET email = 'bruno.lima@ticketplus.com'
WHERE id_usuario = 2;

-- =========================
-- DELETES
-- =========================

-- 1) Remover ingressos cancelados e suas validações
DELETE FROM ticketplus.validacao_acesso
WHERE id_ingresso IN (
  SELECT id_ingresso FROM ticketplus.ingresso WHERE status = 'CANCELADO'
);

DELETE FROM ticketplus.ingresso
WHERE status = 'CANCELADO';

-- 2) Remover vendas pendentes antigas
DELETE FROM ticketplus.pagamento
WHERE id_venda IN (
  SELECT id_venda FROM ticketplus.venda 
  WHERE status = 'PENDENTE'
    AND data_hora < '2025-11-13 23:59:59'
);

-- 3) Remover validações inválidas (valido = FALSE)
DELETE FROM ticketplus.validacao_acesso
WHERE valido = FALSE;
