CREATE DATABASE IF NOT EXISTS biblioteca;
USE biblioteca;

-- 1. Criação das Tabelas
CREATE TABLE IF NOT EXISTS autores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS livros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    ano_publicacao INT,
    autor_id INT,
    disponivel BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (autor_id) REFERENCES autores(id)
);

CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS emprestimos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    livro_id INT NOT NULL,
    usuario_id INT NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_prevista DATE NOT NULL,
    data_devolucao DATE,  -- NULL = ainda não devolvido
    FOREIGN KEY (livro_id) REFERENCES livros(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- 2. Inserção de Dados
INSERT INTO autores (nome, nacionalidade) VALUES
('Machado de Assis', 'Brasileiro'),
('Clarice Lispector', 'Brasileira'),
('J.K. Rowling', 'Britânica');

INSERT INTO livros (titulo, ano_publicacao, autor_id) VALUES
('Dom Casmurro', 1899, 1),
('Memórias Póstumas de Brás Cubas', 1881, 1),
('A Hora da Estrela', 1977, 2),
('Harry Potter e a Pedra Filosofal', 1997, 3);

-- Dados fictícios
INSERT INTO usuarios (nome, email) VALUES
('Ana Souza', 'ana@example.com'),
('Bruno Lima', 'bruno@example.com'),
('Carla Mendes', 'carla@example.com');

-- 3. Empréstimos (transação: registra e marca o livro como indisponível juntos)
START TRANSACTION;
INSERT INTO emprestimos (livro_id, usuario_id, data_emprestimo, data_prevista) VALUES
(1, 1, '2026-11-02', '2026-11-16'),
(3, 2, '2026-11-20', '2026-12-04'),
(4, 1, '2026-12-01', '2026-12-15');
UPDATE livros SET disponivel = FALSE WHERE id IN (1, 3, 4);
COMMIT;

-- 4. Devolução (UPDATE)
START TRANSACTION;
UPDATE emprestimos SET data_devolucao = '2026-11-14' WHERE id = 1;
UPDATE livros SET disponivel = TRUE WHERE id = 1;
COMMIT;

-- 5. Exclusão (DELETE): usuário sem empréstimos.
-- Um usuário com empréstimos não pode ser apagado (chave estrangeira).
DELETE FROM usuarios WHERE email = 'carla@example.com';

-- 6. Consultas (Queries)
SELECT
    livros.titulo AS Livro,
    autores.nome AS Autor
FROM livros
JOIN autores ON livros.autor_id = autores.id;

-- Livros disponíveis, em ordem alfabética
SELECT titulo, ano_publicacao
FROM livros
WHERE disponivel = TRUE
ORDER BY titulo;

-- Empréstimos em aberto: quem está com qual livro
SELECT usuarios.nome AS Usuario, livros.titulo AS Livro, emprestimos.data_prevista AS Devolver_ate
FROM emprestimos
JOIN usuarios ON emprestimos.usuario_id = usuarios.id
JOIN livros ON emprestimos.livro_id = livros.id
WHERE emprestimos.data_devolucao IS NULL
ORDER BY emprestimos.data_prevista;

-- Quantas vezes cada livro foi emprestado (inclui os nunca emprestados)
SELECT livros.titulo AS Livro, COUNT(emprestimos.id) AS Total_emprestimos
FROM livros
LEFT JOIN emprestimos ON emprestimos.livro_id = livros.id
GROUP BY livros.id, livros.titulo
ORDER BY Total_emprestimos DESC, livros.titulo;
