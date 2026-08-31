-- ============================================================
-- Insert de aluno real: PEDRO PEREIRA DA SILVA (matricula 2013702/9)
-- Gerado a partir do historico escolar UNIFOR - dados reais.
-- ID = 2013702 (a matricula real), para o login ser feito com ela.
-- Os 500 alunos ficticios continuam ocupando os ids 1-500.
--
-- Script IDEMPOTENTE: pode ser executado mais de uma vez.
--   - cria a coluna Financeiro.data_vencimento se ainda nao existir
--   - apaga os dados do 2013702 antes de reinserir
--   - disciplinas usam INSERT IGNORE (nao duplicam)
-- Tudo (menos a checagem de coluna) roda dentro de uma transacao:
-- se der erro no meio, o run_sql.py fecha a conexao e nada e gravado.
--
-- Uso:
--   py run_sql.py insert_aluno_real.sql <ENDPOINT_RDS> <USUARIO> tcc_universidade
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

DELETE FROM Desempenho WHERE matricula_aluno = 2013702;
DELETE FROM Financeiro WHERE fk_matricula_aluno = 2013702;
DELETE FROM Situacao_Academica WHERE fk_matricula_aluno = 2013702;
DELETE FROM Aluno WHERE id = 2013702;

-- ---- 3) DISCIPLINAS (codigos com sufixo R p/ nao colidir com os ficticios) ----
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T105R', 'DESAFIOS DO CIBERESPACO', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T161R', 'EXPERIMENTACAO ORIENTADA', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T099R', 'FUND SIST COMPUTACIONAIS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T100R', 'MODELAGEM PROB MATEMATICA', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T096R', 'POSTURA PROF COM INTERPESSOAL', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T160R', 'RACIOCINIO LOGICO ALGORITMICO', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T196R', 'ARQUITETURA DE COMPUTADORES', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T166R', 'EXPERIMENTACAO DE PROTOTIPOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T163R', 'INTERACAO HUMANO-COMPUTADOR', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T164R', 'PROGRAMACAO ORIENT OBJETOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T168R', 'ALGEBRA E GEOM COMPUTACIONAL', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T197R', 'DESENV PLATAFORMAS MOVEIS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T193R', 'REQUISITOS E MOD DE SISTEMAS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T169R', 'SIST CIBERFISIC COLABORATIVOS', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T116R', 'ETICA EM COMPUTACAO', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T198R', 'CONSTRUCAO A. DE ALGORITMOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T242R', 'DESENV PLATAFORMAS WEB', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T390R', 'ESTRUTURA DE DADOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T199R', 'MET QUANT EM COMPUTACAO', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T200R', 'PROJ ARQUITETURA DE SISTEMAS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T162R', 'RES PROBLEMAS NAT DISCRETA', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T203R', 'AMBIENTE DE DADOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T113R', 'EXPERIENCIA EMPREENDEDORA', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T289R', 'GERENCIAMENTOS DE PROJETOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T293R', 'MODELAGEM EM PROG MATEMATICA', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T303R', 'PROJ DE SISTEMA OPERACIONAL', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T291R', 'ASPECTOS TEORICOS COMPUTACAO', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T292R', 'COMPUTACAO PARALELA CONCORRENT', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T296R', 'INTEL ARTIFICIAL COMPUTACIONAL', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T295R', 'INVESTIGACAO CIENTIFICA', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T300R', 'PROGRAMACAO FUNCIONAL', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T310R', 'PROJETO DE REDES CONVERGENTES', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T290R', 'RESOLUCAO PROB COM GRAFOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T326R', 'CIENCIA DOS DADOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('N394R', 'COMPUT GRAF REALIDADE VIRTUAL', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T335R', 'COMPUTACAO DISTRIBUIDA', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T339R', 'INOVACAO SOLUCOES COMPUTACION', 36, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T334R', 'MODEL AVALIACAO DE DESEMPENHO', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T333R', 'PROJETO BANCO DE DADOS', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T319R', 'PROJETO FINAL INTEGRADOR I', 72, 'Obrigatoria');
INSERT IGNORE INTO Disciplina (codDisciplina, nome, carga_horaria, tipo_disciplina) VALUES ('T304R', 'TESTE VALIDACAO DE SISTEMAS', 72, 'Optativa');

-- ---- 4) ALUNO ----
INSERT INTO Aluno (id, nome, CPF, senha, curso, semestre_atual, status_aluno) VALUES (2013702, 'Pedro Pereira da Silva', '60408848359', '$2b$12$ULdKivw449W/0z9Del9osOfW/o9ESQhU0r/nzd.RCCRuzs2tTphUO', 'Ciência da Computação', '2026.2', 'Ativo');

-- ---- 5) SITUACAO ACADEMICA ----
INSERT INTO Situacao_Academica (fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida) VALUES (2013702, 2628, 3004, 200, 72);

