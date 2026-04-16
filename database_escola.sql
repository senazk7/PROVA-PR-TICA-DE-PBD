CREATE DATABASE escola;
USE escola;

CREATE TABLE Aluno (
    idAluno INT PRIMARY KEY,
    nome VARCHAR(100),
    data_nascimento DATE,
    email VARCHAR(100)
);

CREATE TABLE Professor (
    idProfessor INT PRIMARY KEY,
    nome VARCHAR(100),
    titulacao VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE Disciplina (
    idDisciplina INT PRIMARY KEY,
    nomeDisciplina VARCHAR(100),
    cargaHoraria INT
);

CREATE TABLE Turma (
    idTurma INT PRIMARY KEY,
    ano INT,
    semestre VARCHAR(10),
    periodoLetivo VARCHAR(20)
);

CREATE TABLE Matricula (
    idMatricula INT PRIMARY KEY,
    idAluno INT,
    idDisciplina INT,
    idProfessor INT,
    idTurma INT,
    nota FLOAT,
    FOREIGN KEY (idAluno) REFERENCES Aluno(idAluno),
    FOREIGN KEY (idDisciplina) REFERENCES Disciplina(idDisciplina),
    FOREIGN KEY (idProfessor) REFERENCES Professor(idProfessor),
    FOREIGN KEY (idTurma) REFERENCES Turma(idTurma)
);

INSERT INTO Aluno (idAluno, nome, data_nascimento, email) VALUES
(1, 'Ana Silva', '2000-03-10', 'ana@email.com'),
(2, 'Bruno Souza', '1999-07-22', 'bruno@email.com'),
(3, 'Carla Lima', '2001-11-05', 'carla@email.com'),
(4, 'Diego Alves', '1998-01-18', 'diego@email.com'),
(5, 'Eduarda Rocha', '2002-09-30', 'eduarda@email.com');

INSERT INTO Professor (idProfessor, nome, titulacao, email) VALUES
(1, 'Prof. Marcos', 'Mestre', 'marcos@uni.com'),
(2, 'Prof. Juliana', 'Doutora', 'juliana@uni.com'),
(3, 'Prof. Roberto', 'Especialista', 'roberto@uni.com');

INSERT INTO Disciplina (idDisciplina, nomeDisciplina, cargaHoraria) VALUES
(1, 'Banco de Dados', 80),
(2, 'Programação Web', 60),
(3, 'Estrutura de Dados', 70),
(4, 'Engenharia de Software', 60),
(5, 'Sistemas Operacionais', 80);

INSERT INTO Turma (idTurma, ano, semestre, periodoLetivo) VALUES
(1, 2025, '1', '2025.1'),
(2, 2025, '2', '2025.2');

INSERT INTO Matricula (idMatricula, idAluno, idDisciplina, idProfessor, idTurma, nota) VALUES
(1, 1, 1, 1, 1, 8.5),
(2, 1, 2, 2, 1, 7.0),
(3, 2, 1, 1, 1, 6.5),
(4, 2, 3, 3, 1, 9.0),
(5, 3, 2, 2, 2, 8.0),
(6, 3, 4, 2, 2, 7.5),
(7, 4, 1, 1, 2, 5.5),
(8, 4, 5, 3, 2, 6.0),
(9, 5, 3, 3, 1, 9.5),
(10, 5, 4, 2, 1, 8.0);

SELECT 
    a.nome,
    d.nomeDisciplina,
    p.nome,
    m.nota
FROM Matricula m
JOIN Aluno a ON m.idAluno = a.idAluno
JOIN Disciplina d ON m.idDisciplina = d.idDisciplina
JOIN Professor p ON m.idProfessor = p.idProfessor;

SELECT 
    d.nomeDisciplina,
    COUNT(m.idAluno) AS total_alunos
FROM Matricula m
JOIN Disciplina d ON m.idDisciplina = d.idDisciplina
GROUP BY d.nomeDisciplina;

SELECT 
    p.nome,
    d.nomeDisciplina
FROM Disciplina d
JOIN Professor p ON d.idDisciplina = d.idDisciplina;

CREATE INDEX idx_matricula_aluno ON Matricula(idAluno);
CREATE INDEX idx_matricula_disciplina ON Matricula(idDisciplina);
CREATE INDEX idx_matricula_professor ON Matricula(idProfessor);
CREATE INDEX idx_matricula_turma ON Matricula(idTurma);