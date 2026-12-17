USE TechIndustria;
GO

-- ===================================================
-- INSERÇÃO DE FORNECEDOR DE TESTE
-- ===================================================
INSERT INTO Fornecedores (Nome, CNPJ)
VALUES ('Fornecedor Teste', '46.802.468/0001-46');
GO

-- ===================================================
-- CONSULTA DO FORNECEDOR INSERIDO
-- ===================================================
SELECT *
FROM Fornecedores
WHERE CNPJ = '46.802.468/0001-46';
GO

-- ===================================================
-- ATUALIZAÇÃO DO FORNECEDOR
-- ===================================================
UPDATE Fornecedores
SET Nome = 'Fornecedor Teste Ltda.'
WHERE CNPJ = '46.802.468/0001-46';
GO

-- ===================================================
-- VALIDAÇÃO DA ATUALIZAÇÃO
-- ===================================================
SELECT *
FROM Fornecedores
WHERE CNPJ = '46.802.468/0001-46';
GO

-- ===================================================
-- EXCLUSÃO DO FORNECEDOR DE TESTE
-- ===================================================
DELETE FROM Fornecedores
WHERE CNPJ = '46.802.468/0001-46';
GO

-- ===================================================
-- VALIDAÇÃO DA EXCLUSÃO
-- ===================================================
SELECT *
FROM Fornecedores
WHERE CNPJ = '46.802.468/0001-46';
GO