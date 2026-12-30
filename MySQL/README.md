# Curso de Banco de Dados com MySQL

## História

A ideia de Bancos de Dados surgiu na década de 60 pela empresa CODASYL.

```mermaid
flowchart LR

A(Arquivos) -- guardam --> B(Pastas) -- guardam --> C(Registros)

E(Banco de Dados) -- guardam --> F(Tabelas) -- guardam --> G(Registros)
```

Esses dados eram guardados de forma sequencial.

Depois os dados começaram a ser guardados de acordo com um índice onde os dados passaram a ser acessados de forma direta.

Para os Banco de Dados funcionarem eles precisam de uma base de dados, um sistema gerenciador (DMS ou SGDB, em português), e uma linguagem de exploração.

## Modelos de banco de dados

- Modelo hierárquico
- Modelo em rede
- Modelo relacional
- Modelo baseado em documentos
- Modelo orientado a objetos

## Como funciona o MySQL

O MySQL usa o modelo relacional de banco de dados.

O MySQL foi criado na Suécia e foi criado para ser grátis e open source.

A linguagem de consulta usada em banco de dados relacional é o SQL (Structured Query Language).

O MySQL possui algumas sublinguagens como:

- DDL (Linguagem de Definição)
- DML (Linguagem de Manipulação)
- DQL (Linguagem de Consulta)
- DCL (Linguagem de Controle)
- DTL (Linguagem de Transações)

Os bancos de dados funcionam no modelo **DICA** ou **ACID**, no inglês.

**DICA:**  
**D**urabilidade: todo Dado que é alterado, manipulado tem que permanecer dessa forma enquanto eu desejar.

**I**solamento: se eu tenho duas transações feitas ao mesmo tempo elas não podem interferir uma na outra.

**C**onsistência: toda manipulação deve levar o banco de dados de um estado consistente para outro consistente.

**A**tomicidade: todas as manipulações devem ocorrer por completo, ou tudo da certo, ou nada acontece.

A porta padrão do MySQL é a 3306.

## Tipos primitivos do MySQL

- Numérico:
  - Inteiro: TinyInt, SmallInt, Int, MediumInt, BigInt
  - Real: Decimal, Float, Double, Real
  - Lógico: Bit, Boolean
- Data/Tempo
  - Date, DateTime, TimeStamp, Time, Year
- Literal
  - Caracteres: Char, VarChar
  - Texto: TinyText, Text, MediumText, LongText
  - Binários: TinyBlob, Blob, MediumBlob, LongBlob
  - Coleção: Enum, Set
- Espacial
  - Geometry, Point, Polygon, MultiPolygon

## Constraints

Os Constraints são parâmetros do MySQL.

Alguns parâmetros são:

`DEFAULT` - Define um campo como padrão:

- `DEFAULT CHARACTER SET utf8` - Define o tipo de character a ser usado no banco.

- `DEFAULT COLLATE utf8_general_ci` - Define o tipo de collation a ser usado no banco.

`NOT NULL` - O campo precisa ser obrigatoriamente preenchido.

`AUTO_INCREMENT` - Cada novo registro recebe um novo número em ordem crescente. A coluna com essa constraints não precisa ser inserida na tabela, pois ela será automaticamente inserida, ou eu posso usar o termo DEFAULT no lugar.

`UNIQUE` - Define que os valores da coluna são únicos e não podem ter dados iguais.

## Manipulação de Banco de Dados MySQL

### Criar banco de dados

`CREATE DATABASE nomedobanco;`

Ao criar um banco de dados também é importante definir alguns parâmetros, para isso eu posso usar a seguinte estrutura:

```sql
CREATE DATABASE nomedobanco
DEFAULT CHARACTER SET utf8
DEFAULT COLLATE utf8_general_ci;
```

### Definir o banco de dados a ser usado

`USE nomedobanco;`

### Criar tabelas

