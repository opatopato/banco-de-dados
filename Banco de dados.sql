Alunos: Carlos Gabriel

O bando de dados CatalogoFilmesSeries,
é um banco que pega informações de filmes e series para que possam ver os filmes de mais bilheteria,
todo o elenco do filme, biografia dos atores e mais. Ele tem tabela de midias(filmes e series), generos, elenco, usuarios,
temporadas e filmes e series. Tem uma tabela de log para conseguir ver qualquer alteração na bilheteria, contem uma trigger 
e uma function. As funcionalidades permitem gerenciar e analisar os dados dos cadastrados.




 ### MER ###  ### DER ###

1. Média media_id (PK)
título
ano_lançamento
tipo
duração
bilheteria

╔══════════════════════════╗
║ Média                    ║
╠══════════════════════════╣
║ media_id (PK)            ║
║ título                   ║
║ ano_lançamento           ║
║ tipo                     ║
║ duração                  ║
║ bilheteria               ║
╚══════════════════════════╝

1. Gêneros
genre_id (PK)
nome_gênero

╔════════════════════════╗
║ Gêneros                ║
╠════════════════════════╣
║ genre_id (PK)          ║
║ nome_gênero            ║
╚════════════════════════╝

1. Pessoas
person_id (PK)
nome
data_nascimento
bio

╔════════════════════════════╗
║ Pessoas                    ║
╠════════════════════════════╣
║ person_id (PK)             ║
║ nome                       ║
║ data_nascimento            ║
║ bio                        ║
╚════════════════════════════╝

1. Usuários
user_id (PK)
nome
email

╔════════════════════════╗
║ Usuários               ║
╠════════════════════════╣
║ user_id (PK)           ║
║ nome                   ║
║ email                  ║
╚════════════════════════╝

1. Temporadas
season_id (PK)
media_id (FK)
número_temporada
ano_lançamento

╔══════════════════════════════╗
║ Temporadas                   ║
╠══════════════════════════════╣
║ season_id (PK)               ║
║ media_id (FK)                ║
║ número_temporada             ║
║ ano_lançamento               ║
╚══════════════════════════════╝

1. Episódios
episode_id (PK)
season_id (FK)
título
duração
número_episódio

╔══════════════════════════════╗
║ Episódios                    ║
╠══════════════════════════════╣
║ episode_id (PK)              ║
║ season_id (FK)               ║
║ título                       ║
║ duração                      ║
║ número_episódio              ║
╚══════════════════════════════╝

1. Log Bilheteira
log_id (PK)
media_id (FK)
bilheteria_antiga
bilheteria_nova
data_alteração

╔════════════════════════════════╗
║ Log Bilheteira                 ║
╠════════════════════════════════╣
║ log_id (PK)                    ║
║ media_id (FK)                  ║
║ bilheteria_antiga              ║
║ bilheteria_nova                ║
║ data_alteração                 ║
╚════════════════════════════════╝

Relacionamentos

1. Média 1:N Temporadas
media_id (Média) = media_id (Temporadas)

2. Temporadas 1:N Episódios
season_id (Temporadas) = season_id (Episódios)

3. Média 1:N Log Bilheteira
media_id (Média) = media_id (Log Bilheteira)

________________________________________________________________________________


-- Criação do Banco de Dados
CREATE DATABASE CatalogoFilmesSeries;


-- Tabela de Filmes e Séries
CREATE TABLE Media (
    media_id SERIAL PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    ano_lancamento VARCHAR NOT NULL,
    tipo VARCHAR NOT NULL,
    duracao INT NOT NULL
);

-- Tabela de Gêneros
CREATE TABLE Genres (
    genre_id SERIAL PRIMARY KEY,
    nome_genero VARCHAR(100) NOT NULL
);

-- Tabela de Elenco e Diretores
CREATE TABLE People (
    person_id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    data_nascimento DATE,
    bio TEXT
);

ALTER TABLE Media
ADD COLUMN bilheteria DECIMAL(15, 2);


-- Tabela de Usuários
CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL
);

-- Tabela de Temporadas (para séries)
CREATE TABLE Seasons (
    season_id SERIAL PRIMARY KEY,
    media_id INT,
    numero_temporada INT NOT NULL,
    ano_lancamento VARCHAR,
    FOREIGN KEY (media_id) REFERENCES Media(media_id) ON DELETE CASCADE
);

