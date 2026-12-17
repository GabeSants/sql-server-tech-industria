USE TechIndustria;
GO

-- ===================================================
-- ITEM 8 - SITUACOES PRATICAS
-- ===================================================

-- ===================================================
-- 8.1 - CLIENTES EM ORDEM ALFABETICA
-- ===================================================
SELECT ClientePK, Nome, CNPJ
FROM Clientes
ORDER BY Nome ASC;
GO

-- ===================================================
-- 8.2 - DEZ MAQUINAS CADASTRADAS MAIS RECENTEMENTE
-- ===================================================
SELECT TOP (10) Patrimonio, NomeMaquina
FROM Maquinas
ORDER BY MaquinaPK DESC;
GO

-- ===================================================
-- 8.3 - CIDADES SEM REPETICAO
-- ===================================================
SELECT DISTINCT Cidade
FROM Enderecos
ORDER BY Cidade;
GO

-- ===================================================
-- 8.4 - PAGINACAO DE CLIENTES
-- ===================================================
-- Primeira pagina
SELECT ClientePK, Nome
FROM Clientes
ORDER BY Nome, ClientePK
OFFSET 0 ROWS
FETCH NEXT 10 ROWS ONLY;
GO

-- Segunda pagina
SELECT ClientePK, Nome
FROM Clientes
ORDER BY Nome, ClientePK
OFFSET 10 ROWS
FETCH NEXT 10 ROWS ONLY;
GO

-- Terceira pagina
SELECT ClientePK, Nome
FROM Clientes
ORDER BY Nome, ClientePK
OFFSET 20 ROWS
FETCH NEXT 10 ROWS ONLY;
GO

-- ===================================================
-- ITEM 9 - EXERCICIOS
-- ===================================================

-- ===================================================
-- 9.1 - FORNECEDORES EM ORDEM ALFABETICA
-- ===================================================
SELECT Nome, CNPJ
FROM Fornecedores
ORDER BY Nome ASC;
GO

-- ===================================================
-- 9.2 - DADOS DISTINTOS DOS FUNCIONARIOS
-- ===================================================
SELECT DISTINCT Cargo
FROM Funcionarios;

SELECT DISTINCT Departamento
FROM Funcionarios;

SELECT DISTINCT Gestor
FROM Funcionarios;
GO

-- ===================================================
-- 9.3 - CINCO PRIMEIROS ENDERECOS
-- ===================================================
SELECT TOP (5) *
FROM Enderecos
ORDER BY Cidade, EnderecoPK;
GO

-- ===================================================
-- 9.4 - TERCEIRA PAGINA DE CLIENTES
-- ===================================================
SELECT ClientePK, Nome
FROM Clientes
ORDER BY Nome, ClientePK
OFFSET 20 ROWS
FETCH NEXT 10 ROWS ONLY;
GO
