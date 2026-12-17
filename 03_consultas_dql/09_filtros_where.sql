USE TechIndustria;
GO

-- ===================================================
-- EXERCÍCIO 1 - CONTATOS SEM TELEFONE SECUNDÁRIO
-- ===================================================
SELECT *
FROM Contatos
WHERE Telefone2 IS NULL;
GO

-- ===================================================
-- EXERCÍCIO 2 - FILTRO POR DEPARTAMENTOS
-- ===================================================
SELECT *
FROM Funcionarios
WHERE Departamento IN ('Comercial', 'Financeiro', 'RH');
GO

-- ===================================================
-- EXERCÍCIO 3 - CLIENTES COM NOME INICIADO EM M
-- ===================================================
SELECT *
FROM Clientes
WHERE Nome LIKE 'M%';
GO

-- ===================================================
-- EXERCÍCIO 4 - MÁQUINAS DO SETOR DE PRODUÇÃO
-- ===================================================
SELECT *
FROM Maquinas
WHERE (Fabricante = 'Romi' OR Fabricante = 'Trumpf')
    AND Setor = 'Produção';
GO

-- ===================================================
-- EXERCÍCIO 5 - INTERVALO DE PATRIMÔNIOS
-- ===================================================
SELECT *
FROM Maquinas
WHERE Patrimonio BETWEEN 'M0005' AND 'M0015';
GO