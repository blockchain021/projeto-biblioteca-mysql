# Segurança: SQL injection e privilégio mínimo

## O ataque
```
python sqli_demo.py
```
A busca vulnerável monta o SQL colando o texto digitado. Com isso:

- `' OR 1=1 --` ignora o filtro e mostra livros indisponíveis;
- `' UNION SELECT email FROM usuarios --` devolve os e-mails dos usuários.

## A correção
Consulta parametrizada: o comando SQL é fixo e o texto vai separado, então
nunca é interpretado como comando.

## Segunda barreira
`privilegios.sql` cria um usuário do MySQL para a aplicação, sem `DELETE`,
`DROP` ou `ALTER`. Privilégio mínimo não impede o injection (essa conta ainda
lê os usuários), mas limita o estrago.

A demonstração usa SQLite em memória e dados fictícios. Teste ataques apenas em
sistemas seus ou com autorização.