-- ---- 6) FINANCEIRO (Fev/2022 a Dez/2026, 59 meses) ----
-- Meses com valores reais do portal: 12/2025, 01/2026, 02/2026, 07/2026, 09-12/2026.
-- Demais meses (incl. 08/2026, que tinha inconsistencia no portal): valores sinteticos
-- (distribuicao ~N(2700, 400), seed=42) na mesma media dos valores reais do aluno.
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '02/2022', 2642.36, 0.0, 'Pago', '2022-02-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '03/2022', 2630.84, 0.0, 'Pago', '2022-03-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '04/2022', 2655.47, 0.0, 'Pago', '2022-04-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '05/2022', 2980.79, 0.0, 'Pago', '2022-05-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '06/2022', 2648.96, 0.0, 'Pago', '2022-06-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '07/2022', 2101.06, 0.0, 'Pago', '2022-07-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '08/2022', 2832.93, 0.0, 'Pago', '2022-08-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '09/2022', 2593.07, 0.0, 'Pago', '2022-09-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '10/2022', 2613.22, 0.0, 'Pago', '2022-10-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '11/2022', 2746.35, 0.0, 'Pago', '2022-11-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '12/2022', 2792.92, 0.0, 'Pago', '2022-12-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '01/2023', 3165.42, 0.0, 'Pago', '2023-01-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '02/2023', 2962.65, 0.0, 'Pago', '2023-02-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '03/2023', 2744.20, 0.0, 'Pago', '2023-03-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '04/2023', 2404.67, 0.0, 'Pago', '2023-04-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '05/2023', 2294.14, 0.0, 'Pago', '2023-05-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '06/2023', 2798.54, 0.0, 'Pago', '2023-06-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '07/2023', 3224.43, 0.0, 'Pago', '2023-07-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '08/2023', 2716.66, 0.0, 'Pago', '2023-08-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '09/2023', 2657.47, 0.0, 'Pago', '2023-09-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '10/2023', 2912.71, 0.0, 'Pago', '2023-10-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '11/2023', 2118.58, 0.0, 'Pago', '2023-11-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '12/2023', 2575.09, 0.0, 'Pago', '2023-12-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '01/2024', 2896.15, 0.0, 'Pago', '2024-01-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '02/2024', 3049.36, 0.0, 'Pago', '2024-02-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '03/2024', 2603.75, 0.0, 'Pago', '2024-03-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '04/2024', 2850.64, 0.0, 'Pago', '2024-04-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '05/2024', 2799.29, 0.0, 'Pago', '2024-05-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '06/2024', 3012.93, 0.0, 'Pago', '2024-06-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '07/2024', 2254.71, 0.0, 'Pago', '2024-07-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '08/2024', 2927.30, 0.0, 'Pago', '2024-08-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '09/2024', 2094.19, 0.0, 'Pago', '2024-09-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '10/2024', 1800.00, 0.0, 'Pago', '2024-10-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '11/2024', 2457.24, 0.0, 'Pago', '2024-11-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '12/2024', 2333.68, 0.0, 'Pago', '2024-12-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '01/2025', 3050.40, 0.0, 'Pago', '2025-01-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '02/2025', 2965.71, 0.0, 'Pago', '2025-02-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '03/2025', 2212.37, 0.0, 'Pago', '2025-03-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '04/2025', 3038.94, 0.0, 'Pago', '2025-04-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '05/2025', 2299.12, 0.0, 'Pago', '2025-05-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '06/2025', 2665.50, 0.0, 'Pago', '2025-06-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '07/2025', 2582.44, 0.0, 'Pago', '2025-07-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '08/2025', 2745.77, 0.0, 'Pago', '2025-08-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '09/2025', 3027.45, 0.0, 'Pago', '2025-09-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '10/2025', 2955.37, 0.0, 'Pago', '2025-10-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '11/2025', 2839.95, 0.0, 'Pago', '2025-11-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '12/2025', 2408.01, 0.0, 'Pago', '2025-12-19');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '01/2026', 2097.00, 0.0, 'Pago', '2026-01-09');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '02/2026', 2097.00, 0.0, 'Pago', '2026-02-25');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '03/2026', 2959.98, 0.0, 'Pago', '2026-03-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '04/2026', 2891.40, 0.0, 'Pago', '2026-04-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '05/2026', 2449.21, 0.0, 'Pago', '2026-05-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '06/2026', 2413.05, 0.0, 'Pago', '2026-06-10');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '07/2026', 2097.00, 0.0, 'Pago', '2026-07-03');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '08/2026', 2512.01, 0.0, 'Atrasado', '2026-08-25');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '09/2026', 3277.77, 0.0, 'Em aberto', '2026-09-19');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '10/2026', 3277.77, 0.0, 'Em aberto', '2026-10-19');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '11/2026', 3277.77, 0.0, 'Em aberto', '2026-11-19');
INSERT INTO Financeiro (fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento) VALUES (2013702, '12/2026', 3277.75, 0.0, 'Em aberto', '2026-12-19');