-- Tabela de Episódios
CREATE TABLE Episodes (
    episode_id SERIAL PRIMARY KEY,
    season_id INT,
    titulo VARCHAR(255) NOT NULL,
    duracao INT NOT NULL,
    numero_episodio INT NOT NULL,
    FOREIGN KEY (season_id) REFERENCES Seasons(season_id) ON DELETE CASCADE
);


-- Inserindo dados na tabela Media
INSERT INTO Media (titulo, ano_lancamento, tipo, duracao)
VALUES ('The Matrix', 1999, 'filme', 136),
       ('Stranger Things', 2016, 'série', 25);

-- Inserindo dados na tabela Genres
INSERT INTO Genres (nome_genero)
VALUES ('Ação'), ('Drama'), ('Ficção Científica');

-- Inserindo dados na tabela People
INSERT INTO People (nome, data_nascimento, bio)
VALUES ('Keanu Reeves', '1964-09-02', 'Ator e produtor canadense.'),
       ('Winona Ryder', '1971-10-29', 'Atriz americana.');

-- Inserindo dados na tabela Users
INSERT INTO Users (nome, email)
VALUES ('Ana Silva', 'ana.silva@example.com'),
       ('Carlos Souza', 'carlos.souza@example.com');

-- Inserindo dados na tabela Seasons
INSERT INTO Seasons (media_id, numero_temporada, ano_lancamento)
VALUES (2, 1, 2016), (2, 2, 2017);

-- Inserindo dados na tabela Episodes
INSERT INTO Episodes (season_id, titulo, duracao, numero_episodio)
VALUES (1, 'Chapter One: The Vanishing of Will Byers', 49, 1),
       (1, 'Chapter Two: The Weirdo on Maple Street', 55, 2);


SELECT * FROM Media;

SELECT e.titulo, e.duracao, e.numero_episodio
FROM Episodes e
JOIN Seasons s ON e.season_id = s.season_id
WHERE s.numero_temporada = 1 AND s.media_id = 2;

SELECT * FROM Genres;

 CREATE VIEW Series AS
SELECT media_id, titulo, ano_lancamento, duracao
FROM Media
WHERE tipo = 'serie';

SELECT * FROM Filmes;
SELECT * FROM Series;

--add dados
INSERT INTO Media (titulo, ano_lancamento, tipo, duracao, bilheteria)
VALUES 
('Avatar', 2009, 'filme', 162, 2847246203.00),
('Avengers: Endgame', 2019, 'filme', 181, 2797800564.00),
('Titanic', 1997, 'filme', 195, 2201647264.00);

-- consultar dados 
SELECT titulo, ano_lancamento, bilheteria
FROM Media
WHERE tipo = 'filme'
ORDER BY bilheteria DESC
LIMIT 10; -- Mostra os 10 filmes com maior bilheteria

--view
CREATE VIEW FilmesMaiorBilheteria AS
SELECT titulo, ano_lancamento, bilheteria
FROM Media
WHERE tipo = 'filme'
ORDER BY bilheteria DESC;

SELECT * FROM FilmesMaiorBilheteria;

UPDATE Media
SET bilheteria = 463517383.00
WHERE titulo = 'The Matrix';

CREATE TABLE LogBilheteira (
    log_id SERIAL PRIMARY KEY,
    media_id INT,
    bilheteria_antiga DECIMAL(15, 2),
    bilheteria_nova DECIMAL(15, 2),
    data_alteracao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (media_id) REFERENCES Media(media_id) ON DELETE CASCADE
);

CREATE OR REPLACE FUNCTION log_bilheteira_alterada() 
RETURNS TRIGGER AS $$
BEGIN
    -- Registra a alteração no LogBilheteira
    INSERT INTO LogBilheteira (media_id, bilheteria_antiga, bilheteria_nova)
    VALUES (NEW.media_id, OLD.bilheteria, NEW.bilheteria);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_log_bilheteira
AFTER UPDATE OF bilheteria
ON Media
FOR EACH ROW
WHEN (OLD.bilheteria IS DISTINCT FROM NEW.bilheteria)
EXECUTE PROCEDURE log_bilheteira_alterada();

UPDATE Media
SET bilheteria = 500000000.00
WHERE titulo = 'Avatar';

SELECT * FROM LogBilheteira;
SELECT * FROM Media;



