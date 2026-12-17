USE TechIndustria;
GO

-- ==========================================
--					DESAFIO
-- ==========================================

-- NÍVEL 1 - RELAÇÕES DIRETAS (INNER JOIN)

-- ========================================================================================
-- 1. Clientes com seus endereços | Campos: Nome, CNPJ, Logradouro, Numero, Cidade, Estado.
-- ========================================================================================

-- SELECT * FROM Clientes; CAMPOS: ClientePK, Nome, CNPJ
-- SELECT * FROM Enderecos; CAMPOS: EnderecoPK, CEP, Logradouro, Bairro, Cidade, Estado
-- SELECT * FROM ClientesEnderecos; CAMPOS: ClienteEnderecoPK, ClienteFK, EnderecoFK, Numero

SELECT
	C.Nome,
	C.CNPJ,
	E.Logradouro,
	CE.Numero,
	E.Cidade,
	E.Estado
FROM Clientes AS C
INNER JOIN ClientesEnderecos AS CE ON C.ClientePK = CE.ClienteFK
INNER JOIN Enderecos AS E ON CE.EnderecoFK = E.EnderecoPK;
	
-- ===========================================================================================
-- 2. Clientes com seus contatos | Campos: Nome AS Cliente, ContatoPrincipal, Telefone, Email.
-- ===========================================================================================

-- SELECT * FROM Clientes; CAMPOS: ClientePK, Nome, CNPJ
-- SELECT * FROM Contatos; CAMPOS: ContatoPK, Telefone, Telefone2, Email, Email2, ContatoPrincipal
-- SELECT * FROM ClientesContatos; CAMPOS: ClienteContatoPK, ClienteFk, ContatoFK

SELECT
	C.Nome AS Cliente,
	CT.ContatoPrincipal,
	CT.Telefone,
	CT.Email
FROM Clientes AS C
INNER JOIN ClientesContatos AS CC ON C.ClientePK = CC.ClienteFK
INNER JOIN Contatos AS CT ON CC.ContatoFK = CT.ContatoPK;

-- ====================================================================================================
-- 3. Fornecedores com seus endereços | Campos: Nome AS Fornecedor, Logradouro, Numero, Cidade, Estado.
-- ====================================================================================================

-- SELECT * FROM Fornecedores; CAMPOS: FornecedorPK, Nome, CNPJ
-- SELECT * FROM Enderecos; CAMPOS: EnderecoPK, CEP, Logradouro, Bairro, Cidade, Estado
-- SELECT * FROM FornecedoresEnderecos; CAMPOS: FornecedorEnderecoPK, FornecedorFK, EnderecoFK, Numero

SELECT
	F.Nome AS Fornecedor,
	E.Logradouro,
	FE.Numero,
	E.Cidade,
	E.Estado
FROM Fornecedores AS F
INNER JOIN FornecedoresEnderecos AS FE ON F.FornecedorPK = FE.FornecedorFK
INNER JOIN Enderecos AS E ON FE.EnderecoFK = E.EnderecoPK;

-- ==================================================================================================
-- 4. Fornecedores com seus contatos | Campos: Nome AS Fornecedor, ContatoPrincipal, Telefone, Email.
-- ==================================================================================================

-- SELECT * FROM Fornecedores; CAMPOS: FornecedorPK, Nome, CNPJ
-- SELECT * FROM Contatos; CAMPOS: ContatoPK, Telefone, Telefone2, Email, Email2, ContatoPrincipal
-- SELECT * FROM FornecedoresContatos; CAMPOS: FornecedorContatoPK, FornecedorFK, ContatoFK
	
SELECT
	F.Nome AS Fornecedor,
	CT.ContatoPrincipal,
	CT.Telefone,
	CT.Email
FROM Fornecedores AS F
INNER JOIN FornecedoresContatos AS FC ON F.FornecedorPK = FC.FornecedorFK
INNER JOIN Contatos AS CT ON FC.ContatoFK = CT.ContatoPK;

-- ===========================================================================================================
-- 5. Transportadoras com seus endereços | Campos: Nome AS Transportadora, Logradouro, Numero, Cidade, Estado.
-- ===========================================================================================================

-- SELECT * FROM Transportadoras;  CAMPOS: TransportadoraPK, Nome, CNPJ
-- SELECT * FROM Enderecos; CAMPOS: EnderecoPK, CEP, Logradouro, Bairro, Cidade, Estado
-- SELECT * FROM TransportadorasEnderecos; CAMPOS: TransportadoraEnderecoPK, TransportadoraFK, EnderecoFK, Numero

SELECT
	T.Nome AS Transportadora,
	E.Logradouro,
	TE.Numero,
	E.Cidade,
	E.Estado
FROM Transportadoras AS T
INNER JOIN TransportadorasEnderecos AS TE ON T.TransportadoraPK = TE.TransportadoraFK
INNER JOIN Enderecos AS E ON TE.EnderecoFK = E.EnderecoPK;

-- ========================================================================================================
-- 6. Funcionários com seus endereços | Campos: Matricula, Nome AS Funcionario, Logradouro, Numero, Cidade.
-- ========================================================================================================

-- SELECT * FROM Funcionarios; CAMPOS: FuncionarioPK, Matricula, Nome, Cargo, Departamento, Gestor
-- SELECT * FROM Enderecos; CAMPOS: EnderecoPK, CEP, Logradouro, Bairro, Cidade, Estado
-- SELECT * FROM FuncionariosEnderecos; CAMPOS: FuncionarioEnderecoPK, FuncionarioFK, EnderecoFK, Numero

