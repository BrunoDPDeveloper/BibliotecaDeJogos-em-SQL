CREATE DATABASE IF NOT EXISTS BIBLIOTECADEJOGOS;
USE BIBLIOTECADEJOGOS;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS DESENVOLVEDORAS;
CREATE TABLE DESENVOLVEDORAS
( 
id_desenvolvedora INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR (100) NOT NULL UNIQUE,
pais_origem VARCHAR(50)
);

DROP TABLE IF EXISTS CATEGORIAS;
CREATE TABLE CATEGORIAS
( 
id_categoria INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR (100) NOT NULL UNIQUE
);

DROP TABLE IF EXISTS JOGOS;
CREATE TABLE JOGOS
( 
id_jogo INT PRIMARY KEY AUTO_INCREMENT,
titulo VARCHAR (150) NOT NULL,
ano_lancamento YEAR,

id_desenvolvedora INT,
id_categoria INT,

FOREIGN KEY (id_desenvolvedora) REFERENCES DESENVOLVEDORAS (id_desenvolvedora),
FOREIGN KEY (id_categoria) REFERENCES CATEGORIAS (id_categoria)
);

SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO DESENVOLVEDORAS (nome, pais_origem) VALUES
('CD PROJECT RED', 'Polônia'),
('FROM SOFTWARE', 'Japão'
);
INSERT INTO CATEGORIAS (nome) VALUES
('RPG/FPS'),
('RPG/Mundo Aberto'
);

INSERT INTO JOGOS (titulo, ano_lancamento, id_desenvolvedora, id_categoria) VALUES
('Cyberpunk 2077', 2020, 1, 1),
('Elden Ring', 2022, 2, 2
);

SELECT 
J.titulo AS 'Titulo do Jogo',
D.nome AS '	Desenvolvedora',
C.nome AS 'Categoria',
J.ano_lancamento AS 'Lançamento'

FROM JOGOS J
INNER JOIN 
DESENVOLVEDORAS D ON J.id_desenvolvedora = D.id_desenvolvedora
INNER JOIN 
CATEGORIAS C ON J.id_categoria = c.id_categoria
ORDER BY 
J.ano_lancamento DESC;





