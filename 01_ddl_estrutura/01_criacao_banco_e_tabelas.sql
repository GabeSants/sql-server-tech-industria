CREATE DATABASE TechIndustria;
GO

USE TechIndustria;
GO

CREATE TABLE Enderecos (
  EnderecoPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  CEP char(9) NOT NULL,
  Logradouro varchar(150),
  Bairro varchar(150),
  Cidade varchar(150),
  Estado char(2)
)
GO

CREATE TABLE Contatos (
  ContatoPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  Telefone varchar(14) NOT NULL,
  Telefone2 varchar(14),
  Email varchar(150) NOT NULL,
  Email2 varchar(150),
  ContatoPrincipal varchar(150) NOT NULL
)
GO

CREATE TABLE Clientes (
  ClientePK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  Nome varchar(150) NOT NULL,
  CNPJ char(18) UNIQUE NOT NULL
)
GO

CREATE TABLE ClientesEnderecos (
  ClienteEnderecoPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  ClienteFK int NOT NULL,
  EnderecoFK int NOT NULL,
  Numero varchar(6)
)
GO

CREATE TABLE ClientesContatos (
  ClienteConatoPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  ClienteFK int NOT NULL,
  ContatoFK int NOT NULL
)
GO

CREATE TABLE Fornecedores (
  FornecedorPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  Nome varchar(150) NOT NULL,
  CNPJ char(18) NOT NULL
)
GO

CREATE TABLE FornecedoresEnderecos (
  FornecedorEnderecoPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  FornecedorFK int NOT NULL,
  EnderecoFK int NOT NULL,
  Numero varchar(6)
)
GO

CREATE TABLE FornecedoresContatos (
  FornecedorContatoPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  FornecedorFK int NOT NULL,
  ContatoFK int NOT NULL
)
GO

CREATE TABLE Transportadoras (
  TransportadoraPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  Nome varchar(150) NOT NULL,
  CNPJ char(18) NOT NULL
)
GO

CREATE TABLE TransportadorasEnderecos (
  TransportadoraEnderecoPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  TransportadoraFK int NOT NULL,
  EnderecoFK int NOT NULL,
  Numero varchar(6)
)
GO

CREATE TABLE TransportadorasContatos (
  TransportadoraContatoPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  TransportadoraFK int NOT NULL,
  ContatosFK int NOT NULL
)
GO

CREATE TABLE Funcionarios (
  FuncionarioPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  Matricula char(10) UNIQUE NOT NULL,
  Nome varchar(150) NOT NULL,
  Cargo varchar(150),
  Departarmento varchar(100),
  Gestor varchar(150)
)
GO

CREATE TABLE FuncionariosEnderecos (
  FuncionarioEnderecoPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  FuncionarioFK int NOT NULL,
  EnderecoFK int NOT NULL,
  Numero varchar(6)
)
GO

CREATE TABLE FuncionariosContatos (
  FuncionarioContatoPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  FuncionarioFK int NOT NULL,
  ContatosFK int NOT NULL
)
GO

CREATE TABLE Maquinas (
  MaquinaPK int PRIMARY KEY NOT NULL IDENTITY(1, 1),
  Patrimonio varchar(10) UNIQUE NOT NULL,
  NomeMaquina varchar(150) NOT NULL,
  Fabricante varchar(150) NOT NULL,
  TipoMaquina varchar(50) NOT NULL,
  Setor varchar(150) NOT NULL,
  Responsavel varchar(150)
)
GO