```sql
CREATE TABLE nomedatabela (
  Col1 tipo(valor),
  Col2 tipo
);

-- Nem todos os tipo precisam de um valor definido.

-- A última coluna não precisa de vírgula.

-- Todo comando de SQL precisa ser finalizado por ponto e vírgula (;).

-- Também é possível definir o tipo de caracteres padrão que uma tabela vai usar
CREATE TABLE nomedatabela (
  Col1 tipo(valor),
  Col2 tipo
) DEFAULT CHARSET = utf8;

-- O comando IF NOT EXISTS é usado quando eu quero que o comando só seja executado se o que eu estou querendo ainda não existir
CREATE TABLE IF NOT EXISTS nomedatabela (
  Col1 tipo(valor),
  Col2 tipo
) DEFAULT CHARSET = utf8;
```

### Visualizar a estrutura de uma tabela

`DESCRIBE nomedatabela;` ou `DESC nomedatabela`

### Visualizar os bancos de dados

`SHOW database;`

### Visualizar as tabelas presentes no banco de dados

`SHOW tables;`

### Deletar banco de dados

`DROP DATABASE nomedobanco;`

### Deletar uma tabela

`DROP TABLE nomedatabela;` ou `DROP TABLE IF EXISTIS nomedatabela;`

### Inserir dados em tabelas

> **Importante:**
> Os dados devem ser inseridos entre aspas simples (`' '`) e separados por vírgula (`,`).
> As datas no banco de dados MySQL devem ser inseridas no formato 'aaaa-mm-dd'.
> Para adicionar mais de um dado por vez, devo separar por vírgula.
> Os números decimais devem usar o ponto (`.`) e não a vírgula para separar o decimal.
> Se na tabela for definido valores padrões para as colunas é possível substituir o valor por DEFAULT (sem aspas simples)
> Eu posso especificar as colunas ou se os valores a serem inseridos corresponderem a cada coluna na ordem em que estão na tabela, não é preciso informar as colunas.

Sintaxe:

```sql
-- Especificando as colunas
INSERT INTO nomedatabela (col1, col2, col3, col4, col5, col6)
VALUES ('valor1', 'valor2', 'valor3', 'valor4', 'valor5');

-- Sem especificar as colunas
INSERT INTO nomedatabela
VALUES ('valor1', 'valor2', 'valor3', 'valor4', 'valor5');

-- Inserir dado com o valor padrão (DEFAULT)
INSERT INTO nomedatabela (col1, col2, col3, col4, col5, col6)
VALUES (DEFAULT, 'valor2', 'valor3', 'valor4', 'valor5');

-- Inserir multiplos dados de uma vez
INSERT INTO nomedatabela
VALUES
(DEFAULT, 'valor2', 'valor3', 'valor4', 'valor5'),
(DEFAULT, 'valor2', 'valor3', 'valor4', 'valor5');
```

## Tipo primitivo `ENUM`

O `ENUM` define uma lista de valores pré-definidos a serem usados para preencher um determinado campo de um banco de dados.

Exemplo:

```sql
sexo enum('M', 'F')
-- Eu defino que para a coluna sexo os únicos valores aceitos serão M ou F.
```

## Tipo primitivo `DECIMAL`

O `DECIMAL` define a quantidade de casas decimais que um número pode ter.

Exemplo:

```sql
peso decimal(5,2)
-- Eu defino que para a coluna peso o valor aceito vai ser um número decimal de até 5 dígitos, que terá duas casas decimais.
```

## Chave Primária

Um valor que não se repete na tabela, é um identificador único.

Pode ser definido no final criação da tabela indicando entre `()` qual será a coluna que será a chave primária da tabela.

```sql
CREATE TABLE nomedatabela (
  Col1 tipo(valor),
  Col2 tipo,
  PRIMARY KEY (Col1)
);
```

## Chave Estrangeira

Um valor que pode se repetir na tabela e é usada no processo de relacionar tabelas.

## Modificar a estrutura de uma tabela

O `ALTER TABLE` é um comando usado para alterar a estrutura de uma tabela, como por exemplo, adicionar ou remover uma nova coluna.

