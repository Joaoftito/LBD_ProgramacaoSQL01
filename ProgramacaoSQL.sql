CREATE DATABASE SQLAlgoritmos
GO
USE SQLAlgoritmos

--a) Dado um número inteiro. Calcule e mostre o seu fatorial. (Não usar entrada superior a 12)

DECLARE @num1		INT,
		@num2		INT,
		@resulFinal INT

SET @num1 = 12				--escolher o número para o fatorial (Não usar entrada superior a 12)
SET	@num2 = @num1 - 1
SET @resulFinal = @num1

IF (@resulFinal = @num1 AND @resulFinal <> 1)
BEGIN
		SET @resulFinal = @num1 * @num2
		SET @num2 = @num2 - 1
END

WHILE (@num2 > 1)
BEGIN
		SET @resulFinal = @resulFinal * @num2
		SET @num2 = @num2 - 1
END

PRINT 'O resultado do fatorial foi: ' + CAST(@resulFinal AS VARCHAR(9))

--b) Dados A, B, e C de uma equação do 2o grau da fórmula AX2+BX+C=0. Verifique e mostre a
--existência de raízes reais e se caso exista, calcule e mostre. Caso não existam, exibir mensagem.

DECLARE @varA	INT,
		@varB	INT,
		@varC	INT,
		@delta	INT,
		@x1		FLOAT,
		@x2		FLOAT

SET @varA = 1
SET @varB = 2
SET @varC = -3

SET @delta = (@varB * @varB) - (4 * @varA * @varC)

IF (@delta < 0)
BEGIN
		PRINT 'O valor de delta foi negativo, escolha outros números. Valor: ' + CAST(@delta AS VARCHAR(5))
END

IF (@delta = 0)
BEGIN
		PRINT 'O resultado da equação foi: ' + CAST(@delta AS VARCHAR(5))
END

IF (@delta >= 1)
BEGIN
		SET @x1 = (-1 * @varB) + SQRT(@delta) / (2 * @varA)
		SET @x2 = (-1 * @varB) - SQRT(@delta) / (2 * @varA)
		
		PRINT 'O resultado de x1 foi: ' + CAST(@x1 AS VARCHAR(5))
		PRINT 'O resultado de x2 foi: ' + CAST(@x2 AS VARCHAR(5))
END

--c) Calcule e mostre quantos anos serão necessários para que Ana seja maior que Maria sabendo
--que Ana tem 1,10 m e cresce 3 cm ao ano e Maria tem 1,5 m e cresce 2 cm ao ano.

DECLARE @alturaAna		FLOAT,
		@alturaMaria	FLOAT,
		@ano			INT

SET @alturaAna = 1.10
SET @alturaMaria = 1.5
SET @ano = 0

WHILE (@alturaAna <= @alturaMaria)
BEGIN
		SET @alturaAna = @alturaAna + 0.03
		SET @alturaMaria = @alturaMaria + 0.02
		SET @ano = @ano + 1
END

PRINT 'Levará ' + CAST(@ano AS CHAR(2)) + ' anos para que Ana seja maior que Maria.'

--d) Seja a seguinte série: 1, 4, 4, 2, 5, 5, 3, 6, 6, 4, 7, 7, ...
--Escreva uma aplicação que a escreva N termos

DECLARE	@var1		INT = 1,
		@var2		INT,
		@qtd		INT = 12		--escolher a quantidade de termos

WHILE (@qtd > 0)
BEGIN
		IF (@qtd > 0)
        BEGIN
				SET @var2 = @var1
                PRINT @var2
                SET @qtd = @qtd - 1
        END

        IF (@qtd > 0)
        BEGIN
				SET @var2 = @var1 + 3
                PRINT @var2
                SET @qtd = @qtd - 1
        END

        IF (@qtd > 0)
        BEGIN
                SET @var2 = @var1 + 3
                PRINT @var2
               SET @qtd = @qtd - 1
        END

        SET @var1 = @var1 + 1
		END

--e) Considerando a tabela abaixo, gere uma database, a tabela e crie um algoritmo para inserir
--uma massa de dados, com 50 registros, para fins de teste, com as regras estabelecidas (Não
--usar constraints na criação da tabela)
--Código inicia em 50001 e incrementa de 1 em 1.
--Nome segue padrão simples: Produto 1, Produto 2, Produto 3, etc.
--Valor, gerar um número aleatório* entre 10.00 e 100.00
--Vencimento, gerar um número aleatório* entre 3 e 7 e, usando a função específica para soma de datas no SQL Server, somar o valor gerado à data de hoje.

CREATE TABLE Produto (
codigo		INT,
nome		VARCHAR(30),
valor		DECIMAL(7,2),
vencimento	DATE
PRIMARY KEY(codigo)
)

DECLARE @id			INT,
		@nome		VARCHAR(30),
		@valor		DECIMAL(7,2),
		@vencimento	DATE

SET @id = 50001

WHILE (@id < 50051)
BEGIN
		SET @nome = 'Produto ' + CAST(@id AS VARCHAR(5))
		SET @valor = (RAND() * 100.00) + 10.00
		SET @vencimento = DATEDIFF(DAY, GETDATE(), CAST(RAND() * 7 AS INT) + 3)
		
		INSERT INTO Produto VALUES
		(@id, @nome, @valor, @vencimento)
		
		SET @id = @id + 1
END

--f) Considerando a tabela abaixo, gere uma database, a tabela e crie um algoritmo para inserir
--uma massa de dados, com 50 registros, para fins de teste, com as regras estabelecidas (Não
--usar constraints na criação da tabela)

--Código inicia em 981101 e incrementa de 1 em 1
--Título segue padrão simples: Livro 981101, Livro 981102, Livro 981103, etc.
--Qtd_paginas deve ser um número aleatório entre 100 e 400
--Qtd_Estoque deve ser um número aleatório entre 2 e 20

CREATE TABLE Livro (
id			INT,
titulo		VARCHAR(30),
qtdPaginas	INT,
qtdEstoque	INT
PRIMARY KEY(id)
)

DECLARE @idLivro	INT,
		@titulo		VARCHAR(30),
		@qtdPaginas	INT,
		@qtdEstoque	INT

SET @idLivro = 981101

WHILE (@idLivro < 981151)
BEGIN
		SET @titulo = 'Livro ' + CAST(@idLivro AS VARCHAR(6))
		SET @qtdPaginas = (CAST(RAND() * 400 AS INT)) + 100
        SET @qtdEstoque = (CAST(RAND() * 20 AS INT)) + 2

		INSERT INTO Livro VALUES 
		(@idLivro, @titulo, @qtdPaginas, @qtdEstoque)

		SET @idLivro = @idLivro + 1
END