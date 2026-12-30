USE cadastro;

-- 01. Selecione todas as mulheres da tabelas gafanhotos
SELECT * FROM gafanhotos
WHERE sexo = 'F';

-- 02. Selecione todos os dados daqueles que nasceram entre 01/Jan/2000 e 31/Dez/2015
SELECT * FROM gafanhotos
WHERE nascimento BETWEEN '2000-01-01' AND '2015-12-31'
ORDER BY nascimento;

-- 03. Selecione todos os homens que trabalham como Programador
SELECT * FROM gafanhotos
WHERE sexo = 'M' AND profissao = 'Programador';

-- 04. Selecione todas as mulheres que nasceram no Brasil e que tem o nome iniciado pela letra J
SELECT * FROM gafanhotos
WHERE sexo = 'F' AND nacionalidade = 'Brasil' AND nome LIKE 'J%';

-- 05. Selecione todos os homens pelo nome e nacionalidade que tem o Silva no nome, não nasceram no Brasil e pesam menos de 100kg
SELECT nome, nacionalidade, peso FROM gafanhotos
WHERE sexo = 'M' AND nacionalidade NOT LIKE '%Brasil%' AND nome LIKE '%Silva%' AND peso < '100.00';

-- 06. Qual a maior altura entre gafanhotos homens que moram no Brasil?
SELECT MAX(altura) FROM gafanhotos
WHERE sexo = 'M' AND nacionalidade = 'Brasil';

-- 07. Qual a média de peso dos gafanhotos cadastrados?
SELECT AVG(peso) FROM gafanhotos;

SELECT AVG(peso) FROM gafanhotos
WHERE sexo = 'M';

-- 08. Qual é o menor peso entre as mulheres que nasceram fora do Brasil entre 01/Jan/1990 e 31/Dez/2000?
SELECT MIN(peso) FROM gafanhotos
WHERE sexo = 'F' AND nacionalidade != 'Brasil' AND nascimento BETWEEN '1990-01-01' AND '2000-12-31';

-- 09. Quantas mulheres têm mais de 1.90m de altura?
SELECT COUNT(*) FROM gafanhotos
WHERE sexo = 'F' AND altura > '1.90';

-- 010. Selecionar as profissões dos gafanhotos e seus respectivos quantitativos
SELECT profissao, COUNT(*) FROM gafanhotos
GROUP BY profissao;

-- 011. Quantos gafanhotos homens e quantas gafanhotas mulheres nasceram após 01/Jan/2015
SELECT sexo, COUNT(*) FROM gafanhotos
WHERE nascimento > '2005-01-01'
GROUP BY sexo;

-- 012. Uma lista com os gafanhotos que nasceram fora do Brasil, mostrando o país de origem e o total de pessoas nascidas la.
-- Só interessa os países que tiveram mais de 3 gafanhotos com essa nacionalidade
SELECT nacionalidade, COUNT(*) FROM gafanhotos
WHERE nacionalidade NOT LIKE 'Brasil'
GROUP BY nacionalidade
HAVING COUNT(*) > 3;

-- 013. Uma lista agrupada pela altura dos gafanhotos, mostrando quantas pessoas pesam mais de 100kg e que estão acima da média de altura de todos os cadastrados
SELECT altura, COUNT(*) FROM gafanhotos
WHERE peso > 100.00
GROUP BY altura
HAVING altura > (SELECT AVG(altura) FROM gafanhotos);