SELECT
	F.Matricula,
	F.Nome AS Funcionario,
	E.Logradouro,
	FE.Numero,
	E.Cidade
FROM Funcionarios AS F
INNER JOIN FuncionariosEnderecos AS FE ON F.FuncionarioPK = FE.FuncionarioFK
INNER JOIN Enderecos AS E ON FE.EnderecoFK = E.EnderecoPK;




-- NÍVEL 2 - PRESERVAÇÃO E AUSÊNCIA (LEFT JOIN)

-- =======================================================================================
-- 7. Todos os clientes, inclusive sem endereço | Campos: ClientePK, Nome, Cidade, Numero.
-- =======================================================================================

-- SELECT * FROM Clientes; CAMPOS: ClientePK, Nome, CNPJ
-- SELECT * FROM Enderecos; CAMPOS: EnderecoPK, CEP, Logradouro, Bairro, Cidade, Estado
-- SELECT * FROM ClientesEnderecos; CAMPOS: ClienteEnderecoPK, ClienteFK, EnderecoFK, Numero

SELECT
	C.ClientePK,
	C.Nome,
	E.Cidade,
	CE.Numero
FROM Clientes AS C
LEFT JOIN ClientesEnderecos AS CE ON C.ClientePK = CE.ClienteFK
LEFT JOIN Enderecos AS E ON CE.EnderecoFK = E.EnderecoPK;

-- ==============================================================================================
-- 8. Clientes sem contato | Campos: ClientePK, Nome (Filtro: WHERE CC.ClienteContatoPK IS NULL).
-- ==============================================================================================

-- SELECT * FROM Clientes; CAMPOS: ClientePK, Nome, CNPJ
-- SELECT * FROM ClientesContatos; CAMPOS: ClienteContatoPK, ClienteFK, ContatoFK

SELECT
	C.ClientePK,
	C.Nome
FROM Clientes AS C
LEFT JOIN ClientesContatos AS CC ON C.ClientePK = CC.ClienteFK
WHERE CC.ClienteContatoPK IS NULL;

-- =======================================================================================================
-- 9. Todos os endereços, inclusive sem cliente | Campos: EnderecoPK, Logradouro, Cidade, Nome AS Cliente.
-- =======================================================================================================

-- SELECT * FROM Clientes; CAMPOS: ClientePK, Nome, CNPJ
-- SELECT * FROM Enderecos; CAMPOS: EnderecoPK, CEP, Logradouro, Bairro, Cidade, Estado
-- SELECT * FROM ClientesEnderecos; CAMPOS: ClienteEnderecoPK, ClienteFK, EnderecoFK, Numero

SELECT
	E.EnderecoPK,
	E.Logradouro,
	E.Cidade,
	C.Nome AS Cliente
FROM Enderecos AS E
LEFT JOIN ClientesEnderecos AS CE ON E.EnderecoPK = CE.EnderecoFK
LEFT JOIN Clientes AS C ON CE.ClienteFK = C.ClientePK;

-- ==================================================================================================================
-- 10. Contatos sem cliente | Campos: ContatoPK, ContatoPrincipal, Email (Filtro: WHERE CC.ClienteContatoPK IS NULL).
-- ==================================================================================================================

-- SELECT * FROM Contatos; CAMPOS: ContatoPK, Telefone, Telefone2, Email, Email2, ContatoPrincipal
-- SELECT * FROM ClientesContatos; CAMPOS: ClienteContatoPK, ClienteFK, ContatoFK

SELECT
	C.ContatoPK,
	C.ContatoPrincipal,
	C.Email
FROM Contatos AS C
LEFT JOIN ClientesContatos AS CC ON C.ContatoPK = CC.ContatoFK
WHERE CC.ClienteContatoPK IS NULL;

-- =====================================================================================================================
-- 11. Funcionários com endereço e contato, preservando os incompletos | Campos: Matricula, Nome, Cidade, Numero, Email.
-- =====================================================================================================================

-- SELECT * FROM Funcionarios; CAMPOS: FuncionarioPK, Matricula, Nome, Cargo, Departamento, Gestor
-- SELECT * FROM Enderecos; CAMPOS: EnderecoPK, CEP, Logradouro, Bairro, Cidade, Estado
-- SELECT * FROM FuncionariosEnderecos; CAMPOS: FuncionarioEnderecoPK, FuncionarioFK, EnderecoFK, Numero 
-- SELECT * FROM FuncionariosContatos; CAMPOS: FuncionarioContatoPK, FuncionarioFK, ContatoFK
-- SELECT * FROM Contatos; CAMPOS: ContatoPK, Telefone, Telefone2, Email, Email2, ContatoPrincipal

SELECT
	F.Matricula,
	F.Nome,
	E.Cidade,
	FE.Numero,
	C.Email
FROM Funcionarios AS F
LEFT JOIN FuncionariosEnderecos AS FE ON F.FuncionarioPK = FE.FuncionarioFK
LEFT JOIN Enderecos AS E ON FE.EnderecoFK = E.EnderecoPK
LEFT JOIN FuncionariosContatos AS FC ON F.FuncionarioPK = FC.FuncionarioFK
LEFT JOIN Contatos AS C ON FC.ContatoFK = C.ContatoPK;

-- Funcionarios -> FuncionariosEnderecos -> Enderecos
-- Funcionarios -> FuncionariosContatos -> Contatos







