-- ============================================================
-- Insert de aluno real: CAUA BARROS MOREIRA (matricula 2320424/0)
-- Gerado a partir do historico escolar UNIFOR - dados reais.
-- ID = 2320424 (a matricula real), para o login ser feito com ela.
--
-- Script IDEMPOTENTE e INDEPENDENTE de ordem:
--   - cria a coluna Financeiro.data_vencimento se ainda nao existir
--   - apaga os dados do 2320424 antes de reinserir
--   - todas as disciplinas usadas por ele entram com INSERT IGNORE, entao
--     pode rodar antes ou depois do insert_aluno_real.sql (Pedro)
-- Tudo (menos a checagem de coluna) roda dentro de uma transacao:
-- se der erro no meio, o run_sql.py fecha a conexao e nada e gravado.
--
-- Uso:
--   py run_sql.py insert_aluno_real_caua.sql <ENDPOINT_RDS> <USUARIO> tcc_universidade
-- ============================================================
SET NAMES utf8mb4;
USE tcc_universidade;

-- ---- 1) Garante a coluna data_vencimento (no-op se ja existir) ----
SET @tem_coluna = (SELECT COUNT(*) FROM information_schema.COLUMNS
                   WHERE TABLE_SCHEMA = DATABASE()
                     AND TABLE_NAME = 'Financeiro'
                     AND COLUMN_NAME = 'data_vencimento');
SET @ddl = IF(@tem_coluna = 0,
              'ALTER TABLE Financeiro ADD COLUMN data_vencimento DATE NOT NULL AFTER status_pagamento',
              'DO 0');
PREPARE stmt_col FROM @ddl;
EXECUTE stmt_col;
DEALLOCATE PREPARE stmt_col;

-- ---- 2) Limpa execucao anterior deste aluno (filhos antes dos pais) ----
START TRANSACTION;

DELETE FROM Desempenho WHERE matricula_aluno = 2320424;
DELETE FROM Financeiro WHERE fk_matricula_aluno = 2320424;
DELETE FROM Situacao_Academica WHERE fk_matricula_aluno = 2320424;
DELETE FROM Aluno WHERE id = 2320424;

-- ---- 3) DISCIPLINAS EXCLUSIVAS DESTE ALUNO (optativas) ----
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('H726R', 'ARTE E CULTURA BRASILEIRA', 72, 'Optativa');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('H799R', 'LIBRAS', 36, 'Optativa');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('J005R', 'DIREITOS HUMANOS', 72, 'Optativa');

-- ---- 3b) DISCIPLINAS COMPARTILHADAS (mesmas do historico do Pedro) ----
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('N394R', 'COMPUT GRAF REALIDADE VIRTUAL', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T096R', 'POSTURA PROF COM INTERPESSOAL', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T100R', 'MODELAGEM PROB MATEMATICA', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T105R', 'DESAFIOS DO CIBERESPACO', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T113R', 'EXPERIENCIA EMPREENDEDORA', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T116R', 'ETICA EM COMPUTACAO', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T161R', 'EXPERIMENTACAO ORIENTADA', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T162R', 'RES PROBLEMAS NAT DISCRETA', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T163R', 'INTERACAO HUMANO-COMPUTADOR', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T166R', 'EXPERIMENTACAO DE PROTOTIPOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T169R', 'SIST CIBERFISIC COLABORATIVOS', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T193R', 'REQUISITOS E MOD DE SISTEMAS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T197R', 'DESENV PLATAFORMAS MOVEIS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T198R', 'CONSTRUCAO A. DE ALGORITMOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T200R', 'PROJ ARQUITETURA DE SISTEMAS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T203R', 'AMBIENTE DE DADOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T242R', 'DESENV PLATAFORMAS WEB', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T290R', 'RESOLUCAO PROB COM GRAFOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T291R', 'ASPECTOS TEORICOS COMPUTACAO', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T292R', 'COMPUTACAO PARALELA CONCORRENT', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T293R', 'MODELAGEM EM PROG MATEMATICA', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T296R', 'INTEL ARTIFICIAL COMPUTACIONAL', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T300R', 'PROGRAMACAO FUNCIONAL', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T303R', 'PROJ DE SISTEMA OPERACIONAL', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T304R', 'TESTE VALIDACAO DE SISTEMAS', 72, 'Optativa');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T310R', 'PROJETO DE REDES CONVERGENTES', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T319R', 'PROJETO FINAL INTEGRADOR I', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T326R', 'CIENCIA DOS DADOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T333R', 'PROJETO BANCO DE DADOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T334R', 'MODEL AVALIACAO DE DESEMPENHO', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T335R', 'COMPUTACAO DISTRIBUIDA', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T339R', 'INOVACAO SOLUCOES COMPUTACION', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T390R', 'ESTRUTURA DE DADOS', 72, 'Obrigatoria');

-- ---- 4) ALUNO ----
INSERT INTO Aluno (id, nome, CPF, senha, curso, semestre_atual, status_aluno) VALUES (2320424, 'Cauã Barros Moreira', '06643105323', '$2b$12$N8cGtsJonfTAveWZd7tnLeltl5yZx9m95IW9hsPhSRnKC811HELmS', 'Ciência da Computação', '2026.2', 'Ativo');

