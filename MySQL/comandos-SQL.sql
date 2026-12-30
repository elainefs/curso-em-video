-- Criar o banco de dados com definição dos tipos de caracteres a serem usados
CREATE DATABASE cadastro
DEFAULT CHARACTER SET utf8
DEFAULT COLLATE utf8_general_ci;

-- Definir o banco de dados a ser usado
USE cadastro;

-- Criar tabela pessoas
CREATE TABLE pessoas (
	id INT NOT NULL AUTO_INCREMENT,
	nome VARCHAR(30) NOT NULL,
    nascimento DATE,
    sexo ENUM('M', 'F'),
    peso DECIMAL(5,2),
    altura DECIMAL(3,2),
    nacionalidade VARCHAR(20) DEFAULT 'Brasil',
    PRIMARY KEY (id)
) DEFAULT CHARSET = utf8;

-- Inserir dados na tabela pessoas
-- Na tabela criada a coluna id possui a constraints AUTO_INCREMENT, dessa forma eu não preciso inserir o dado dessa coluna
INSERT INTO pessoas (nome, nascimento, sexo, peso, altura, nacionalidade)
VALUES ('Godofredo', '1984-01-02', 'M', '78.5', '1.83', 'Brasil');

-- Inserir novos dados na tabela pessoas
INSERT INTO pessoas (nome, nascimento, sexo, peso, altura, nacionalidade)
VALUES ('Maria', '1999-12-30', 'F', '55.2', '1.65', 'Portugal');

INSERT INTO pessoas (id, nome, nascimento, sexo, peso, altura, nacionalidade)
VALUES (DEFAULT, 'Creuza', '1920-09-03', 'F', '55.2', '1.65', DEFAULT);

INSERT INTO pessoas 
VALUES (DEFAULT, 'Adalgiza', '1930-09-03', 'F', '52.2', '1.55', 'Irlanda');

-- Inserir multiplos dados de uma vez
INSERT INTO pessoas 
VALUES
(DEFAULT, 'Ana', '1975-12-22', 'F', '52.3', '1.45', 'EUA'),
(DEFAULT, 'Pedro', '2000-07-15', 'M', '57.3', '1.65', 'Brasil'),
(DEFAULT, 'Maria', '1999-05-30', 'F', '75.3', '1.70', 'Portugal');

-- Selecionar todos os dados da tabela pessoas
SELECT * FROM pessoas;

-- Visualizar a estrutura de uma tabela
DESC pessoas;

-- Adicionar uma nova coluna na tabela pessoas
ALTER TABLE pessoas
ADD COLUMN profissao VARCHAR(10);

-- Remover a coluna profissao da tabela pessoas
ALTER TABLE pessoas
DROP COLUMN profissao;

-- Adiciona uma nova coluna em uma posição especificada
ALTER TABLE pessoas
ADD COLUMN profissao VARCHAR(10) AFTER nome;

-- Adiciona uma nova coluna como primeira na tabela
ALTER TABLE pessoas
ADD codigo INT FIRST;

-- Modificando o tipo primitivo de uma coluna
ALTER TABLE pessoas
MODIFY COLUMN profissao VARCHAR(20);

-- Modificando a definição de uma coluna e adicionando novas
ALTER TABLE pessoas
MODIFY COLUMN profissao VARCHAR(20) NOT NULL DEFAULT '';

-- Alterar o nome de uma coluna
ALTER TABLE pessoas
CHANGE COLUMN profissao prof VARCHAR(20) NOT NULL DEFAULT '';

-- Alterar o nome da Tabela
ALTER TABLE pessoas
RENAME TO gafanhotos;

-- Visualizar a estrutura da tabela após renomeada
DESC gafanhotos;

-- Criar nova tabela se ainda não existir
CREATE TABLE IF NOT EXISTS cursos (
	nome VARCHAR(30) NOT NULL UNIQUE,
    descricao TEXT,
    carga INT UNSIGNED,
    totalaulas INT UNSIGNED,
    ano YEAR DEFAULT '2016'   
) DEFAULT CHARSET = utf8;

-- Alterar a tabela cursos e adicionar uma nova coluna como primeira
ALTER TABLE cursos
ADD COLUMN idcurso INT FIRST;

-- Visualizar a estrutura da tabela cursos
DESC cursos;