-- ---- 7) DESEMPENHO (53 registros - exclui periodos de TRANCAMENTO) ----
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T105R', 2013702, NULL, NULL, 6.9, 84, NULL, 1, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T161R', 2013702, NULL, NULL, 7.5, 95, NULL, 1, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T099R', 2013702, 7.2, 2.5, 5.5, 92, NULL, 1, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T100R', 2013702, 4.2, 0.0, 2.1, 65, NULL, 1, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T096R', 2013702, 9.0, 5.0, 8.0, 95, NULL, 1, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T160R', 2013702, 10.0, 3.0, 6.0, 89, NULL, 1, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T196R', 2013702, 0.0, 0.0, 0.0, 26, NULL, 2, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T166R', 2013702, NULL, NULL, 0.0, 35, NULL, 2, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T163R', 2013702, 6.5, 5.3, 6.5, 92, NULL, 2, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T100R', 2013702, 0.0, 0.0, 0.0, 21, NULL, 2, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T164R', 2013702, 5.2, 0.0, 2.6, 67, NULL, 2, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T168R', 2013702, 0.0, 0.0, 0.0, 10, NULL, 2, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T196R', 2013702, 0.0, 0.0, 0.0, 21, NULL, 3, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T166R', 2013702, NULL, NULL, 0.0, 21, NULL, 3, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T100R', 2013702, 0.0, 0.0, 0.0, 13, NULL, 3, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T164R', 2013702, 9.5, 8.0, 10.0, 92, NULL, 3, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T168R', 2013702, 0.0, 0.0, 0.0, 18, NULL, 3, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T196R', 2013702, 1.3, 0.0, 0.6, 56, NULL, 4, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T166R', 2013702, NULL, NULL, 9.3, 100, NULL, 4, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T100R', 2013702, 9.0, 6.5, 7.7, 89, NULL, 4, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T168R', 2013702, 1.7, 0.0, 0.8, 51, NULL, 4, 'REPROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T196R', 2013702, 7.0, 9.0, 10.0, 84, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T197R', 2013702, NULL, NULL, 10.0, 92, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T193R', 2013702, 5.5, 6.3, 7.3, 89, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T169R', 2013702, NULL, NULL, 9.9, 95, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T168R', 2013702, 8.0, 5.6, 5.6, 97, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T116R', 2013702, 9.0, 10.0, 9.0, 100, NULL, 5, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T198R', 2013702, 3.9, 4.4, 7.8, 92, NULL, 6, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T242R', 2013702, NULL, NULL, 10.0, 88, NULL, 6, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T390R', 2013702, 3.2, 10.0, 6.0, 97, NULL, 6, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T199R', 2013702, 8.9, 6.5, 6.0, 78, NULL, 6, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T200R', 2013702, NULL, NULL, 9.3, 92, NULL, 6, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T162R', 2013702, 8.3, 8.2, 7.0, 97, NULL, 6, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T203R', 2013702, NULL, NULL, 10.0, 95, NULL, 7, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T113R', 2013702, NULL, NULL, 7.0, 100, NULL, 7, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T289R', 2013702, 8.0, 2.5, 9.0, 100, NULL, 7, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T293R', 2013702, 3.5, 7.0, 7.0, 81, NULL, 7, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T303R', 2013702, NULL, NULL, 7.6, 86, NULL, 7, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T291R', 2013702, 5.5, 5.0, 8.0, 97, NULL, 8, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T292R', 2013702, 10.0, 10.0, 9.0, 84, NULL, 8, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T296R', 2013702, 8.7, 3.0, 4.6, 89, NULL, 8, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T295R', 2013702, NULL, NULL, 8.3, 100, NULL, 8, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T300R', 2013702, 9.6, 10.0, 10.0, 95, NULL, 8, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T310R', 2013702, NULL, NULL, 9.5, 92, NULL, 8, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T290R', 2013702, 5.5, 6.5, 9.5, 78, NULL, 8, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T326R', 2013702, NULL, NULL, 8.2, 84, NULL, 9, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('N394R', 2013702, NULL, NULL, 9.0, 92, NULL, 9, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T335R', 2013702, 9.5, 9.5, 10.0, 84, NULL, 9, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T339R', 2013702, NULL, NULL, 7.7, 100, NULL, 9, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T334R', 2013702, 9.5, 8.0, 10.0, 84, NULL, 9, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T333R', 2013702, NULL, NULL, 10.0, 84, NULL, 9, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T319R', 2013702, NULL, NULL, 9.3, 97, NULL, 9, 'APROVADO');
INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao) VALUES ('T304R', 2013702, 9.0, 5.5, 5.0, 100, NULL, 9, 'APROVADO');

COMMIT;

-- ATENCAO: com o id 2013702 gravado, o AUTO_INCREMENT da Aluno passa a 2013703.
-- Novos cadastros via POST /auth/register recebem matriculas a partir dai.
-- Para o proximo aluno real, use tambem o id explicito da matricula dele.
