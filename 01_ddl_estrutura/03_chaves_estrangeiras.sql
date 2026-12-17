USE TechIndustria;

-- ===================================================
-- CONFERÊNCIA DE REGISTROS - TABELAS ASSOCIATIVAS
-- ===================================================
SELECT * FROM ClientesEnderecos;
SELECT * FROM ClientesContatos;

SELECT * FROM FornecedoresEnderecos;
SELECT * FROM FornecedoresContatos;

SELECT * FROM TransportadorasEnderecos;
SELECT * FROM TransportadorasContatos;

SELECT * FROM FuncionariosEnderecos;
SELECT * FROM FuncionariosContatos;
GO



-- ===================================================
-- INTEGRIDADE REFERENCIAL - ClientesEnderecos
-- ===================================================
ALTER TABLE ClientesEnderecos
ADD CONSTRAINT FK_ClientesEnderecos_Clientes
    FOREIGN KEY (ClienteFK)
    REFERENCES Clientes (ClientePK);
GO

ALTER TABLE ClientesEnderecos
ADD CONSTRAINT FK_ClientesEnderecos_Enderecos
    FOREIGN KEY (EnderecoFK)
    REFERENCES Enderecos (EnderecoPK);
GO

-- ===================================================
-- INTEGRIDADE REFERENCIAL - ClientesContatos
-- ===================================================
ALTER TABLE ClientesContatos
ADD CONSTRAINT FK_ClientesContatos_Clientes
    FOREIGN KEY (ClienteFK)
    REFERENCES Clientes (ClientePK);
GO

ALTER TABLE ClientesContatos
ADD CONSTRAINT FK_ClientesContatos_Contatos
    FOREIGN KEY (ContatoFK)
    REFERENCES Contatos (ContatoPK);
GO

-- ===================================================
-- INTEGRIDADE REFERENCIAL - FornecedoresEnderecos
-- ===================================================
ALTER TABLE FornecedoresEnderecos
ADD CONSTRAINT FK_FornecedoresEnderecos_Fornecedores
    FOREIGN KEY (FornecedorFK)
    REFERENCES Fornecedores (FornecedorPK);
GO

ALTER TABLE FornecedoresEnderecos
ADD CONSTRAINT FK_FornecedoresEnderecos_Enderecos
    FOREIGN KEY (EnderecoFK)
    REFERENCES Enderecos (EnderecoPK);
GO

-- ===================================================
-- INTEGRIDADE REFERENCIAL - FornecedoresContatos
-- ===================================================
ALTER TABLE FornecedoresContatos
ADD CONSTRAINT FK_FornecedoresContatos_Fornecedores
    FOREIGN KEY (FornecedorFK)
    REFERENCES Fornecedores (FornecedorPK);
GO

ALTER TABLE FornecedoresContatos
ADD CONSTRAINT FK_FornecedoresContatos_Contatos
    FOREIGN KEY (ContatoFK)
    REFERENCES Contatos (ContatoPK);
GO

-- ===================================================
-- INTEGRIDADE REFERENCIAL - TransportadorasEnderecos
-- ===================================================
ALTER TABLE TransportadorasEnderecos
ADD CONSTRAINT FK_TransportadorasEnderecos_Transportadoras
    FOREIGN KEY (TransportadoraFK)
    REFERENCES Transportadoras (TransportadoraPK);
GO

ALTER TABLE TransportadorasEnderecos
ADD CONSTRAINT FK_TransportadorasEnderecos_Enderecos
    FOREIGN KEY (EnderecoFK)
    REFERENCES Enderecos (EnderecoPK);
GO

-- ===================================================
-- INTEGRIDADE REFERENCIAL - TransportadorasContatos
-- ===================================================
ALTER TABLE TransportadorasContatos
ADD CONSTRAINT FK_TransportadorasContatos_Transportadoras
    FOREIGN KEY (TransportadoraFK)
    REFERENCES Transportadoras (TransportadoraPK);
GO

ALTER TABLE TransportadorasContatos
ADD CONSTRAINT FK_TransportadorasContatos_Contatos
    FOREIGN KEY (ContatoFK)
    REFERENCES Contatos (ContatoPK);
GO

-- ===================================================
-- INTEGRIDADE REFERENCIAL - FuncionariosEnderecos
-- ===================================================
ALTER TABLE FuncionariosEnderecos
ADD CONSTRAINT FK_FuncionariosEnderecos_Funcionarios
    FOREIGN KEY (FuncionarioFK)
    REFERENCES Funcionarios (FuncionarioPK);
GO

ALTER TABLE FuncionariosEnderecos
ADD CONSTRAINT FK_FuncionariosEnderecos_Enderecos
    FOREIGN KEY (EnderecoFK)
    REFERENCES Enderecos (EnderecoPK);
GO

-- ===================================================
-- INTEGRIDADE REFERENCIAL - FuncionariosContatos
-- ===================================================
ALTER TABLE FuncionariosContatos
ADD CONSTRAINT FK_FuncionariosContatos_Funcionarios
    FOREIGN KEY (FuncionarioFK)
    REFERENCES Funcionarios (FuncionarioPK);
GO

ALTER TABLE FuncionariosContatos
ADD CONSTRAINT FK_FuncionariosContatos_Contatos
    FOREIGN KEY (ContatoFK)
    REFERENCES Contatos (ContatoPK);
GO

-- ===================================================
-- VALIDAÇÃO DAS CHAVES ESTRANGEIRAS
-- ===================================================
SELECT
    fk.name AS Restricao,
    OBJECT_NAME(fk.parent_object_id) AS TabelaFilha,
    OBJECT_NAME(fk.referenced_object_id) AS TabelaReferenciada
FROM sys.foreign_keys AS fk
ORDER BY TabelaFilha, Restricao;
GO
-- ===================================================
-- ATIVIDADE INDIVIDUAL - INTEGRIDADE REFERENCIAL
-- ===================================================
-- Antes do ALTER TABLE, ClienteFK era apenas uma coluna
-- do tipo INT, sem uma restrição de chave estrangeira.
-- Após a criação da FOREIGN KEY, o SQL Server passou
-- a garantir que o valor informado em ClienteFK exista
-- na coluna ClientePK da tabela Clientes.