-- Adiciona a primary key da tabela cursos
ALTER TABLE cursos
ADD PRIMARY KEY(idcurso);

-- Adiciona valores na tabela cursos
INSERT INTO cursos VALUES
('1','HTML4','Curso de HTML5','40','37','2014'),
('2','Algoritmos','Lógica de Programação','20','15','2014'),
('3','Photoshop','Dicas de Photoshop CC','10','8','2014'),
('4','PGP','Curso de PHP para iniciantes','40','20','2010'),
('5','Jarva','Introdução à linguagem Java','10','29','2000'),
('6','MySQL','Banco de Dados MySQL','30','15','2016'),
('7','Word','Curso completo de Word','40','30','2016'),
('8','Sapateado','Danças Rítmicas','40','30','2018'),
('9','Cozinha Àrabe','Aprenda a fazer kibe','40','30','2018'),
('10','YouTuber','Gerar polêmica  e ganhar inscritos','5','2','2018');

SELECT * FROM cursos;

-- Atualizar dados de uma linha usando como referẽncia a coluna da chave primária
UPDATE cursos
SET nome = 'HTML5'
WHERE idcurso = '1';

UPDATE cursos
SET nome = 'PHP', ano = '2015'
WHERE idcurso = '4';

UPDATE cursos
SET nome = 'Java', carga = '40', ano = '2015'
WHERE idcurso = '5'
LIMIT 1;

-- Deletar dados de uma linha usando como referência a coluna da chave primária
DELETE FROM cursos
WHERE idcurso = '8';

DELETE FROM cursos
WHERE ano = '2018'
LIMIT 2;

-- Deletar TODOS os dados de uma tabela
TRUNCATE TABLE cursos;

DESC cursos;
DESC gafanhotos;

-- Deletar banco de dados test
DROP DATABASE test;

-- SELECT com ORDER BY
SELECT * FROM cursos
ORDER BY nome;

-- SELECT com ORDER BY com DESC
SELECT * FROM cursos
ORDER BY nome DESC;

-- SELECT de colunas específicas
SELECT nome, carga, ano FROM cursos
ORDER BY nome;

-- SELECT de colunas específicas odenando por mais de uma coluna
SELECT ano, nome, carga FROM cursos
ORDER BY ano, nome;

-- SELECT filtrando pela linha ano
SELECT * FROM cursos
WHERE ano = '2016'
ORDER BY nome;

-- SELECT filtrando pela linha ano com uma condição de ser menor ou igual a 2016
SELECT nome, ano FROM cursos
WHERE ano <= 2016
ORDER BY ano, nome;

-- SELECT filtrando pela linha ano com uma condição de ser diferente de 2016
SELECT nome, descricao, ano FROM cursos
WHERE ano != 2016
ORDER BY ano, nome;

-- SELECT filtrando pela linha ano com uma condição estar entre os anos de 2014 e 2016
SELECT nome, ano FROM cursos
WHERE ano BETWEEN 2014 AND 2016
ORDER BY ano DESC, nome ASC;

-- SELECT filtrando pela linha ano com a condição de que o ano esteja dentro dos valores 2014 e 2016
SELECT nome, descricao, ano FROM cursos
WHERE ano IN (2014, 2016)
ORDER BY ano;

-- SELECT usando operador lógico AND
SELECT nome, carga, totaulas FROM cursos
WHERE carga > 35 AND totaulas < 30;

-- SELECT usando operador lógico OR
SELECT nome, carga, totaulas FROM cursos
WHERE carga > 35 OR totaulas < 30;

-- SELECT com LIKE e %
SELECT * FROM cursos
WHERE nome LIKE 'P%';

-- SELECT com NOT LIKE e %
SELECT * FROM cursos
WHERE nome NOT LIKE 'p%';

-- SELECT com LIKE e _
SELECT * FROM cursos
WHERE nome LIKE 'P__T%';

-- SELECT com LIKE %
SELECT * FROM gafanhotos
WHERE nome LIKE '%silva%';

-- Uso do DISTINCT mostra os valores repetidos apenas uma vez
SELECT DISTINCT nacionalidade FROM gafanhotos;

-- SELECT com COUNT
SELECT COUNT(*) FROM cursos;

