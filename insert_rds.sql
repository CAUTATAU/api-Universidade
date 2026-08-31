-- Carga completa para RDS / MySQL
-- Use depois de criar o schema com database/init.sql.
-- A matricula do aluno e o proprio Aluno.id AUTO_INCREMENT.
-- Este arquivo limpa as tabelas e reseta o AUTO_INCREMENT para manter IDs 1..500.
-- Financeiro: 1 boleto 04/2026 por aluno (data_vencimento = dia 10 do mes de referencia).
-- Para uma carga mensal completa (2024-2026), rode python gera_seed_financeiro.py depois.

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE Desempenho;
TRUNCATE TABLE Financeiro;
TRUNCATE TABLE Situacao_Academica;
TRUNCATE TABLE Aluno;
TRUNCATE TABLE Disciplina;

ALTER TABLE Aluno AUTO_INCREMENT = 1;

SET FOREIGN_KEY_CHECKS = 1;
-- DISCIPLINAS/TURMAS

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T497', 'Algoritmos Avancados', 'Prof. Eduardo Lima', 'M3AB', '2026-03-12', '2026-05-17', '2026-06-19', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T560', 'Algoritmos Avancados', 'Prof. Olivia Carvalho', 'N6AB', '2026-03-27', '2026-05-15', '2026-06-22', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T411', 'Banco de Dados', 'Prof. Eduardo Costa', 'M3EF', '2026-03-19', '2026-05-25', '2026-06-20', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T440', 'Banco de Dados', 'Prof. Ana Oliveira', 'M2CD', '2026-03-22', '2026-05-22', '2026-06-20', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T870', 'Banco de Dados', 'Prof. Helena Costa', 'T3EF', '2026-03-15', '2026-05-16', '2026-06-18', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T210', 'Banco de Dados', 'Prof. Olivia Silva', 'N5CD', '2026-03-10', '2026-05-16', '2026-06-17', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T603', 'Banco de Dados', 'Prof. Fernanda Almeida', 'T5EF', '2026-03-27', '2026-05-22', '2026-06-21', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T656', 'Redes de Computadores', 'Prof. Eduardo Oliveira', 'T6AB', '2026-03-22', '2026-05-16', '2026-06-15', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T549', 'Redes de Computadores', 'Prof. Lucas Alves', 'M4AB', '2026-03-17', '2026-05-25', '2026-06-18', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T296', 'Redes de Computadores', 'Prof. Fernanda Lima', 'T2AB', '2026-03-25', '2026-05-17', '2026-06-24', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T237', 'Redes de Computadores', 'Prof. Gabriel Souza', 'T4CD', '2026-03-10', '2026-05-26', '2026-06-10', 72, 'Optativa', 'Tradicional');
INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T742', 'Inteligencia Artificial', 'Prof. Juliana Gomes', 'M5CD', '2026-03-14', '2026-05-25', '2026-06-14', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T420', 'Inteligencia Artificial', 'Prof. Gabriel Ribeiro', 'T2AB', '2026-03-20', '2026-05-21', '2026-06-15', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T918', 'Inteligencia Artificial', 'Prof. Lucas Santos', 'M6CD', '2026-03-24', '2026-05-25', '2026-06-10', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T812', 'Inteligencia Artificial', 'Prof. Juliana Oliveira', 'N5AB', '2026-03-11', '2026-05-26', '2026-06-12', 72, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T477', 'Inteligencia Artificial', 'Prof. Quintino Carvalho', 'M4EF', '2026-03-17', '2026-05-19', '2026-06-21', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T759', 'Sistemas Operacionais', 'Prof. Samuel Pereira', 'M2AB', '2026-03-17', '2026-05-13', '2026-06-21', 72, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T100', 'Sistemas Operacionais', 'Prof. Lara Costa', 'M2CD', '2026-03-24', '2026-05-23', '2026-06-21', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T622', 'Sistemas Operacionais', 'Prof. Lucas Lima', 'M4EF', '2026-03-26', '2026-05-11', '2026-06-14', 72, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T753', 'Engenharia de Software', 'Prof. Wagner Ferreira', 'T5EF', '2026-03-16', '2026-05-23', '2026-06-23', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T551', 'Engenharia de Software', 'Prof. Ana Alves', 'M3AB', '2026-03-24', '2026-05-28', '2026-06-10', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T302', 'Engenharia de Software', 'Prof. Ana Martins', 'M4EF', '2026-03-22', '2026-05-28', '2026-06-18', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T972', 'Computacao em Nuvem', 'Prof. Lucas Santos', 'N3CD', '2026-03-17', '2026-05-27', '2026-06-25', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T783', 'Computacao em Nuvem', 'Prof. Ana Rodrigues', 'M3EF', '2026-03-15', '2026-05-25', '2026-06-12', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T495', 'Computacao em Nuvem', 'Prof. Quintino Martins', 'M2CD', '2026-03-14', '2026-05-28', '2026-06-18', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T385', 'Computacao em Nuvem', 'Prof. Carlos Pereira', 'T2AB', '2026-03-20', '2026-05-20', '2026-06-17', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T948', 'Computacao em Nuvem', 'Prof. Juliana Oliveira', 'T4CD', '2026-03-16', '2026-05-16', '2026-06-25', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T247', 'Seguranca da Informacao', 'Prof. Samuel Santos', 'M2CD', '2026-03-18', '2026-05-25', '2026-06-16', 36, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T586', 'Seguranca da Informacao', 'Prof. Olivia Almeida', 'M2EF', '2026-03-17', '2026-05-11', '2026-06-19', 72, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T192', 'Seguranca da Informacao', 'Prof. Gabriel Rodrigues', 'T4CD', '2026-03-20', '2026-05-22', '2026-06-16', 72, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T274', 'Desenvolvimento Web', 'Prof. Quintino Carvalho', 'M4EF', '2026-03-27', '2026-05-13', '2026-06-20', 36, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T250', 'Desenvolvimento Web', 'Prof. Tatiana Pereira', 'T3EF', '2026-03-28', '2026-05-22', '2026-06-22', 72, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T400', 'Desenvolvimento Web', 'Prof. Yasmin Gomes', 'T5EF', '2026-03-19', '2026-05-13', '2026-06-23', 72, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T365', 'Compiladores', 'Prof. Fernanda Carvalho', 'T4EF', '2026-03-11', '2026-05-22', '2026-06-14', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T182', 'Compiladores', 'Prof. Fernanda Martins', 'T2EF', '2026-03-16', '2026-05-19', '2026-06-22', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T632', 'Compiladores', 'Prof. Lara Pereira', 'N4CD', '2026-03-24', '2026-05-20', '2026-06-10', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T811', 'Matematica Discreta', 'Prof. Mariana Costa', 'N2CD', '2026-03-28', '2026-05-18', '2026-06-10', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T934', 'Matematica Discreta', 'Prof. Eduardo Silva', 'M4EF', '2026-03-22', '2026-05-10', '2026-06-13', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T432', 'Matematica Discreta', 'Prof. Zeca Silva', 'M6AB', '2026-03-15', '2026-05-10', '2026-06-11', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T273', 'Matematica Discreta', 'Prof. Rafaela Lima', 'T4AB', '2026-03-13', '2026-05-24', '2026-06-11', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T403', 'Matematica Discreta', 'Prof. Pedro Rodrigues', 'M3EF', '2026-03-25', '2026-05-25', '2026-06-12', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T808', 'Sistemas Distribuidos', 'Prof. Daniela Oliveira', 'N6AB', '2026-03-24', '2026-05-20', '2026-06-20', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T222', 'Sistemas Distribuidos', 'Prof. Fernanda Almeida', 'T3AB', '2026-03-27', '2026-05-19', '2026-06-23', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T845', 'Sistemas Distribuidos', 'Prof. Bruno Santos', 'M2CD', '2026-03-18', '2026-05-15', '2026-06-22', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T646', 'Programação Orientada a Objetos', 'Prof. Fernanda Ferreira', 'M4CD', '2026-03-18', '2026-05-18', '2026-06-17', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T290', 'Programação Orientada a Objetos', 'Prof. Igor Almeida', 'M5AB', '2026-03-20', '2026-05-13', '2026-06-11', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T423', 'Programação Orientada a Objetos', 'Prof. Rafaela Santos', 'T3CD', '2026-03-21', '2026-05-16', '2026-06-11', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T171', 'Programação Orientada a Objetos', 'Prof. Tiago Santos', 'N6CD', '2026-03-15', '2026-05-28', '2026-06-22', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T803', 'Arquitetura de Computadores', 'Prof. Helena Santos', 'T3EF', '2026-03-28', '2026-05-27', '2026-06-25', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T705', 'Arquitetura de Computadores', 'Prof. Daniela Lima', 'M3CD', '2026-03-28', '2026-05-12', '2026-06-25', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T562', 'Arquitetura de Computadores', 'Prof. Quintino Ribeiro', 'M2AB', '2026-03-22', '2026-05-23', '2026-06-23', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T445', 'Arquitetura de Computadores', 'Prof. Juliana Souza', 'T4AB', '2026-03-25', '2026-05-24', '2026-06-14', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T436', 'Arquitetura de Computadores', 'Prof. Eduardo Ribeiro', 'N6AB', '2026-03-10', '2026-05-12', '2026-06-21', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T593', 'Desenvolvimento Mobile', 'Prof. Rafaela Martins', 'T3EF', '2026-03-12', '2026-05-17', '2026-06-17', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T933', 'Desenvolvimento Mobile', 'Prof. Olivia Costa', 'N5AB', '2026-03-13', '2026-05-23', '2026-06-20', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T858', 'Desenvolvimento Mobile', 'Prof. Igor Alves', 'M5CD', '2026-03-14', '2026-05-16', '2026-06-13', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T314', 'Desenvolvimento Mobile', 'Prof. Bruno Almeida', 'M3EF', '2026-03-25', '2026-05-25', '2026-06-14', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T807', 'Desenvolvimento Mobile', 'Prof. Zeca Carvalho', 'M5AB', '2026-03-24', '2026-05-14', '2026-06-22', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T360', 'Inteligencia Artificial Aplicada', 'Prof. Carlos Ribeiro', 'M2AB', '2026-03-14', '2026-05-18', '2026-06-20', 36, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T349', 'Inteligencia Artificial Aplicada', 'Prof. Bruno Oliveira', 'T6AB', '2026-03-23', '2026-05-22', '2026-06-24', 36, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T322', 'Inteligencia Artificial Aplicada', 'Prof. Helena Gomes', 'M4AB', '2026-03-17', '2026-05-12', '2026-06-20', 72, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T920', 'Inteligencia Artificial Aplicada', 'Prof. Bruno Ribeiro', 'N5AB', '2026-03-14', '2026-05-28', '2026-06-21', 72, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T402', 'Inteligencia Artificial Aplicada', 'Prof. Samuel Almeida', 'T6EF', '2026-03-24', '2026-05-20', '2026-06-20', 72, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T433', 'Seguranca Cibernetica', 'Prof. Tatiana Carvalho', 'M6EF', '2026-03-24', '2026-05-12', '2026-06-11', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T308', 'Seguranca Cibernetica', 'Prof. Yasmin Santos', 'M6EF', '2026-03-17', '2026-05-27', '2026-06-21', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T520', 'Seguranca Cibernetica', 'Prof. Vinicius Martins', 'M6CD', '2026-03-27', '2026-05-12', '2026-06-21', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T239', 'Seguranca Cibernetica', 'Prof. Xavier Ferreira', 'M4AB', '2026-03-18', '2026-05-12', '2026-06-10', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T114', 'Seguranca Cibernetica', 'Prof. Xavier Silva', 'N3AB', '2026-03-15', '2026-05-10', '2026-06-15', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T431', 'Computacao Grafica', 'Prof. Tatiana Lima', 'N4AB', '2026-03-27', '2026-05-11', '2026-06-20', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T463', 'Computacao Grafica', 'Prof. Xavier Gomes', 'T2EF', '2026-03-19', '2026-05-22', '2026-06-21', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T466', 'Computacao Grafica', 'Prof. Bruno Carvalho', 'T4AB', '2026-03-15', '2026-05-27', '2026-06-15', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T395', 'Computacao Grafica', 'Prof. Juliana Almeida', 'M2CD', '2026-03-10', '2026-05-22', '2026-06-24', 72, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T518', 'Computacao Grafica', 'Prof. Xavier Pereira', 'T5CD', '2026-03-27', '2026-05-27', '2026-06-24', 72, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T501', 'Processamento de Imagens', 'Prof. Olivia Almeida', 'T5EF', '2026-03-18', '2026-05-14', '2026-06-10', 36, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T387', 'Processamento de Imagens', 'Prof. Lucas Almeida', 'N2AB', '2026-03-14', '2026-05-17', '2026-06-22', 72, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T579', 'Processamento de Imagens', 'Prof. Igor Souza', 'N6AB', '2026-03-13', '2026-05-11', '2026-06-24', 72, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T702', 'Visao Computacional', 'Prof. Mariana Ferreira', 'M5EF', '2026-03-13', '2026-05-18', '2026-06-21', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T191', 'Visao Computacional', 'Prof. Yasmin Carvalho', 'T5AB', '2026-03-15', '2026-05-18', '2026-06-11', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T778', 'Visao Computacional', 'Prof. Wagner Ferreira', 'N4AB', '2026-03-16', '2026-05-25', '2026-06-20', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T134', 'Visao Computacional', 'Prof. Nicolas Almeida', 'T5EF', '2026-03-16', '2026-05-12', '2026-06-18', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T607', 'Sistemas Embarcados', 'Prof. Gabriel Alves', 'T5EF', '2026-03-25', '2026-05-23', '2026-06-22', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T218', 'Sistemas Embarcados', 'Prof. Carlos Ferreira', 'M2EF', '2026-03-14', '2026-05-26', '2026-06-24', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T714', 'Sistemas Embarcados', 'Prof. Rafaela Lima', 'T3CD', '2026-03-10', '2026-05-15', '2026-06-19', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T970', 'Sistemas Embarcados', 'Prof. Ana Oliveira', 'M2EF', '2026-03-15', '2026-05-27', '2026-06-16', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T324', 'Computacao Quantica', 'Prof. Igor Santos', 'T5CD', '2026-03-20', '2026-05-19', '2026-06-25', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T576', 'Computacao Quantica', 'Prof. Tiago Costa', 'N6CD', '2026-03-14', '2026-05-18', '2026-06-23', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T454', 'Computacao Quantica', 'Prof. Bruno Martins', 'N5CD', '2026-03-24', '2026-05-24', '2026-06-22', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T264', 'Computacao Quantica', 'Prof. Gabriel Almeida', 'N5AB', '2026-03-23', '2026-05-16', '2026-06-24', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T294', 'Engenharia de Software Avancada', 'Prof. Ursula Silva', 'T2AB', '2026-03-23', '2026-05-17', '2026-06-10', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T734', 'Engenharia de Software Avancada', 'Prof. Helena Alves', 'N6AB', '2026-03-12', '2026-05-28', '2026-06-12', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T166', 'Engenharia de Software Avancada', 'Prof. Bruno Silva', 'T2EF', '2026-03-13', '2026-05-19', '2026-06-24', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T687', 'Engenharia de Software Avancada', 'Prof. Quintino Santos', 'N6CD', '2026-03-28', '2026-05-19', '2026-06-24', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T694', 'Gerenciamento de Projetos de Software', 'Prof. Ana Santos', 'T6AB', '2026-03-26', '2026-05-26', '2026-06-16', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T704', 'Gerenciamento de Projetos de Software', 'Prof. Lara Ribeiro', 'N3CD', '2026-03-23', '2026-05-14', '2026-06-11', 72, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T481', 'Gerenciamento de Projetos de Software', 'Prof. Samuel Alves', 'M6CD', '2026-03-26', '2026-05-26', '2026-06-23', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T640', 'Gerenciamento de Projetos de Software', 'Prof. Helena Ribeiro', 'M5AB', '2026-03-23', '2026-05-19', '2026-06-25', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T209', 'Desenvolvimento de Jogos', 'Prof. Helena Lima', 'T6AB', '2026-03-20', '2026-05-28', '2026-06-25', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T397', 'Desenvolvimento de Jogos', 'Prof. Gabriel Carvalho', 'N4CD', '2026-03-23', '2026-05-11', '2026-06-17', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T351', 'Desenvolvimento de Jogos', 'Prof. Mariana Souza', 'T6AB', '2026-03-28', '2026-05-21', '2026-06-19', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T766', 'Desenvolvimento de Jogos', 'Prof. Lucas Carvalho', 'T5EF', '2026-03-25', '2026-05-23', '2026-06-19', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T849', 'Desenvolvimento de Jogos', 'Prof. Nicolas Carvalho', 'M6CD', '2026-03-25', '2026-05-18', '2026-06-24', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T373', 'Computacao em Nuvem Avancada', 'Prof. Lucas Alves', 'N2AB', '2026-03-26', '2026-05-13', '2026-06-25', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T483', 'Computacao em Nuvem Avancada', 'Prof. Wagner Lima', 'N2AB', '2026-03-28', '2026-05-16', '2026-06-20', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T738', 'Computacao em Nuvem Avancada', 'Prof. Mariana Alves', 'N2AB', '2026-03-11', '2026-05-19', '2026-06-11', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T928', 'Seguranca da Informacao Avancada', 'Prof. Carlos Alves', 'N3CD', '2026-03-16', '2026-05-27', '2026-06-13', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('T822', 'Seguranca da Informacao Avancada', 'Prof. Xavier Carvalho', 'T6AB', '2026-03-23', '2026-05-15', '2026-06-10', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S631', 'Anatomia Humana', 'Prof. Helena Souza', 'M2EF', '2026-03-27', '2026-05-18', '2026-06-22', 36, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S755', 'Anatomia Humana', 'Prof. Samuel Ferreira', 'T4AB', '2026-03-25', '2026-05-21', '2026-06-13', 72, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S955', 'Anatomia Humana', 'Prof. Gabriel Oliveira', 'N6AB', '2026-03-22', '2026-05-19', '2026-06-25', 72, 'Obrigatoria', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S587', 'Fisiologia', 'Prof. Vinicius Lima', 'M4EF', '2026-03-13', '2026-05-16', '2026-06-25', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S423', 'Fisiologia', 'Prof. Rafaela Martins', 'N5AB', '2026-03-22', '2026-05-25', '2026-06-14', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S293', 'Fisiologia', 'Prof. Lara Ribeiro', 'T4AB', '2026-03-21', '2026-05-17', '2026-06-14', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S538', 'Fisiologia', 'Prof. Mariana Lima', 'T6CD', '2026-03-16', '2026-05-28', '2026-06-14', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S600', 'Fisiologia', 'Prof. Daniela Pereira', 'T4CD', '2026-03-19', '2026-05-19', '2026-06-22', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S333', 'Bioquimica', 'Prof. Ana Pereira', 'M4AB', '2026-03-13', '2026-05-10', '2026-06-19', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S826', 'Bioquimica', 'Prof. Olivia Lima', 'T2AB', '2026-03-11', '2026-05-22', '2026-06-13', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S660', 'Farmacologia', 'Prof. Lara Souza', 'T3AB', '2026-03-27', '2026-05-12', '2026-06-19', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S112', 'Farmacologia', 'Prof. Lara Almeida', 'N4CD', '2026-03-20', '2026-05-14', '2026-06-17', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S990', 'Farmacologia', 'Prof. Xavier Almeida', 'N5CD', '2026-03-13', '2026-05-20', '2026-06-21', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S203', 'Patologia', 'Prof. Bruno Martins', 'T3CD', '2026-03-28', '2026-05-14', '2026-06-22', 72, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S461', 'Patologia', 'Prof. Lucas Pereira', 'M6EF', '2026-03-28', '2026-05-25', '2026-06-11', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S882', 'Epidemiologia', 'Prof. Rafaela Gomes', 'M5CD', '2026-03-25', '2026-05-25', '2026-06-16', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S981', 'Epidemiologia', 'Prof. Rafaela Martins', 'T5AB', '2026-03-21', '2026-05-16', '2026-06-20', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S623', 'Saude Publica', 'Prof. Igor Silva', 'N5AB', '2026-03-28', '2026-05-11', '2026-06-19', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S235', 'Saude Publica', 'Prof. Carlos Alves', 'T5EF', '2026-03-20', '2026-05-14', '2026-06-11', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S802', 'Saude Publica', 'Prof. Zeca Alves', 'T3CD', '2026-03-19', '2026-05-28', '2026-06-20', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S266', 'Saude Publica', 'Prof. Ursula Rodrigues', 'M6EF', '2026-03-25', '2026-05-24', '2026-06-20', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S811', 'Imunologia', 'Prof. Pedro Oliveira', 'N5AB', '2026-03-10', '2026-05-13', '2026-06-11', 72, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S118', 'Imunologia', 'Prof. Lara Ribeiro', 'M6CD', '2026-03-20', '2026-05-16', '2026-06-18', 72, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S576', 'Imunologia', 'Prof. Quintino Almeida', 'M5AB', '2026-03-24', '2026-05-19', '2026-06-15', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S603', 'Imunologia', 'Prof. Vinicius Ribeiro', 'T3CD', '2026-03-18', '2026-05-16', '2026-06-18', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S486', 'Imunologia', 'Prof. Carlos Pereira', 'M4EF', '2026-03-13', '2026-05-17', '2026-06-12', 72, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S397', 'Genetica', 'Prof. Yasmin Silva', 'N3CD', '2026-03-10', '2026-05-17', '2026-06-19', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S599', 'Genetica', 'Prof. Vinicius Alves', 'M6EF', '2026-03-19', '2026-05-23', '2026-06-23', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S766', 'Genetica', 'Prof. Carlos Silva', 'N3AB', '2026-03-22', '2026-05-10', '2026-06-24', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S327', 'Genetica', 'Prof. Quintino Martins', 'T5EF', '2026-03-14', '2026-05-17', '2026-06-10', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S350', 'Primeiros Socorros', 'Prof. Xavier Gomes', 'N6CD', '2026-03-23', '2026-05-17', '2026-06-23', 72, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S983', 'Primeiros Socorros', 'Prof. Tatiana Martins', 'M6AB', '2026-03-10', '2026-05-22', '2026-06-25', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S229', 'Primeiros Socorros', 'Prof. Tatiana Lima', 'N5AB', '2026-03-17', '2026-05-22', '2026-06-23', 36, 'Optativa', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S820', 'Nutricao Basica', 'Prof. Fernanda Ribeiro', 'M6EF', '2026-03-22', '2026-05-26', '2026-06-24', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S703', 'Nutricao Basica', 'Prof. Juliana Carvalho', 'M3CD', '2026-03-14', '2026-05-22', '2026-06-20', 72, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S770', 'Nutricao Basica', 'Prof. Daniela Silva', 'M4AB', '2026-03-11', '2026-05-22', '2026-06-16', 36, 'Obrigatoria', 'Unica');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S740', 'Histologia', 'Prof. Samuel Pereira', 'N6CD', '2026-03-26', '2026-05-23', '2026-06-19', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S340', 'Histologia', 'Prof. Rafaela Souza', 'T5EF', '2026-03-22', '2026-05-27', '2026-06-16', 72, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S803', 'Histologia', 'Prof. Bruno Souza', 'T4AB', '2026-03-28', '2026-05-13', '2026-06-25', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S961', 'Histologia', 'Prof. Olivia Ferreira', 'N3CD', '2026-03-17', '2026-05-25', '2026-06-25', 36, 'Optativa', 'Tradicional');

