"""SQL injection: busca vulnerável x protegida. Rode: python sqli_demo.py

Usa SQLite em memória (sem servidor) e dados fictícios. A ideia vale para o
MySQL, onde o marcador costuma ser %s em vez de ?.
"""
import sqlite3


def criar_banco():
    db = sqlite3.connect(":memory:")
    db.executescript("""
        CREATE TABLE livros (titulo TEXT, disponivel INTEGER);
        CREATE TABLE usuarios (nome TEXT, email TEXT);
        INSERT INTO livros VALUES ('Dom Casmurro', 1), ('Livro reservado', 0);
        INSERT INTO usuarios VALUES ('Ana Souza', 'ana@example.com');
    """)
    return db


def busca_vulneravel(db, termo):
    # ERRADO: o texto do usuário vira parte do comando SQL.
    sql = f"SELECT titulo FROM livros WHERE disponivel = 1 AND titulo LIKE '%{termo}%'"
    return [linha[0] for linha in db.execute(sql)]


def busca_protegida(db, termo):
    # CERTO: o SQL é fixo e o texto vai separado, sempre como dado.
    sql = "SELECT titulo FROM livros WHERE disponivel = 1 AND titulo LIKE ?"
    return [linha[0] for linha in db.execute(sql, (f"%{termo}%",))]


ATAQUES = {
    "ignorar o filtro": "' OR 1=1 --",
    "roubar e-mails": "' UNION SELECT email FROM usuarios --",
}

if __name__ == "__main__":
    db = criar_banco()
    assert busca_vulneravel(db, "Dom") == busca_protegida(db, "Dom") == ["Dom Casmurro"]
    for nome, ataque in ATAQUES.items():
        print(f"\nAtaque: {nome}  ->  {ataque}")
        print("  vulnerável:", busca_vulneravel(db, ataque))
        print("  protegida: ", busca_protegida(db, ataque))
        assert busca_protegida(db, ataque) == []
    assert "Livro reservado" in busca_vulneravel(db, ATAQUES["ignorar o filtro"])
    assert "ana@example.com" in busca_vulneravel(db, ATAQUES["roubar e-mails"])
    print("\nOK")