SELECT COUNT(*) FROM cursos WHERE carga > 40;

-- SELECT com MAX
SELECT MAX(carga) FROM cursos;

-- SELECT com MIN
SELECT MIN(totaulas) FROM cursos;

-- SELECT com SUM
SELECT SUM(totaulas) FROM cursos;

-- SELECT com AVG
SELECT AVG(totaulas) FROM cursos;

-- SELECT com GROUP BY
SELECT carga FROM cursos
GROUP BY carga;

-- SELECT com GROUP BY e funções de agregração
SELECT carga, COUNT(*) FROM cursos
GROUP BY carga;

-- SELECT com GROUP BY e WHERE
SELECT carga, COUNT(nome) FROM cursos
WHERE totaulas = 30
GROUP BY carga;

-- SELECT com GROUP BY e HAVING
SELECT carga, COUNT(nome) FROM cursos
GROUP BY carga
HAVING COUNT(nome) > 3;

-- Agrupamento de SELECT
SELECT carga, COUNT(*) FROM cursos
WHERE ano > 2015
GROUP BY carga
HAVING carga > (SELECT AVG(carga) FROM cursos);

-- Adicionar coluna na tabela gafanhotos para relacionamento com a tabela cursos
ALTER TABLE gafanhotos
ADD COLUMN cursopreferido INT;

-- Adiciona cursopreferido como chave estrangeira na tabela gafanhoto relacionado a idcurso
ALTER TABLE gafanhotos
ADD FOREIGN KEY (cursopreferido)
REFERENCES cursos(idcurso);

desc gafanhotos;

SELECT * FROM gafanhotos;

-- Adiciona o dado de relacinamento entre as tabelas cursos e gafanhotos
UPDATE gafanhotos 
SET cursopreferido = '6'
WHERE id = '1';

-- Usando JOIN para juntar dados de tabelas diferentes que possui um relacinamento
SELECT gafanhotos.nome, cursos.nome, cursos.ano
FROM gafanhotos RIGHT OUTER JOIN cursos
ON cursos.idcurso = gafanhotos.cursopreferido;

-- Criar tabela intermediária para relacionamento n:n
CREATE TABLE gafanhoto_assiste_curso (
	id INT NOT NULL AUTO_INCREMENT,
    data DATE,
    idgafanhoto INT,
    idcurso INT,
    PRIMARY KEY (id),
    FOREIGN KEY (idgafanhoto) REFERENCES gafanhotos(id),
    FOREIGN KEY (idcurso) REFERENCES cursos(idcurso)
) DEFAULT CHARSET = utf8;

-- Inserir dados na tabela intemediária
INSERT INTO gafanhoto_assiste_curso VALUES
(DEFAULT, '2014-03-01', '1', '2');

INSERT INTO gafanhoto_assiste_curso VALUES
(DEFAULT, '2015-12-22', '3', '6'),
(DEFAULT, '2014-01-01', '22', '12'),
(DEFAULT, '2016-05-12', '1', '19');

SELECT * FROM gafanhoto_assiste_curso;

-- SELECT de todos os dados com JOIN entre tabela gafanhotos e gafanhoto_assiste_curso
SELECT * FROM gafanhotos
JOIN gafanhoto_assiste_curso
ON gafanhotos.id = gafanhoto_assiste_curso.idgafanhoto;

-- SELECT com JOIN entre tabela gafanhotos como g e gafanhoto_assiste_curso como a
SELECT g.id, g.nome, a.idgafanhoto, idcurso FROM gafanhotos AS g
JOIN gafanhoto_assiste_curso AS a
ON g.id = a.idgafanhoto;

-- SELECT JOIN entre tabela gafanhotos como g e gafanhoto_assiste_curso como a ordenado por nome
SELECT g.nome, idcurso FROM gafanhotos AS g
JOIN gafanhoto_assiste_curso AS a
ON g.id = a.idgafanhoto
ORDER BY nome;

-- SELECT com dois JOIN entre tabela gafanhotos como g, gafanhoto_assiste_curso como a e cursos como c
SELECT g.nome, c.nome FROM gafanhotos AS g
JOIN gafanhoto_assiste_curso AS a
ON g.id = a.idgafanhoto
JOIN cursos AS c
ON c.idcurso = a.idcurso;