INSERT INTO Disciplina
(codDisciplina, nome, professor, horario, data_prova_av1, data_prova_av2, data_prova_av3, carga_horaria, tipo_disciplina, tipo_avaliacao)
VALUES
('S490', 'Histologia', 'Prof. Tatiana Silva', 'M5AB', '2026-03-25', '2026-05-24', '2026-06-19', 36, 'Optativa', 'Tradicional');

-- ALUNOS

INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Ribeiro Almeida', '10000000001', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(1, 971, 3000, 200, 127);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (1, '04/2026', 1168.39, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Carvalho Almeida', '10000000002', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(2, 3049, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (2, '04/2026', 1731.76, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T445', 2, 7.1, 4.9, 9.2, 96.03, 1, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T360', 2, 4.5, 3.5, 5.2, 90.18, 4, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T182', 2, 8.7, 7.6, 9.3, 65.18, 25, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Silva Gomes', '10000000003', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(3, 851, 3000, 200, 131);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (3, '04/2026', 1467.18, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 3, 2.6, 3.1, 9.9, 64.11, 13, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 3, 3.3, 9.0, 9.6, 97.27, 1, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 3, 9.9, 4.7, 8.0, 66.38, 24, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 3, 8.7, 6.6, 6.7, 73.15, 10, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Ribeiro Lima', '10000000004', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(4, 1780, 3000, 200, 126);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (4, '04/2026', 1163.31, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T294', 4, 6.2, 3.0, 7.0, 82.65, 6, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T870', 4, 2.7, 3.1, 2.1, 94.54, 4, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T586', 4, 5.8, 7.0, 4.8, 60.66, 28, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Rodrigues Carvalho', '10000000005', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(5, 607, 3000, 200, 114);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (5, '04/2026', 1782.7, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T551', 5, 5.3, 8.3, 8.6, 95.43, 3, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T445', 5, 7.0, 6.5, 2.9, 91.69, 3, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T687', 5, 4.9, 2.5, 5.3, 95.28, 2, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Silva Gomes', '10000000006', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(6, 1084, 3000, 200, 68);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (6, '04/2026', 1482.18, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 6, 9.3, 6.5, 8.5, 94.37, 4, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 6, 8.2, 4.0, 5.6, 97.58, 1, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 6, 7.5, 7.2, 2.8, 74.35, 18, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Oliveira Rodrigues', '10000000007', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(7, 250, 3000, 200, 27);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (7, '04/2026', 1422.48, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T322', 7, 2.8, 9.4, 5.2, 69.27, 22, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T290', 7, 3.9, 3.5, 2.8, 97.19, 2, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T849', 7, 5.9, 5.2, 10.0, 84.58, 11, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T385', 7, 7.8, 6.4, 6.9, 63.16, 13, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Gomes Oliveira', '10000000008', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(8, 721, 3000, 200, 168);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (8, '04/2026', 1007.51, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 8, 4.3, 7.4, 2.3, 62.98, 27, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 8, 7.1, 5.9, 7.8, 82.26, 6, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 8, 7.4, 9.7, 7.8, 96.97, 2, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 8, 9.3, 4.3, 4.3, 75.28, 9, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Rodrigues Oliveira', '10000000009', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(9, 305, 3000, 200, 98);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (9, '04/2026', 1035.09, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T324', 9, 5.9, 6.3, 5.8, 86.74, 5, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T632', 9, 3.3, 9.3, 5.3, 97.14, 1, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T400', 9, 6.4, 3.7, 2.3, 62.25, 27, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T436', 9, 2.3, 2.5, 6.8, 94.73, 2, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T403', 9, 2.8, 9.3, 3.7, 76.52, 17, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Lima Almeida', '10000000010', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(10, 1318, 3000, 200, 135);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (10, '04/2026', 1026.76, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 10, 5.3, 7.9, 3.8, 80.78, 7, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 10, 4.6, 9.2, 6.2, 65.63, 25, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 10, 5.3, 9.2, 8.1, 81.37, 13, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Ferreira Rodrigues', '10000000011', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(11, 3054, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (11, '04/2026', 1170.26, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 11, 2.4, 6.3, 7.0, 61.43, 28, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 11, 7.8, 6.1, 10.0, 63.81, 13, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 11, 5.5, 8.6, 8.5, 97.07, 2, 8, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Pereira Gomes', '10000000012', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(12, 2721, 3000, 200, 105);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (12, '04/2026', 1473.86, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 12, 9.9, 6.7, 4.4, 77.83, 8, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 12, 7.6, 4.4, 8.9, 69.33, 22, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 12, 2.6, 6.4, 4.6, 76.23, 17, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Almeida Pereira', '10000000013', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(13, 2487, 3000, 200, 5);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (13, '04/2026', 1446.4, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 13, 4.4, 9.4, 2.8, 83.73, 12, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 13, 9.9, 9.6, 8.5, 89.28, 4, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 13, 6.7, 6.3, 8.3, 70.06, 22, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 13, 7.8, 4.1, 9.6, 85.88, 10, 7, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Ribeiro Rodrigues', '10000000014', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(14, 2250, 3000, 200, 86);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (14, '04/2026', 1446.21, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 14, 6.4, 9.0, 7.2, 86.49, 10, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 14, 6.4, 6.8, 5.0, 64.78, 13, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 14, 9.1, 8.4, 5.5, 65.04, 25, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 14, 5.1, 2.4, 6.1, 76.58, 8, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 14, 5.1, 7.3, 3.9, 62.77, 27, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Martins Gomes', '10000000015', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(15, 1209, 3000, 200, 29);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (15, '04/2026', 1403.22, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Pereira Ferreira', '10000000016', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(16, 774, 3000, 200, 93);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (16, '04/2026', 1187.24, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 16, 6.4, 5.1, 4.7, 79.95, 7, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 16, 9.9, 2.5, 8.1, 86.12, 5, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S811', 16, 5.2, 4.7, 8.0, 92.87, 5, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 16, 9.4, 2.7, 5.7, 65.53, 25, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Lima Ribeiro', '10000000017', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(17, 3071, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (17, '04/2026', 1791.59, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T694', 17, 6.1, 9.6, 2.9, 98.82, 0, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T273', 17, 4.4, 8.2, 7.7, 70.3, 11, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T778', 17, 5.2, 8.8, 4.8, 98.45, 1, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Oliveira Oliveira', '10000000018', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(18, 109, 3000, 200, 47);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (18, '04/2026', 1717.44, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T308', 18, 6.7, 2.8, 6.2, 80.82, 7, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T218', 18, 3.6, 8.9, 7.5, 60.0, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T296', 18, 2.8, 7.7, 5.8, 82.68, 12, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T822', 18, 6.8, 3.9, 3.0, 81.52, 7, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Ferreira Ferreira', '10000000019', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(19, 672, 3000, 200, 54);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (19, '04/2026', 984.01, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T166', 19, 4.3, 9.3, 3.8, 64.28, 13, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T714', 19, 9.5, 2.4, 2.9, 88.59, 4, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T324', 19, 2.5, 6.0, 5.8, 71.5, 10, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Santos Martins', '10000000020', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(20, 2208, 3000, 200, 64);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (20, '04/2026', 1447.69, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Alves Lima', '10000000021', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(21, 242, 3000, 200, 140);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (21, '04/2026', 1578.43, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 21, 9.5, 7.0, 2.7, 75.37, 18, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 21, 7.0, 3.5, 3.2, 60.29, 29, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 21, 4.9, 5.1, 9.7, 72.08, 20, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Gomes Martins', '10000000022', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(22, 3084, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (22, '04/2026', 964.19, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 22, 9.4, 3.2, 9.0, 90.24, 7, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 22, 6.5, 4.8, 2.4, 85.93, 5, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 22, 5.0, 9.0, 3.1, 94.67, 4, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 22, 3.1, 5.5, 5.4, 99.3, 1, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Ferreira Pereira', '10000000023', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(23, 1180, 3000, 200, 131);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (23, '04/2026', 1378.62, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 23, 5.9, 8.3, 4.8, 77.85, 16, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 23, 9.9, 5.1, 7.5, 70.65, 11, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 23, 8.8, 2.8, 6.6, 86.92, 9, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 23, 3.3, 9.8, 5.8, 63.79, 26, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Ferreira Alves', '10000000024', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(24, 1328, 3000, 200, 19);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (24, '04/2026', 1479.43, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 24, 9.1, 3.4, 6.5, 71.96, 20, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 24, 6.5, 8.9, 9.5, 64.61, 25, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 24, 8.0, 4.1, 2.2, 82.48, 13, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Silva Ferreira', '10000000025', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(25, 2860, 3000, 200, 65);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (25, '04/2026', 1184.81, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 25, 5.2, 6.9, 7.1, 68.84, 22, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 25, 9.4, 2.6, 3.5, 93.17, 5, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 25, 3.2, 6.5, 2.5, 86.16, 5, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 25, 8.3, 8.9, 7.3, 65.2, 13, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Alves Ribeiro', '10000000026', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(26, 3096, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (26, '04/2026', 1294.11, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T385', 26, 2.5, 9.8, 8.9, 95.47, 2, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T497', 26, 2.5, 10.0, 2.8, 66.21, 24, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T734', 26, 4.2, 4.0, 2.0, 83.94, 12, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T290', 26, 4.6, 5.0, 8.4, 93.21, 5, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T387', 26, 6.1, 8.5, 4.5, 78.3, 16, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Rodrigues Ferreira', '10000000027', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(27, 1144, 3000, 200, 33);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (27, '04/2026', 1666.32, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T436', 27, 10.0, 5.9, 4.4, 94.37, 2, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T646', 27, 3.9, 2.7, 5.6, 93.43, 5, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T302', 27, 2.4, 4.8, 3.1, 70.69, 11, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Gomes Rodrigues', '10000000028', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(28, 3088, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (28, '04/2026', 1531.43, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 28, 9.0, 9.2, 8.6, 81.33, 7, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 28, 3.2, 9.2, 5.7, 87.4, 9, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 28, 6.0, 5.6, 8.0, 90.74, 7, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 28, 5.4, 5.5, 5.6, 68.82, 22, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Carvalho Carvalho', '10000000029', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(29, 3065, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (29, '04/2026', 1008.55, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T520', 29, 6.1, 8.3, 8.7, 64.68, 13, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T640', 29, 7.7, 2.5, 8.2, 96.45, 1, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T209', 29, 8.1, 6.6, 6.2, 93.82, 2, 6, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Rodrigues Ferreira', '10000000030', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(30, 192, 3000, 200, 58);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (30, '04/2026', 1638.36, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 30, 8.1, 7.5, 8.8, 70.65, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 30, 3.0, 2.5, 3.3, 66.23, 24, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 30, 6.1, 9.5, 6.9, 84.89, 11, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Silva Ferreira', '10000000031', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(31, 375, 3000, 200, 174);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (31, '04/2026', 1646.46, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Almeida Alves', '10000000032', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(32, 311, 3000, 200, 78);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (32, '04/2026', 1341.61, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 32, 7.6, 6.5, 5.0, 94.14, 4, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 32, 2.1, 6.4, 2.9, 64.84, 25, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 32, 6.1, 6.2, 7.1, 97.77, 1, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Ferreira Ferreira', '10000000033', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(33, 3048, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (33, '04/2026', 1446.07, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 33, 7.6, 7.6, 4.6, 80.79, 7, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 33, 2.4, 5.7, 9.8, 99.0, 1, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 33, 5.9, 6.4, 5.1, 60.24, 14, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Silva Gomes', '10000000034', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(34, 3067, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (34, '04/2026', 1276.86, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T454', 34, 8.6, 4.5, 5.7, 79.17, 7, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T593', 34, 3.8, 5.8, 8.6, 93.21, 5, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T646', 34, 5.4, 2.1, 8.8, 99.66, 0, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T918', 34, 3.6, 5.7, 10.0, 66.24, 12, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Oliveira Rodrigues', '10000000035', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(35, 371, 3000, 200, 13);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (35, '04/2026', 1030.95, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T324', 35, 7.8, 3.0, 5.5, 83.43, 6, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T466', 35, 9.3, 4.0, 4.8, 89.49, 4, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T870', 35, 2.5, 9.2, 5.4, 67.31, 24, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T433', 35, 5.7, 7.5, 6.2, 69.02, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T351', 35, 5.0, 7.6, 3.2, 82.35, 6, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Alves Ribeiro', '10000000036', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(36, 1336, 3000, 200, 17);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (36, '04/2026', 1345.38, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T210', 36, 2.1, 5.6, 4.3, 87.92, 9, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T845', 36, 2.2, 6.0, 9.0, 64.9, 25, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T166', 36, 7.5, 8.2, 9.6, 68.7, 11, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Silva Ribeiro', '10000000037', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(37, 3028, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (37, '04/2026', 1663.33, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T171', 37, 4.6, 8.1, 4.8, 94.2, 4, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T308', 37, 6.5, 9.4, 2.5, 69.52, 11, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T560', 37, 6.0, 2.8, 2.7, 76.85, 17, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T753', 37, 5.4, 8.7, 6.6, 60.71, 14, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T387', 37, 7.0, 8.8, 7.5, 80.06, 14, 8, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Almeida Gomes', '10000000038', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(38, 1804, 3000, 200, 55);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (38, '04/2026', 1072.7, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 38, 3.9, 8.9, 6.8, 96.59, 2, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 38, 6.6, 8.9, 7.8, 95.71, 2, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 38, 6.6, 8.1, 6.0, 84.4, 11, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 38, 3.6, 7.0, 8.0, 61.8, 28, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Pereira Carvalho', '10000000039', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(39, 3035, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (39, '04/2026', 1629.29, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 39, 9.9, 5.2, 8.5, 97.15, 2, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 39, 3.3, 4.8, 3.6, 82.79, 12, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 39, 9.3, 4.9, 6.8, 68.11, 23, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 39, 8.8, 9.3, 5.2, 84.4, 11, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Alves Santos', '10000000040', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(40, 101, 3000, 200, 69);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (40, '04/2026', 1583.82, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 40, 7.0, 3.7, 7.3, 68.0, 12, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 40, 7.9, 3.6, 8.3, 60.09, 29, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 40, 3.4, 8.3, 3.7, 96.73, 2, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 40, 6.0, 6.2, 9.2, 70.3, 21, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Silva Lima', '10000000041', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(41, 1669, 3000, 200, 144);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (41, '04/2026', 1077.97, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 41, 3.3, 3.2, 6.9, 83.58, 12, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 41, 2.7, 2.4, 2.4, 99.21, 1, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 41, 8.1, 6.3, 4.3, 87.03, 9, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 41, 4.0, 4.4, 2.1, 95.01, 2, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 41, 9.3, 3.9, 7.6, 74.93, 9, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Pereira Ferreira', '10000000042', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(42, 920, 3000, 200, 149);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (42, '04/2026', 1302.28, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 42, 7.9, 8.9, 9.9, 71.46, 21, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 42, 4.1, 5.4, 3.9, 89.66, 7, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 42, 5.2, 8.3, 7.4, 83.1, 6, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Gomes Almeida', '10000000043', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(43, 2399, 3000, 200, 10);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (43, '04/2026', 1351.41, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 43, 8.4, 8.7, 8.4, 62.12, 14, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 43, 2.4, 10.0, 7.2, 61.72, 14, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 43, 2.6, 6.5, 3.8, 94.4, 4, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Lima Souza', '10000000044', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(44, 3042, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (44, '04/2026', 1675.8, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T166', 44, 7.0, 8.6, 4.0, 89.37, 4, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T365', 44, 5.6, 7.7, 2.3, 85.38, 11, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T134', 44, 5.6, 8.5, 5.6, 90.76, 3, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Ferreira Gomes', '10000000045', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(45, 2084, 3000, 200, 91);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (45, '04/2026', 1386.82, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 45, 4.3, 2.5, 5.3, 64.31, 26, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 45, 4.2, 6.3, 5.3, 73.38, 10, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 45, 2.1, 2.2, 4.9, 67.18, 24, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 45, 4.7, 9.7, 2.2, 79.58, 15, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Ribeiro Souza', '10000000046', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(46, 729, 3000, 200, 137);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (46, '04/2026', 1214.73, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Gomes Rodrigues', '10000000047', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(47, 3022, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (47, '04/2026', 1719.86, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T423', 47, 2.0, 9.4, 4.6, 89.89, 4, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T314', 47, 8.9, 2.9, 7.8, 95.43, 2, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T766', 47, 2.6, 8.4, 9.1, 74.09, 19, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T322', 47, 8.8, 9.2, 2.5, 79.83, 15, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Alves Carvalho', '10000000048', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(48, 1867, 3000, 200, 109);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (48, '04/2026', 1756.18, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 48, 9.6, 9.6, 4.8, 77.56, 8, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 48, 7.9, 7.6, 3.1, 98.93, 0, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 48, 5.7, 9.8, 2.6, 95.39, 3, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Santos Santos', '10000000049', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(49, 1971, 3000, 200, 54);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (49, '04/2026', 1551.99, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 49, 5.6, 4.4, 7.1, 92.58, 3, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 49, 4.0, 8.2, 9.5, 86.78, 10, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 49, 9.6, 5.3, 7.2, 60.51, 14, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 49, 4.4, 9.6, 6.9, 85.55, 10, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Ferreira Almeida', '10000000050', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(50, 1270, 3000, 200, 45);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (50, '04/2026', 1538.36, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 50, 8.2, 6.4, 3.3, 93.99, 2, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 50, 4.6, 9.9, 6.8, 89.12, 4, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 50, 3.8, 3.6, 3.5, 90.92, 7, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Santos Ribeiro', '10000000051', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(51, 969, 3000, 200, 22);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (51, '04/2026', 1249.3, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Ribeiro Oliveira', '10000000052', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(52, 670, 3000, 200, 3);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (52, '04/2026', 1751.42, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 52, 5.3, 9.8, 6.0, 74.0, 19, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 52, 9.7, 7.0, 7.0, 78.81, 15, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 52, 9.4, 5.0, 4.8, 83.61, 12, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Gomes Santos', '10000000053', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(53, 2248, 3000, 200, 133);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (53, '04/2026', 1295.45, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 53, 4.9, 9.2, 3.2, 92.97, 5, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 53, 7.2, 8.8, 4.7, 88.48, 4, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 53, 9.2, 9.4, 6.4, 90.84, 3, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 53, 3.7, 5.0, 5.2, 82.34, 13, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Rodrigues Carvalho', '10000000054', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(54, 167, 3000, 200, 174);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (54, '04/2026', 1070.58, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T373', 54, 8.1, 8.9, 3.4, 84.95, 5, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T783', 54, 6.1, 7.7, 3.5, 98.08, 1, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T222', 54, 3.7, 9.2, 6.0, 77.64, 16, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T702', 54, 5.7, 3.6, 9.2, 80.24, 7, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T308', 54, 4.0, 6.6, 6.4, 90.86, 3, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Silva Ribeiro', '10000000055', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(55, 205, 3000, 200, 61);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (55, '04/2026', 1369.08, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 55, 2.1, 2.5, 5.2, 81.25, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 55, 7.1, 9.9, 6.8, 69.7, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 55, 3.1, 3.4, 8.5, 80.83, 14, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 55, 8.3, 7.5, 9.5, 66.58, 24, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Almeida Santos', '10000000056', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(56, 1979, 3000, 200, 9);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (56, '04/2026', 1035.24, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Carvalho Oliveira', '10000000057', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(57, 376, 3000, 200, 144);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (57, '04/2026', 958.7, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 57, 7.1, 8.3, 5.9, 77.24, 16, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 57, 6.6, 8.8, 9.5, 69.85, 22, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 57, 6.2, 3.7, 7.8, 81.93, 13, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Pereira Oliveira', '10000000058', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(58, 2053, 3000, 200, 113);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (58, '04/2026', 1378.38, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Oliveira Ribeiro', '10000000059', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(59, 302, 3000, 200, 95);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (59, '04/2026', 1727.85, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 59, 8.7, 3.1, 5.4, 86.64, 10, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 59, 3.0, 4.8, 6.2, 94.92, 2, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 59, 5.1, 9.9, 8.0, 67.51, 23, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Gomes Almeida', '10000000060', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(60, 197, 3000, 200, 137);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (60, '04/2026', 1212.25, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Martins Costa', '10000000061', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(61, 1788, 3000, 200, 161);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (61, '04/2026', 1544.39, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Ribeiro Ferreira', '10000000062', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(62, 2946, 3000, 200, 29);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (62, '04/2026', 1124.01, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T166', 62, 7.6, 9.2, 6.4, 79.81, 7, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T948', 62, 6.9, 3.9, 6.9, 97.73, 2, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T759', 62, 9.2, 2.2, 3.2, 86.06, 10, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T803', 62, 7.5, 6.2, 4.7, 70.76, 21, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Ferreira Gomes', '10000000063', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(63, 1731, 3000, 200, 104);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (63, '04/2026', 1586.9, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 63, 9.5, 4.4, 4.2, 84.86, 11, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 63, 2.6, 7.9, 8.4, 89.66, 4, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 63, 3.3, 9.8, 7.0, 60.71, 28, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 63, 7.2, 2.5, 3.5, 67.91, 23, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Ferreira Silva', '10000000064', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(64, 2616, 3000, 200, 41);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (64, '04/2026', 1322.96, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T247', 64, 9.0, 5.7, 2.0, 64.09, 13, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T607', 64, 6.0, 6.3, 5.7, 82.66, 12, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T483', 64, 4.9, 8.7, 5.7, 84.18, 6, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T420', 64, 7.5, 4.1, 3.1, 60.3, 14, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Ribeiro Ferreira', '10000000065', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(65, 1306, 3000, 200, 52);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (65, '04/2026', 1518.81, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T518', 65, 5.8, 6.5, 7.2, 66.09, 24, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T704', 65, 8.5, 5.5, 3.4, 74.49, 18, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T100', 65, 4.7, 9.1, 8.3, 67.26, 12, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T933', 65, 3.4, 9.3, 2.1, 76.48, 8, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T808', 65, 2.4, 4.1, 4.0, 73.64, 19, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Almeida Silva', '10000000066', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(66, 1032, 3000, 200, 154);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (66, '04/2026', 1374.76, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T210', 66, 6.1, 2.7, 4.3, 71.29, 21, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T705', 66, 7.3, 8.6, 9.4, 97.52, 2, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T134', 66, 5.4, 9.7, 3.2, 65.42, 12, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T114', 66, 5.5, 8.9, 3.7, 69.81, 22, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T247', 66, 8.5, 2.8, 6.9, 92.05, 3, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Alves Carvalho', '10000000067', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(67, 1867, 3000, 200, 67);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (67, '04/2026', 1433.17, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 67, 4.9, 6.8, 7.6, 96.98, 1, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 67, 2.3, 6.2, 6.7, 96.69, 2, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 67, 2.2, 2.5, 7.9, 99.08, 1, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 67, 6.6, 2.8, 7.3, 99.24, 0, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Rodrigues Ferreira', '10000000068', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(68, 3099, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (68, '04/2026', 1078.07, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T218', 68, 4.4, 6.9, 9.3, 80.4, 7, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T134', 68, 4.1, 9.6, 6.9, 88.68, 4, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T704', 68, 8.0, 6.0, 2.8, 86.13, 10, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T192', 68, 3.1, 9.4, 2.7, 66.18, 24, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Ribeiro Carvalho', '10000000069', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(69, 2937, 3000, 200, 160);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (69, '04/2026', 966.05, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T738', 69, 5.2, 10.0, 7.6, 66.12, 12, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T210', 69, 9.5, 6.9, 6.3, 98.57, 1, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T849', 69, 9.9, 2.2, 6.3, 81.35, 13, 7, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Silva Santos', '10000000070', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(70, 3084, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (70, '04/2026', 1273.68, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 70, 4.1, 3.7, 3.7, 60.26, 14, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 70, 8.1, 5.9, 9.3, 81.63, 7, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 70, 10.0, 5.6, 9.7, 97.02, 1, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Rodrigues Martins', '10000000071', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(71, 1053, 3000, 200, 30);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (71, '04/2026', 1187.8, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Martins Carvalho', '10000000072', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(72, 2491, 3000, 200, 57);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (72, '04/2026', 969.38, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 72, 10.0, 3.4, 5.6, 87.24, 9, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 72, 3.8, 6.8, 3.0, 71.94, 10, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 72, 8.3, 9.8, 9.8, 77.87, 8, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 72, 2.2, 5.1, 8.1, 86.61, 10, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Lima Gomes', '10000000073', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(73, 309, 3000, 200, 10);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (73, '04/2026', 1618.34, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Gomes Santos', '10000000074', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(74, 331, 3000, 200, 176);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (74, '04/2026', 1208.74, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 74, 6.9, 8.8, 2.9, 63.71, 26, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 74, 2.3, 3.5, 4.5, 68.23, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 74, 2.0, 8.4, 7.4, 92.85, 3, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Alves Oliveira', '10000000075', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(75, 2237, 3000, 200, 139);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (75, '04/2026', 1230.7, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 75, 2.0, 2.6, 8.3, 72.09, 20, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 75, 4.6, 9.4, 3.0, 72.84, 10, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 75, 5.6, 6.7, 8.1, 88.86, 4, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 75, 3.7, 2.6, 7.4, 95.91, 1, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 75, 8.0, 5.2, 7.9, 65.99, 12, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Alves Oliveira', '10000000076', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(76, 1890, 3000, 200, 69);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (76, '04/2026', 1402.56, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 76, 6.1, 7.9, 9.7, 84.87, 11, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 76, 3.7, 3.6, 6.7, 88.02, 4, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 76, 8.3, 7.3, 7.2, 85.4, 5, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Santos Pereira', '10000000077', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(77, 2219, 3000, 200, 110);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (77, '04/2026', 1562.99, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Gomes Martins', '10000000078', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(78, 2467, 3000, 200, 162);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (78, '04/2026', 1633.25, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 78, 3.3, 6.8, 3.2, 81.36, 13, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 78, 7.4, 4.1, 3.4, 81.1, 14, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 78, 4.6, 4.5, 6.6, 63.63, 26, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 78, 8.9, 8.7, 9.7, 73.88, 19, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Lima Santos', '10000000079', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(79, 2426, 3000, 200, 97);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (79, '04/2026', 1684.62, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T778', 79, 2.6, 3.3, 6.7, 93.23, 2, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T576', 79, 5.0, 9.2, 9.6, 91.85, 3, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T296', 79, 3.7, 7.4, 8.5, 83.93, 12, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T209', 79, 5.0, 4.0, 6.9, 79.57, 7, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Santos Gomes', '10000000080', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(80, 76, 3000, 200, 150);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (80, '04/2026', 1354.89, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 80, 5.4, 5.8, 4.5, 96.06, 3, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 80, 6.4, 4.5, 4.1, 60.79, 28, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 80, 9.6, 7.3, 2.8, 77.24, 16, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 80, 7.2, 7.0, 4.0, 84.91, 11, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Pereira Souza', '10000000081', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(81, 3087, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (81, '04/2026', 1547.71, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T237', 81, 2.6, 3.7, 10.0, 79.66, 15, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T812', 81, 3.2, 6.6, 7.7, 94.5, 4, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T622', 81, 9.3, 6.4, 4.4, 81.67, 13, 8, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Gomes Lima', '10000000082', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(82, 1149, 3000, 200, 38);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (82, '04/2026', 1298.51, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T858', 82, 5.0, 7.5, 5.7, 83.69, 6, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T845', 82, 6.5, 8.7, 4.2, 66.38, 24, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T308', 82, 4.7, 8.2, 7.2, 92.74, 3, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T920', 82, 2.4, 3.9, 4.4, 65.51, 25, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Ribeiro Alves', '10000000083', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(83, 3000, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (83, '04/2026', 1276.82, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T593', 83, 9.5, 9.5, 3.8, 99.21, 1, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T403', 83, 3.8, 9.3, 5.7, 84.42, 11, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T849', 83, 6.8, 9.2, 9.0, 61.69, 28, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T365', 83, 6.5, 3.2, 8.0, 82.68, 12, 6, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Lima Souza', '10000000084', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(84, 3051, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (84, '04/2026', 989.89, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T360', 84, 7.1, 5.1, 2.4, 72.54, 10, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T166', 84, 3.9, 9.2, 3.9, 89.81, 4, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T858', 84, 2.1, 5.2, 5.1, 94.81, 2, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T822', 84, 6.5, 5.7, 6.6, 83.03, 6, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Ferreira Gomes', '10000000085', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(85, 1678, 3000, 200, 50);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (85, '04/2026', 1443.51, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Pereira Almeida', '10000000086', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(86, 1745, 3000, 200, 12);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (86, '04/2026', 989.11, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T593', 86, 8.8, 2.4, 7.9, 71.69, 20, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T607', 86, 9.9, 4.5, 7.1, 89.68, 7, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T296', 86, 9.6, 8.9, 2.1, 61.58, 28, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Martins Gomes', '10000000087', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(87, 2636, 3000, 200, 53);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (87, '04/2026', 1452.3, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 87, 5.6, 2.4, 8.7, 62.74, 27, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 87, 2.6, 2.2, 4.7, 68.33, 23, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 87, 6.2, 9.4, 7.1, 62.49, 14, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Costa Costa', '10000000088', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(88, 3041, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (88, '04/2026', 1364.45, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 88, 3.6, 8.1, 5.1, 89.29, 8, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 88, 8.3, 6.2, 3.1, 67.95, 12, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 88, 2.5, 6.0, 4.9, 75.83, 17, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Ribeiro Alves', '10000000089', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(89, 1452, 3000, 200, 111);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (89, '04/2026', 1670.79, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 89, 6.9, 6.4, 9.8, 87.15, 5, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 89, 5.9, 6.7, 2.9, 61.78, 28, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 89, 6.0, 4.6, 6.2, 73.86, 19, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Ribeiro Carvalho', '10000000090', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(90, 694, 3000, 200, 173);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (90, '04/2026', 1759.92, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 90, 3.2, 7.1, 7.4, 66.0, 12, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 90, 6.7, 7.1, 2.3, 62.39, 27, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 90, 5.9, 3.4, 7.3, 69.39, 22, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Silva Alves', '10000000091', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(91, 3054, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (91, '04/2026', 1444.36, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T463', 91, 8.4, 8.1, 8.4, 60.38, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T397', 91, 7.8, 8.0, 8.7, 62.45, 27, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T656', 91, 8.8, 8.1, 8.2, 71.01, 10, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T970', 91, 8.8, 7.5, 3.0, 65.68, 12, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Lima Ferreira', '10000000092', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(92, 80, 3000, 200, 39);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (92, '04/2026', 1552.9, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T360', 92, 4.4, 3.4, 9.4, 64.08, 13, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T209', 92, 8.4, 4.4, 3.7, 69.29, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T314', 92, 6.4, 7.9, 4.6, 60.26, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T400', 92, 4.8, 4.2, 5.9, 78.5, 15, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Oliveira Alves', '10000000093', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(93, 207, 3000, 200, 24);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (93, '04/2026', 1207.67, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 93, 4.1, 2.0, 2.2, 80.73, 7, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 93, 6.2, 2.2, 7.4, 98.18, 1, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 93, 2.8, 6.5, 5.1, 92.06, 6, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Pereira Silva', '10000000094', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(94, 1044, 3000, 200, 149);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (94, '04/2026', 1151.45, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Souza Silva', '10000000095', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(95, 2079, 3000, 200, 78);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (95, '04/2026', 981.83, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T632', 95, 7.5, 5.2, 3.8, 99.08, 0, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T822', 95, 7.0, 4.6, 3.5, 88.54, 4, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T210', 95, 2.2, 9.0, 8.9, 62.03, 27, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T803', 95, 4.4, 5.4, 4.4, 60.75, 28, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Almeida Carvalho', '10000000096', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(96, 1917, 3000, 200, 40);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (96, '04/2026', 1504.76, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T445', 96, 9.7, 10.0, 2.5, 85.84, 5, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T549', 96, 10.0, 8.5, 4.8, 70.97, 10, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T920', 96, 5.8, 9.1, 5.6, 98.96, 1, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T191', 96, 2.7, 8.2, 9.7, 84.02, 12, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Martins Pereira', '10000000097', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(97, 1209, 3000, 200, 60);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (97, '04/2026', 1167.8, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Souza Ferreira', '10000000098', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(98, 2786, 3000, 200, 36);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (98, '04/2026', 1394.47, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T753', 98, 6.0, 7.5, 5.5, 98.44, 1, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T296', 98, 3.9, 2.8, 3.5, 99.21, 1, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T274', 98, 7.4, 4.8, 4.6, 60.62, 14, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Ribeiro Silva', '10000000099', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(99, 2479, 3000, 200, 174);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (99, '04/2026', 1163.81, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Costa Carvalho', '10000000100', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(100, 519, 3000, 200, 153);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (100, '04/2026', 1745.93, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 100, 2.9, 5.2, 3.1, 86.57, 10, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 100, 2.3, 7.2, 7.3, 82.75, 6, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 100, 3.0, 8.7, 6.7, 75.37, 9, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 100, 6.3, 5.1, 7.2, 65.7, 25, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Alves Ferreira', '10000000101', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(101, 133, 3000, 200, 95);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (101, '04/2026', 1238.83, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 101, 7.9, 6.7, 3.2, 94.02, 2, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 101, 3.7, 6.2, 4.5, 74.51, 18, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 101, 7.6, 9.1, 6.9, 85.45, 10, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Silva Santos', '10000000102', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(102, 1425, 3000, 200, 88);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (102, '04/2026', 1506.28, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T742', 102, 2.1, 3.0, 7.2, 90.94, 3, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T365', 102, 4.1, 3.4, 4.6, 79.76, 15, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T593', 102, 7.5, 2.0, 3.5, 87.57, 9, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Silva Souza', '10000000103', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(103, 1142, 3000, 200, 180);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (103, '04/2026', 1537.16, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 103, 4.6, 6.5, 7.7, 86.3, 5, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 103, 5.8, 6.5, 8.5, 92.37, 5, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 103, 3.3, 4.4, 8.7, 69.63, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 103, 7.9, 8.1, 2.6, 77.18, 8, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 103, 9.3, 7.4, 7.6, 64.55, 26, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Ribeiro Lima', '10000000104', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(104, 47, 3000, 200, 40);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (104, '04/2026', 1450.66, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 104, 6.8, 7.1, 8.2, 63.55, 26, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 104, 2.5, 7.8, 4.5, 62.11, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 104, 2.5, 2.2, 4.4, 60.03, 14, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Rodrigues Almeida', '10000000105', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(105, 2732, 3000, 200, 104);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (105, '04/2026', 1131.48, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T294', 105, 4.6, 9.4, 9.5, 73.43, 10, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T440', 105, 4.4, 7.0, 4.0, 72.97, 19, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T640', 105, 4.2, 7.0, 8.3, 74.58, 9, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T738', 105, 6.2, 4.5, 8.4, 60.7, 14, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T218', 105, 2.9, 7.7, 8.5, 85.37, 5, 7, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Lima Silva', '10000000106', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(106, 2416, 3000, 200, 72);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (106, '04/2026', 1144.01, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 106, 8.5, 2.8, 9.5, 92.55, 5, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 106, 5.1, 9.0, 7.9, 98.1, 1, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 106, 2.3, 3.2, 2.5, 88.76, 4, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Souza Carvalho', '10000000107', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(107, 2559, 3000, 200, 146);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (107, '04/2026', 1603.95, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 107, 8.3, 3.3, 9.2, 89.76, 4, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 107, 8.7, 9.0, 9.8, 95.18, 3, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 107, 3.1, 2.1, 6.3, 68.08, 23, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 107, 2.3, 5.7, 5.4, 95.41, 2, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Costa Santos', '10000000108', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(108, 485, 3000, 200, 125);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (108, '04/2026', 1172.51, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T264', 108, 9.4, 9.8, 3.0, 98.12, 1, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T870', 108, 7.5, 9.1, 4.3, 74.26, 19, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T445', 108, 6.8, 7.0, 7.1, 89.07, 4, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T734', 108, 8.6, 9.7, 7.0, 71.15, 21, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Gomes Santos', '10000000109', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(109, 983, 3000, 200, 60);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (109, '04/2026', 1066.45, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 109, 6.2, 3.5, 2.1, 60.99, 28, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 109, 3.5, 8.3, 5.3, 78.03, 8, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 109, 2.3, 5.3, 8.2, 83.87, 6, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 109, 5.7, 2.2, 5.7, 97.26, 2, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Almeida Costa', '10000000110', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(110, 1560, 3000, 200, 42);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (110, '04/2026', 1659.87, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T222', 110, 6.0, 6.3, 4.0, 85.94, 10, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T778', 110, 6.4, 9.8, 4.0, 69.7, 11, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T432', 110, 4.4, 5.6, 5.5, 90.7, 3, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Gomes Alves', '10000000111', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(111, 1025, 3000, 200, 138);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (111, '04/2026', 1506.85, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Ribeiro Ribeiro', '10000000112', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(112, 1674, 3000, 200, 2);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (112, '04/2026', 1067.46, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T593', 112, 5.4, 8.5, 7.1, 66.55, 24, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T970', 112, 8.4, 2.4, 7.7, 98.9, 0, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T209', 112, 2.7, 5.3, 6.3, 97.28, 1, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Ferreira Souza', '10000000113', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(113, 3017, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (113, '04/2026', 1713.66, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 113, 7.3, 9.5, 7.9, 83.32, 6, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 113, 2.5, 4.9, 7.4, 86.64, 10, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S811', 113, 8.2, 9.8, 7.5, 93.0, 5, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 113, 2.3, 6.7, 7.2, 93.12, 5, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 113, 8.9, 2.2, 5.4, 90.34, 7, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Alves Costa', '10000000114', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(114, 3026, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (114, '04/2026', 1232.71, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 114, 5.3, 2.7, 5.6, 86.7, 10, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 114, 2.4, 9.9, 6.9, 69.23, 22, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 114, 8.2, 5.0, 2.1, 72.68, 10, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 114, 5.2, 8.5, 5.3, 61.14, 28, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Silva Carvalho', '10000000115', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(115, 2931, 3000, 200, 37);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (115, '04/2026', 1185.06, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T948', 115, 9.0, 4.1, 2.9, 73.97, 19, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T100', 115, 8.1, 7.2, 3.9, 87.96, 4, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T191', 115, 3.2, 9.3, 8.3, 82.0, 13, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T349', 115, 2.3, 3.2, 2.8, 76.4, 8, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Pereira Silva', '10000000116', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(116, 2886, 3000, 200, 115);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (116, '04/2026', 1363.08, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T734', 116, 6.4, 7.7, 3.9, 79.19, 15, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T870', 116, 8.6, 5.3, 9.8, 64.43, 26, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T237', 116, 8.1, 9.6, 3.9, 97.73, 2, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T822', 116, 3.2, 4.4, 6.7, 96.31, 1, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T191', 116, 2.4, 5.4, 7.8, 60.69, 28, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Pereira Pereira', '10000000117', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(117, 2310, 3000, 200, 125);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (117, '04/2026', 1405.06, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Alves Pereira', '10000000118', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(118, 3098, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (118, '04/2026', 967.66, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 118, 6.8, 8.7, 9.4, 93.01, 5, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 118, 5.5, 5.0, 7.3, 71.34, 21, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 118, 3.7, 5.0, 2.7, 92.33, 3, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 118, 4.7, 6.1, 6.7, 60.94, 14, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Pereira Oliveira', '10000000119', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(119, 3089, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (119, '04/2026', 1725.02, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 119, 9.9, 9.6, 2.9, 94.7, 2, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 119, 4.0, 7.8, 9.1, 87.63, 9, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 119, 8.2, 5.6, 4.2, 96.81, 2, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Ribeiro Martins', '10000000120', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(120, 2, 3000, 200, 132);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (120, '04/2026', 1345.91, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Almeida Martins', '10000000121', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(121, 6, 3000, 200, 17);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (121, '04/2026', 1749.41, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T520', 121, 9.1, 5.2, 10.0, 70.17, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T445', 121, 5.8, 3.8, 2.7, 88.63, 4, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T928', 121, 3.9, 4.5, 4.3, 93.45, 2, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Rodrigues Almeida', '10000000122', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(122, 3081, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (122, '04/2026', 1572.4, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T920', 122, 8.7, 3.9, 9.6, 68.43, 23, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T734', 122, 7.6, 2.7, 6.6, 61.2, 28, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T495', 122, 2.1, 2.8, 6.2, 97.42, 2, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T714', 122, 7.3, 5.3, 6.6, 60.53, 14, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T192', 122, 9.6, 7.3, 7.1, 82.99, 12, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Oliveira Pereira', '10000000123', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(123, 3042, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (123, '04/2026', 1533.99, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T134', 123, 6.2, 5.4, 5.3, 93.39, 2, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T365', 123, 4.7, 3.6, 9.6, 90.48, 7, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T687', 123, 8.2, 3.6, 5.1, 86.94, 5, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Gomes Almeida', '10000000124', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(124, 1825, 3000, 200, 132);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (124, '04/2026', 1093.9, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 124, 7.5, 10.0, 4.3, 85.11, 5, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 124, 8.2, 5.5, 7.2, 99.31, 0, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 124, 7.5, 9.5, 2.8, 68.56, 23, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Martins Carvalho', '10000000125', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(125, 223, 3000, 200, 78);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (125, '04/2026', 1387.57, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T807', 125, 2.9, 7.7, 2.6, 65.8, 25, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T360', 125, 9.6, 3.0, 4.0, 64.44, 13, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T247', 125, 6.3, 9.3, 3.8, 83.26, 6, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Ferreira Pereira', '10000000126', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(126, 3077, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (126, '04/2026', 1078.97, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T222', 126, 6.8, 2.7, 5.2, 86.41, 10, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T759', 126, 6.8, 6.9, 8.4, 82.42, 13, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T753', 126, 8.6, 2.4, 9.1, 89.26, 4, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T423', 126, 6.2, 2.3, 4.9, 63.76, 13, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T870', 126, 4.5, 6.7, 3.9, 98.9, 1, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Silva Carvalho', '10000000127', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(127, 2604, 3000, 200, 137);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (127, '04/2026', 1076.57, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 127, 7.2, 6.3, 7.8, 84.46, 11, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 127, 8.1, 2.5, 3.4, 97.78, 2, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 127, 2.3, 6.9, 8.3, 86.71, 10, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 127, 9.4, 8.8, 4.8, 85.95, 10, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 127, 2.1, 6.1, 3.1, 84.81, 5, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Ribeiro Costa', '10000000128', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(128, 1174, 3000, 200, 83);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (128, '04/2026', 1678.61, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T766', 128, 5.6, 4.6, 4.9, 66.68, 24, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T477', 128, 5.5, 2.1, 5.9, 60.47, 14, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T360', 128, 8.6, 6.5, 5.7, 84.43, 6, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Carvalho Silva', '10000000129', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(129, 1070, 3000, 200, 65);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (129, '04/2026', 1561.97, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T495', 129, 6.3, 9.5, 2.2, 79.47, 15, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T296', 129, 8.8, 9.6, 9.1, 81.91, 13, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T192', 129, 4.6, 8.4, 2.1, 75.61, 18, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T704', 129, 8.6, 9.7, 6.4, 76.22, 17, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Alves Martins', '10000000130', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(130, 3073, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (130, '04/2026', 1573.56, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 130, 5.6, 8.3, 4.0, 76.09, 17, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 130, 9.6, 6.6, 3.4, 94.78, 2, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 130, 9.0, 4.9, 6.7, 83.12, 6, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Souza Gomes', '10000000131', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(131, 3010, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (131, '04/2026', 1606.24, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T191', 131, 3.4, 2.1, 3.2, 72.29, 20, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T274', 131, 9.0, 8.1, 6.7, 74.71, 9, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T314', 131, 8.7, 2.6, 6.5, 66.88, 12, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Oliveira Carvalho', '10000000132', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(132, 3040, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (132, '04/2026', 1071.17, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T387', 132, 7.1, 8.1, 5.0, 78.36, 16, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T466', 132, 8.3, 7.9, 5.7, 75.31, 9, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T646', 132, 5.5, 7.9, 8.5, 72.62, 20, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T970', 132, 3.4, 6.7, 8.3, 93.74, 2, 6, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Pereira Ferreira', '10000000133', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(133, 418, 3000, 200, 20);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (133, '04/2026', 1060.95, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T466', 133, 4.8, 9.8, 3.9, 80.3, 7, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T551', 133, 8.2, 8.5, 2.2, 66.95, 24, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T290', 133, 9.1, 4.5, 7.8, 61.84, 27, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T759', 133, 8.0, 8.0, 5.3, 90.45, 7, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T520', 133, 8.7, 3.6, 7.8, 98.31, 1, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Lima Oliveira', '10000000134', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(134, 747, 3000, 200, 53);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (134, '04/2026', 1305.07, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Ribeiro Ribeiro', '10000000135', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(135, 3062, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (135, '04/2026', 1208.44, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 135, 6.1, 4.4, 4.5, 69.76, 22, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 135, 3.0, 3.6, 6.3, 86.54, 10, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 135, 6.2, 8.9, 8.9, 75.87, 17, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 135, 8.1, 5.2, 2.6, 94.05, 4, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Ferreira Costa', '10000000136', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(136, 2389, 3000, 200, 67);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (136, '04/2026', 1299.12, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 136, 4.7, 7.5, 3.9, 96.45, 1, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 136, 5.3, 3.4, 6.7, 83.08, 6, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 136, 7.7, 9.6, 4.2, 93.07, 5, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 136, 7.6, 5.5, 7.3, 85.82, 10, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Ribeiro Ribeiro', '10000000137', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(137, 414, 3000, 200, 66);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (137, '04/2026', 1282.92, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 137, 3.2, 9.1, 8.8, 76.66, 8, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 137, 7.0, 6.7, 2.4, 85.73, 5, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 137, 8.1, 6.3, 2.6, 71.44, 10, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Santos Alves', '10000000138', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(138, 906, 3000, 200, 72);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (138, '04/2026', 1342.6, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 138, 2.1, 8.7, 5.9, 99.27, 0, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 138, 6.9, 8.4, 6.7, 88.99, 4, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 138, 9.5, 8.1, 8.9, 81.42, 13, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Rodrigues Santos', '10000000139', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(139, 3052, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (139, '04/2026', 1664.7, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T308', 139, 6.0, 2.9, 4.6, 62.05, 14, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T586', 139, 2.4, 7.9, 2.3, 93.36, 5, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T420', 139, 3.8, 6.0, 9.8, 72.67, 10, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Lima Carvalho', '10000000140', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(140, 3037, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (140, '04/2026', 1674.04, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 140, 2.1, 2.8, 2.1, 89.88, 4, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 140, 2.7, 2.3, 6.0, 70.9, 10, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 140, 4.7, 4.9, 8.4, 64.82, 25, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 140, 5.2, 2.3, 4.6, 63.87, 26, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Martins Martins', '10000000141', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(141, 1696, 3000, 200, 158);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (141, '04/2026', 1064.34, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T420', 141, 9.1, 9.1, 5.3, 99.44, 0, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T209', 141, 2.9, 9.7, 7.5, 64.76, 13, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T387', 141, 9.2, 4.5, 9.9, 69.46, 22, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Almeida Santos', '10000000142', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(142, 3032, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (142, '04/2026', 1700.73, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 142, 5.4, 7.0, 3.4, 82.11, 6, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 142, 5.2, 9.4, 9.5, 77.49, 8, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 142, 9.9, 3.5, 4.9, 65.84, 25, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 142, 5.5, 8.8, 8.4, 91.2, 3, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Carvalho Alves', '10000000143', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(143, 1401, 3000, 200, 18);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (143, '04/2026', 1444.88, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T314', 143, 7.0, 9.1, 4.5, 93.34, 2, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T402', 143, 6.0, 8.8, 3.9, 62.54, 27, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T400', 143, 2.7, 6.3, 7.0, 82.47, 13, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T518', 143, 7.0, 2.3, 7.2, 70.8, 21, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T191', 143, 7.8, 7.8, 7.4, 90.79, 7, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Ferreira Costa', '10000000144', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(144, 941, 3000, 200, 20);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (144, '04/2026', 994.32, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 144, 7.4, 8.4, 4.1, 62.5, 27, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 144, 6.0, 9.0, 5.5, 74.9, 18, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 144, 7.8, 6.0, 6.7, 78.27, 16, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 144, 6.7, 9.4, 8.6, 67.6, 23, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 144, 4.8, 3.5, 8.6, 79.81, 15, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Santos Martins', '10000000145', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(145, 1475, 3000, 200, 1);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (145, '04/2026', 1585.4, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T436', 145, 7.1, 5.3, 6.0, 91.04, 3, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T420', 145, 3.6, 2.3, 2.5, 92.24, 3, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T210', 145, 7.5, 2.4, 4.9, 63.08, 27, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Carvalho Ribeiro', '10000000146', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(146, 69, 3000, 200, 99);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (146, '04/2026', 1019.05, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T433', 146, 7.1, 5.6, 4.2, 65.35, 12, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T218', 146, 9.3, 8.3, 3.2, 61.56, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T134', 146, 9.6, 7.9, 4.5, 75.73, 9, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Costa Santos', '10000000147', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(147, 1706, 3000, 200, 86);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (147, '04/2026', 1620.17, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 147, 7.8, 9.7, 4.6, 71.22, 10, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 147, 6.6, 2.4, 2.9, 68.77, 11, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 147, 2.4, 2.6, 7.3, 67.29, 24, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 147, 6.6, 5.3, 4.2, 88.09, 4, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Ribeiro Ferreira', '10000000148', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(148, 3032, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (148, '04/2026', 1312.17, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 148, 6.7, 9.3, 9.1, 79.48, 15, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 148, 9.3, 2.5, 5.2, 68.28, 11, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S811', 148, 3.8, 9.4, 8.3, 86.15, 10, 6, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Rodrigues Ferreira', '10000000149', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(149, 2526, 3000, 200, 141);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (149, '04/2026', 1411.97, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T436', 149, 7.6, 6.5, 6.5, 65.22, 13, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T972', 149, 6.3, 9.9, 6.6, 76.1, 9, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T454', 149, 2.5, 6.2, 8.9, 89.55, 4, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Rodrigues Rodrigues', '10000000150', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(150, 2400, 3000, 200, 142);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (150, '04/2026', 1436.97, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T656', 150, 6.5, 8.5, 8.9, 94.43, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T742', 150, 8.3, 4.3, 5.7, 94.2, 2, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T622', 150, 5.2, 8.1, 2.7, 80.31, 14, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Ribeiro Rodrigues', '10000000151', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(151, 2917, 3000, 200, 110);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (151, '04/2026', 1397.09, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T845', 151, 4.6, 4.7, 6.2, 88.5, 8, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T520', 151, 3.1, 9.6, 6.8, 77.29, 8, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T209', 151, 2.6, 8.2, 2.2, 61.08, 14, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T387', 151, 3.9, 7.7, 9.5, 76.15, 17, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T576', 151, 9.1, 5.9, 2.4, 94.52, 2, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Costa Carvalho', '10000000152', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(152, 3078, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (152, '04/2026', 1409.74, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T593', 152, 3.9, 7.8, 6.0, 66.57, 24, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T237', 152, 3.5, 6.5, 2.5, 93.13, 5, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T702', 152, 3.0, 7.6, 8.2, 88.11, 4, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T100', 152, 7.6, 9.9, 2.4, 76.26, 9, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Silva Ribeiro', '10000000153', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(153, 2006, 3000, 200, 160);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (153, '04/2026', 1668.11, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 153, 9.4, 7.9, 3.7, 84.47, 11, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 153, 5.6, 5.7, 7.6, 99.68, 0, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 153, 4.5, 3.5, 8.3, 77.2, 8, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Martins Ribeiro', '10000000154', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(154, 984, 3000, 200, 90);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (154, '04/2026', 1524.47, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T845', 154, 8.4, 6.6, 6.3, 97.25, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T302', 154, 8.0, 5.5, 3.7, 71.06, 10, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T454', 154, 7.0, 8.0, 5.3, 73.79, 9, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T607', 154, 8.8, 6.2, 3.6, 62.3, 27, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Souza Costa', '10000000155', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(155, 1588, 3000, 200, 140);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (155, '04/2026', 1421.56, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 155, 6.7, 3.1, 9.1, 60.23, 29, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 155, 9.1, 6.8, 9.7, 83.37, 12, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 155, 4.2, 6.0, 3.1, 67.32, 12, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Costa Gomes', '10000000156', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(156, 945, 3000, 200, 17);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (156, '04/2026', 1718.46, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 156, 2.5, 10.0, 3.1, 87.97, 9, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 156, 7.1, 4.7, 4.2, 81.49, 13, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 156, 7.8, 4.5, 6.7, 77.59, 16, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 156, 6.3, 6.4, 3.5, 99.84, 0, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Lima Carvalho', '10000000157', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(157, 3048, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (157, '04/2026', 1152.29, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 157, 7.6, 9.0, 8.0, 87.25, 9, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 157, 7.4, 9.5, 5.1, 81.86, 7, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 157, 4.1, 7.5, 6.3, 72.72, 10, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Silva Silva', '10000000158', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(158, 2200, 3000, 200, 65);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (158, '04/2026', 1410.67, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 158, 3.7, 7.2, 4.6, 61.11, 14, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 158, 7.8, 9.8, 7.5, 86.71, 5, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 158, 5.1, 7.1, 5.2, 83.36, 6, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 158, 6.4, 4.3, 9.5, 72.57, 10, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Alves Santos', '10000000159', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(159, 637, 3000, 200, 74);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (159, '04/2026', 1604.72, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Alves Oliveira', '10000000160', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(160, 2433, 3000, 200, 159);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (160, '04/2026', 1053.41, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T483', 160, 2.0, 8.8, 5.3, 63.84, 13, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T759', 160, 3.8, 4.2, 9.9, 70.75, 21, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T351', 160, 7.2, 3.4, 8.3, 87.91, 4, 7, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Carvalho Almeida', '10000000161', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(161, 1992, 3000, 200, 45);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (161, '04/2026', 1610.31, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 161, 9.8, 6.4, 9.9, 78.56, 15, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 161, 9.8, 4.1, 4.1, 99.65, 0, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 161, 7.6, 2.6, 3.1, 60.18, 14, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Gomes Pereira', '10000000162', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(162, 1158, 3000, 200, 32);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (162, '04/2026', 1546.8, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 162, 9.4, 7.0, 9.0, 76.07, 9, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 162, 9.6, 6.4, 6.1, 60.97, 28, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 162, 2.6, 6.0, 9.6, 99.07, 1, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Almeida Gomes', '10000000163', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(163, 2439, 3000, 200, 83);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (163, '04/2026', 1411.07, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Ribeiro Ribeiro', '10000000164', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(164, 16, 3000, 200, 134);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (164, '04/2026', 1609.27, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Ferreira Santos', '10000000165', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(165, 2700, 3000, 200, 41);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (165, '04/2026', 1582.15, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 165, 6.8, 5.8, 7.7, 85.15, 11, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 165, 4.5, 9.9, 9.9, 99.0, 0, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 165, 2.8, 2.8, 2.8, 70.26, 11, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Gomes Costa', '10000000166', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(166, 3036, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (166, '04/2026', 1307.42, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 166, 8.4, 9.6, 3.6, 88.61, 4, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 166, 9.6, 6.8, 3.5, 89.3, 8, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 166, 2.9, 4.4, 6.0, 89.58, 8, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Costa Martins', '10000000167', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(167, 2231, 3000, 200, 48);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (167, '04/2026', 1691.84, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 167, 7.8, 3.5, 9.2, 86.53, 10, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S811', 167, 3.6, 6.2, 4.8, 76.03, 17, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 167, 2.4, 8.5, 3.4, 68.0, 23, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Costa Souza', '10000000168', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(168, 3030, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (168, '04/2026', 1601.24, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 168, 9.7, 6.3, 7.6, 83.2, 6, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 168, 5.5, 7.7, 6.5, 92.62, 5, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 168, 3.6, 7.8, 3.7, 78.05, 8, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 168, 8.5, 5.6, 3.0, 97.87, 2, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 168, 6.6, 4.0, 2.1, 63.72, 13, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Pereira Rodrigues', '10000000169', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(169, 1288, 3000, 200, 94);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (169, '04/2026', 1187.17, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Carvalho Lima', '10000000170', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(170, 2110, 3000, 200, 51);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (170, '04/2026', 1263.79, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 170, 6.1, 4.6, 8.7, 96.31, 1, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 170, 8.2, 9.7, 6.8, 79.3, 15, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 170, 5.8, 5.8, 9.7, 95.89, 3, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Santos Gomes', '10000000171', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(171, 2883, 3000, 200, 90);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (171, '04/2026', 1658.37, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T191', 171, 7.3, 9.7, 5.0, 77.19, 16, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T495', 171, 9.1, 5.1, 5.6, 72.64, 20, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T349', 171, 7.0, 5.7, 6.9, 98.46, 1, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T759', 171, 10.0, 5.5, 4.8, 86.31, 10, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T766', 171, 4.1, 6.2, 4.7, 87.82, 9, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Gomes Almeida', '10000000172', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(172, 493, 3000, 200, 149);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (172, '04/2026', 1659.9, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 172, 2.7, 6.8, 3.8, 70.54, 11, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 172, 4.5, 4.5, 5.3, 86.72, 10, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 172, 6.5, 5.0, 4.3, 69.56, 22, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 172, 5.0, 8.8, 5.2, 76.43, 8, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Silva Lima', '10000000173', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(173, 2246, 3000, 200, 25);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (173, '04/2026', 1339.4, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T436', 173, 3.0, 9.2, 5.9, 92.68, 3, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T273', 173, 7.6, 7.4, 4.1, 76.14, 9, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T308', 173, 2.2, 2.4, 7.0, 69.5, 11, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Almeida Lima', '10000000174', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(174, 2259, 3000, 200, 81);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (174, '04/2026', 1592.7, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Oliveira Oliveira', '10000000175', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(175, 2836, 3000, 200, 142);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (175, '04/2026', 1217.28, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 175, 5.0, 8.3, 4.1, 96.82, 2, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 175, 9.1, 9.9, 4.9, 79.38, 7, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 175, 9.3, 5.4, 7.5, 64.76, 13, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 175, 3.5, 5.5, 5.6, 72.5, 20, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Gomes Silva', '10000000176', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(176, 2066, 3000, 200, 105);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (176, '04/2026', 1019.93, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Souza Oliveira', '10000000177', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(177, 1955, 3000, 200, 56);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (177, '04/2026', 1665.19, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T822', 177, 6.9, 5.1, 2.9, 72.41, 10, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T397', 177, 2.2, 6.5, 7.6, 99.18, 1, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T593', 177, 4.0, 4.3, 4.4, 60.77, 28, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T483', 177, 4.6, 2.9, 9.7, 74.03, 9, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Alves Carvalho', '10000000178', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(178, 1882, 3000, 200, 74);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (178, '04/2026', 1699.31, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Oliveira Rodrigues', '10000000179', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(179, 156, 3000, 200, 35);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (179, '04/2026', 1349.02, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Carvalho Costa', '10000000180', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(180, 1078, 3000, 200, 61);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (180, '04/2026', 1363.47, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T400', 180, 5.1, 6.5, 2.7, 81.06, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T296', 180, 2.8, 6.7, 7.1, 69.84, 22, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T586', 180, 4.3, 4.5, 5.6, 63.0, 27, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T114', 180, 6.5, 7.9, 8.0, 67.65, 23, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Rodrigues Lima', '10000000181', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(181, 3050, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (181, '04/2026', 1676.21, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T463', 181, 6.2, 5.1, 5.2, 70.86, 10, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T808', 181, 7.6, 2.1, 2.5, 63.64, 26, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T411', 181, 9.1, 5.3, 8.3, 66.36, 24, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T481', 181, 3.1, 3.9, 8.0, 76.33, 9, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Costa Oliveira', '10000000182', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(182, 3081, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (182, '04/2026', 1442.8, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T933', 182, 9.0, 5.5, 2.9, 95.67, 2, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T734', 182, 2.5, 4.8, 9.4, 80.96, 14, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T501', 182, 4.6, 5.6, 3.4, 83.91, 6, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T395', 182, 2.9, 5.9, 6.5, 68.1, 23, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Costa Almeida', '10000000183', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(183, 1055, 3000, 200, 165);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (183, '04/2026', 1400.51, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T296', 183, 4.2, 4.2, 3.0, 83.6, 12, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T970', 183, 2.1, 6.8, 9.8, 81.25, 7, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T440', 183, 4.0, 9.6, 9.8, 82.42, 13, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T705', 183, 4.7, 7.6, 8.3, 65.96, 25, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T171', 183, 5.4, 3.2, 9.0, 70.04, 22, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Carvalho Santos', '10000000184', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(184, 2249, 3000, 200, 63);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (184, '04/2026', 1467.06, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 184, 7.3, 9.8, 6.6, 80.69, 7, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 184, 5.4, 4.9, 6.8, 69.68, 22, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 184, 8.4, 6.1, 4.4, 96.12, 1, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 184, 2.9, 7.5, 2.4, 74.57, 18, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Martins Martins', '10000000185', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(185, 2753, 3000, 200, 134);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (185, '04/2026', 975.57, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 185, 3.4, 2.5, 2.1, 87.41, 5, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 185, 9.3, 7.9, 9.0, 87.65, 4, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 185, 6.8, 9.0, 3.5, 94.33, 4, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Gomes Ferreira', '10000000186', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(186, 3088, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (186, '04/2026', 1325.46, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T171', 186, 5.7, 3.7, 2.6, 61.22, 28, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T222', 186, 5.4, 5.8, 7.7, 74.64, 18, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T497', 186, 4.2, 2.7, 7.6, 84.39, 11, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Carvalho Pereira', '10000000187', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(187, 682, 3000, 200, 104);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (187, '04/2026', 1114.27, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 187, 6.1, 3.1, 4.5, 85.3, 11, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 187, 8.7, 5.8, 4.9, 86.29, 10, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 187, 3.0, 9.9, 8.2, 99.37, 0, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 187, 6.7, 9.2, 6.4, 72.04, 20, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Carvalho Oliveira', '10000000188', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(188, 2615, 3000, 200, 116);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (188, '04/2026', 1721.64, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 188, 3.9, 8.6, 5.3, 92.43, 5, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 188, 8.0, 8.3, 8.2, 91.49, 6, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 188, 9.2, 6.2, 7.2, 82.35, 13, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S811', 188, 9.4, 5.8, 7.1, 74.72, 18, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Gomes Carvalho', '10000000189', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(189, 690, 3000, 200, 115);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (189, '04/2026', 1724.15, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T360', 189, 6.3, 7.0, 6.9, 80.69, 7, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T766', 189, 7.4, 4.7, 9.6, 64.62, 25, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T970', 189, 9.8, 5.6, 2.3, 78.94, 8, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T314', 189, 6.7, 9.0, 9.5, 62.57, 13, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Santos Almeida', '10000000190', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(190, 1805, 3000, 200, 81);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (190, '04/2026', 1487.97, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 190, 2.3, 9.6, 3.3, 61.4, 28, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 190, 6.3, 6.1, 6.4, 99.93, 0, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 190, 9.3, 6.0, 9.1, 89.92, 4, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Alves Ribeiro', '10000000191', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(191, 1286, 3000, 200, 67);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (191, '04/2026', 1441.36, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 191, 5.4, 10.0, 6.9, 62.26, 27, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 191, 2.1, 9.9, 6.2, 97.35, 2, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 191, 3.4, 4.8, 7.5, 86.21, 5, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Ferreira Rodrigues', '10000000192', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(192, 2608, 3000, 200, 160);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (192, '04/2026', 1682.34, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 192, 2.5, 9.9, 3.5, 70.5, 21, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 192, 8.2, 2.1, 3.3, 81.43, 7, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 192, 9.8, 7.2, 7.0, 81.06, 7, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 192, 9.1, 6.2, 7.4, 92.54, 3, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Silva Ribeiro', '10000000193', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(193, 128, 3000, 200, 120);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (193, '04/2026', 1774.35, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Costa Costa', '10000000194', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(194, 2754, 3000, 200, 139);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (194, '04/2026', 1489.12, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T395', 194, 7.7, 2.1, 8.7, 62.61, 27, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T742', 194, 9.3, 2.3, 4.8, 90.8, 3, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T714', 194, 7.4, 9.5, 5.1, 69.92, 11, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T314', 194, 9.8, 9.6, 7.9, 75.71, 9, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Alves Ferreira', '10000000195', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(195, 252, 3000, 200, 78);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (195, '04/2026', 1058.09, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 195, 2.7, 8.3, 8.8, 89.7, 7, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 195, 7.0, 5.6, 8.6, 90.41, 3, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 195, 9.9, 7.5, 9.1, 66.99, 12, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Silva Souza', '10000000196', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(196, 2113, 3000, 200, 146);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (196, '04/2026', 1300.58, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 196, 9.7, 9.3, 8.6, 70.34, 21, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 196, 9.8, 2.6, 2.9, 61.17, 28, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 196, 6.5, 5.7, 6.4, 64.26, 26, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 196, 3.9, 8.7, 5.5, 93.16, 5, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Oliveira Almeida', '10000000197', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(197, 2453, 3000, 200, 180);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (197, '04/2026', 1351.79, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T431', 197, 8.3, 3.1, 2.7, 72.0, 10, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T250', 197, 8.4, 3.1, 8.7, 82.66, 12, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T734', 197, 2.2, 3.6, 3.4, 66.22, 24, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Santos Rodrigues', '10000000198', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(198, 3, 3000, 200, 170);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (198, '04/2026', 1198.91, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Lima Carvalho', '10000000199', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(199, 2553, 3000, 200, 171);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (199, '04/2026', 1275.48, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Ribeiro Rodrigues', '10000000200', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(200, 67, 3000, 200, 118);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (200, '04/2026', 1033.96, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Lima Lima', '10000000201', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(201, 648, 3000, 200, 98);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (201, '04/2026', 1796.07, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 201, 2.8, 6.6, 2.6, 65.75, 25, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 201, 6.0, 7.6, 4.6, 89.11, 8, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 201, 8.0, 3.6, 10.0, 89.48, 4, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Costa Alves', '10000000202', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(202, 2770, 3000, 200, 74);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (202, '04/2026', 1168.34, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 202, 5.9, 2.2, 2.1, 85.06, 11, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 202, 7.5, 5.0, 2.4, 75.2, 18, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 202, 6.7, 6.4, 6.9, 93.95, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 202, 3.7, 5.6, 4.4, 60.42, 28, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Pereira Ferreira', '10000000203', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(203, 2195, 3000, 200, 95);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (203, '04/2026', 1205.31, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 203, 8.1, 5.2, 2.7, 69.12, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 203, 3.0, 5.6, 9.9, 73.31, 19, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 203, 6.8, 5.5, 4.4, 96.6, 2, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Pereira Silva', '10000000204', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(204, 572, 3000, 200, 157);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (204, '04/2026', 1165.09, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 204, 3.4, 5.4, 8.9, 61.77, 28, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 204, 10.0, 5.8, 8.5, 73.73, 9, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 204, 6.6, 8.0, 8.1, 95.46, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 204, 4.9, 7.4, 4.2, 97.91, 1, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Alves Ribeiro', '10000000205', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(205, 1876, 3000, 200, 161);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (205, '04/2026', 1414.05, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 205, 9.1, 3.0, 4.8, 86.7, 5, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 205, 4.4, 2.1, 2.5, 97.54, 1, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 205, 2.5, 5.1, 10.0, 84.42, 11, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 205, 4.3, 2.3, 6.2, 79.09, 15, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Carvalho Ribeiro', '10000000206', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(206, 2544, 3000, 200, 98);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (206, '04/2026', 1084.2, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T166', 206, 5.9, 5.0, 3.7, 62.41, 14, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T433', 206, 9.4, 7.4, 2.1, 60.24, 14, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T445', 206, 9.7, 4.3, 5.1, 88.89, 4, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Ferreira Ferreira', '10000000207', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(207, 371, 3000, 200, 100);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (207, '04/2026', 1596.12, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T397', 207, 3.0, 4.5, 3.9, 83.87, 12, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T646', 207, 8.7, 10.0, 9.7, 73.5, 19, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T579', 207, 7.4, 7.0, 9.6, 86.62, 10, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T714', 207, 9.4, 5.7, 8.8, 99.56, 0, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Gomes Silva', '10000000208', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(208, 3045, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (208, '04/2026', 1180.42, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 208, 5.7, 7.7, 5.7, 80.52, 14, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 208, 8.5, 2.1, 5.9, 80.55, 7, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 208, 7.6, 8.2, 9.5, 94.57, 2, 6, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Rodrigues Ribeiro', '10000000209', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(209, 1925, 3000, 200, 0);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (209, '04/2026', 1751.08, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 209, 5.1, 3.1, 2.8, 79.88, 14, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 209, 5.4, 3.2, 3.4, 67.48, 23, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 209, 9.1, 7.8, 8.8, 78.65, 8, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 209, 8.0, 7.3, 7.2, 74.07, 19, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 209, 5.7, 3.9, 9.3, 69.89, 11, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Ribeiro Silva', '10000000210', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(210, 331, 3000, 200, 86);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (210, '04/2026', 1536.94, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T495', 210, 5.0, 9.5, 2.8, 93.9, 4, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T454', 210, 4.0, 8.7, 8.1, 75.19, 9, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T849', 210, 2.9, 2.8, 4.9, 75.95, 17, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T622', 210, 8.4, 3.9, 6.6, 71.54, 20, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T607', 210, 5.1, 8.9, 2.6, 85.01, 11, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Gomes Pereira', '10000000211', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(211, 2546, 3000, 200, 84);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (211, '04/2026', 1586.07, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T411', 211, 3.8, 4.7, 7.1, 62.38, 27, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T308', 211, 4.2, 8.3, 10.0, 61.24, 14, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T934', 211, 6.0, 7.6, 6.7, 88.21, 4, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T501', 211, 4.7, 9.0, 5.8, 70.35, 11, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Ferreira Santos', '10000000212', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(212, 2361, 3000, 200, 179);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (212, '04/2026', 1273.16, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T858', 212, 8.8, 2.4, 6.8, 75.21, 9, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T395', 212, 9.9, 6.7, 7.4, 68.7, 23, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T501', 212, 5.2, 3.8, 2.1, 82.97, 6, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T622', 212, 8.1, 6.6, 3.2, 61.7, 28, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Martins Carvalho', '10000000213', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(213, 489, 3000, 200, 51);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (213, '04/2026', 1327.52, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Pereira Rodrigues', '10000000214', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(214, 72, 3000, 200, 99);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (214, '04/2026', 1618.55, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 214, 3.0, 7.6, 6.2, 75.62, 18, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 214, 6.7, 6.9, 9.3, 68.54, 23, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 214, 2.3, 3.4, 9.7, 88.21, 4, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 214, 8.5, 2.4, 5.2, 92.91, 5, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Ribeiro Rodrigues', '10000000215', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(215, 1032, 3000, 200, 53);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (215, '04/2026', 1652.46, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 215, 9.7, 6.7, 4.4, 76.13, 17, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 215, 2.5, 8.3, 7.8, 86.71, 10, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 215, 8.0, 5.9, 6.0, 94.91, 4, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 215, 3.1, 3.1, 5.9, 77.69, 8, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Costa Alves', '10000000216', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(216, 3069, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (216, '04/2026', 1401.5, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T322', 216, 10.0, 9.9, 7.6, 83.59, 12, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T324', 216, 3.1, 5.1, 4.7, 84.42, 6, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T250', 216, 8.3, 2.9, 3.7, 78.51, 15, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Rodrigues Carvalho', '10000000217', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(217, 1916, 3000, 200, 62);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (217, '04/2026', 1223.82, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Rodrigues Costa', '10000000218', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(218, 1186, 3000, 200, 59);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (218, '04/2026', 1475.5, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 218, 8.8, 8.5, 8.1, 96.34, 1, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 218, 7.6, 5.5, 4.7, 84.99, 5, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 218, 3.6, 6.1, 8.6, 60.58, 28, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 218, 9.3, 9.6, 5.8, 88.25, 8, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Almeida Costa', '10000000219', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(219, 3092, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (219, '04/2026', 1208.62, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 219, 8.3, 9.2, 4.4, 75.4, 9, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 219, 7.0, 2.5, 3.1, 63.42, 13, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 219, 7.6, 6.8, 5.7, 85.11, 11, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Silva Lima', '10000000220', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(220, 893, 3000, 200, 39);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (220, '04/2026', 1568.63, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T247', 220, 3.7, 9.8, 8.3, 99.29, 0, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T933', 220, 7.8, 3.2, 4.9, 90.63, 3, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T783', 220, 8.9, 2.7, 7.0, 90.75, 3, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Silva Lima', '10000000221', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(221, 3088, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (221, '04/2026', 995.32, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T114', 221, 4.7, 9.3, 3.9, 69.49, 22, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T603', 221, 4.7, 3.6, 8.3, 93.98, 4, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T632', 221, 4.3, 6.9, 2.5, 64.37, 13, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T349', 221, 8.8, 2.8, 2.3, 73.23, 10, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T687', 221, 8.6, 8.0, 2.5, 97.33, 1, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Rodrigues Lima', '10000000222', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(222, 2358, 3000, 200, 107);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (222, '04/2026', 1135.88, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Rodrigues Santos', '10000000223', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(223, 2811, 3000, 200, 59);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (223, '04/2026', 1669.95, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 223, 8.0, 9.2, 3.9, 73.5, 10, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 223, 4.9, 2.2, 9.9, 66.95, 24, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 223, 4.2, 5.0, 2.1, 96.64, 1, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 223, 9.5, 7.7, 8.4, 97.59, 1, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Carvalho Almeida', '10000000224', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(224, 2409, 3000, 200, 47);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (224, '04/2026', 1460.72, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Oliveira Ribeiro', '10000000225', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(225, 1975, 3000, 200, 8);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (225, '04/2026', 976.34, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 225, 2.5, 3.5, 4.9, 83.58, 6, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 225, 3.6, 4.3, 4.7, 86.02, 10, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 225, 5.5, 2.5, 3.5, 92.29, 3, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 225, 7.9, 2.7, 5.0, 66.2, 24, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 225, 9.2, 7.4, 8.0, 83.43, 6, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Martins Lima', '10000000226', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(226, 3027, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (226, '04/2026', 1328.73, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 226, 3.9, 9.4, 4.6, 60.17, 29, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 226, 9.4, 6.1, 7.8, 73.37, 19, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 226, 5.8, 6.8, 7.0, 79.15, 15, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 226, 8.8, 5.0, 9.8, 69.09, 22, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Ribeiro Gomes', '10000000227', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(227, 163, 3000, 200, 7);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (227, '04/2026', 1025.63, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Rodrigues Santos', '10000000228', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(228, 3060, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (228, '04/2026', 1411.32, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 228, 9.2, 3.8, 8.9, 71.91, 20, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 228, 7.4, 4.7, 5.9, 81.89, 7, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 228, 7.7, 9.5, 9.6, 70.65, 21, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 228, 3.2, 9.2, 6.1, 93.9, 4, 6, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Gomes Rodrigues', '10000000229', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(229, 2532, 3000, 200, 163);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (229, '04/2026', 1546.91, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T166', 229, 7.0, 9.1, 6.1, 84.03, 6, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T705', 229, 9.7, 9.5, 6.3, 67.1, 24, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T100', 229, 7.0, 7.5, 2.6, 85.35, 5, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Gomes Pereira', '10000000230', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(230, 1863, 3000, 200, 170);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (230, '04/2026', 1233.94, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T705', 230, 6.6, 6.8, 5.0, 92.15, 6, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T933', 230, 3.7, 7.1, 5.1, 82.66, 6, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T622', 230, 5.1, 5.5, 3.1, 72.76, 20, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T734', 230, 9.0, 8.2, 4.9, 88.4, 8, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T433', 230, 9.3, 6.8, 2.8, 82.67, 6, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Santos Santos', '10000000231', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(231, 1958, 3000, 200, 70);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (231, '04/2026', 1765.6, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T845', 231, 6.6, 4.9, 9.5, 80.93, 14, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T273', 231, 6.7, 2.6, 9.0, 69.12, 11, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T308', 231, 5.0, 8.3, 8.1, 79.94, 7, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Silva Ferreira', '10000000232', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(232, 1144, 3000, 200, 37);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (232, '04/2026', 1370.45, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 232, 6.6, 2.4, 7.0, 74.42, 18, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 232, 5.6, 3.3, 8.6, 63.14, 27, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 232, 3.5, 2.9, 9.9, 63.45, 26, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 232, 8.5, 9.2, 4.7, 76.76, 17, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 232, 3.0, 4.2, 7.6, 98.97, 1, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Souza Costa', '10000000233', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(233, 707, 3000, 200, 84);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (233, '04/2026', 1221.59, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 233, 2.4, 9.1, 8.3, 84.49, 6, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 233, 9.9, 4.9, 3.5, 74.88, 9, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 233, 8.5, 4.3, 5.6, 80.42, 14, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Souza Costa', '10000000234', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(234, 378, 3000, 200, 91);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (234, '04/2026', 1574.99, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Souza Oliveira', '10000000235', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(235, 1380, 3000, 200, 176);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (235, '04/2026', 1778.43, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 235, 3.3, 6.5, 9.2, 63.24, 26, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 235, 8.9, 3.5, 5.0, 99.45, 0, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 235, 9.9, 2.3, 8.4, 65.07, 13, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 235, 9.2, 5.0, 4.4, 99.06, 1, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Gomes Ribeiro', '10000000236', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(236, 2439, 3000, 200, 9);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (236, '04/2026', 1162.51, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 236, 8.2, 6.4, 8.4, 87.97, 9, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 236, 2.9, 2.1, 4.9, 89.12, 8, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 236, 3.5, 9.7, 9.5, 66.46, 12, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 236, 2.6, 8.4, 7.7, 94.92, 4, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Oliveira Lima', '10000000237', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(237, 45, 3000, 200, 154);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (237, '04/2026', 1252.49, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T395', 237, 6.2, 10.0, 4.3, 71.3, 21, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T264', 237, 3.4, 7.8, 9.4, 74.81, 9, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T481', 237, 9.8, 2.7, 4.8, 88.02, 4, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T166', 237, 2.9, 6.7, 7.6, 93.39, 2, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Ferreira Costa', '10000000238', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(238, 27, 3000, 200, 175);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (238, '04/2026', 1255.27, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Santos Ferreira', '10000000239', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(239, 1487, 3000, 200, 9);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (239, '04/2026', 1738.73, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 239, 6.3, 8.9, 8.5, 85.07, 11, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 239, 6.3, 6.8, 6.7, 96.17, 1, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 239, 6.8, 4.4, 4.4, 91.8, 6, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Oliveira Ribeiro', '10000000240', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(240, 1204, 3000, 200, 62);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (240, '04/2026', 1397.17, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T314', 240, 4.0, 6.9, 3.6, 81.91, 7, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T551', 240, 9.6, 6.3, 5.5, 69.05, 22, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T322', 240, 6.0, 8.7, 2.3, 70.37, 21, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Pereira Santos', '10000000241', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(241, 3068, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (241, '04/2026', 1331.99, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T586', 241, 3.6, 8.9, 9.4, 68.6, 23, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T431', 241, 5.9, 7.4, 7.6, 73.45, 10, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T237', 241, 7.2, 6.4, 2.6, 82.42, 13, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Pereira Ribeiro', '10000000242', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(242, 1480, 3000, 200, 137);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (242, '04/2026', 1774.69, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 242, 3.1, 4.6, 4.8, 86.45, 5, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 242, 7.7, 6.6, 2.2, 63.88, 13, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 242, 3.9, 4.1, 9.8, 88.25, 4, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Rodrigues Costa', '10000000243', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(243, 53, 3000, 200, 142);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (243, '04/2026', 1311.17, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T870', 243, 2.9, 6.3, 7.6, 75.02, 18, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T302', 243, 8.1, 9.6, 2.6, 97.25, 1, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T466', 243, 3.3, 8.4, 8.2, 76.42, 8, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T646', 243, 8.9, 6.0, 2.2, 94.26, 4, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Pereira Pereira', '10000000244', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(244, 71, 3000, 200, 88);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (244, '04/2026', 1489.71, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Gomes Oliveira', '10000000245', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(245, 2882, 3000, 200, 169);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (245, '04/2026', 1072.83, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T360', 245, 8.9, 7.7, 5.6, 61.09, 14, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T431', 245, 7.4, 7.9, 2.4, 92.86, 3, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T694', 245, 2.9, 2.0, 6.2, 94.19, 2, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T218', 245, 7.3, 6.1, 7.8, 75.03, 9, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Santos Gomes', '10000000246', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(246, 3060, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (246, '04/2026', 1567.53, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 246, 7.3, 7.2, 3.6, 82.27, 13, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 246, 6.4, 8.1, 9.5, 78.58, 15, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 246, 6.2, 3.4, 9.2, 64.71, 25, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 246, 4.4, 8.9, 3.6, 83.24, 12, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Ribeiro Costa', '10000000247', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(247, 3072, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (247, '04/2026', 1646.79, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 247, 9.1, 4.3, 7.1, 68.25, 11, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 247, 3.1, 5.4, 9.4, 94.45, 4, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 247, 9.4, 9.0, 8.3, 93.88, 4, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 247, 4.0, 4.0, 2.7, 84.95, 11, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Souza Alves', '10000000248', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(248, 138, 3000, 200, 146);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (248, '04/2026', 1555.37, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Alves Lima', '10000000249', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(249, 2855, 3000, 200, 5);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (249, '04/2026', 1189.58, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 249, 3.1, 9.8, 3.9, 63.13, 13, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 249, 8.1, 9.0, 6.9, 69.97, 22, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 249, 4.5, 5.0, 6.2, 88.06, 4, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 249, 6.3, 5.3, 8.2, 99.55, 0, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Silva Santos', '10000000250', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(250, 2504, 3000, 200, 167);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (250, '04/2026', 1663.5, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T870', 250, 3.4, 8.6, 8.2, 90.42, 7, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T704', 250, 8.4, 4.3, 5.9, 60.12, 29, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T387', 250, 9.5, 6.3, 3.2, 76.02, 17, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T812', 250, 9.4, 4.7, 7.1, 65.53, 25, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Santos Ferreira', '10000000251', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(251, 1945, 3000, 200, 111);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (251, '04/2026', 1178.25, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 251, 4.2, 9.3, 8.5, 79.25, 7, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 251, 8.1, 2.4, 10.0, 88.59, 8, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 251, 5.3, 6.3, 2.9, 85.7, 5, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 251, 3.9, 3.1, 3.9, 94.87, 4, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 251, 8.8, 4.1, 7.9, 82.27, 6, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Lima Santos', '10000000252', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(252, 3010, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (252, '04/2026', 971.67, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 252, 2.3, 9.1, 3.3, 71.11, 21, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 252, 7.7, 5.0, 4.7, 61.38, 28, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 252, 2.6, 4.0, 6.3, 67.51, 23, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Costa Costa', '10000000253', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(253, 476, 3000, 200, 3);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (253, '04/2026', 1014.07, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T808', 253, 7.0, 6.5, 4.7, 62.13, 27, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T403', 253, 8.7, 7.1, 8.0, 66.15, 24, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T294', 253, 7.2, 4.7, 6.0, 64.22, 13, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Rodrigues Santos', '10000000254', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(254, 1210, 3000, 200, 17);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (254, '04/2026', 1196.38, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 254, 6.1, 8.4, 2.2, 89.05, 4, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 254, 3.3, 4.0, 8.2, 79.27, 15, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 254, 5.3, 9.5, 7.3, 96.39, 1, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 254, 2.3, 6.7, 3.5, 77.6, 16, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Almeida Souza', '10000000255', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(255, 3052, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (255, '04/2026', 1315.87, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 255, 7.1, 9.9, 9.4, 87.52, 9, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 255, 7.1, 7.5, 6.6, 76.53, 17, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 255, 4.2, 3.7, 4.0, 65.04, 13, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 255, 7.9, 3.0, 3.1, 82.75, 12, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Alves Ribeiro', '10000000256', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(256, 1370, 3000, 200, 26);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (256, '04/2026', 1583.77, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 256, 7.4, 3.2, 9.2, 80.83, 14, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 256, 2.1, 7.5, 5.1, 81.35, 13, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 256, 8.4, 8.3, 9.9, 91.75, 3, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 256, 5.8, 4.1, 9.7, 89.41, 8, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Souza Alves', '10000000257', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(257, 2337, 3000, 200, 168);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (257, '04/2026', 1468.07, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S811', 257, 5.1, 7.7, 2.9, 63.09, 27, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 257, 6.6, 4.8, 5.1, 84.54, 11, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 257, 6.5, 4.8, 2.7, 89.65, 7, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Almeida Almeida', '10000000258', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(258, 3086, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (258, '04/2026', 1420.78, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 258, 4.6, 8.2, 2.9, 95.06, 4, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 258, 2.1, 7.4, 3.7, 80.46, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 258, 8.7, 2.4, 4.7, 71.86, 10, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Ferreira Carvalho', '10000000259', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(259, 1886, 3000, 200, 109);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (259, '04/2026', 1120.49, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 259, 2.8, 9.3, 7.7, 84.08, 11, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 259, 6.0, 6.6, 3.1, 99.81, 0, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 259, 2.3, 3.9, 8.6, 68.56, 23, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 259, 4.8, 6.0, 6.8, 74.97, 18, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Pereira Carvalho', '10000000260', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(260, 3015, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (260, '04/2026', 1113.6, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 260, 7.6, 4.9, 3.4, 82.03, 6, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 260, 6.2, 2.4, 9.5, 93.36, 2, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 260, 3.2, 9.4, 4.0, 78.15, 8, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 260, 4.5, 6.9, 4.9, 75.11, 9, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Pereira Oliveira', '10000000261', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(261, 25, 3000, 200, 105);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (261, '04/2026', 1332.07, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Almeida Gomes', '10000000262', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(262, 2743, 3000, 200, 1);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (262, '04/2026', 1092.15, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T466', 262, 6.5, 7.3, 9.5, 93.71, 2, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T387', 262, 6.2, 5.7, 7.2, 68.8, 22, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T247', 262, 9.6, 3.2, 6.3, 83.12, 6, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T934', 262, 9.6, 5.2, 5.0, 76.14, 9, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Carvalho Pereira', '10000000263', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(263, 2714, 3000, 200, 148);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (263, '04/2026', 1535.54, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 263, 6.0, 9.6, 8.7, 79.65, 15, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 263, 8.7, 6.3, 4.8, 66.05, 24, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 263, 2.3, 4.2, 7.6, 98.56, 1, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Ribeiro Oliveira', '10000000264', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(264, 950, 3000, 200, 86);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (264, '04/2026', 1345.71, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Lima Pereira', '10000000265', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(265, 2166, 3000, 200, 72);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (265, '04/2026', 981.16, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Alves Silva', '10000000266', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(266, 2252, 3000, 200, 40);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (266, '04/2026', 1575.25, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 266, 4.8, 8.6, 2.1, 69.39, 11, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 266, 7.5, 8.2, 7.9, 94.43, 2, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 266, 2.2, 7.9, 2.5, 99.1, 1, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Martins Rodrigues', '10000000267', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(267, 1115, 3000, 200, 33);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (267, '04/2026', 1415.48, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T294', 267, 4.3, 5.1, 8.0, 71.08, 10, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T803', 267, 5.6, 9.5, 7.0, 90.07, 7, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T586', 267, 9.7, 2.8, 9.6, 75.69, 18, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T114', 267, 9.0, 2.6, 5.8, 80.65, 14, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Almeida Ferreira', '10000000268', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(268, 1318, 3000, 200, 46);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (268, '04/2026', 1276.46, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Carvalho Gomes', '10000000269', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(269, 872, 3000, 200, 43);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (269, '04/2026', 1450.56, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Costa Ferreira', '10000000270', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(270, 1673, 3000, 200, 67);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (270, '04/2026', 1209.8, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T247', 270, 6.1, 6.6, 5.1, 97.28, 1, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T783', 270, 5.8, 6.9, 4.8, 66.91, 12, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T920', 270, 8.5, 2.6, 9.8, 66.27, 24, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T501', 270, 5.4, 6.4, 6.6, 77.3, 8, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T365', 270, 4.1, 3.9, 2.2, 95.23, 3, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Martins Oliveira', '10000000271', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(271, 2753, 3000, 200, 25);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (271, '04/2026', 1549.35, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T463', 271, 4.0, 2.4, 2.2, 87.01, 5, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T481', 271, 3.2, 9.0, 4.8, 68.19, 11, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T324', 271, 3.9, 2.5, 9.5, 78.96, 8, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T738', 271, 3.4, 5.7, 4.3, 96.73, 1, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Carvalho Oliveira', '10000000272', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(272, 2249, 3000, 200, 122);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (272, '04/2026', 1193.94, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 272, 2.7, 2.8, 3.5, 74.67, 9, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 272, 7.2, 3.0, 4.1, 62.08, 27, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 272, 6.4, 4.9, 8.4, 95.7, 3, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Rodrigues Santos', '10000000273', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(273, 1532, 3000, 200, 44);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (273, '04/2026', 1788.85, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 273, 4.4, 4.3, 7.9, 89.36, 4, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 273, 2.3, 8.1, 7.1, 69.39, 22, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 273, 4.9, 8.6, 8.3, 71.41, 10, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 273, 7.8, 5.8, 4.0, 95.35, 3, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Ribeiro Pereira', '10000000274', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(274, 2056, 3000, 200, 92);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (274, '04/2026', 970.8, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 274, 6.1, 8.3, 4.6, 63.38, 13, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 274, 2.0, 3.8, 6.9, 74.93, 9, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 274, 9.9, 2.5, 3.2, 67.11, 12, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 274, 2.8, 5.0, 8.9, 92.44, 5, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Lima Almeida', '10000000275', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(275, 2469, 3000, 200, 160);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (275, '04/2026', 1269.37, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Ferreira Souza', '10000000276', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(276, 750, 3000, 200, 49);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (276, '04/2026', 1530.29, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Carvalho Gomes', '10000000277', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(277, 357, 3000, 200, 112);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (277, '04/2026', 1017.18, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T704', 277, 5.6, 2.2, 9.6, 87.14, 9, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T501', 277, 6.1, 9.4, 8.1, 81.65, 7, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T466', 277, 6.0, 3.5, 2.1, 99.74, 0, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T495', 277, 4.3, 6.0, 6.1, 73.28, 19, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T646', 277, 3.6, 8.5, 5.1, 84.19, 11, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Alves Costa', '10000000278', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(278, 3084, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (278, '04/2026', 1292.26, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 278, 3.0, 4.9, 8.6, 89.74, 7, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 278, 3.3, 3.6, 2.2, 68.59, 23, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 278, 8.5, 2.2, 8.9, 90.56, 3, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Santos Ribeiro', '10000000279', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(279, 1765, 3000, 200, 41);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (279, '04/2026', 1252.44, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 279, 4.0, 4.3, 8.7, 65.85, 25, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 279, 9.1, 4.7, 3.7, 80.34, 14, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 279, 5.3, 7.1, 6.6, 61.5, 14, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 279, 5.9, 4.1, 9.0, 84.86, 11, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Almeida Ferreira', '10000000280', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(280, 3009, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (280, '04/2026', 953.23, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T694', 280, 9.3, 4.4, 8.6, 83.33, 6, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T182', 280, 5.7, 3.7, 4.6, 84.17, 11, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T290', 280, 8.2, 4.2, 6.3, 63.72, 26, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Ribeiro Gomes', '10000000281', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(281, 124, 3000, 200, 79);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (281, '04/2026', 1351.87, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T622', 281, 9.9, 4.4, 4.7, 80.77, 14, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T870', 281, 6.9, 5.0, 4.8, 89.37, 8, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T928', 281, 5.9, 7.6, 2.4, 77.75, 8, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T192', 281, 8.2, 2.5, 3.3, 96.03, 3, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T294', 281, 2.2, 9.8, 3.8, 64.41, 13, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Silva Carvalho', '10000000282', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(282, 3051, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (282, '04/2026', 1323.34, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 282, 5.8, 7.5, 6.7, 92.21, 6, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 282, 5.4, 8.2, 4.3, 69.11, 11, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 282, 9.9, 5.1, 2.8, 93.39, 2, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Martins Carvalho', '10000000283', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(283, 3043, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (283, '04/2026', 1758.78, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 283, 4.1, 6.4, 3.6, 61.72, 28, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 283, 7.1, 9.6, 6.6, 64.81, 25, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 283, 5.2, 3.8, 2.7, 87.68, 9, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Pereira Martins', '10000000284', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(284, 121, 3000, 200, 129);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (284, '04/2026', 1360.68, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Almeida Martins', '10000000285', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(285, 472, 3000, 200, 122);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (285, '04/2026', 1194.21, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 285, 9.2, 2.6, 9.1, 60.84, 28, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 285, 2.0, 2.8, 6.5, 68.19, 11, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 285, 6.9, 6.3, 5.1, 62.6, 27, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 285, 4.1, 5.7, 8.7, 66.71, 24, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Oliveira Ribeiro', '10000000286', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(286, 564, 3000, 200, 93);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (286, '04/2026', 1569.5, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 286, 9.0, 4.9, 5.3, 70.33, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 286, 3.9, 6.0, 6.9, 90.26, 4, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 286, 9.6, 2.1, 6.9, 64.74, 25, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 286, 3.5, 9.7, 3.5, 69.39, 22, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Lima Ferreira', '10000000287', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(287, 782, 3000, 200, 140);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (287, '04/2026', 1018.93, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 287, 9.9, 7.3, 3.6, 66.95, 24, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 287, 4.4, 3.1, 2.9, 69.57, 22, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 287, 9.8, 7.8, 7.5, 61.97, 27, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Lima Costa', '10000000288', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(288, 1651, 3000, 200, 143);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (288, '04/2026', 1417.96, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Lima Almeida', '10000000289', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(289, 3076, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (289, '04/2026', 1763.83, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 289, 2.2, 5.3, 9.1, 93.64, 2, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 289, 3.6, 8.6, 3.5, 95.26, 3, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 289, 6.8, 8.7, 9.7, 87.57, 4, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 289, 5.5, 9.4, 7.5, 95.77, 2, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Santos Rodrigues', '10000000290', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(290, 2305, 3000, 200, 77);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (290, '04/2026', 1786.58, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Almeida Rodrigues', '10000000291', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(291, 1491, 3000, 200, 111);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (291, '04/2026', 1439.32, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Ferreira Ferreira', '10000000292', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(292, 2701, 3000, 200, 107);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (292, '04/2026', 1295.68, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 292, 4.1, 2.3, 3.9, 88.42, 8, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 292, 5.8, 4.5, 9.5, 83.77, 12, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 292, 4.1, 9.6, 5.7, 97.74, 1, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 292, 9.5, 6.9, 3.8, 60.71, 14, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Costa Oliveira', '10000000293', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(293, 2466, 3000, 200, 77);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (293, '04/2026', 1269.59, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 293, 9.9, 8.1, 6.8, 60.08, 29, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 293, 9.8, 5.1, 9.4, 84.49, 11, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 293, 5.8, 2.8, 3.3, 70.68, 21, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Ferreira Carvalho', '10000000294', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(294, 2810, 3000, 200, 61);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (294, '04/2026', 1166.69, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 294, 9.0, 8.2, 5.9, 75.0, 18, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 294, 5.1, 8.6, 7.4, 97.21, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 294, 7.9, 5.1, 8.6, 76.15, 9, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 294, 5.1, 3.8, 6.4, 86.25, 10, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Carvalho Oliveira', '10000000295', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(295, 2125, 3000, 200, 172);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (295, '04/2026', 1717.76, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 295, 5.8, 7.8, 3.9, 86.42, 5, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 295, 3.9, 5.9, 7.3, 86.95, 9, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 295, 5.8, 5.8, 6.0, 80.94, 14, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Almeida Alves', '10000000296', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(296, 2672, 3000, 200, 104);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (296, '04/2026', 1384.55, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Martins Rodrigues', '10000000297', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(297, 1596, 3000, 200, 34);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (297, '04/2026', 954.43, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 297, 2.9, 6.2, 4.5, 71.19, 10, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 297, 6.8, 7.8, 6.0, 77.02, 17, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 297, 7.0, 8.8, 3.7, 90.28, 7, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 297, 5.7, 7.9, 8.8, 60.59, 14, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Lima Souza', '10000000298', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(298, 956, 3000, 200, 128);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (298, '04/2026', 1569.49, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T933', 298, 5.6, 3.2, 5.5, 65.81, 12, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T586', 298, 9.5, 3.1, 7.8, 86.91, 9, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T290', 298, 2.3, 9.4, 8.6, 78.25, 16, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Pereira Gomes', '10000000299', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(299, 1127, 3000, 200, 67);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (299, '04/2026', 1644.21, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Lima Ribeiro', '10000000300', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(300, 3021, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (300, '04/2026', 1578.65, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 300, 9.9, 8.2, 4.4, 96.78, 1, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 300, 4.1, 7.7, 9.7, 98.37, 1, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S811', 300, 2.7, 4.8, 2.4, 64.69, 25, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 300, 8.5, 5.9, 5.8, 67.8, 23, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Oliveira Ferreira', '10000000301', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(301, 1802, 3000, 200, 58);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (301, '04/2026', 1356.72, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 301, 5.2, 7.0, 9.0, 78.02, 8, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 301, 6.9, 8.5, 8.0, 76.48, 8, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 301, 7.0, 2.1, 6.4, 87.87, 9, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 301, 9.4, 7.7, 5.9, 88.09, 9, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Costa Pereira', '10000000302', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(302, 3084, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (302, '04/2026', 1683.98, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 302, 3.1, 7.4, 7.3, 69.74, 22, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 302, 8.9, 8.6, 4.2, 85.88, 5, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 302, 9.9, 2.0, 7.0, 95.16, 3, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 302, 7.6, 6.4, 9.4, 92.29, 3, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Santos Pereira', '10000000303', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(303, 1446, 3000, 200, 49);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (303, '04/2026', 1491.65, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 303, 6.8, 7.3, 8.2, 90.41, 7, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 303, 7.2, 9.4, 4.1, 67.55, 23, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 303, 3.7, 6.6, 3.2, 63.1, 13, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 303, 6.0, 7.5, 7.6, 79.9, 7, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 303, 4.9, 10.0, 7.2, 88.52, 8, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Souza Almeida', '10000000304', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(304, 911, 3000, 200, 146);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (304, '04/2026', 1062.8, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 304, 6.4, 6.0, 8.2, 84.05, 6, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 304, 10.0, 7.7, 8.9, 94.73, 4, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 304, 4.5, 6.8, 5.3, 78.6, 15, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 304, 6.1, 8.9, 7.4, 63.21, 26, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Pereira Alves', '10000000305', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(305, 3070, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (305, '04/2026', 1425.13, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 305, 7.9, 8.6, 6.2, 82.95, 12, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 305, 4.0, 3.3, 3.4, 97.95, 1, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 305, 2.9, 2.5, 9.0, 82.37, 13, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 305, 7.3, 6.9, 8.1, 61.5, 14, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Carvalho Pereira', '10000000306', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(306, 752, 3000, 200, 67);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (306, '04/2026', 1786.62, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 306, 5.1, 8.5, 2.4, 92.53, 3, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 306, 2.6, 2.9, 6.1, 69.63, 22, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 306, 7.3, 6.0, 7.7, 92.95, 3, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 306, 5.8, 5.7, 4.2, 89.2, 8, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Lima Pereira', '10000000307', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(307, 634, 3000, 200, 156);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (307, '04/2026', 1294.81, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Martins Rodrigues', '10000000308', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(308, 826, 3000, 200, 115);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (308, '04/2026', 1483.73, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Costa Alves', '10000000309', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(309, 766, 3000, 200, 42);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (309, '04/2026', 1047.16, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T440', 309, 9.8, 6.5, 2.5, 99.84, 0, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T972', 309, 8.3, 2.2, 3.1, 69.71, 11, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T646', 309, 9.0, 3.9, 4.2, 70.9, 21, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T182', 309, 7.4, 8.4, 3.0, 70.44, 21, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Pereira Santos', '10000000310', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(310, 1170, 3000, 200, 63);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (310, '04/2026', 1487.12, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T264', 310, 4.7, 5.7, 2.6, 64.22, 13, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T191', 310, 8.4, 8.3, 4.5, 99.38, 0, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T811', 310, 6.0, 8.2, 2.2, 72.93, 10, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T360', 310, 6.7, 8.0, 4.1, 93.43, 2, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Silva Ribeiro', '10000000311', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(311, 332, 3000, 200, 17);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (311, '04/2026', 1272.96, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Oliveira Rodrigues', '10000000312', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(312, 1488, 3000, 200, 129);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (312, '04/2026', 1086.34, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 312, 2.3, 7.0, 3.3, 82.28, 6, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 312, 9.6, 3.1, 4.9, 61.73, 28, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 312, 9.7, 5.3, 6.3, 92.73, 5, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Lima Pereira', '10000000313', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(313, 954, 3000, 200, 62);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (313, '04/2026', 992.62, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 313, 6.9, 4.3, 6.4, 65.04, 13, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 313, 9.6, 2.3, 3.0, 61.5, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 313, 3.4, 2.5, 7.0, 91.65, 3, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Ferreira Souza', '10000000314', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(314, 728, 3000, 200, 74);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (314, '04/2026', 1577.67, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 314, 6.3, 4.3, 8.5, 68.35, 11, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 314, 3.1, 2.7, 3.1, 79.47, 15, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 314, 8.5, 7.5, 7.5, 88.13, 9, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 314, 7.0, 2.1, 5.4, 92.54, 5, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Gomes Gomes', '10000000315', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(315, 3054, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (315, '04/2026', 1150.44, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 315, 4.1, 8.6, 7.5, 84.46, 6, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 315, 7.9, 9.5, 9.7, 74.16, 9, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 315, 7.1, 9.4, 5.6, 79.88, 7, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 315, 8.4, 2.0, 5.2, 68.23, 11, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 315, 7.5, 3.8, 4.2, 82.69, 6, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Costa Silva', '10000000316', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(316, 3088, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (316, '04/2026', 1621.28, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 316, 5.2, 7.6, 5.6, 95.4, 3, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 316, 2.9, 2.7, 5.6, 97.57, 1, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 316, 6.5, 6.8, 7.0, 76.84, 17, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Ferreira Pereira', '10000000317', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(317, 3100, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (317, '04/2026', 1758.06, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T274', 317, 5.4, 8.8, 9.5, 93.81, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T324', 317, 9.6, 6.0, 6.9, 79.44, 7, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T920', 317, 8.1, 3.4, 5.1, 82.25, 13, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T483', 317, 3.9, 3.9, 2.7, 92.18, 3, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Silva Ferreira', '10000000318', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(318, 2067, 3000, 200, 62);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (318, '04/2026', 1271.73, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 318, 8.9, 6.5, 7.3, 90.93, 7, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 318, 5.8, 9.9, 8.2, 84.5, 11, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 318, 9.4, 4.6, 3.0, 95.9, 1, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 318, 9.3, 3.7, 8.0, 62.96, 27, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Oliveira Lima', '10000000319', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(319, 1778, 3000, 200, 158);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (319, '04/2026', 1738.11, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T759', 319, 6.0, 5.8, 7.7, 85.26, 11, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T477', 319, 3.2, 6.3, 5.2, 93.96, 2, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T402', 319, 7.5, 6.9, 2.6, 75.59, 18, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T518', 319, 10.0, 4.2, 9.7, 78.56, 15, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T808', 319, 6.4, 6.0, 9.1, 71.98, 20, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Alves Martins', '10000000320', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(320, 253, 3000, 200, 158);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (320, '04/2026', 1598.92, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Lima Silva', '10000000321', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(321, 3033, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (321, '04/2026', 1175.79, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T702', 321, 4.8, 5.6, 8.3, 72.55, 10, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T845', 321, 7.6, 2.3, 7.4, 88.47, 8, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T928', 321, 4.9, 6.7, 2.1, 66.12, 12, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T518', 321, 4.7, 6.3, 6.8, 67.09, 24, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Santos Ribeiro', '10000000322', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(322, 3044, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (322, '04/2026', 1028.63, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 322, 4.6, 7.8, 8.9, 99.49, 0, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 322, 7.7, 7.8, 5.5, 97.11, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 322, 8.4, 4.4, 2.3, 67.07, 24, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Ribeiro Lima', '10000000323', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(323, 2092, 3000, 200, 56);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (323, '04/2026', 1331.28, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T562', 323, 7.9, 2.7, 9.4, 67.27, 12, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T497', 323, 7.0, 10.0, 5.8, 91.11, 6, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T518', 323, 8.9, 7.9, 8.4, 95.19, 3, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T322', 323, 9.9, 8.6, 5.8, 86.45, 10, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Almeida Costa', '10000000324', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(324, 649, 3000, 200, 179);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (324, '04/2026', 958.86, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Silva Rodrigues', '10000000325', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(325, 2153, 3000, 200, 174);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (325, '04/2026', 1652.74, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 325, 4.6, 2.8, 7.0, 91.43, 6, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 325, 3.2, 7.1, 8.6, 85.63, 5, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 325, 5.9, 2.4, 5.1, 83.06, 6, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 325, 5.6, 2.0, 6.5, 92.63, 5, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Lima Lima', '10000000326', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(326, 2519, 3000, 200, 73);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (326, '04/2026', 1540.87, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 326, 4.6, 9.2, 2.4, 79.01, 15, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 326, 9.8, 4.2, 2.6, 79.62, 15, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 326, 3.1, 9.0, 6.4, 97.93, 1, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 326, 7.9, 8.3, 8.8, 79.53, 15, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Carvalho Oliveira', '10000000327', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(327, 1122, 3000, 200, 152);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (327, '04/2026', 1526.36, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T397', 327, 3.4, 5.1, 3.1, 96.53, 2, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T812', 327, 2.7, 3.1, 4.0, 62.94, 27, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T100', 327, 3.5, 4.6, 9.3, 81.61, 7, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T324', 327, 8.5, 2.4, 4.2, 97.9, 1, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Ferreira Ribeiro', '10000000328', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(328, 1749, 3000, 200, 20);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (328, '04/2026', 1174.79, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 328, 5.9, 2.4, 7.5, 89.88, 7, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 328, 6.5, 5.0, 3.3, 71.58, 10, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 328, 9.4, 6.7, 2.9, 96.81, 2, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 328, 7.3, 6.4, 3.2, 60.18, 14, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Santos Souza', '10000000329', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(329, 29, 3000, 200, 58);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (329, '04/2026', 1324.49, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T918', 329, 2.1, 2.5, 5.0, 70.61, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T432', 329, 6.6, 8.0, 9.5, 76.53, 8, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T632', 329, 7.9, 9.8, 7.8, 97.61, 1, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T495', 329, 6.6, 5.5, 9.0, 82.43, 13, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Rodrigues Silva', '10000000330', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(330, 3095, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (330, '04/2026', 1103.53, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 330, 2.2, 6.4, 9.5, 80.61, 14, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 330, 3.7, 4.0, 8.3, 89.63, 7, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 330, 9.8, 4.8, 6.0, 85.78, 5, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Souza Gomes', '10000000331', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(331, 894, 3000, 200, 54);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (331, '04/2026', 978.9, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 331, 6.3, 5.7, 5.0, 88.14, 9, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 331, 5.3, 8.9, 2.7, 71.88, 20, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 331, 6.1, 6.3, 8.8, 80.3, 14, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 331, 7.5, 3.5, 9.4, 91.73, 6, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Souza Oliveira', '10000000332', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(332, 229, 3000, 200, 150);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (332, '04/2026', 1319.59, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 332, 2.9, 2.0, 9.8, 98.0, 1, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 332, 7.5, 3.9, 3.9, 79.4, 7, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 332, 9.6, 3.2, 5.0, 98.67, 0, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 332, 8.5, 4.0, 3.9, 90.99, 3, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Oliveira Costa', '10000000333', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(333, 2164, 3000, 200, 90);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (333, '04/2026', 1348.77, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 333, 6.1, 8.2, 3.8, 62.58, 13, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 333, 8.3, 9.9, 4.7, 71.98, 10, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 333, 4.2, 8.8, 8.9, 87.6, 9, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 333, 6.4, 3.6, 2.5, 80.96, 7, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Alves Ferreira', '10000000334', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(334, 2632, 3000, 200, 86);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (334, '04/2026', 1338.68, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 334, 7.1, 2.8, 7.0, 94.56, 4, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 334, 2.0, 2.1, 9.7, 78.37, 8, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 334, 4.1, 5.5, 4.7, 72.66, 20, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 334, 8.7, 6.4, 5.4, 82.18, 13, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Gomes Lima', '10000000335', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(335, 1297, 3000, 200, 133);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (335, '04/2026', 1080.87, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Souza Rodrigues', '10000000336', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(336, 97, 3000, 200, 6);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (336, '04/2026', 1609.65, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 336, 7.4, 5.6, 7.5, 61.52, 28, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 336, 2.2, 3.6, 2.1, 82.22, 13, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 336, 3.9, 3.7, 3.3, 98.41, 1, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 336, 8.4, 4.8, 8.5, 93.29, 2, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Santos Oliveira', '10000000337', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(337, 791, 3000, 200, 167);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (337, '04/2026', 1797.88, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Ribeiro Martins', '10000000338', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(338, 1304, 3000, 200, 152);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (338, '04/2026', 1711.92, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T622', 338, 2.4, 8.0, 7.4, 70.08, 22, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T497', 338, 2.8, 4.6, 8.3, 81.34, 13, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T222', 338, 3.1, 8.3, 7.0, 70.02, 22, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Almeida Costa', '10000000339', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(339, 1270, 3000, 200, 118);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (339, '04/2026', 975.16, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Oliveira Alves', '10000000340', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(340, 97, 3000, 200, 167);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (340, '04/2026', 1005.28, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T497', 340, 4.2, 9.0, 4.6, 61.33, 28, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T803', 340, 2.2, 6.2, 9.9, 90.37, 7, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T845', 340, 8.4, 5.5, 7.1, 99.01, 1, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T134', 340, 8.6, 2.7, 4.7, 94.51, 2, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Rodrigues Santos', '10000000341', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(341, 1062, 3000, 200, 127);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (341, '04/2026', 1066.19, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 341, 8.9, 7.3, 2.2, 85.05, 11, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 341, 3.6, 8.8, 4.5, 91.67, 6, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 341, 2.8, 6.9, 4.7, 80.64, 7, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Martins Silva', '10000000342', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(342, 1028, 3000, 200, 29);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (342, '04/2026', 1251.6, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 342, 2.5, 7.6, 4.5, 77.23, 16, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 342, 8.0, 8.5, 7.6, 71.1, 21, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 342, 5.3, 6.6, 5.5, 91.45, 6, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 342, 4.9, 5.8, 8.0, 76.51, 17, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Rodrigues Souza', '10000000343', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(343, 1824, 3000, 200, 53);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (343, '04/2026', 1324.14, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 343, 3.9, 6.0, 8.4, 94.69, 2, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 343, 5.9, 8.2, 8.7, 80.73, 7, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 343, 2.4, 8.3, 9.1, 99.42, 0, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Almeida Rodrigues', '10000000344', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(344, 3047, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (344, '04/2026', 1194.67, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 344, 2.1, 9.3, 4.3, 67.86, 23, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 344, 8.6, 9.4, 4.6, 85.6, 5, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 344, 5.8, 6.7, 4.6, 68.1, 11, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Martins Oliveira', '10000000345', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(345, 2618, 3000, 200, 168);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (345, '04/2026', 954.0, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 345, 2.5, 7.8, 10.0, 61.19, 28, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 345, 6.4, 8.4, 9.9, 75.6, 9, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 345, 6.9, 3.0, 3.3, 88.05, 9, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Martins Alves', '10000000346', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(346, 3016, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (346, '04/2026', 1614.86, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T551', 346, 6.3, 4.9, 9.7, 98.43, 1, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T808', 346, 5.5, 5.4, 9.7, 62.64, 27, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T191', 346, 3.0, 8.5, 9.5, 80.31, 14, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T100', 346, 5.8, 7.0, 6.3, 96.35, 1, 6, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Carvalho Alves', '10000000347', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(347, 2865, 3000, 200, 115);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (347, '04/2026', 1617.23, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T705', 347, 3.7, 5.3, 9.0, 65.18, 25, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T520', 347, 6.0, 2.5, 3.4, 71.88, 10, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T702', 347, 9.2, 9.0, 8.9, 60.77, 14, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Ribeiro Costa', '10000000348', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(348, 3031, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (348, '04/2026', 1552.82, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 348, 8.1, 7.2, 5.9, 99.57, 0, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 348, 7.1, 4.7, 3.7, 80.11, 14, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 348, 6.9, 4.2, 3.0, 99.11, 1, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Pereira Martins', '10000000349', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(349, 477, 3000, 200, 62);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (349, '04/2026', 1790.41, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Costa Pereira', '10000000350', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(350, 3018, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (350, '04/2026', 1495.44, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S820', 350, 9.7, 2.7, 4.6, 78.94, 8, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 350, 4.5, 6.2, 2.6, 88.31, 4, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 350, 7.9, 8.0, 6.9, 85.96, 10, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 350, 6.5, 2.0, 3.8, 95.96, 1, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 350, 2.2, 5.1, 2.3, 98.07, 1, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Carvalho Martins', '10000000351', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(351, 327, 3000, 200, 31);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (351, '04/2026', 1114.93, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T210', 351, 8.6, 4.7, 4.6, 98.72, 1, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T586', 351, 5.8, 4.1, 9.0, 73.05, 19, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T759', 351, 7.0, 2.6, 6.5, 96.84, 2, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Rodrigues Ribeiro', '10000000352', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(352, 1884, 3000, 200, 72);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (352, '04/2026', 1784.53, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T436', 352, 5.6, 7.2, 8.7, 79.48, 7, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T294', 352, 2.2, 3.9, 3.0, 84.51, 6, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T402', 352, 4.9, 5.3, 9.3, 81.13, 14, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Gomes Ribeiro', '10000000353', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(353, 80, 3000, 200, 88);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (353, '04/2026', 1493.63, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T972', 353, 2.6, 7.9, 5.9, 61.63, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T463', 353, 3.8, 2.5, 6.5, 62.2, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T520', 353, 3.2, 9.4, 4.4, 94.59, 2, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Carvalho Santos', '10000000354', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(354, 1471, 3000, 200, 14);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (354, '04/2026', 1786.14, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 354, 8.5, 9.9, 8.6, 64.74, 25, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 354, 8.1, 10.0, 10.0, 89.16, 8, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 354, 6.0, 4.1, 4.6, 62.83, 27, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Ferreira Pereira', '10000000355', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(355, 2919, 3000, 200, 43);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (355, '04/2026', 1430.4, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T704', 355, 9.9, 4.0, 6.8, 88.24, 8, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T742', 355, 6.2, 5.7, 8.6, 72.28, 10, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T351', 355, 3.0, 5.6, 8.4, 97.03, 1, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T385', 355, 5.3, 4.2, 3.6, 66.74, 12, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Carvalho Martins', '10000000356', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(356, 2939, 3000, 200, 42);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (356, '04/2026', 1355.13, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 356, 7.9, 4.3, 9.8, 89.65, 4, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 356, 6.7, 7.1, 9.1, 76.72, 8, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 356, 9.0, 5.7, 4.0, 63.95, 13, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 356, 6.4, 4.6, 5.5, 75.46, 9, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Santos Martins', '10000000357', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(357, 2930, 3000, 200, 123);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (357, '04/2026', 1460.6, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 357, 8.6, 9.2, 8.3, 75.78, 9, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 357, 7.2, 7.1, 2.3, 75.37, 9, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 357, 6.7, 4.1, 2.6, 77.02, 8, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 357, 5.7, 3.7, 2.2, 88.79, 8, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 357, 4.6, 7.8, 7.6, 68.06, 11, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Santos Rodrigues', '10000000358', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(358, 2615, 3000, 200, 38);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (358, '04/2026', 1158.7, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 358, 4.5, 6.2, 4.0, 77.15, 8, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 358, 4.0, 6.0, 8.1, 69.13, 22, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 358, 8.4, 8.9, 3.0, 89.71, 7, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 358, 6.8, 9.9, 7.2, 61.44, 28, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Pereira Ribeiro', '10000000359', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(359, 3093, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (359, '04/2026', 1625.5, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T702', 359, 6.3, 9.8, 8.6, 61.67, 14, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T603', 359, 7.2, 2.2, 3.7, 80.88, 14, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T593', 359, 5.2, 3.1, 6.6, 85.3, 11, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Ribeiro Pereira', '10000000360', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(360, 3073, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (360, '04/2026', 1285.22, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 360, 9.4, 4.0, 6.9, 91.54, 3, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 360, 4.2, 7.8, 8.8, 69.01, 11, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 360, 3.7, 9.5, 3.9, 92.03, 3, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Ferreira Lima', '10000000361', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(361, 1382, 3000, 200, 126);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (361, '04/2026', 1631.4, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Alves Alves', '10000000362', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(362, 2099, 3000, 200, 26);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (362, '04/2026', 992.97, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Rodrigues Lima', '10000000363', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(363, 2557, 3000, 200, 83);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (363, '04/2026', 1773.03, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Silva Almeida', '10000000364', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(364, 1315, 3000, 200, 34);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (364, '04/2026', 1467.57, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T702', 364, 2.6, 7.9, 8.6, 78.89, 8, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T166', 364, 9.5, 4.2, 9.5, 67.91, 12, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T704', 364, 2.8, 9.9, 2.5, 62.06, 27, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T308', 364, 4.2, 3.6, 5.7, 74.88, 9, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Souza Pereira', '10000000365', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(365, 1183, 3000, 200, 48);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (365, '04/2026', 1325.61, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 365, 6.6, 7.1, 4.2, 97.56, 1, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 365, 2.6, 3.2, 4.7, 87.25, 9, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 365, 2.5, 9.3, 9.9, 72.97, 19, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 365, 3.5, 4.7, 8.5, 77.26, 8, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Costa Martins', '10000000366', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(366, 669, 3000, 200, 92);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (366, '04/2026', 1511.43, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 366, 6.5, 3.9, 4.7, 97.3, 2, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 366, 7.9, 8.1, 6.5, 84.81, 5, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 366, 9.5, 5.3, 7.7, 68.88, 11, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Pereira Souza', '10000000367', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(367, 381, 3000, 200, 126);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (367, '04/2026', 1164.53, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T520', 367, 9.9, 8.5, 8.3, 65.52, 12, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T322', 367, 8.5, 9.3, 5.7, 60.17, 29, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T972', 367, 6.5, 9.9, 4.6, 89.14, 4, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T100', 367, 9.6, 2.2, 8.0, 78.36, 8, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Almeida Carvalho', '10000000368', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(368, 964, 3000, 200, 77);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (368, '04/2026', 1126.44, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 368, 2.5, 6.6, 9.4, 86.5, 5, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 368, 8.5, 5.9, 2.3, 63.7, 26, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 368, 6.7, 3.6, 2.5, 92.82, 5, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Souza Silva', '10000000369', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(369, 445, 3000, 200, 39);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (369, '04/2026', 986.7, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T373', 369, 4.9, 6.6, 9.9, 82.79, 6, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T560', 369, 9.9, 4.2, 3.2, 83.58, 12, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T349', 369, 5.8, 3.2, 4.3, 71.74, 10, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Ribeiro Oliveira', '10000000370', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(370, 2374, 3000, 200, 43);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (370, '04/2026', 1528.6, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T928', 370, 4.0, 7.0, 4.9, 65.58, 12, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T551', 370, 6.3, 7.5, 4.4, 88.41, 8, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T849', 370, 4.8, 7.5, 7.1, 67.9, 23, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T403', 370, 7.2, 8.2, 2.9, 83.4, 12, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T171', 370, 5.8, 4.0, 10.0, 78.3, 16, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Almeida Silva', '10000000371', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(371, 1649, 3000, 200, 140);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (371, '04/2026', 1680.06, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 371, 3.1, 7.6, 3.6, 88.99, 4, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 371, 7.4, 2.1, 6.9, 87.84, 9, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 371, 6.6, 3.6, 4.6, 64.19, 26, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 371, 9.8, 9.8, 5.0, 95.77, 2, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 371, 3.4, 7.6, 8.1, 84.36, 6, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Ferreira Ribeiro', '10000000372', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(372, 3070, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (372, '04/2026', 1307.88, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T593', 372, 2.1, 2.7, 9.9, 61.46, 28, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T463', 372, 2.4, 2.3, 4.2, 80.35, 7, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T812', 372, 3.5, 2.2, 7.0, 64.45, 26, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T273', 372, 6.2, 2.9, 3.2, 79.1, 8, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Rodrigues Oliveira', '10000000373', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(373, 2258, 3000, 200, 52);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (373, '04/2026', 1109.03, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Santos Ribeiro', '10000000374', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(374, 2600, 3000, 200, 35);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (374, '04/2026', 1794.74, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Gomes Pereira', '10000000375', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(375, 1728, 3000, 200, 42);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (375, '04/2026', 1634.6, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T972', 375, 5.6, 5.0, 6.1, 66.68, 12, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T360', 375, 5.6, 6.2, 4.5, 62.29, 14, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T497', 375, 6.9, 7.3, 6.5, 65.52, 25, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T218', 375, 8.8, 2.1, 5.4, 77.06, 8, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Alves Oliveira', '10000000376', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(376, 1276, 3000, 200, 15);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (376, '04/2026', 1221.48, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 376, 5.2, 7.7, 2.3, 69.27, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 376, 7.9, 8.5, 6.8, 77.41, 8, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 376, 3.1, 2.3, 8.3, 75.4, 9, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Oliveira Souza', '10000000377', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(377, 3059, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (377, '04/2026', 1341.08, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 377, 8.3, 6.1, 6.4, 65.16, 13, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 377, 7.2, 4.3, 3.4, 64.96, 13, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 377, 5.3, 7.6, 7.9, 63.65, 26, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 377, 6.7, 9.4, 5.4, 90.92, 7, 8, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Oliveira Martins', '10000000378', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(378, 1037, 3000, 200, 65);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (378, '04/2026', 1092.52, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T518', 378, 6.6, 5.4, 6.9, 63.74, 26, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T495', 378, 3.5, 9.4, 6.4, 73.72, 19, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T858', 378, 5.7, 7.9, 7.2, 69.83, 11, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Pereira Almeida', '10000000379', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(379, 3041, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (379, '04/2026', 1501.38, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T400', 379, 6.2, 8.9, 9.4, 71.91, 20, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T477', 379, 8.5, 9.9, 3.9, 96.43, 1, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T972', 379, 2.2, 2.2, 4.3, 68.85, 11, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Souza Alves', '10000000380', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(380, 677, 3000, 200, 110);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (380, '04/2026', 1760.74, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 380, 8.4, 8.5, 4.8, 73.49, 10, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 380, 9.9, 2.6, 8.7, 63.5, 26, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 380, 3.3, 7.1, 8.7, 81.98, 6, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 380, 3.1, 2.5, 7.7, 82.47, 13, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 380, 3.3, 8.8, 6.8, 66.01, 24, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Helena Pereira Silva', '10000000381', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(381, 2036, 3000, 200, 129);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (381, '04/2026', 1642.9, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 381, 2.8, 6.0, 7.4, 68.3, 23, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 381, 9.0, 2.8, 4.3, 69.84, 11, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 381, 8.3, 8.3, 4.1, 97.27, 1, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 381, 8.6, 5.0, 8.1, 67.58, 23, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Almeida Pereira', '10000000382', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(382, 3014, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (382, '04/2026', 1658.11, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 382, 4.7, 3.3, 4.6, 64.96, 25, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 382, 3.0, 4.2, 8.4, 81.53, 13, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 382, 4.5, 7.5, 6.9, 67.91, 12, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Souza Rodrigues', '10000000383', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(383, 1912, 3000, 200, 132);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (383, '04/2026', 1102.12, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Gomes Silva', '10000000384', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(384, 3089, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (384, '04/2026', 1600.77, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 384, 9.6, 8.1, 3.7, 69.74, 22, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 384, 5.0, 2.9, 4.2, 78.79, 8, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 384, 2.2, 7.6, 6.4, 90.31, 3, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 384, 3.2, 2.9, 5.1, 61.54, 14, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 384, 2.3, 5.2, 6.0, 89.04, 8, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Silva Gomes', '10000000385', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(385, 487, 3000, 200, 33);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (385, '04/2026', 1184.74, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 385, 9.4, 8.4, 2.6, 94.37, 4, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 385, 8.1, 6.5, 9.0, 62.49, 14, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 385, 7.8, 7.8, 6.9, 95.29, 2, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Carvalho Almeida', '10000000386', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(386, 405, 3000, 200, 9);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (386, '04/2026', 1064.53, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T365', 386, 8.1, 9.4, 9.6, 94.22, 4, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T501', 386, 6.1, 4.7, 2.3, 65.22, 13, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T811', 386, 2.8, 7.6, 8.1, 79.71, 7, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Oliveira Rodrigues', '10000000387', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(387, 370, 3000, 200, 53);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (387, '04/2026', 1723.53, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 387, 7.3, 3.7, 6.0, 78.0, 8, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 387, 8.3, 7.2, 4.2, 63.59, 26, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 387, 5.9, 5.5, 5.3, 74.11, 19, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Alves Ribeiro', '10000000388', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(388, 2431, 3000, 200, 13);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (388, '04/2026', 1739.16, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T423', 388, 9.8, 3.7, 3.9, 91.09, 3, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T742', 388, 9.7, 5.2, 4.1, 76.45, 8, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T656', 388, 9.8, 2.2, 3.3, 89.81, 4, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T314', 388, 9.7, 9.8, 7.7, 92.93, 3, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Ribeiro Almeida', '10000000389', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(389, 1285, 3000, 200, 100);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (389, '04/2026', 1571.46, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T495', 389, 3.4, 5.2, 10.0, 89.35, 8, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T296', 389, 9.1, 2.9, 8.5, 82.58, 13, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T928', 389, 8.6, 8.4, 8.8, 86.59, 5, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T397', 389, 6.9, 8.4, 5.0, 79.87, 14, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Pereira Oliveira', '10000000390', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(390, 1056, 3000, 200, 177);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (390, '04/2026', 1740.76, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 390, 7.2, 8.5, 5.8, 74.9, 18, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 390, 3.5, 5.3, 3.4, 94.36, 4, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 390, 7.0, 3.5, 7.9, 77.83, 16, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 390, 9.8, 8.1, 8.7, 65.96, 25, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Gomes Ribeiro', '10000000391', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(391, 1858, 3000, 200, 20);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (391, '04/2026', 1595.86, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Alves Souza', '10000000392', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(392, 2875, 3000, 200, 41);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (392, '04/2026', 1540.11, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 392, 9.1, 5.7, 8.6, 99.71, 0, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 392, 7.9, 3.2, 9.4, 95.67, 3, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 392, 9.5, 5.5, 2.9, 71.53, 10, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 392, 7.9, 8.6, 4.9, 81.18, 14, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 392, 8.3, 5.2, 8.4, 69.71, 22, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Souza Almeida', '10000000393', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(393, 2242, 3000, 200, 39);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (393, '04/2026', 1167.99, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T191', 393, 3.8, 3.5, 7.9, 89.8, 7, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T742', 393, 5.7, 9.7, 3.0, 74.73, 9, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T928', 393, 6.2, 5.7, 6.9, 90.68, 3, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T518', 393, 7.3, 8.8, 4.8, 99.77, 0, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Ribeiro Rodrigues', '10000000394', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(394, 2884, 3000, 200, 156);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (394, '04/2026', 1247.01, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S235', 394, 3.8, 2.3, 5.3, 90.78, 7, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 394, 10.0, 10.0, 7.6, 87.79, 9, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 394, 6.2, 5.7, 7.9, 68.18, 23, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 394, 7.1, 5.2, 6.7, 73.95, 9, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Santos Pereira', '10000000395', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(395, 1306, 3000, 200, 109);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (395, '04/2026', 1673.75, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 395, 2.1, 8.4, 3.9, 78.04, 16, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 395, 2.9, 2.1, 6.6, 94.32, 4, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 395, 7.5, 7.8, 5.1, 68.32, 11, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 395, 9.4, 8.0, 6.2, 61.03, 14, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 395, 7.2, 5.0, 6.7, 90.19, 7, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Rodrigues Santos', '10000000396', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(396, 1738, 3000, 200, 143);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (396, '04/2026', 1049.83, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T918', 396, 3.2, 7.8, 4.6, 79.54, 7, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T656', 396, 8.8, 5.8, 8.9, 74.29, 9, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T402', 396, 9.1, 6.1, 8.1, 84.65, 11, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Silva Almeida', '10000000397', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(397, 1543, 3000, 200, 121);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (397, '04/2026', 1622.23, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T742', 397, 2.3, 6.3, 5.2, 86.75, 5, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T714', 397, 8.5, 6.0, 7.7, 89.39, 4, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T576', 397, 7.4, 8.5, 4.7, 96.62, 1, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T290', 397, 8.9, 6.5, 3.9, 80.89, 14, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Pereira Rodrigues', '10000000398', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(398, 1689, 3000, 200, 164);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (398, '04/2026', 1389.52, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 398, 3.6, 8.1, 3.1, 68.22, 23, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 398, 8.3, 7.6, 9.9, 89.03, 8, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 398, 4.4, 6.8, 4.0, 78.02, 16, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Alves Alves', '10000000399', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(399, 2906, 3000, 200, 15);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (399, '04/2026', 1015.87, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 399, 6.9, 9.5, 2.0, 93.62, 5, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 399, 6.2, 8.3, 4.8, 80.49, 7, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 399, 2.0, 8.9, 9.4, 64.66, 25, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 399, 2.5, 8.8, 6.5, 66.64, 24, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 399, 2.1, 7.1, 3.3, 88.63, 4, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Almeida Carvalho', '10000000400', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(400, 2234, 3000, 200, 82);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (400, '04/2026', 1095.66, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 400, 9.5, 9.1, 5.4, 89.83, 7, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 400, 4.9, 3.9, 6.0, 81.33, 13, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 400, 6.5, 8.5, 9.5, 96.85, 1, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Santos Costa', '10000000401', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(401, 1708, 3000, 200, 57);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (401, '04/2026', 1737.3, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 401, 6.8, 6.1, 8.7, 69.19, 11, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 401, 2.5, 2.0, 4.9, 94.34, 4, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 401, 3.8, 7.1, 9.6, 96.94, 2, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 401, 3.7, 4.6, 2.6, 83.22, 12, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Ferreira Oliveira', '10000000402', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(402, 370, 3000, 200, 24);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (402, '04/2026', 1338.58, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 402, 7.6, 7.3, 8.9, 93.06, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 402, 9.8, 5.6, 5.6, 97.27, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 402, 4.0, 2.1, 4.9, 85.95, 5, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 402, 5.4, 8.9, 3.5, 79.29, 15, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Rodrigues Costa', '10000000403', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(403, 3069, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (403, '04/2026', 1321.8, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T365', 403, 9.5, 4.9, 4.3, 63.56, 26, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T218', 403, 2.1, 3.6, 3.0, 75.95, 9, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T807', 403, 2.2, 8.8, 4.1, 79.7, 15, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T518', 403, 6.1, 3.6, 6.2, 77.53, 16, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Ribeiro Gomes', '10000000404', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(404, 1652, 3000, 200, 71);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (404, '04/2026', 997.03, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 404, 3.8, 9.3, 5.9, 63.38, 13, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 404, 9.3, 6.6, 3.3, 65.34, 12, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 404, 8.6, 7.2, 9.9, 81.53, 13, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Rodrigues Santos', '10000000405', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(405, 2878, 3000, 200, 97);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (405, '04/2026', 1349.42, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 405, 2.7, 8.1, 5.2, 79.11, 8, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 405, 5.5, 7.6, 7.9, 85.79, 5, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 405, 6.7, 2.4, 7.9, 68.84, 22, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 405, 2.5, 9.2, 7.0, 86.65, 5, 5, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Souza Santos', '10000000406', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(406, 1742, 3000, 200, 69);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (406, '04/2026', 1037.73, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 406, 4.1, 6.1, 9.3, 89.87, 4, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 406, 9.2, 4.9, 9.6, 87.55, 4, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 406, 8.1, 2.9, 5.5, 90.35, 7, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Oliveira Almeida', '10000000407', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(407, 3065, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (407, '04/2026', 1751.65, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 407, 7.8, 9.0, 7.0, 94.84, 2, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 407, 6.2, 2.6, 4.9, 86.53, 10, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 407, 9.5, 6.1, 2.1, 70.65, 21, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 407, 6.9, 3.8, 4.6, 88.48, 8, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Almeida Carvalho', '10000000408', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(408, 3049, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (408, '04/2026', 1466.46, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T302', 408, 6.8, 9.0, 2.2, 87.0, 5, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T586', 408, 7.4, 10.0, 2.2, 91.66, 6, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T411', 408, 7.4, 5.9, 8.2, 65.04, 25, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T294', 408, 9.9, 8.5, 7.3, 63.23, 13, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Carvalho Carvalho', '10000000409', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(409, 3038, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (409, '04/2026', 1328.48, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T858', 409, 4.2, 5.3, 8.5, 63.45, 13, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T324', 409, 8.9, 8.1, 6.0, 90.68, 3, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T948', 409, 2.1, 9.7, 3.4, 90.53, 7, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T445', 409, 5.1, 7.6, 2.7, 91.38, 3, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T247', 409, 4.9, 7.9, 2.9, 93.77, 2, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Pereira Santos', '10000000410', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(410, 2263, 3000, 200, 94);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (410, '04/2026', 1515.17, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T656', 410, 5.8, 3.9, 9.1, 85.43, 5, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T432', 410, 8.1, 5.5, 3.9, 70.45, 11, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T518', 410, 8.3, 3.6, 9.9, 70.79, 21, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T387', 410, 4.2, 4.3, 3.2, 79.81, 15, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T632', 410, 6.9, 2.1, 3.6, 70.02, 11, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Martins Carvalho', '10000000411', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(411, 1398, 3000, 200, 132);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (411, '04/2026', 1142.59, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 411, 4.4, 7.7, 3.7, 70.09, 22, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 411, 8.6, 4.9, 9.8, 71.69, 20, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 411, 5.6, 9.5, 3.1, 94.06, 2, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 411, 2.1, 9.1, 7.2, 68.74, 11, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Oliveira Silva', '10000000412', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(412, 1056, 3000, 200, 127);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (412, '04/2026', 1058.77, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T518', 412, 8.1, 3.8, 5.9, 93.33, 5, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T397', 412, 5.2, 4.2, 9.6, 75.33, 18, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T812', 412, 9.8, 2.5, 6.5, 73.83, 19, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Ferreira Alves', '10000000413', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(413, 2611, 3000, 200, 173);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (413, '04/2026', 1271.22, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T551', 413, 7.7, 3.5, 6.8, 67.55, 23, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T431', 413, 9.5, 9.1, 7.9, 87.61, 4, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T694', 413, 9.2, 2.4, 4.2, 72.27, 10, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T632', 413, 2.7, 2.1, 3.6, 72.53, 10, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Carvalho Ferreira', '10000000414', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(414, 3043, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (414, '04/2026', 1768.0, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T209', 414, 4.3, 9.7, 4.3, 64.9, 13, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T308', 414, 3.6, 8.7, 6.1, 68.11, 11, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T250', 414, 5.2, 9.6, 5.8, 74.61, 18, 8, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Alves Pereira', '10000000415', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(415, 335, 3000, 200, 149);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (415, '04/2026', 1280.49, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T218', 415, 5.6, 5.0, 7.5, 87.24, 5, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T766', 415, 8.2, 8.8, 3.1, 63.71, 26, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T302', 415, 3.7, 3.0, 5.0, 95.86, 1, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T497', 415, 8.6, 6.7, 7.0, 76.72, 17, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Martins Almeida', '10000000416', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(416, 3038, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (416, '04/2026', 1166.06, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T420', 416, 7.1, 4.2, 7.1, 83.3, 6, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T687', 416, 9.0, 4.1, 6.2, 62.82, 13, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T933', 416, 7.0, 9.4, 7.0, 74.77, 9, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Costa Lima', '10000000417', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(417, 2821, 3000, 200, 139);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (417, '04/2026', 1457.59, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T294', 417, 9.6, 9.2, 4.3, 60.48, 14, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T274', 417, 8.9, 7.1, 5.2, 93.31, 2, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T454', 417, 2.2, 6.5, 2.1, 74.64, 9, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Carvalho Almeida', '10000000418', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(418, 3090, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (418, '04/2026', 1260.44, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 418, 8.0, 7.0, 6.8, 67.64, 23, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 418, 5.2, 7.0, 9.2, 75.61, 18, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 418, 3.6, 2.2, 8.4, 62.19, 27, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 418, 8.5, 9.7, 5.6, 79.63, 15, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 418, 9.4, 6.7, 3.3, 73.82, 19, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Souza Ribeiro', '10000000419', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(419, 2397, 3000, 200, 23);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (419, '04/2026', 1230.14, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T360', 419, 3.4, 5.8, 9.6, 98.66, 0, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T433', 419, 6.5, 9.8, 6.6, 68.56, 11, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T454', 419, 6.5, 7.0, 3.9, 68.27, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T273', 419, 4.4, 6.3, 5.6, 96.25, 1, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T766', 419, 8.6, 8.0, 3.8, 80.03, 14, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Souza Ribeiro', '10000000420', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(420, 218, 3000, 200, 137);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (420, '04/2026', 1578.56, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T497', 420, 3.4, 2.5, 7.6, 82.85, 12, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T100', 420, 6.9, 4.9, 9.8, 93.39, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T972', 420, 9.1, 10.0, 6.3, 60.8, 14, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Ferreira Pereira', '10000000421', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(421, 307, 3000, 200, 21);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (421, '04/2026', 1656.55, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 421, 2.5, 2.1, 4.6, 72.38, 20, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 421, 4.8, 6.7, 3.8, 62.8, 27, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 421, 8.2, 4.2, 2.9, 72.17, 10, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Martins Souza', '10000000422', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(422, 426, 3000, 200, 157);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (422, '04/2026', 999.58, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S811', 422, 3.6, 4.0, 2.2, 67.01, 24, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 422, 3.0, 5.4, 3.8, 74.51, 9, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 422, 3.4, 7.6, 3.7, 99.75, 0, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 422, 4.4, 4.9, 7.8, 68.3, 23, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Ribeiro Santos', '10000000423', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(423, 1233, 3000, 200, 103);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (423, '04/2026', 1277.23, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 423, 9.6, 6.3, 8.9, 98.56, 1, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 423, 5.8, 4.8, 6.4, 81.41, 13, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 423, 2.7, 8.6, 8.0, 75.25, 9, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 423, 6.4, 7.0, 3.4, 82.55, 13, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Ferreira Lima', '10000000424', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(424, 3077, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (424, '04/2026', 1327.43, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 424, 2.9, 3.6, 5.3, 77.11, 8, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 424, 5.5, 7.7, 5.4, 65.24, 25, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 424, 2.9, 8.1, 8.1, 62.9, 13, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 424, 3.7, 7.8, 8.8, 79.62, 7, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Lima Carvalho', '10000000425', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(425, 2770, 3000, 200, 10);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (425, '04/2026', 1434.52, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Martins Oliveira', '10000000426', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(426, 2320, 3000, 200, 8);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (426, '04/2026', 1120.21, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 426, 5.4, 8.9, 7.6, 60.46, 28, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 426, 4.2, 5.5, 9.6, 67.94, 23, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S576', 426, 7.4, 4.7, 7.4, 90.25, 4, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Ribeiro Costa', '10000000427', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(427, 234, 3000, 200, 20);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (427, '04/2026', 1302.48, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Costa Ferreira', '10000000428', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(428, 333, 3000, 200, 12);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (428, '04/2026', 1336.69, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Silva Costa', '10000000429', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(429, 26, 3000, 200, 175);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (429, '04/2026', 1568.13, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Gomes Rodrigues', '10000000430', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(430, 382, 3000, 200, 170);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (430, '04/2026', 1479.23, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 430, 3.1, 6.6, 4.5, 68.23, 23, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 430, 8.9, 5.8, 2.1, 62.71, 13, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 430, 8.7, 7.1, 7.8, 63.42, 26, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S538', 430, 8.1, 8.5, 4.7, 72.67, 10, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Oliveira Silva', '10000000431', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(431, 2368, 3000, 200, 163);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (431, '04/2026', 1196.53, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 431, 9.4, 7.8, 2.2, 60.45, 28, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 431, 7.8, 3.0, 3.5, 84.83, 11, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 431, 8.2, 7.4, 3.9, 98.98, 1, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Silva Silva', '10000000432', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(432, 657, 3000, 200, 24);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (432, '04/2026', 1350.73, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T403', 432, 4.5, 6.8, 7.4, 67.9, 23, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T274', 432, 4.1, 4.6, 2.1, 68.67, 11, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T704', 432, 4.8, 6.7, 4.5, 79.99, 14, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Martins Gomes', '10000000433', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(433, 3099, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (433, '04/2026', 1526.16, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 433, 9.5, 9.9, 9.2, 61.95, 27, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 433, 7.0, 5.1, 6.1, 71.94, 20, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 433, 5.6, 2.3, 6.0, 95.47, 3, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Carvalho Silva', '10000000434', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(434, 2621, 3000, 200, 50);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (434, '04/2026', 1350.44, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 434, 6.3, 8.7, 4.1, 96.35, 1, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 434, 5.9, 6.7, 9.6, 82.96, 12, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 434, 6.6, 8.0, 7.4, 85.88, 10, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Gomes Lima', '10000000435', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(435, 2534, 3000, 200, 68);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (435, '04/2026', 1369.63, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 435, 9.9, 7.7, 8.8, 69.36, 22, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 435, 2.1, 5.4, 4.9, 91.01, 3, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S770', 435, 2.6, 4.4, 7.6, 82.31, 6, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Fernanda Ribeiro Pereira', '10000000436', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(436, 702, 3000, 200, 2);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (436, '04/2026', 1719.35, 0.0, 'Pago', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Santos Lima', '10000000437', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(437, 1480, 3000, 200, 94);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (437, '04/2026', 1287.58, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Gomes Ribeiro', '10000000438', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(438, 0, 3000, 200, 96);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (438, '04/2026', 1118.43, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 438, 7.6, 3.9, 5.0, 92.79, 3, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 438, 3.5, 6.4, 7.7, 77.16, 16, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 438, 8.6, 8.7, 5.2, 65.75, 25, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S740', 438, 6.0, 6.4, 2.9, 87.95, 4, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Almeida Ferreira', '10000000439', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(439, 1067, 3000, 200, 22);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (439, '04/2026', 1720.41, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 439, 2.4, 5.5, 8.2, 75.94, 9, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 439, 2.5, 7.3, 2.4, 87.86, 4, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 439, 2.7, 4.8, 5.9, 75.3, 18, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Oliveira Oliveira', '10000000440', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(440, 821, 3000, 200, 171);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (440, '04/2026', 1528.46, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T463', 440, 7.6, 7.5, 9.4, 98.39, 1, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T402', 440, 3.7, 8.8, 2.5, 66.36, 24, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T274', 440, 7.0, 4.4, 5.5, 92.31, 3, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T593', 440, 3.2, 6.7, 4.9, 64.93, 25, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Gomes Alves', '10000000441', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(441, 2372, 3000, 200, 41);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (441, '04/2026', 1756.61, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T632', 441, 6.6, 4.6, 5.8, 95.9, 1, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T403', 441, 3.5, 6.0, 8.1, 69.88, 22, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T759', 441, 7.8, 3.4, 8.1, 63.84, 26, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Rafaela Gomes Carvalho', '10000000442', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(442, 2741, 3000, 200, 142);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (442, '04/2026', 1463.9, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 442, 3.9, 8.3, 4.9, 92.3, 6, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 442, 3.0, 5.3, 6.4, 75.12, 9, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 442, 3.1, 3.7, 6.6, 90.08, 7, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 442, 6.6, 7.0, 9.0, 96.99, 2, 7, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Gomes Alves', '10000000443', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(443, 358, 3000, 200, 165);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (443, '04/2026', 1044.8, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T586', 443, 6.2, 3.4, 9.8, 87.22, 9, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T933', 443, 4.1, 10.0, 4.6, 66.29, 12, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T166', 443, 9.5, 5.1, 9.8, 80.01, 7, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Oliveira Oliveira', '10000000444', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(444, 2227, 3000, 200, 153);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (444, '04/2026', 1364.5, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Pereira Lima', '10000000445', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(445, 1941, 3000, 200, 57);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (445, '04/2026', 1168.08, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T812', 445, 5.3, 5.6, 8.7, 65.44, 25, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T171', 445, 4.6, 4.5, 6.5, 81.43, 13, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T858', 445, 2.4, 2.0, 9.9, 64.73, 13, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Pereira Rodrigues', '10000000446', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(446, 1978, 3000, 200, 11);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (446, '04/2026', 1718.63, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Silva Almeida', '10000000447', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(447, 1303, 3000, 200, 130);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (447, '04/2026', 1600.4, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Oliveira Santos', '10000000448', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(448, 507, 3000, 200, 133);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (448, '04/2026', 1753.58, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T646', 448, 9.1, 7.1, 3.0, 67.63, 23, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T395', 448, 2.2, 4.9, 4.1, 92.25, 6, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T294', 448, 4.1, 2.7, 3.6, 88.6, 4, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T481', 448, 8.2, 2.4, 5.5, 97.58, 1, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Nicolas Alves Alves', '10000000449', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(449, 3027, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (449, '04/2026', 1355.04, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 449, 6.5, 9.1, 6.4, 81.51, 13, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 449, 8.7, 4.1, 5.7, 71.19, 10, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 449, 6.5, 6.1, 2.6, 99.21, 0, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Ribeiro Lima', '10000000450', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(450, 3009, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (450, '04/2026', 1744.36, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 450, 8.5, 4.3, 5.7, 64.21, 13, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 450, 8.5, 5.8, 2.1, 85.79, 10, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 450, 9.0, 7.1, 9.8, 94.09, 2, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 450, 2.7, 8.1, 3.4, 76.27, 17, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Costa Lima', '10000000451', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(451, 2070, 3000, 200, 71);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (451, '04/2026', 1781.68, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 451, 2.9, 9.0, 2.4, 70.56, 11, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 451, 8.2, 2.2, 3.0, 85.29, 5, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 451, 6.5, 8.8, 2.7, 85.76, 10, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Ferreira Carvalho', '10000000452', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(452, 1658, 3000, 200, 32);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (452, '04/2026', 1117.63, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T114', 452, 5.0, 3.4, 8.2, 99.14, 1, 4, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T918', 452, 6.8, 6.3, 10.0, 71.61, 10, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T351', 452, 9.9, 5.2, 8.4, 96.4, 1, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T324', 452, 5.4, 8.1, 9.0, 93.99, 2, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Santos Lima', '10000000453', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(453, 2700, 3000, 200, 132);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (453, '04/2026', 1686.44, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 453, 4.8, 6.0, 3.6, 94.64, 4, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 453, 4.2, 7.1, 6.7, 86.16, 10, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 453, 7.6, 9.9, 3.9, 81.83, 7, 8, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Lima Rodrigues', '10000000454', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(454, 1104, 3000, 200, 42);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (454, '04/2026', 1722.34, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T811', 454, 6.6, 8.2, 8.1, 73.02, 10, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T314', 454, 5.0, 2.3, 2.7, 82.44, 6, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T296', 454, 5.5, 2.9, 9.4, 71.62, 20, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Souza Ferreira', '10000000455', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(455, 2372, 3000, 200, 46);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (455, '04/2026', 1127.58, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T560', 455, 6.0, 2.5, 9.8, 96.7, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T858', 455, 3.5, 3.0, 6.8, 85.07, 5, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T218', 455, 2.6, 6.2, 5.6, 95.77, 2, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T466', 455, 7.0, 9.5, 7.8, 79.97, 7, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Gomes Carvalho', '10000000456', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(456, 1863, 3000, 200, 178);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (456, '04/2026', 1544.29, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Rodrigues Oliveira', '10000000457', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(457, 1146, 3000, 200, 18);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (457, '04/2026', 1161.98, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 457, 7.4, 9.6, 2.8, 93.85, 2, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 457, 8.4, 5.8, 6.6, 69.77, 22, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S803', 457, 3.6, 5.7, 7.9, 98.76, 0, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S112', 457, 8.6, 2.5, 2.0, 93.14, 5, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Santos Carvalho', '10000000458', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(458, 2852, 3000, 200, 174);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (458, '04/2026', 1635.58, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Ferreira Rodrigues', '10000000459', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(459, 3061, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (459, '04/2026', 1295.65, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 459, 4.7, 2.4, 8.9, 82.13, 13, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 459, 5.4, 3.2, 2.8, 74.77, 18, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S983', 459, 7.7, 5.2, 5.6, 74.6, 9, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 459, 3.6, 5.1, 6.7, 98.7, 0, 6, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Santos Alves', '10000000460', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2026.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(460, 3082, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (460, '04/2026', 1682.26, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 460, 4.1, 8.2, 6.5, 88.81, 4, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S811', 460, 6.1, 2.8, 6.3, 83.96, 12, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 460, 4.2, 8.7, 8.5, 74.68, 9, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 460, 10.0, 3.8, 2.9, 89.43, 8, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 460, 5.2, 8.1, 7.0, 94.39, 4, 6, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Santos Santos', '10000000461', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(461, 2047, 3000, 200, 80);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (461, '04/2026', 1616.49, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S397', 461, 4.8, 4.4, 5.2, 62.28, 27, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 461, 2.5, 7.7, 3.3, 73.08, 19, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 461, 3.6, 5.2, 4.3, 65.66, 12, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 461, 5.2, 2.2, 7.4, 87.45, 9, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Eduardo Pereira Costa', '10000000462', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(462, 3026, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (462, '04/2026', 1543.15, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 462, 8.6, 3.6, 8.5, 89.69, 7, 7, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 462, 8.0, 5.5, 2.3, 97.56, 2, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 462, 10.0, 8.8, 6.4, 82.86, 6, 8, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 462, 7.8, 3.3, 7.6, 99.78, 0, 3, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Souza Martins', '10000000463', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(463, 211, 3000, 200, 10);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (463, '04/2026', 1004.19, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Quintino Carvalho Pereira', '10000000464', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(464, 2860, 3000, 200, 141);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (464, '04/2026', 1795.12, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T483', 464, 5.6, 8.8, 2.5, 91.95, 3, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T397', 464, 8.2, 8.1, 8.2, 69.98, 22, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T395', 464, 5.6, 5.8, 6.9, 83.51, 12, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T972', 464, 6.5, 6.4, 3.1, 63.02, 13, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T808', 464, 8.6, 6.6, 8.7, 87.4, 9, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Ribeiro Alves', '10000000465', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(465, 1760, 3000, 200, 100);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (465, '04/2026', 1544.26, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 465, 5.4, 7.3, 6.7, 63.44, 26, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S811', 465, 6.5, 7.0, 8.1, 96.93, 2, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 465, 7.2, 4.7, 4.6, 81.5, 13, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 465, 9.6, 5.1, 8.7, 86.97, 5, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Pereira Rodrigues', '10000000466', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(466, 2203, 3000, 200, 131);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (466, '04/2026', 1057.08, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 466, 9.3, 6.3, 4.9, 82.45, 13, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S703', 466, 9.4, 2.5, 7.7, 80.63, 14, 3, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S961', 466, 6.9, 8.2, 7.9, 70.32, 11, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Costa Martins', '10000000467', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(467, 2932, 3000, 200, 164);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (467, '04/2026', 1208.34, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Juliana Santos Carvalho', '10000000468', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(468, 793, 3000, 200, 46);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (468, '04/2026', 1795.66, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T586', 468, 8.2, 3.5, 9.1, 74.92, 18, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T314', 468, 4.2, 3.9, 3.5, 66.73, 12, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T501', 468, 9.2, 8.7, 3.8, 92.88, 3, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T714', 468, 4.9, 4.1, 5.4, 90.51, 3, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Alves Santos', '10000000469', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(469, 2621, 3000, 200, 46);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (469, '04/2026', 994.04, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T360', 469, 3.1, 2.4, 4.3, 83.05, 6, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T237', 469, 7.7, 8.6, 5.7, 61.63, 28, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T210', 469, 4.0, 4.5, 5.0, 96.12, 3, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Ribeiro Alves', '10000000470', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(470, 2223, 3000, 200, 166);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (470, '04/2026', 1200.84, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 470, 2.3, 5.7, 3.8, 77.36, 16, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 470, 7.3, 4.3, 9.5, 78.2, 16, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S350', 470, 7.8, 5.5, 6.8, 67.57, 23, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 470, 2.4, 6.1, 8.1, 63.44, 26, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S603', 470, 10.0, 3.7, 3.5, 75.52, 9, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Martins Lima', '10000000471', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(471, 178, 3000, 200, 131);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (471, '04/2026', 1699.81, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T551', 471, 3.9, 5.6, 9.2, 84.83, 11, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T928', 471, 3.8, 10.0, 4.6, 69.96, 11, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T858', 471, 2.4, 2.1, 4.2, 83.26, 6, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Ribeiro Gomes', '10000000472', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(472, 1636, 3000, 200, 45);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (472, '04/2026', 1459.76, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Yasmin Santos Pereira', '10000000473', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(473, 1003, 3000, 200, 130);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (473, '04/2026', 971.41, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 473, 9.9, 4.8, 4.1, 83.32, 6, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S293', 473, 5.7, 2.1, 6.7, 82.27, 13, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 473, 4.7, 7.4, 3.7, 61.87, 14, 1, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lara Costa Rodrigues', '10000000474', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(474, 3093, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (474, '04/2026', 1385.13, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 474, 10.0, 2.0, 3.0, 60.75, 28, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 474, 9.2, 3.1, 3.6, 66.43, 12, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S882', 474, 7.0, 8.6, 6.4, 76.54, 17, 8, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Ribeiro Ferreira', '10000000475', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(475, 1922, 3000, 200, 34);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (475, '04/2026', 1479.13, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S461', 475, 8.9, 6.0, 3.1, 73.1, 10, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 475, 9.1, 7.8, 7.1, 79.32, 15, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 475, 9.0, 5.1, 4.6, 92.43, 5, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Carvalho Alves', '10000000476', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(476, 145, 3000, 200, 46);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (476, '04/2026', 1298.59, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S587', 476, 2.5, 7.9, 2.2, 75.31, 9, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 476, 4.5, 2.5, 9.5, 98.28, 1, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S266', 476, 9.9, 6.1, 4.8, 86.17, 10, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Martins Martins', '10000000477', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(477, 1208, 3000, 200, 19);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (477, '04/2026', 1449.85, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T576', 477, 8.5, 7.7, 9.4, 95.31, 2, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T134', 477, 4.9, 8.8, 4.1, 61.84, 14, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T395', 477, 3.0, 2.8, 5.3, 93.25, 5, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tatiana Lima Almeida', '10000000478', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(478, 2701, 3000, 200, 68);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (478, '04/2026', 1250.59, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T808', 478, 4.7, 3.3, 6.8, 92.27, 6, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T247', 478, 4.1, 8.9, 5.2, 78.36, 8, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T411', 478, 4.1, 7.7, 4.2, 71.96, 20, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Ribeiro Santos', '10000000479', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(479, 676, 3000, 200, 18);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (479, '04/2026', 1401.08, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Carlos Oliveira Almeida', '10000000480', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2026.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(480, 2324, 3000, 200, 49);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (480, '04/2026', 1395.89, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Ferreira Silva', '10000000481', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Farmácia', '2024.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(481, 2885, 3000, 200, 115);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (481, '04/2026', 1456.15, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Mariana Ferreira Santos', '10000000482', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(482, 644, 3000, 200, 26);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (482, '04/2026', 1684.43, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Pereira Oliveira', '10000000483', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(483, 2565, 3000, 200, 99);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (483, '04/2026', 1103.57, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Bruno Souza Rodrigues', '10000000484', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Enfermagem', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(484, 2525, 3000, 200, 154);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (484, '04/2026', 1296.61, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 484, 6.6, 7.0, 6.0, 73.51, 19, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S990', 484, 5.9, 2.4, 9.3, 90.47, 7, 6, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 484, 10.0, 7.4, 8.7, 61.01, 28, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Xavier Gomes Silva', '10000000485', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(485, 1551, 3000, 200, 15);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (485, '04/2026', 1532.54, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T551', 485, 4.3, 6.4, 4.3, 95.04, 4, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T607', 485, 3.2, 8.8, 8.8, 78.89, 15, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T209', 485, 9.8, 7.7, 9.7, 72.26, 10, 5, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Pedro Oliveira Ribeiro', '10000000486', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(486, 511, 3000, 200, 180);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (486, '04/2026', 1198.82, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S826', 486, 4.4, 3.6, 4.0, 98.51, 1, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S955', 486, 8.6, 3.2, 3.6, 82.95, 12, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 486, 8.7, 4.7, 9.8, 91.27, 6, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Ribeiro Oliveira', '10000000487', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2024.2', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(487, 3009, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (487, '04/2026', 1059.54, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T351', 487, 8.2, 7.9, 10.0, 85.87, 5, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T586', 487, 5.2, 5.9, 5.4, 67.55, 23, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T411', 487, 6.5, 5.1, 2.6, 90.64, 7, 7, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Wagner Souza Ribeiro', '10000000488', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(488, 377, 3000, 200, 51);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (488, '04/2026', 1248.74, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Pereira Ribeiro', '10000000489', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Medicina', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(489, 2307, 3000, 200, 17);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (489, '04/2026', 1639.31, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 489, 7.4, 2.4, 7.1, 97.71, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S203', 489, 2.8, 3.1, 2.4, 94.4, 4, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S229', 489, 5.1, 3.3, 8.8, 78.94, 8, 3, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Zeca Silva Almeida', '10000000490', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(490, 247, 3000, 200, 93);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (490, '04/2026', 1582.9, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S600', 490, 2.7, 3.2, 2.4, 95.04, 4, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S802', 490, 6.8, 8.3, 8.9, 75.1, 18, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S486', 490, 3.1, 8.8, 6.3, 96.96, 2, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S981', 490, 4.0, 7.0, 7.8, 84.75, 11, 1, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Vinicius Martins Oliveira', '10000000491', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2024.1', 'Formado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(491, 3047, 3000, 200, 200);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (491, '04/2026', 1558.86, 0.0, 'Pago', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T182', 491, 6.6, 9.9, 9.4, 89.08, 8, 2, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T640', 491, 9.5, 4.2, 9.0, 66.33, 12, 8, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T308', 491, 7.2, 7.4, 3.5, 83.15, 6, 2, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Tiago Ferreira Carvalho', '10000000492', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Nutrição', '2024.2', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(492, 2801, 3000, 200, 130);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (492, '04/2026', 1162.18, 0.0, 'Em aberto', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Samuel Martins Costa', '10000000493', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(493, 2764, 3000, 200, 160);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (493, '04/2026', 1069.97, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Igor Oliveira Gomes', '10000000494', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Engenharia de Software', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(494, 1512, 3000, 200, 150);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (494, '04/2026', 1765.36, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T753', 494, 4.6, 3.0, 2.2, 61.23, 14, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T622', 494, 6.4, 5.7, 9.6, 65.71, 25, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T849', 494, 4.9, 3.1, 3.2, 61.46, 28, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T440', 494, 6.5, 4.4, 6.7, 84.01, 12, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Olivia Silva Ferreira', '10000000495', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Análise e Desenvolvimento de Sistemas', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(495, 2687, 3000, 200, 82);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (495, '04/2026', 989.97, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T928', 495, 2.5, 10.0, 7.1, 74.46, 9, 7, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T477', 495, 8.6, 4.3, 8.1, 75.12, 9, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T466', 495, 2.3, 9.9, 9.9, 67.51, 12, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T687', 495, 4.9, 8.7, 6.5, 88.39, 4, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ursula Lima Santos', '10000000496', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(496, 1787, 3000, 200, 140);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (496, '04/2026', 1547.33, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 496, 5.4, 7.4, 6.3, 66.42, 24, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S340', 496, 10.0, 5.7, 10.0, 94.77, 4, 1, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S631', 496, 4.5, 9.9, 2.4, 75.43, 9, 5, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S599', 496, 9.0, 9.0, 9.6, 78.92, 8, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S660', 496, 3.2, 7.2, 3.6, 94.22, 4, 4, 'REPROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Gabriel Ribeiro Alves', '10000000497', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Psicologia', '2024.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(497, 878, 3000, 200, 80);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (497, '04/2026', 1402.3, 0.0, 'Em aberto', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S623', 497, 5.9, 6.5, 3.9, 81.97, 6, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S327', 497, 2.5, 3.4, 6.3, 64.21, 13, 1, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S490', 497, 4.5, 8.3, 9.3, 63.4, 13, 3, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S755', 497, 9.8, 9.0, 3.5, 99.31, 0, 2, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Ana Pereira Costa', '10000000498', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Sistemas de Informação', '2025.1', 'Trancado');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(498, 725, 3000, 200, 70);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (498, '04/2026', 1439.9, 0.0, 'Atrasado', '2026-04-10');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Lucas Costa Oliveira', '10000000499', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Ciência da Computação', '2025.2', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(499, 2069, 3000, 200, 100);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (499, '04/2026', 1255.43, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T420', 499, 9.5, 2.2, 3.2, 91.11, 3, 2, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T191', 499, 4.6, 4.0, 9.1, 67.46, 23, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T436', 499, 9.5, 2.9, 7.6, 67.8, 12, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('T497', 499, 9.9, 6.8, 5.1, 91.35, 6, 4, 'APROVADO');
INSERT INTO Aluno (nome, CPF, senha, curso, semestre_atual, status_aluno)
VALUES ('Daniela Ribeiro Carvalho', '10000000500', '$2b$12$uWNhwYjOS/PP8dKesagf1..OoBl5ehqJGpEpQd6P2y7u2U3pG1E1a', 'Fisioterapia', '2026.1', 'Ativo');

INSERT INTO Situacao_Academica
(fk_matricula_aluno, carga_horaria_obrigatoria_obtida, carga_horaria_obrigatoria_exigida, carga_horaria_optativa_exigida, carga_horaria_optativa_obtida)
VALUES
(500, 2685, 3000, 200, 84);
INSERT INTO Financeiro(fk_matricula_aluno, mes_referencia, valor_integral, valor_desconto, status_pagamento, data_vencimento)
            VALUES (500, '04/2026', 1438.12, 0.0, 'Atrasado', '2026-04-10');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S423', 500, 4.6, 8.0, 8.0, 60.47, 28, 6, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S766', 500, 9.2, 8.4, 5.3, 71.73, 10, 4, 'REPROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S118', 500, 5.7, 8.7, 8.2, 77.88, 16, 5, 'APROVADO');INSERT INTO Desempenho (codigo_disciplina, matricula_aluno, nota_av1, nota_av2, nota_av3, frequencia, num_faltas, semestre_letivo, situacao)
                        VALUES ('S333', 500, 6.5, 2.9, 4.7, 96.41, 3, 5, 'REPROVADO');