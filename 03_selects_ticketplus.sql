-- ============================================
-- 03_selects_ticketplus.sql
-- Consultas de exemplo
-- ============================================

SET search_path TO ticketplus;

-- 1) Eventos futuros com local
SELECT 
  e.id_evento,
  e.titulo,
  e.inicio,
  e.fim,
  l.nome    AS nome_local,
  l.cidade,
  l.uf,
  e.status
FROM ticketplus.evento e
JOIN ticketplus.local_evento l ON l.id_local = e.id_local
WHERE e.inicio >= NOW()
ORDER BY e.inicio ASC
LIMIT 10;

-- 2) Quantidade de ingressos por evento
SELECT 
  e.id_evento,
  e.titulo,
  COUNT(i.id_ingresso) AS total_ingressos
FROM ticketplus.evento e
LEFT JOIN ticketplus.ingresso i ON i.id_evento = e.id_evento
GROUP BY e.id_evento, e.titulo
ORDER BY total_ingressos DESC;

-- 3) Vendas de um comprador específico (Bruno)
SELECT 
  v.id_venda,
  u.nome       AS comprador,
  v.data_hora,
  v.canal,
  v.valor_total,
  v.status
FROM ticketplus.venda v
JOIN ticketplus.usuario u ON u.id_usuario = v.id_comprador
WHERE u.email = 'bruno.comprador@ticketplus.com'
ORDER BY v.data_hora DESC;

-- 4) Ingressos VIP emitidos, com evento e comprador
SELECT 
  i.id_ingresso,
  i.codigo_qr,
  i.preco_venda,
  i.status,
  e.titulo        AS evento,
  u.nome          AS comprador
FROM ticketplus.ingresso i
JOIN ticketplus.lote l               ON l.id_lote = i.id_lote
JOIN ticketplus.categoria_ingresso c ON c.id_categoria = l.id_categoria
JOIN ticketplus.evento e             ON e.id_evento = i.id_evento
JOIN ticketplus.venda v              ON v.id_venda = i.id_venda
JOIN ticketplus.usuario u            ON u.id_usuario = v.id_comprador
WHERE c.nome = 'VIP'
  AND i.status = 'EMITIDO'
ORDER BY e.titulo, u.nome;

-- 5) Ingressos validados na portaria principal
SELECT 
  i.id_ingresso,
  i.codigo_qr,
  e.titulo     AS evento,
  vld.data_hora,
  vld.portaria,
  vld.dispositivo
FROM ticketplus.validacao_acesso vld
JOIN ticketplus.ingresso i ON i.id_ingresso = vld.id_ingresso
JOIN ticketplus.evento e   ON e.id_evento = i.id_evento
WHERE vld.portaria = 'Portaria Principal'
  AND vld.valido = TRUE
ORDER BY vld.data_hora;
