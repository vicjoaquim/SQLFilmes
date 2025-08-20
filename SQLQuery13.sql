CREATE TABLE Generos (
    IdGenero INT PRIMARY KEY,
    Nome VARCHAR(50) NOT NULL
);

CREATE TABLE Filmes (
    IdFilme INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Ano INT NOT NULL,
    Duracao INT NOT NULL,
    IdGenero INT, FOREIGN KEY (IdGenero) REFERENCES Generos(IdGenero)
);

CREATE TABLE Atores (
    IdAtor INT PRIMARY KEY,
    PrimeiroNome VARCHAR(50) NOT NULL,
    UltimoNome VARCHAR(50) NOT NULL,
    Genero VARCHAR(10) NOT NULL 
);

CREATE TABLE FilmeAtor (
    IdFilme INT,
    IdAtor INT,
    Papel VARCHAR(100), PRIMARY KEY (IdFilme, IdAtor),
    FOREIGN KEY (IdFilme) REFERENCES Filmes(IdFilme),
    FOREIGN KEY (IdAtor) REFERENCES Atores(IdAtor)
);

-- 1 - Buscar o nome e ano dos filmes
SELECT Nome, Ano FROM Filmes;

--2 - Buscar o nome e ano dos filmes, ordenados por ordem crescente pelo ano
SELECT Nome, Ano FROM Filmes ORDER BY Ano ASC;

--3 - Buscar pelo filme de volta para o futuro, trazendo o nome, ano e a duração
SELECT Nome, Ano, Duracao FROM Filmes WHERE Nome = 'De Volta para o Futuro';

--4 - Buscar os filmes lançados em 1997
SELECT Nome, Ano FROM Filmes WHERE Ano = 1997;

--5 - Buscar os filmes lançados APÓS o ano 2000
SELECT Nome, Ano FROM Filmes WHERE Ano > 2000;

--6 - Buscar os filmes com a duracao maior que 100 e menor que 150,
--ordenando pela duracao em ordem crescente
SELECT Nome, Ano, Duracao FROM Filmes WHERE Duracao > 100 AND Duracao < 150 ORDER BY Duracao ASC;

--7 - Buscar a quantidade de filmes lançadas no ano, agrupando por ano, ordenando pela duracao em ordem decrescente
SELECT Ano, COUNT(*) AS QuantidadeFilmes 
FROM Filmes GROUP BY Ano ORDER BY QuantidadeFilmes DESC;

--8 - Buscar os Atores do gênero masculino, retornando o PrimeiroNome, UltimoNome
SELECT PrimeiroNome, UltimoNome
FROM Atores WHERE Genero = 'Masculino';

--9 - Buscar os Atores do gênero feminino, 
--retornando o PrimeiroNome, UltimoNome, e ordenando pelo PrimeiroNome
SELECT PrimeiroNome, UltimoNome
FROM Atores WHERE Genero = 'Feminino' ORDER BY PrimeiroNome ASC;

--10 - Buscar o nome do filme e o gênero
SELECT F.Nome AS Filme, G.Nome AS Genero
FROM Filmes F JOIN Generos G ON F.IdGenero = G.IdGenero;

--11 - Buscar o nome do filme e o gênero do tipo "Mistério"
SELECT F.Nome AS Filme, G.Nome AS Genero
FROM Filmes F JOIN Generos G ON F.IdGenero = G.IdGenero
WHERE G.Nome = 'Mistério';

--12 - Buscar o nome do filme e os atores, 
--trazendo o PrimeiroNome, UltimoNome e seu Papel
SELECT F.Nome AS Filme, A.PrimeiroNome, A.UltimoNome, FA.Papel
FROM Filmes F JOIN FilmeAtor FA ON F.IdFilme = FA.IdFilme
JOIN Atores A ON FA.IdAtor = A.IdAtor;

--INSERTS:


INSERT INTO Generos (IdGenero, Nome) VALUES (1, 'Ação');
INSERT INTO Generos (IdGenero, Nome) VALUES (2, 'Comédia');
INSERT INTO Generos (IdGenero, Nome) VALUES (3, 'Drama');
INSERT INTO Generos (IdGenero, Nome) VALUES (4, 'Mistério');
INSERT INTO Generos (IdGenero, Nome) VALUES (5, 'Ficção Científica');


