USE TechIndustria;

-- ============================
-- Insira um Cliente de teste.
-- ============================
INSERT INTO Clientes (Nome, CNPJ)
	VALUES(
		'Nova Indutria Paulista', '46.802.468/0001-46'
	);

-- ============================
-- Consulte pelo CNPJ.
-- ============================
SELECT Nome, CNPJ
FROM Clientes
WHERE CNPJ = '46.802.468/0001-46';

-- ============================
-- Atualize seu nome.
-- ============================
UPDATE Clientes
SET Nome = 'Nova Industria Paulista Ltda.'
WHERE CNPJ = '46.802.468/0001-46';

-- ============================
-- Consulte novamente.
-- ============================
SELECT Nome, CNPJ
FROM Clientes
WHERE CNPJ = '46.802.468/0001-46';

-- ============================
-- Exclua o fornecedor.
-- ============================
DELETE FROM Clientes
WHERE CNPJ = '46.802.468/0001-46';

-- ============================
-- Confirme que não existe mais.
-- ============================
SELECT Nome, CNPJ
FROM Clientes
WHERE CNPJ = '46.802.468/0001-46';