Sintaxe para adicionar uma nova coluna:

> **DICA:** o termo COLUMN é opcional

```sql
-- Adiciona a nova coluna no final da tabela
ALTER TABLE nomedatabela
ADD COLUMN novacoluna tiposprimitivos constraints;

-- Adiciona a nova coluna após a coluna especificada
ALTER TABLE nomedatabela
ADD COLUMN novacoluna tiposprimitivos constraints AFTER colunax;

-- Adiciona a nova coluna como primeira coluna da tabela
ALTER TABLE nomedatabela
ADD COLUMN novacoluna tiposprimitivos constraints FIRST;
```

Sintaxe para remover uma nova coluna:

```sql
ALTER TABLE nomedatabela
DROP COLUMN nomecoluna;
```

Sintaxe para modificar as definições de uma coluna:

```sql
ALTER TABLE nomedatabela
MODIFY COLUMN nomecoluna tiposprimitivos constraints;
```

Sintaxe para mudar o nome de uma coluna, tipos primitivos e constraints:

```sql
ALTER TABLE nomedatabela
CHANGE COLUMN nomeantigo nomenovo tiposprimitivos constraints;
```

Sintaxe para modificar o nome da tabela:

```sql
ALTER TABLE nomeantigotabela
RENAME TO novonometabela;
```

Sintaxe para adicionar chave primária na tabela:

```sql
ALTER TABLE nomedatabela
ADD PRIMARY KEY(col);
```

## Manipular linhas (tuplas/registros)

### Atualizar dados de uma linha

Para atualizar o dado de uma coluna é usado o comando `UPDATE`, é importante sempre utilizá-lo junto com o comando `WHERE`, caso contrário todas as linhas da tabela serão atualizados com o valor indicado.

Você pode usar o nome da própria coluna que você está alterando no lugar da coluna da chave primária, mas é mais seguro usar a coluna de chave primária por ela ser única.

Sintaxe para atualizar o dado de uma linha usando a chave primária como referência:

```sql
UPDATE nomedatabela
SET coluna = 'Novo Valor'
WHERE colunachaveprimaria = 'Valor da chave primaria;'
```

Sintaxe para atualizar mais de um dado por linha:

```sql
UPDATE nomedatabela
SET coluna1 = 'Novo Valor', coluna1 = 'Novo Valor'
WHERE colunachaveprimaria = 'Valor da chave primaria;'
```

Sintaxe para atualizar o dado de uma linha usando o LIMIT:

```sql
UPDATE nomedatabela
SET coluna1 = 'Novo Valor', coluna1 = 'Novo Valor'
WHERE colunachaveprimaria = 'Valor da chave primaria;'
LIMIT 1;
```

### Deletar dados de uma linha

Para deletar dados de uma linha é usado o comando `DELETE`. É um comando que deve ser usado com cuidado pois é irreversível.

Sintaxe para apagar os dados de uma linha usando a chave primária:

```sql
DELETE FROM nomedatabela
WHERE colunachaveprimaria = 'Valor da chave primaria;'
```

Sintaxe para apagar os dados de uma linha usando o LIMIT:

```sql
DELETE FROM nomedatabela
WHERE colunachaveprimaria = 'Valor da chave primaria;'
LIMIT 1;
```

Sintaxe para apagar TODOS os dados de uma tabela:

```sql
TRUNCATE TABLE nomedatabela;
```

## Como exportar e importar um banco de dados no MySQL

### MySQL Workbench

O backup de um banco de dados é chamado de Dump.

#### Exportar

Para exportar dados a partir do MySQL Workbench é preciso ir em "Server > Data Export".

Na tela que abrir é preciso selecionar o banco de dados que eu quero exportar e o que eu desejo exportar do banco de dados selecionado.

É possível definir o que se quer exportar:

- Dump Structure and Data: exporta a estrutura do banco de dados e os dados presente nele
- Dump Data Only: exporta apenas os dados presente no banco de dados
- Dump Structure Only: exporta apenas a estrutura do banco de dados

