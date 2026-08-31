-- ============================================================
-- Preenche horario / professor / datas de prova das disciplinas dos
-- alunos reais (codigos com sufixo R), que entraram sem esses campos.
--
-- Sem isso, GET /aluno/horarios e GET /aluno/calendario-avaliacoes
-- retornam null para as matriculas 2013702 e 2320424.
--
-- Dados sinteticos, no mesmo padrao das 147 disciplinas ficticias:
--   horario         'M2AB'..'N6EF' (turno + dia da semana + bloco), unico por disciplina
--   professor       nome ficticio, um por disciplina
--   tipo_avaliacao  deduzido do historico: so nota final -> 'Unica', senao 'Tradicional'
--   provas          semestre 2026.2 - AV1 set/2026, AV2 out-nov/2026, AV3 dez/2026 (dias uteis)
--                   sem duas provas no mesmo dia para o mesmo aluno no semestre atual
--
-- Idempotente (UPDATE por codDisciplina). Nao toca nas disciplinas ficticias.
--
-- Uso:
--   py run_sql.py update_disciplinas_horarios.sql <ENDPOINT_RDS> <USUARIO> tcc_universidade
-- ============================================================
SET NAMES utf8mb4;
USE tcc_universidade;

START TRANSACTION;

UPDATE Disciplina SET professor = 'Prof. Isabel Ibiapina', horario = 'M3EF', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-24', data_prova_av2 = '2026-11-05', data_prova_av3 = '2026-12-17' WHERE codDisciplina = 'H726R';
UPDATE Disciplina SET professor = 'Prof. Joao Jucá', horario = 'M2CD', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-25', data_prova_av2 = '2026-11-06', data_prova_av3 = '2026-12-18' WHERE codDisciplina = 'H799R';
UPDATE Disciplina SET professor = 'Prof. Karina Klein', horario = 'N6CD', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-14', data_prova_av2 = '2026-10-26', data_prova_av3 = '2026-12-07' WHERE codDisciplina = 'J005R';
UPDATE Disciplina SET professor = 'Prof. Ana Almeida', horario = 'T5CD', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-14', data_prova_av2 = '2026-10-26', data_prova_av3 = '2026-12-07' WHERE codDisciplina = 'N394R';
UPDATE Disciplina SET professor = 'Prof. Lucas Lima', horario = 'T2EF', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-15', data_prova_av2 = '2026-10-27', data_prova_av3 = '2026-12-08' WHERE codDisciplina = 'T096R';
UPDATE Disciplina SET professor = 'Prof. Marta Moreira', horario = 'T4CD', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-16', data_prova_av2 = '2026-10-28', data_prova_av3 = '2026-12-09' WHERE codDisciplina = 'T099R';
UPDATE Disciplina SET professor = 'Prof. Nelson Nogueira', horario = 'N2AB', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-17', data_prova_av2 = '2026-10-29', data_prova_av3 = '2026-12-10' WHERE codDisciplina = 'T100R';
UPDATE Disciplina SET professor = 'Prof. Olivia Oliveira', horario = 'T3AB', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-18', data_prova_av2 = '2026-10-30', data_prova_av3 = '2026-12-11' WHERE codDisciplina = 'T105R';
UPDATE Disciplina SET professor = 'Prof. Paulo Pinheiro', horario = 'T2CD', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-21', data_prova_av2 = '2026-11-02', data_prova_av3 = '2026-12-14' WHERE codDisciplina = 'T113R';
UPDATE Disciplina SET professor = 'Prof. Queiroz Quezado', horario = 'M5EF', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-22', data_prova_av2 = '2026-11-03', data_prova_av3 = '2026-12-15' WHERE codDisciplina = 'T116R';
UPDATE Disciplina SET professor = 'Prof. Renata Rocha', horario = 'M4EF', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-23', data_prova_av2 = '2026-11-04', data_prova_av3 = '2026-12-16' WHERE codDisciplina = 'T160R';
UPDATE Disciplina SET professor = 'Prof. Sergio Sampaio', horario = 'M6AB', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-24', data_prova_av2 = '2026-11-05', data_prova_av3 = '2026-12-17' WHERE codDisciplina = 'T161R';
UPDATE Disciplina SET professor = 'Prof. Tatiane Teixeira', horario = 'N5CD', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-25', data_prova_av2 = '2026-11-06', data_prova_av3 = '2026-12-18' WHERE codDisciplina = 'T162R';
UPDATE Disciplina SET professor = 'Prof. Ubirajara Uchoa', horario = 'M5CD', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-14', data_prova_av2 = '2026-10-26', data_prova_av3 = '2026-12-07' WHERE codDisciplina = 'T163R';
UPDATE Disciplina SET professor = 'Prof. Vanessa Viana', horario = 'N5EF', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-15', data_prova_av2 = '2026-10-27', data_prova_av3 = '2026-12-08' WHERE codDisciplina = 'T164R';
UPDATE Disciplina SET professor = 'Prof. Wagner Weber', horario = 'T4AB', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-16', data_prova_av2 = '2026-10-28', data_prova_av3 = '2026-12-09' WHERE codDisciplina = 'T166R';
UPDATE Disciplina SET professor = 'Prof. Xenia Xavier', horario = 'N3CD', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-17', data_prova_av2 = '2026-10-29', data_prova_av3 = '2026-12-10' WHERE codDisciplina = 'T168R';
UPDATE Disciplina SET professor = 'Prof. Yuri Yamamoto', horario = 'N5AB', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-18', data_prova_av2 = '2026-10-30', data_prova_av3 = '2026-12-11' WHERE codDisciplina = 'T169R';
UPDATE Disciplina SET professor = 'Prof. Zilda Zaranza', horario = 'N3AB', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-21', data_prova_av2 = '2026-11-02', data_prova_av3 = '2026-12-14' WHERE codDisciplina = 'T193R';
UPDATE Disciplina SET professor = 'Prof. Andre Alencar', horario = 'N4AB', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-22', data_prova_av2 = '2026-11-03', data_prova_av3 = '2026-12-15' WHERE codDisciplina = 'T196R';
UPDATE Disciplina SET professor = 'Prof. Beatriz Bezerra', horario = 'M5AB', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-23', data_prova_av2 = '2026-11-04', data_prova_av3 = '2026-12-16' WHERE codDisciplina = 'T197R';
UPDATE Disciplina SET professor = 'Prof. Cesar Cavalcante', horario = 'M3AB', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-24', data_prova_av2 = '2026-11-05', data_prova_av3 = '2026-12-17' WHERE codDisciplina = 'T198R';
UPDATE Disciplina SET professor = 'Prof. Debora Dias', horario = 'M2EF', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-25', data_prova_av2 = '2026-11-06', data_prova_av3 = '2026-12-18' WHERE codDisciplina = 'T199R';
UPDATE Disciplina SET professor = 'Prof. Eduardo Escobar', horario = 'T3CD', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-14', data_prova_av2 = '2026-10-26', data_prova_av3 = '2026-12-07' WHERE codDisciplina = 'T200R';
UPDATE Disciplina SET professor = 'Prof. Flavia Ferreira', horario = 'M2AB', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-15', data_prova_av2 = '2026-10-27', data_prova_av3 = '2026-12-08' WHERE codDisciplina = 'T203R';
UPDATE Disciplina SET professor = 'Prof. Gustavo Guedes', horario = 'T2AB', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-16', data_prova_av2 = '2026-10-28', data_prova_av3 = '2026-12-09' WHERE codDisciplina = 'T242R';
UPDATE Disciplina SET professor = 'Prof. Heloisa Herculano', horario = 'T6CD', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-17', data_prova_av2 = '2026-10-29', data_prova_av3 = '2026-12-10' WHERE codDisciplina = 'T289R';
UPDATE Disciplina SET professor = 'Prof. Igor Isidoro', horario = 'N2CD', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-18', data_prova_av2 = '2026-10-30', data_prova_av3 = '2026-12-11' WHERE codDisciplina = 'T290R';
UPDATE Disciplina SET professor = 'Prof. Juliana Junqueira', horario = 'N4CD', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-21', data_prova_av2 = '2026-11-02', data_prova_av3 = '2026-12-14' WHERE codDisciplina = 'T291R';
UPDATE Disciplina SET professor = 'Prof. Kleber Kubitschek', horario = 'T5EF', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-22', data_prova_av2 = '2026-11-03', data_prova_av3 = '2026-12-15' WHERE codDisciplina = 'T292R';
UPDATE Disciplina SET professor = 'Prof. Larissa Leitao', horario = 'N3EF', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-23', data_prova_av2 = '2026-11-04', data_prova_av3 = '2026-12-16' WHERE codDisciplina = 'T293R';
UPDATE Disciplina SET professor = 'Prof. Marcelo Macedo', horario = 'N4EF', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-24', data_prova_av2 = '2026-11-05', data_prova_av3 = '2026-12-17' WHERE codDisciplina = 'T295R';
UPDATE Disciplina SET professor = 'Prof. Natalia Nunes', horario = 'M6EF', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-25', data_prova_av2 = '2026-11-06', data_prova_av3 = '2026-12-18' WHERE codDisciplina = 'T296R';
UPDATE Disciplina SET professor = 'Prof. Otavio Opa', horario = 'M4AB', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-14', data_prova_av2 = '2026-10-26', data_prova_av3 = '2026-12-07' WHERE codDisciplina = 'T300R';
UPDATE Disciplina SET professor = 'Prof. Priscila Peixoto', horario = 'N6AB', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-15', data_prova_av2 = '2026-10-27', data_prova_av3 = '2026-12-08' WHERE codDisciplina = 'T303R';
UPDATE Disciplina SET professor = 'Prof. Bruno Barros', horario = 'T4EF', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-15', data_prova_av2 = '2026-10-27', data_prova_av3 = '2026-12-08' WHERE codDisciplina = 'T304R';
UPDATE Disciplina SET professor = 'Prof. Rodrigo Queiroga', horario = 'N2EF', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-16', data_prova_av2 = '2026-10-28', data_prova_av3 = '2026-12-09' WHERE codDisciplina = 'T310R';
UPDATE Disciplina SET professor = 'Prof. Carla Carvalho', horario = 'N6EF', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-16', data_prova_av2 = '2026-10-28', data_prova_av3 = '2026-12-09' WHERE codDisciplina = 'T319R';
UPDATE Disciplina SET professor = 'Prof. Daniel Duarte', horario = 'T5AB', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-17', data_prova_av2 = '2026-10-29', data_prova_av3 = '2026-12-10' WHERE codDisciplina = 'T326R';
UPDATE Disciplina SET professor = 'Prof. Elaine Esteves', horario = 'T6EF', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-18', data_prova_av2 = '2026-10-30', data_prova_av3 = '2026-12-11' WHERE codDisciplina = 'T333R';
UPDATE Disciplina SET professor = 'Prof. Fabio Freitas', horario = 'M6CD', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-21', data_prova_av2 = '2026-11-02', data_prova_av3 = '2026-12-14' WHERE codDisciplina = 'T334R';
UPDATE Disciplina SET professor = 'Prof. Gisele Gomes', horario = 'M3CD', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-22', data_prova_av2 = '2026-11-03', data_prova_av3 = '2026-12-15' WHERE codDisciplina = 'T335R';
UPDATE Disciplina SET professor = 'Prof. Helio Holanda', horario = 'T6AB', tipo_avaliacao = 'Unica', data_prova_av1 = '2026-09-23', data_prova_av2 = '2026-11-04', data_prova_av3 = '2026-12-16' WHERE codDisciplina = 'T339R';
UPDATE Disciplina SET professor = 'Prof. Silvia Ramos', horario = 'T3EF', tipo_avaliacao = 'Tradicional', data_prova_av1 = '2026-09-17', data_prova_av2 = '2026-10-29', data_prova_av3 = '2026-12-10' WHERE codDisciplina = 'T390R';

COMMIT;
