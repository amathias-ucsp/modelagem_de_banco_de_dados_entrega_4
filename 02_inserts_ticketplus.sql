-- ============================================
-- 02_inserts_ticketplus.sql
-- População inicial do banco TicketPlus
-- ============================================

SET search_path TO ticketplus;

-- USUÁRIOS
INSERT INTO ticketplus.usuario (id_usuario, nome, email, telefone, cpf, tipo)
VALUES
  (1, 'Ana Souza',     'ana.organizadora@ticketplus.com',   '(11) 90000-0001', '111.111.111-11', 'ORGANIZADOR'),
  (2, 'Bruno Lima',    'bruno.comprador@ticketplus.com',    '(11) 90000-0002', '222.222.222-22', 'COMPRADOR'),
  (3, 'Carla Mendes',  'carla.compradora@ticketplus.com',   '(11) 90000-0003', '333.333.333-33', 'COMPRADOR'),
  (4, 'Administrador', 'admin@ticketplus.com',              '(11) 90000-0004', NULL,             'ADMIN');

-- LOCAIS
INSERT INTO ticketplus.local_evento (id_local, nome, endereco, cidade, uf, tipo_local, url_stream)
VALUES
  (1, 'Arena Central',     'Av. Principal, 1000', 'São Paulo', 'SP', 'PRESENCIAL', NULL),
  (2, 'Teatro Luz',        'Rua das Flores, 200', 'São Paulo', 'SP', 'PRESENCIAL', NULL),
  (3, 'Plataforma Online', NULL,                 'São Paulo', 'SP', 'ONLINE',     'https://stream.ticketplus.com/evento-tech');

-- CATEGORIAS
INSERT INTO ticketplus.categoria_ingresso (id_categoria, nome, descricao, regras)
VALUES
  (1, 'Pista',        'Acesso à pista comum',                 'Entrada por ordem de chegada.'),
  (2, 'VIP',          'Área VIP com visão privilegiada',      'Inclui acesso a área reservada.'),
  (3, 'Meia-Entrada', 'Desconto para estudantes',             'Necessária comprovação na entrada.');

-- EVENTOS
INSERT INTO ticketplus.evento (id_evento, id_organizador, id_local, titulo, descricao, inicio, fim, capacidade_total, status)
VALUES
  (1, 1, 1, 'Festival de Inverno 2025', 'Show com várias bandas.', 
   '2025-11-10 19:00:00', '2025-11-10 23:59:00', 5000, 'ABERTO'),
  (2, 1, 3, 'Tech Summit Online 2025', 'Evento online de tecnologia.', 
   '2025-12-15 09:00:00', '2025-12-15 18:00:00', 2000, 'ABERTO');

-- LOTES
INSERT INTO ticketplus.lote (id_lote, id_evento, id_categoria, nome_lote, preco, qtd_total, qtd_disponivel, ini_venda, fim_venda)
VALUES
  (1, 1, 1, 'Lote 1 Pista',      120.00, 2000, 2000, '2025-11-01 00:00:00', '2025-12-05 23:59:59'),
  (2, 1, 2, 'Lote 1 VIP',        250.00,  500,  500, '2025-11-01 00:00:00', '2025-12-05 23:59:59'),
  (3, 1, 3, 'Lote 1 Meia',        60.00, 1500, 1500, '2025-12-01 00:00:00', '2025-12-05 23:59:59'),
  (4, 2, 3, 'Lote Único Online',  80.00, 1000, 1000, '2025-12-01 00:00:00', '2025-12-14 23:59:59');

-- VENDAS
INSERT INTO ticketplus.venda (id_venda, id_comprador, data_hora, canal, valor_total, status)
VALUES
  (1, 2, '2025-11-10 10:15:00', 'WEB', 240.00, 'PAGO'),
  (2, 2, '2025-11-11 09:30:00', 'WEB', 120.00, 'PAGO'),
  (3, 3, '2025-11-12 20:00:00', 'APP', 250.00, 'PAGO'),
  (4, 3, '2025-11-13 21:30:00', 'APP',  80.00, 'PENDENTE');

-- PAGAMENTOS
INSERT INTO ticketplus.pagamento (id_pagamento, id_venda, meio, valor, data_hora, status_tx, nsu)
VALUES
  (1, 1, 'PIX',    240.00, '2025-11-10 10:16:00', 'APROVADO', 'NSU12345'),
  (2, 2, 'CARTAO', 120.00, '2025-11-11 09:31:00', 'APROVADO', 'NSU12346'),
  (3, 3, 'CARTAO', 250.00, '2025-11-12 20:02:00', 'APROVADO', 'NSU12347'),
  (4, 4, 'PIX',     80.00, '2025-11-13 21:31:00', 'PENDENTE', 'NSU12348');

-- INGRESSOS
INSERT INTO ticketplus.ingresso (id_ingresso, id_venda, id_evento, id_lote, codigo_qr, preco_venda, status)
VALUES
  (1, 1, 1, 1, 'QR-0001-PISTA', 120.00, 'EMITIDO'),
  (2, 1, 1, 1, 'QR-0002-PISTA', 120.00, 'EMITIDO'),
  (3, 2, 1, 3, 'QR-0003-MEIA',   60.00, 'EMITIDO'),
  (4, 2, 1, 3, 'QR-0004-MEIA',   60.00, 'CANCELADO'),
  (5, 3, 1, 2, 'QR-0005-VIP',   250.00, 'EMITIDO'),
  (6, 4, 2, 4, 'QR-0006-ONLINE', 80.00, 'EMITIDO');

-- VALIDAÇÃO
INSERT INTO ticketplus.validacao_acesso (id_validacao, id_ingresso, data_hora, portaria, dispositivo, valido)
VALUES
  (1, 1, '2025-11-10 18:45:00', 'Portaria Principal', 'Leitor 01', TRUE),
  (2, 3, '2025-11-10 19:10:00', 'Portaria Lateral',   'Leitor 02', TRUE),
  (3, 5, '2025-11-10 19:30:00', 'Área VIP',           'Leitor VIP', TRUE);