Em "Export Options" é possível definir como eu quero que os dados sejam exportados:

- Export to Dump Project Folder: exporta o projeto como um pasta onde cada arquivo será uma tabela
- Export to Self-Contained File: exporta o projeto como um arquivo único

É interessante selecionar a opção "Include Create Schema" para fazer com que dentro do backup já venha habilitado o comando de criar banco de dados, caso contrário, quando for importar esse Dump, primeiro será necessário criar uma banco de dados para depois importar o Dump.

#### Importar

Para importar dados a partir do MySQL Workbench é preciso ir em "Server > Data Import".

Na tela que se abrir selecionar o local onde está o banco de dados que você quer importar, você pode usar a opção de Importar uma pasta onde cada arquivo é uma tabela, ou importar o projeto a partir de um arquivo único.

Quando seleciona a opção de pasta, ele mostrará os bancos que serão importados, basta selecioná-lo e clicar em "Start Import".

### phpMyAdmin

#### Exportar

É possível exportar bancos de dados também pelo phpMyAdmin.

Na tela principal (ícone da casa) ou ao selecionar o banco ou tabela ir na opção "Exportar", é possível fazer a exportação rápida ou personalizada.

Na personalizada é possível definir qual o banco que eu quero exportar e definir alguns configurações de exportação, o que desejo ou não incluir.

#### Importar

A importação é bem simples, basta escolher a opção importar, da tela inicial ou selecionar a partir de um banco, escolher o arquivo que pode ser um arquivo sql ou um arquivo compactado, definir as configurações e importar.

### Console

É possível exportar também pelo terminal, basta rodar o seguinte comando:

`mysqldump -u root -p nomedobanco > nomedoarquivo.sql`

## phpMyAdmin

O phpMyAdmin é um aplicativo web livre e de código aberto desenvolvido em PHP para administração do MySQL pela Internet. A partir deste sistema é possível criar e remover bases de dados, criar, remover e alterar tabelas, inserir, remover e editar campos, executar códigos SQL e manipular campos chaves.

## Console do MySQL

É possível manipular o MySQL pelo console.

`show create table amigos;` - Mostra o comando SQL usado para criar a tabela amigos

`show create database exemplo;` - Mostra o comando SQL usado para criar a tabela exemplo

## Select

Existem diferentes formas de selecionar dados usando o comando `SELECT`.

## Like

O `LIKE` indica que eu quero selecionar algo que se pareça com a condição indicada.

```sql
SELECT * FROM cursos
WHERE nome LIKE 'P%';
```

O `'P%'` indica que eu quero selecionar tudo que inicia com `P`.

O `%` é um coriga que substitui um conjunto de caracteres ou pode ser vazio. Pode ser usado no início, no final ou em ambos, por exemplo: `'P%'`, `'%P'` ou `'%P%'`.

O `_` também pode ser usado com a mesma finalidade do `%`, mas ele exige que não seja vazio e identifica tanto letras quanto números.

O `LIKE` não é case sensitive.

## Not Like

O `NOT LIKE` indica que eu quero selecionar algo que não tenha nada parecido com a condição indicada.

```sql
SELECT * FROM cursos
WHERE nome NOT LIKE 'P%';
```

> O MySQL entende os caracteres acentuados como os caracteres não acentuados se definido como UFT-8.

## Modelo Relacional

```mermaid
flowchart LR

A(Entidade - Tabela) --> B(Atributo - Dados) --> C(Tuplas - Registros)

```

DER (Diagrama Entidade Relacionamento): Mostra como o relacionamento entre entidades está sendo feito.

### Cardinalidade

**n:n** - muitos-para-muitos

Para o relacionamento `n:n` é necessário criar uma nova entidade que vai permitir o relacionamento entre as entidades. Esse novo relacionamento vai ser `1:n`, onde a chave-primária das entidades principais vão ser passadas para a nova entidade como chave-estrangeira.

**1:1** - um-para-um