-- ---- 5) SITUACAO ACADEMICA ----
INSERT INTO Situacao_Academica (fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida) VALUES (2320424, 2664, 3004, 200, 252);

-- ---- 6) FINANCEIRO (Ago/2023 a Dez/2026, 41 meses) ----
-- Jul/2026 e Ago/2026: reais (Pago). Set-Dez/2026: reais (Em aberto, desconto real R$94,37).
-- Demais meses: sinteticos ~N(2097, 150) (seed=7), na mesma media dos valores reais do aluno.
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '08/2023', 2058.62, 0.00, 'Pago', '2023-08-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '09/2023', 2173.71, 0.00, 'Pago', '2023-09-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '10/2023', 2063.09, 0.00, 'Pago', '2023-10-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '11/2023', 2049.74, 0.00, 'Pago', '2023-11-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '12/2023', 1957.50, 0.00, 'Pago', '2023-12-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '01/2024', 2065.00, 0.00, 'Pago', '2024-01-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '02/2024', 2263.79, 0.00, 'Pago', '2024-02-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '03/2024', 2160.62, 0.00, 'Pago', '2024-03-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '04/2024', 2252.53, 0.00, 'Pago', '2024-04-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '05/2024', 2134.34, 0.00, 'Pago', '2024-05-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '06/2024', 2156.22, 0.00, 'Pago', '2024-06-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '07/2024', 2124.80, 0.00, 'Pago', '2024-07-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '08/2024', 1847.09, 0.00, 'Pago', '2024-08-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '09/2024', 2225.29, 0.00, 'Pago', '2024-09-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '10/2024', 2172.96, 0.00, 'Pago', '2024-10-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '11/2024', 2171.82, 0.00, 'Pago', '2024-11-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '12/2024', 1843.30, 0.00, 'Pago', '2024-12-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '01/2025', 1835.42, 0.00, 'Pago', '2025-01-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '02/2025', 1963.56, 0.00, 'Pago', '2025-02-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '03/2025', 2026.77, 0.00, 'Pago', '2025-03-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '04/2025', 2142.82, 0.00, 'Pago', '2025-04-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '05/2025', 2090.11, 0.00, 'Pago', '2025-05-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '06/2025', 2175.15, 0.00, 'Pago', '2025-06-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '07/2025', 2000.66, 0.00, 'Pago', '2025-07-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '08/2025', 2143.31, 0.00, 'Pago', '2025-08-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '09/2025', 2156.12, 0.00, 'Pago', '2025-09-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '10/2025', 1997.83, 0.00, 'Pago', '2025-10-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '11/2025', 2354.63, 0.00, 'Pago', '2025-11-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '12/2025', 2180.49, 0.00, 'Pago', '2025-12-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '01/2026', 2276.55, 0.00, 'Pago', '2026-01-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '02/2026', 2003.95, 0.00, 'Pago', '2026-02-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '03/2026', 1986.07, 0.00, 'Pago', '2026-03-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '04/2026', 2045.39, 0.00, 'Pago', '2026-04-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '05/2026', 2081.04, 0.00, 'Pago', '2026-05-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '06/2026', 2191.81, 0.00, 'Pago', '2026-06-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '07/2026', 2097.00, 0.00, 'Pago', '2026-07-03');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '08/2026', 2097.00, 0.00, 'Pago', '2026-08-25');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '09/2026', 2097.00, 94.37, 'Em aberto', '2026-09-17');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '10/2026', 2097.00, 94.37, 'Em aberto', '2026-10-17');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '11/2026', 2097.00, 94.37, 'Em aberto', '2026-11-17');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2320424, '12/2026', 2097.00, 94.37, 'Em aberto', '2026-12-17');

