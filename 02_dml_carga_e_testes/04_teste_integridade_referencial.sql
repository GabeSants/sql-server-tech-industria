USE TechIndustria;
GO

-- ===================================================
-- INSERÇÃO DE REGISTROS - Clientes
-- ===================================================
INSERT INTO Clientes (Nome, CNPJ)
VALUES ('Metalúrgica Alfa', '12.345.678/0001-10');
GO

-- ===================================================
-- INSERÇÃO DE REGISTROS - Enderecos
-- ===================================================
INSERT INTO Enderecos (CEP, Logradouro, Bairro, Cidade, Estado)
VALUES ('09090-120', 'Praça IV Centenário', 'Centro', 'Santo André', 'SP');
GO

-- ===================================================
-- CONFERÊNCIA DOS REGISTROS INSERIDOS
-- ===================================================
SELECT * FROM Clientes;
SELECT * FROM Enderecos;
GO

-- ===================================================
-- INSERÇÃO DE REGISTROS - ClientesEnderecos
-- ===================================================
INSERT INTO ClientesEnderecos (ClienteFK, EnderecoFK, Numero)
VALUES (1, 1, '100');
GO

-- ===================================================
-- VALIDAÇÃO DO RELACIONAMENTO
-- ===================================================
SELECT * FROM ClientesEnderecos;
GO

-- ===================================================
-- TESTE DE INTEGRIDADE REFERENCIAL - INSERÇÃO INVÁLIDA
-- ===================================================
INSERT INTO ClientesEnderecos (ClienteFK, EnderecoFK, Numero)
VALUES (999, 999, '100');
GO
-- ===================================================
-- RESULTADO DO TESTE DE INTEGRIDADE REFERENCIAL
-- ===================================================
-- Mensagem 547, Nível 16, Estado 0.
-- Violação da constraint FK_ClientesEnderecos_Clientes.
-- Inserção rejeitada devido à inexistência do ClientePK.