INSERT INTO Filmes (IdFilme, Nome, Ano, Duracao, IdGenero) VALUES (1, 'De Volta para o Futuro', 1985, 116, 5);
INSERT INTO Filmes (IdFilme, Nome, Ano, Duracao, IdGenero) VALUES (2, 'Titanic', 1997, 195, 3);
INSERT INTO Filmes (IdFilme, Nome, Ano, Duracao, IdGenero) VALUES (3, 'Homem-Aranha', 2002, 121, 1);
INSERT INTO Filmes (IdFilme, Nome, Ano, Duracao, IdGenero) VALUES (4, 'O Quinto Elemento', 1997, 126, 5);
INSERT INTO Filmes (IdFilme, Nome, Ano, Duracao, IdGenero) VALUES (5, 'A Origem', 2010, 148, 4);
INSERT INTO Filmes (IdFilme, Nome, Ano, Duracao, IdGenero) VALUES (6, 'Matrix', 1999, 136, 5);
INSERT INTO Filmes (IdFilme, Nome, Ano, Duracao, IdGenero) VALUES (7, 'O Máskara', 1994, 101, 2);


INSERT INTO Atores (IdAtor, PrimeiroNome, UltimoNome, Genero) VALUES(1, 'Michael', 'J. Fox', 'Masculino');
INSERT INTO Atores (IdAtor, PrimeiroNome, UltimoNome, Genero) VALUES(2, 'Christopher', 'Lloyd', 'Masculino');
INSERT INTO Atores (IdAtor, PrimeiroNome, UltimoNome, Genero) VALUES(3, 'Leonardo', 'DiCaprio', 'Masculino');
INSERT INTO Atores (IdAtor, PrimeiroNome, UltimoNome, Genero) VALUES(4, 'Kate', 'Winslet', 'Feminino');
INSERT INTO Atores (IdAtor, PrimeiroNome, UltimoNome, Genero) VALUES(5, 'Bruce', 'Willis', 'Masculino');
INSERT INTO Atores (IdAtor, PrimeiroNome, UltimoNome, Genero) VALUES(6, 'Milla', 'Jovovich', 'Feminino');
INSERT INTO Atores (IdAtor, PrimeiroNome, UltimoNome, Genero) VALUES(7, 'Keanu', 'Reeves', 'Masculino');
INSERT INTO Atores (IdAtor, PrimeiroNome, UltimoNome, Genero) VALUES(8, 'Carrie-Anne', 'Moss', 'Feminino');
INSERT INTO Atores (IdAtor, PrimeiroNome, UltimoNome, Genero) VALUES(9, 'Jim', 'Carrey', 'Masculino');
INSERT INTO Atores (IdAtor, PrimeiroNome, UltimoNome, Genero) VALUES(10, 'Cameron', 'Diaz', 'Feminino');


INSERT INTO FilmeAtor (IdFilme, IdAtor, Papel) VALUES(1, 1, 'Marty McFly');
INSERT INTO FilmeAtor (IdFilme, IdAtor, Papel) VALUES(1, 2, 'Dr. Emmett Brown');
INSERT INTO FilmeAtor (IdFilme, IdAtor, Papel) VALUES(2, 3, 'Jack Dawson');
INSERT INTO FilmeAtor (IdFilme, IdAtor, Papel) VALUES(2, 4, 'Rose DeWitt Bukater');
INSERT INTO FilmeAtor (IdFilme, IdAtor, Papel) VALUES(4, 5, 'Korben Dallas');
INSERT INTO FilmeAtor (IdFilme, IdAtor, Papel) VALUES(4, 6, 'Leeloo');
INSERT INTO FilmeAtor (IdFilme, IdAtor, Papel) VALUES(6, 7, 'Neo');
INSERT INTO FilmeAtor (IdFilme, IdAtor, Papel) VALUES(6, 8, 'Trinity');
INSERT INTO FilmeAtor (IdFilme, IdAtor, Papel) VALUES(7, 9, 'Stanley Ipkiss');
INSERT INTO FilmeAtor (IdFilme, IdAtor, Papel) VALUES(7, 10, 'Tina Carlyle');