-- ---- 7) DESEMPENHO (36 registros - todas aprovadas, sem trancamento/reprovacao) ----
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T105R', 2320424, NULL, NULL, 10.0, 89, NULL, 1, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T166R', 2320424, NULL, NULL, 9.8, 97, NULL, 1, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T161R', 2320424, NULL, NULL, 10.0, 95, NULL, 1, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T163R', 2320424, 9.0, 8.1, 10.0, 89, NULL, 1, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T100R', 2320424, 10.0, 10.0, 10.0, 92, NULL, 1, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T096R', 2320424, 10.0, 9.5, 9.5, 86, NULL, 1, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T197R', 2320424, NULL, NULL, 10.0, 86, NULL, 2, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T390R', 2320424, 10.0, 8.6, 10.0, 86, NULL, 2, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T193R', 2320424, 7.5, 9.3, 7.0, 86, NULL, 2, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T162R', 2320424, 9.8, 8.5, 9.0, 89, NULL, 2, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T169R', 2320424, NULL, NULL, 9.8, 95, NULL, 2, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T116R', 2320424, 8.0, 8.0, 10.0, 100, NULL, 2, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T203R', 2320424, NULL, NULL, 9.3, 89, NULL, 3, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('H726R', 2320424, 7.7, 6.2, 10.0, 100, NULL, 3, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T198R', 2320424, 10.0, 10.0, 9.3, 86, NULL, 3, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T242R', 2320424, NULL, NULL, 9.5, 92, NULL, 3, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('H799R', 2320424, 8.5, 9.2, 7.0, 100, NULL, 3, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T200R', 2320424, NULL, NULL, 10.0, 92, NULL, 3, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('J005R', 2320424, 5.5, 6.5, 9.0, 100, NULL, 4, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T113R', 2320424, NULL, NULL, 7.8, 100, NULL, 4, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T293R', 2320424, 5.4, 8.5, 10.0, 95, NULL, 4, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T300R', 2320424, 6.4, 10.0, 10.0, 93, NULL, 4, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T303R', 2320424, NULL, NULL, 8.5, 89, NULL, 4, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T290R', 2320424, 7.5, 6.1, 8.5, 92, NULL, 4, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T291R', 2320424, 8.5, 9.1, 7.5, 92, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('N394R', 2320424, NULL, NULL, 8.9, 86, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T292R', 2320424, 9.0, 8.0, 10.0, 84, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T296R', 2320424, 6.4, 6.3, 8.6, 95, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T310R', 2320424, NULL, NULL, 9.5, 86, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T304R', 2320424, 6.5, 8.5, 9.0, 100, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T326R', 2320424, NULL, NULL, 7.3, 86, NULL, 6, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T335R', 2320424, 10.0, 9.0, 10.0, 84, NULL, 6, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T339R', 2320424, NULL, NULL, 8.5, 100, NULL, 6, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T334R', 2320424, 10.0, 10.0, 7.4, 84, NULL, 6, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T333R', 2320424, NULL, NULL, 10.0, 86, NULL, 6, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T319R', 2320424, NULL, NULL, 9.3, 97, NULL, 6, 'APROVADO');

COMMIT;

-- ATENCAO: o AUTO_INCREMENT da Aluno acompanha o maior id gravado (2320424 -> 2320425).
-- Novos cadastros via POST /auth/register recebem matriculas a partir dai.