Para o relacionamento `1:1` eu devo transferir a chave-primária do lado não dominante para o lado dominante como chave-estrangeira.

**1:n** - um-para-muitos

Para o relacionamento `1:n` eu devo transferir a chave-primária do lado `1` para o lado `n` como chave-estrangeira.

## Engine

MyISAM. Antiga. Não é compatível com o ACID.

InnoDB. Pertence a Oracle. Sua principal característica é suportar chave-estrangeira. É compatível com o ACID.

XtraDB. É compatível com o ACID.

## Integridade Referencial

Impede que uma coluna seja apagada se ela for definida como chave primária e estiver relacionada a uma outra entidade.

## JOIN

O `JOIN` permite juntar as colunas de duas tabelas. Ele possui diversos subtipos.

Estrutura básica de um `JOIN`

```sql
SELECT
  Tabela_A.coluna1,
  coluna2,
FROM
  Tabela_A
JOIN Tabela_B
ON Tabela_A.id_chave_estrangeira = Tabela_B.id_chave_primaria
```

O `JOIN` é o mesmo que `INNER JOIN`.

Estrutura básica de um `INNER JOIN`:

```sql
SELECT
  Tabela_A.coluna1,
  coluna2,
FROM
  Tabela_A
INNER JOIN Tabela_B
ON Tabela_A.id_chave_estrangeira = Tabela_B.id_chave_primaria
GROUP BY Tabela_A.coluna1;
```

> **Dica:** Para selecionar o dado em comum nas duas tabelas eu devo indicar de qual tabela eu vou usar o dado: `Tabela_A.coluna1`, isso indica que eu quero a coluna1 da Tabela_A, que é a mesma presente na Tabela_B.

## LEFT JOIN

O `LEFT JOIN` é o mesmo que `LEFT OUTER JOIN`, ele retorna todos os dados da tabela da esquerda (primeira tabela), mesmo que eles não tenham relação com a tabela da direita (segunda tabela), e nesse caso os valores serão retornados como nulo.

Para realizar o `LEFT JOIN` eu posso usar a seguinte estrutura:

```sql
SELECT
  Tabela_A.coluna1,
  coluna2,
FROM
  Tabela_A
LEFT JOIN Tabela_B
ON Tabela_A.id_chave_estrangeira = Tabela_B.id_chave_primaria
GROUP BY Tabela_A.coluna1;
```

## RIGHT JOIN

O `RIGHT JOIN` é o mesmo que `LEFT OUTER RIGHT`, ele segue a mesma lógica do LEFT, só que para a tabela da direita.

Para realizar o `RIGHT JOIN` eu posso usar a seguinte estrutura:

```sql
SELECT
  Tabela_A.coluna1,
  coluna2,
FROM
  Tabela_A
RIGHT JOIN Tabela_B
ON Tabela_A.id_chave_estrangeira = Tabela_B.id_chave_primaria
GROUP BY Tabela_A.coluna1;
```

## FULL JOIN

O `FULL JOIN` é o comando usado para unir todos os valores das duas tabelas em uma única tabela. Caso uma linha da primeira tabela não esteja associada a outra linha na segunda tabela, o retorno será nulo.

Para realizar o `FULL JOIN` eu posso usar a seguinte estrutura:

```sql
SELECT
  Tabela_A.coluna1,
  coluna2,
FROM
  Tabela_A
FULL JOIN Tabela_B
ON Tabela_A.id_chave_estrangeira = Tabela_B.id_chave_primaria
GROUP BY Tabela_A.coluna1;
```

## CROSS JOIN

O `CROSS JOIN` une duas tabelas de modo que todos os itens de uma tabela estejam associados a cada item da outra.

Para realizar o `CROSS JOIN` eu posso usar a seguinte estrutura:

```sql
SELECT
  Tabela_A.coluna1,
  coluna2,
FROM
  Tabela_A
CROSS JOIN Tabela_B
WHERE Tabela_A.id_chave_estrangeira = Tabela_B.id_chave_primaria
```
