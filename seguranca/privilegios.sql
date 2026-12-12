-- Privilégio mínimo: a aplicação não usa root e só faz o que precisa.
-- Rode como administrador, depois de schema_biblioteca.sql.
-- O MySQL (8.0.18+) gera a senha e mostra uma vez; guarde fora do repositório.
CREATE USER 'app_biblioteca'@'localhost' IDENTIFIED BY RANDOM PASSWORD;

GRANT SELECT ON biblioteca.autores TO 'app_biblioteca'@'localhost';
GRANT SELECT, UPDATE (disponivel) ON biblioteca.livros TO 'app_biblioteca'@'localhost';
GRANT SELECT ON biblioteca.usuarios TO 'app_biblioteca'@'localhost';
GRANT SELECT, INSERT, UPDATE (data_devolucao) ON biblioteca.emprestimos TO 'app_biblioteca'@'localhost';
-- Sem DELETE, DROP ou ALTER: mesmo com uma falha de injection, o estrago é menor.
