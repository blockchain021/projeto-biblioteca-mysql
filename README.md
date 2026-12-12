# 📚 Sistema de Gerenciamento de Biblioteca (MySQL)

Banco de dados relacional que simula uma biblioteca: acervo, usuários e empréstimos.

## 🛠️ Tecnologias Utilizadas
- **MySQL** (Banco de Dados)
- **MySQL Workbench** (Ferramenta de modelagem e execução)

## 🗂️ Estrutura do Banco

```mermaid
erDiagram
    autores ||--o{ livros : escreve
    livros ||--o{ emprestimos : tem
    usuarios ||--o{ emprestimos : faz

    autores {
        int id PK
        varchar nome
        varchar nacionalidade
    }
    livros {
        int id PK
        varchar titulo
        int ano_publicacao
        int autor_id FK
        boolean disponivel
    }
    usuarios {
        int id PK
        varchar nome
        varchar email UK
    }
    emprestimos {
        int id PK
        int livro_id FK
        int usuario_id FK
        date data_emprestimo
        date data_prevista
        date data_devolucao
    }
```

## 🧠 Habilidades Aplicadas
- Criação de banco de dados e tabelas com `PRIMARY KEY`, `FOREIGN KEY` e `UNIQUE`.
- CRUD: `INSERT`, `SELECT`, `UPDATE` (devolução) e `DELETE`.
- Transações (`START TRANSACTION` / `COMMIT`) para o empréstimo e o status do livro mudarem juntos.
- Consultas com `JOIN`, `LEFT JOIN`, `WHERE`, `ORDER BY`, `GROUP BY` e `COUNT`.

## 💻 Como executar
Abra o arquivo `schema_biblioteca.sql` no MySQL Workbench e execute o script completo.

Para rodar de novo, apague antes o banco de exemplo (`DROP DATABASE biblioteca;`), senão os dados são duplicados.
