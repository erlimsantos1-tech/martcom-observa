-- Executar uma única vez após 01_instalacao.sql.
begin;
insert into public.incidentes(sistema,descricao,criticidade,status,data_ocorrencia,origem) values
('Webhook','INC-SIM-003: webhook de lead Atlas duplicado com mesmo identificador','media','resolvido','2026-12-12 15:00:00+00','sintetica'),
('Email','INC-SIM-001: notificacao comercial Atlas rejeitada por endereco invalido','media','aberto','2026-12-12 13:00:00+00','sintetica'),
('ERP','INC-SIM-002: integracao de oportunidade comercial Atlas com ERP retorna HTTP 503','alta','investigando','2026-12-12 14:00:00+00','sintetica'),
('Monitoramento','INC-SIM-004: ausencia de eventos de atendimento Atlas, processamento nao confirmado','alta','aberto','2026-12-12 16:00:00+00','sintetica');
commit;
