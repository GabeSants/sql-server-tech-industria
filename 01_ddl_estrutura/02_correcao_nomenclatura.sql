USE TechIndustria;
GO

SELECT TABLE_NAME, COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN (
	'ClientesContatos',
	'TransportadorasContatos',
	'FuncionariosContatos',
	'Funcionarios'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;

-- ===================================================
-- CORREÇÃO DE NOMENCLATURA - TransportadorasContatos
-- ===================================================
EXEC sys.sp_rename
	N'dbo.ClientesContatos.ClienteConatoPK',
	N'ClienteContatoPK',
	N'COLUMN';
GO

-- ===================================================
-- CORREÇÃO DE NOMENCLATURA - TransportadorasContatos
-- ===================================================
EXEC sys.sp_rename
	N'dbo.TransportadorasContatos.ContatosFK',
	N'ContatoFK',
	N'COLUMN';
GO

-- ===================================================
-- CORREÇÃO DE NOMENCLATURA - FuncionariosContatos
-- ===================================================
EXEC sys.sp_rename
	N'dbo.FuncionariosContatos.ContatosFK',
	N'ContatoFK',
	N'COLUMN';
GO

-- ===================================================
-- CORREÇÃO DE NOMENCLATURA - Funcionarios
-- ===================================================
EXEC sys.sp_rename
	N'dbo.Funcionarios.Departarmento',
	N'Departamento',
	N'COLUMN';
GO


-- ===================================================
-- VALIDAÇÃO DAS CORREÇÕES DE NOMENCLATURA
-- ===================================================
SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN (
    'ClientesContatos',
    'TransportadorasContatos',
    'FuncionariosContatos',
    'Funcionarios'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;
GO