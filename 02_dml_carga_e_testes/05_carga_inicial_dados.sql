USE TechIndustria;
GO

-- ===================================================
-- CONFERÊNCIA ANTES DA CARGA INICIAL
-- ===================================================
SELECT 'Clientes' AS Tabela, COUNT(*) AS Quantidade FROM Clientes
UNION ALL SELECT 'Fornecedores', COUNT(*) FROM Fornecedores
UNION ALL SELECT 'Transportadoras', COUNT(*) FROM Transportadoras
UNION ALL SELECT 'Funcionarios', COUNT(*) FROM Funcionarios
UNION ALL SELECT 'Maquinas', COUNT(*) FROM Maquinas
UNION ALL SELECT 'Enderecos', COUNT(*) FROM Enderecos
UNION ALL SELECT 'Contatos', COUNT(*) FROM Contatos
UNION ALL SELECT 'ClientesEnderecos', COUNT(*) FROM ClientesEnderecos
UNION ALL SELECT 'ClientesContatos', COUNT(*) FROM ClientesContatos
UNION ALL SELECT 'FornecedoresEnderecos', COUNT(*) FROM FornecedoresEnderecos
UNION ALL SELECT 'FornecedoresContatos', COUNT(*) FROM FornecedoresContatos
UNION ALL SELECT 'TransportadorasEnderecos', COUNT(*) FROM TransportadorasEnderecos
UNION ALL SELECT 'TransportadorasContatos', COUNT(*) FROM TransportadorasContatos
UNION ALL SELECT 'FuncionariosEnderecos', COUNT(*) FROM FuncionariosEnderecos
UNION ALL SELECT 'FuncionariosContatos', COUNT(*) FROM FuncionariosContatos;
GO


-- ===================================================
-- REMOÇÃO DOS REGISTROS DE TESTE
-- ===================================================
DELETE FROM ClientesEnderecos
WHERE ClienteEnderecoPK = 1;

DELETE FROM Clientes
WHERE ClientePK = 1;

DELETE FROM Enderecos
WHERE EnderecoPK = 1;
GO

-- ===================================================
-- REINICIALIZAÇÃO DO IDENTITY
-- ===================================================
DBCC CHECKIDENT ('ClientesEnderecos', RESEED, 0);
DBCC CHECKIDENT ('Clientes', RESEED, 0);
DBCC CHECKIDENT ('Enderecos', RESEED, 0);
GO

-- ===================================================
-- CARGA INICIAL DE DADOS - TECHINDUSTRIA
-- ===================================================

-- Este script pressupõe as tabelas vazias e os relacionamentos já criados.
-- A carga respeita a ordem: tabelas principais, tabelas compartilhadas e associativas.


INSERT INTO Enderecos (CEP, Logradouro, Bairro, Cidade, Estado) VALUES
    (N'09090-120', N'Praça IV Centenário', N'Centro', N'Santo André', N'SP'),
    (N'09020-010', N'Rua Oliveira Lima', N'Centro', N'Santo André', N'SP'),
    (N'09110-410', N'Avenida Dom Pedro I', N'Vila Pires', N'Santo André', N'SP'),
    (N'09710-000', N'Rua Marechal Deodoro', N'Centro', N'São Bernardo do Campo', N'SP'),
    (N'09618-000', N'Avenida Caminho do Mar', N'Rudge Ramos', N'São Bernardo do Campo', N'SP'),
    (N'09910-720', N'Avenida Fábio Eduardo Ramos Esquivel', N'Centro', N'Diadema', N'SP'),
    (N'09310-110', N'Avenida Barão de Mauá', N'Centro', N'Mauá', N'SP'),
    (N'09510-200', N'Rua Amazonas', N'Centro', N'São Caetano do Sul', N'SP'),
    (N'01001-000', N'Praça da Sé', N'Sé', N'São Paulo', N'SP'),
    (N'01310-100', N'Avenida Paulista', N'Bela Vista', N'São Paulo', N'SP'),
    (N'04538-132', N'Avenida Brigadeiro Faria Lima', N'Itaim Bibi', N'São Paulo', N'SP'),
    (N'13010-110', N'Avenida Francisco Glicério', N'Centro', N'Campinas', N'SP'),
    (N'13083-852', N'Rua Roxo Moreira', N'Cidade Universitária', N'Campinas', N'SP'),
    (N'18010-000', N'Rua São Bento', N'Centro', N'Sorocaba', N'SP'),
    (N'13201-000', N'Rua do Rosário', N'Centro', N'Jundiaí', N'SP'),
    (N'07010-020', N'Rua Dom Pedro II', N'Centro', N'Guarulhos', N'SP'),
    (N'13400-100', N'Rua Governador Pedro de Toledo', N'Centro', N'Piracicaba', N'SP'),
    (N'08710-200', N'Rua Doutor Deodato Wertheimer', N'Centro', N'Mogi das Cruzes', N'SP'),
    (N'11013-001', N'Praça Mauá', N'Centro', N'Santos', N'SP'),
    (N'14010-170', N'Rua General Osório', N'Centro', N'Ribeirão Preto', N'SP'),
    (N'12210-080', N'Rua Quinze de Novembro', N'Centro', N'São José dos Campos', N'SP'),
    (N'06016-010', N'Rua Antônio Agú', N'Centro', N'Osasco', N'SP'),
    (N'06401-120', N'Avenida Vinte e Seis de Março', N'Centro', N'Barueri', N'SP'),
    (N'06020-190', N'Avenida dos Autonomistas', N'Centro', N'Osasco', N'SP'),
    (N'13015-100', N'Avenida Orosimbo Maia', N'Vila Itapura', N'Campinas', N'SP'),
    (N'18035-430', N'Avenida Antônio Carlos Comitre', N'Parque Campolim', N'Sorocaba', N'SP'),
    (N'09080-500', N'Avenida Portugal', N'Centro', N'Santo André', N'SP'),
    (N'09750-420', N'Avenida Kennedy', N'Anchieta', N'São Bernardo do Campo', N'SP'),
    (N'09931-190', N'Rua Orense', N'Centro', N'Diadema', N'SP'),
    (N'09520-010', N'Avenida Goiás', N'Centro', N'São Caetano do Sul', N'SP'),
    (N'01311-000', N'Rua Augusta', N'Consolação', N'São Paulo', N'SP'),
    (N'04551-060', N'Rua Funchal', N'Vila Olímpia', N'São Paulo', N'SP'),
    (N'13025-320', N'Avenida Norte-Sul', N'Cambuí', N'Campinas', N'SP'),
    (N'13208-051', N'Avenida Nove de Julho', N'Anhangabaú', N'Jundiaí', N'SP'),
    (N'18110-000', N'Avenida Ipanema', N'Jardim Novo Horizonte', N'Sorocaba', N'SP'),
    (N'07023-070', N'Avenida Tiradentes', N'Centro', N'Guarulhos', N'SP'),
    (N'11060-001', N'Avenida Ana Costa', N'Gonzaga', N'Santos', N'SP'),
    (N'14020-040', N'Avenida Nove de Julho', N'Jardim Sumaré', N'Ribeirão Preto', N'SP'),
    (N'12245-000', N'Avenida São João', N'Jardim Esplanada', N'São José dos Campos', N'SP'),
    (N'08780-000', N'Avenida Voluntário Fernando Pinheiro Franco', N'Centro', N'Mogi das Cruzes', N'SP');
GO

INSERT INTO Contatos (Telefone, Telefone2, Email, Email2, ContatoPrincipal) VALUES
    (N'11 4000-1000', N'11 98000-1000', N'contato1@empresa.com.br', N'financeiro1@empresa.com.br', N'Carlos Ferreira'),
    (N'11 4001-1001', NULL, N'contato2@empresa.com.br', NULL, N'Ana Santos'),
    (N'11 4002-1002', NULL, N'contato3@empresa.com.br', NULL, N'Pedro Mendes'),
    (N'11 4003-1003', N'11 98003-1003', N'contato4@empresa.com.br', NULL, N'João Rocha'),
    (N'11 4004-1004', NULL, N'contato5@empresa.com.br', N'financeiro5@empresa.com.br', N'Lucas Souza'),
    (N'11 4005-1005', NULL, N'contato6@empresa.com.br', NULL, N'Marcos Prado'),
    (N'11 4006-1006', N'11 98006-1006', N'contato7@empresa.com.br', NULL, N'Patrícia Oliveira'),
    (N'11 4007-1007', NULL, N'contato8@empresa.com.br', NULL, N'Fernanda Alves'),
    (N'11 4008-1008', NULL, N'contato9@empresa.com.br', N'financeiro9@empresa.com.br', N'Ricardo Martins'),
    (N'11 4009-1009', N'11 98009-1009', N'contato10@empresa.com.br', NULL, N'Juliana Pereira'),
    (N'11 4010-1010', NULL, N'contato11@empresa.com.br', NULL, N'Daniel Gomes'),
    (N'11 4011-1011', NULL, N'contato12@empresa.com.br', NULL, N'Renata Silva'),
    (N'11 4012-1012', N'11 98012-1012', N'contato13@empresa.com.br', N'financeiro13@empresa.com.br', N'Paulo Costa'),
    (N'11 4013-1013', NULL, N'contato14@empresa.com.br', NULL, N'Camila Lima'),
    (N'11 4014-1014', NULL, N'contato15@empresa.com.br', NULL, N'André Ferreira'),
    (N'11 4015-1015', N'11 98015-1015', N'contato16@empresa.com.br', NULL, N'Larissa Santos'),
    (N'11 4016-1016', NULL, N'contato17@empresa.com.br', N'financeiro17@empresa.com.br', N'Rafael Mendes'),
    (N'11 4017-1017', NULL, N'contato18@empresa.com.br', NULL, N'Bianca Rocha'),
    (N'11 4018-1018', N'11 98018-1018', N'contato19@empresa.com.br', NULL, N'Gustavo Souza'),
    (N'11 4019-1019', NULL, N'contato20@empresa.com.br', NULL, N'Débora Prado'),
    (N'11 4020-1020', NULL, N'contato21@empresa.com.br', N'financeiro21@empresa.com.br', N'Felipe Oliveira'),
    (N'11 4021-1021', N'11 98021-1021', N'contato22@empresa.com.br', NULL, N'Aline Alves'),
    (N'11 4022-1022', NULL, N'contato23@empresa.com.br', NULL, N'Eduardo Martins'),
    (N'11 4023-1023', NULL, N'contato24@empresa.com.br', NULL, N'Mariana Pereira'),
    (N'11 4024-1024', N'11 98024-1024', N'contato25@empresa.com.br', N'financeiro25@empresa.com.br', N'Bruno Gomes'),
    (N'11 4025-1025', NULL, N'contato26@empresa.com.br', NULL, N'Tatiana Silva'),
    (N'11 4026-1026', NULL, N'contato27@empresa.com.br', NULL, N'Rodrigo Costa'),
    (N'11 4027-1027', N'11 98027-1027', N'contato28@empresa.com.br', NULL, N'Vanessa Lima'),
    (N'11 4028-1028', NULL, N'contato29@empresa.com.br', N'financeiro29@empresa.com.br', N'Carlos Ferreira'),
    (N'11 4029-1029', NULL, N'contato30@empresa.com.br', NULL, N'Ana Santos'),
    (N'11 4030-1030', N'11 98030-1030', N'contato31@empresa.com.br', NULL, N'Pedro Mendes'),
    (N'11 4031-1031', NULL, N'contato32@empresa.com.br', NULL, N'João Rocha'),
    (N'11 4032-1032', NULL, N'contato33@empresa.com.br', N'financeiro33@empresa.com.br', N'Lucas Souza'),
    (N'11 4033-1033', N'11 98033-1033', N'contato34@empresa.com.br', NULL, N'Marcos Prado'),
    (N'11 4034-1034', NULL, N'contato35@empresa.com.br', NULL, N'Patrícia Oliveira'),
    (N'11 4035-1035', NULL, N'contato36@empresa.com.br', NULL, N'Fernanda Alves'),
    (N'11 4036-1036', N'11 98036-1036', N'contato37@empresa.com.br', N'financeiro37@empresa.com.br', N'Ricardo Martins'),
    (N'11 4037-1037', NULL, N'contato38@empresa.com.br', NULL, N'Juliana Pereira'),
    (N'11 4038-1038', NULL, N'contato39@empresa.com.br', NULL, N'Daniel Gomes'),
    (N'11 4039-1039', N'11 98039-1039', N'contato40@empresa.com.br', NULL, N'Renata Silva'),
    (N'11 4040-1040', NULL, N'contato41@empresa.com.br', N'financeiro41@empresa.com.br', N'Paulo Costa'),
    (N'11 4041-1041', NULL, N'contato42@empresa.com.br', NULL, N'Camila Lima'),
    (N'11 4042-1042', N'11 98042-1042', N'contato43@empresa.com.br', NULL, N'André Ferreira'),
    (N'11 4043-1043', NULL, N'contato44@empresa.com.br', NULL, N'Larissa Santos'),
    (N'11 4044-1044', NULL, N'contato45@empresa.com.br', N'financeiro45@empresa.com.br', N'Rafael Mendes'),
    (N'11 4045-1045', N'11 98045-1045', N'contato46@empresa.com.br', NULL, N'Bianca Rocha'),
    (N'11 4046-1046', NULL, N'contato47@empresa.com.br', NULL, N'Gustavo Souza'),
    (N'11 4047-1047', NULL, N'contato48@empresa.com.br', NULL, N'Débora Prado'),
    (N'11 4048-1048', N'11 98048-1048', N'contato49@empresa.com.br', N'financeiro49@empresa.com.br', N'Felipe Oliveira'),
    (N'11 4049-1049', NULL, N'contato50@empresa.com.br', NULL, N'Aline Alves'),
    (N'11 4050-1050', NULL, N'contato51@empresa.com.br', NULL, N'Eduardo Martins'),
    (N'11 4051-1051', N'11 98051-1051', N'contato52@empresa.com.br', NULL, N'Mariana Pereira'),
    (N'11 4052-1052', NULL, N'contato53@empresa.com.br', N'financeiro53@empresa.com.br', N'Bruno Gomes'),
    (N'11 4053-1053', NULL, N'contato54@empresa.com.br', NULL, N'Tatiana Silva'),
    (N'11 4054-1054', N'11 98054-1054', N'contato55@empresa.com.br', NULL, N'Rodrigo Costa'),
    (N'11 4055-1055', NULL, N'contato56@empresa.com.br', NULL, N'Vanessa Lima'),
    (N'11 4056-1056', NULL, N'contato57@empresa.com.br', N'financeiro57@empresa.com.br', N'Carlos Ferreira'),
    (N'11 4057-1057', N'11 98057-1057', N'contato58@empresa.com.br', NULL, N'Ana Santos'),
    (N'11 4058-1058', NULL, N'contato59@empresa.com.br', NULL, N'Pedro Mendes'),
    (N'11 4059-1059', NULL, N'contato60@empresa.com.br', NULL, N'João Rocha'),
    (N'11 4060-1060', N'11 98060-1060', N'contato61@empresa.com.br', N'financeiro61@empresa.com.br', N'Lucas Souza'),
    (N'11 4061-1061', NULL, N'contato62@empresa.com.br', NULL, N'Marcos Prado'),
    (N'11 4062-1062', NULL, N'contato63@empresa.com.br', NULL, N'Patrícia Oliveira'),
    (N'11 4063-1063', N'11 98063-1063', N'contato64@empresa.com.br', NULL, N'Fernanda Alves'),
    (N'11 4064-1064', NULL, N'contato65@empresa.com.br', N'financeiro65@empresa.com.br', N'Ricardo Martins'),
    (N'11 4065-1065', NULL, N'contato66@empresa.com.br', NULL, N'Juliana Pereira'),
    (N'11 4066-1066', N'11 98066-1066', N'contato67@empresa.com.br', NULL, N'Daniel Gomes'),
    (N'11 4067-1067', NULL, N'contato68@empresa.com.br', NULL, N'Renata Silva'),
    (N'11 4068-1068', NULL, N'contato69@empresa.com.br', N'financeiro69@empresa.com.br', N'Paulo Costa'),
    (N'11 4069-1069', N'11 98069-1069', N'contato70@empresa.com.br', NULL, N'Camila Lima');
GO

INSERT INTO Clientes (Nome, CNPJ) VALUES
    (N'Metalúrgica Alfa', N'12.345.678/0001-10'),
    (N'Comercial Beta', N'22.333.444/0001-20'),
    (N'Indústria Gama', N'33.444.555/0001-30'),
    (N'Delta Serviços', N'44.555.666/0001-40'),
    (N'Oficina Epsilon', N'55.666.777/0001-50'),
    (N'Zeta Automação', N'66.777.888/0001-60'),
    (N'Lambda Industrial', N'77.888.999/0001-70'),
    (N'Omega Equipamentos', N'88.999.000/0001-80'),
    (N'Kappa Máquinas', N'99.111.222/0001-90'),
    (N'Sigma Industrial', N'11.222.333/0001-15'),
    (N'TechNova Sistemas', N'21.333.444/0001-25'),
    (N'Hórus Tecnologia', N'31.444.555/0001-35'),
    (N'Atlas Sistemas', N'41.555.666/0001-45'),
    (N'Phoenix Solutions', N'51.666.777/0001-55'),
    (N'Mercury Tech', N'61.777.888/0001-65'),
    (N'Vetor Automação', N'71.888.999/0001-75'),
    (N'Inova Controle', N'81.999.000/0001-85'),
    (N'Prime Industrial', N'91.000.111/0001-95'),
    (N'Nexus Engenharia', N'10.111.222/0001-05'),
    (N'Orbital Tecnologia', N'20.222.333/0001-16'),
    (N'Plena Usinagem', N'30.333.444/0001-26'),
    (N'Rota Industrial', N'40.444.555/0001-36'),
    (N'Unitec Serviços', N'50.555.666/0001-46'),
    (N'Brasil Robótica', N'60.666.777/0001-56'),
    (N'Matriz Componentes', N'70.777.888/0001-66'),
    (N'Vale Automação', N'80.888.999/0001-76'),
    (N'Connect Sistemas', N'90.999.000/0001-86'),
    (N'Ideal Ferramentas', N'13.246.810/0001-12'),
    (N'Ponto CNC', N'24.680.135/0001-24'),
    (N'SulTech Equipamentos', N'35.791.246/0001-35');
GO

INSERT INTO Fornecedores (Nome, CNPJ) VALUES
    (N'Aço Forte', N'10.111.111/0001-01'),
    (N'Cabos Brasil', N'20.222.222/0001-02'),
    (N'Rolamentos MX', N'30.333.333/0001-03'),
    (N'Metal Sul', N'40.444.444/0001-04'),
    (N'Fixadores União', N'50.555.555/0001-05'),
    (N'Plásticos Ideal', N'60.666.666/0001-06'),
    (N'Eletrônica Prime', N'70.777.777/0001-07'),
    (N'Sensores Pro', N'80.888.888/0001-08'),
    (N'Conectores BR', N'90.999.999/0001-09'),
    (N'Motores Delta', N'11.111.222/0001-10'),
    (N'Pneumática Alfa', N'22.222.333/0001-20'),
    (N'Parafusos Ideal', N'33.333.444/0001-30'),
    (N'Correias XP', N'44.444.555/0001-40'),
    (N'Hidráulica Central', N'55.555.666/0001-50'),
    (N'Tintas Técnicas', N'66.666.777/0001-60'),
    (N'Ferramentas ABC', N'77.777.888/0001-70'),
    (N'Componentes Sigma', N'88.888.999/0001-80'),
    (N'Embalagens Forte', N'99.999.000/0001-90'),
    (N'Óleos Industriais', N'15.151.515/0001-15'),
    (N'EPI Segurança', N'25.252.525/0001-25');
GO

INSERT INTO Transportadoras (Nome, CNPJ) VALUES
    (N'Rápido Sul', N'01.111.111/0001-01'),
    (N'Cargas Brasil', N'02.222.222/0001-02'),
    (N'Expresso Litoral', N'03.333.333/0001-03'),
    (N'Norte Transportes', N'04.444.444/0001-04'),
    (N'Via Cargo', N'05.555.555/0001-05'),
    (N'ABC Logística', N'06.666.666/0001-06'),
    (N'Mercúrio Express', N'07.777.777/0001-07'),
    (N'Rodonaves Industrial', N'08.888.888/0001-08'),
    (N'Fast Cargo', N'09.999.999/0001-09'),
    (N'LogMais', N'10.101.101/0001-10'),
    (N'TransVale', N'11.202.202/0001-11'),
    (N'Sul Express', N'12.303.303/0001-12');
GO

INSERT INTO Funcionarios (Matricula, Nome, Cargo, Departamento, Gestor) VALUES
    (N'0000001001', N'Carlos Silva', N'Vendedor', N'Comercial', N'Fernanda Rocha'),
    (N'0000001002', N'Ana Costa', N'Comprador', N'Compras', N'Paulo Martins'),
    (N'0000001003', N'Pedro Lima', N'Operador CNC', N'Produção', N'Ricardo Souza'),
    (N'0000001004', N'João Ferreira', N'Analista Financeiro', N'Financeiro', N'Daniela Costa'),
    (N'0000001005', N'Lucas Santos', N'Analista de RH', N'RH', N'Juliana Prado'),
    (N'0000001006', N'Marcos Mendes', N'Técnico de Manutenção', N'Manutenção', N'Eduardo Gomes'),
    (N'0000001007', N'Patrícia Rocha', N'Analista de TI', N'TI', N'José Oliveira'),
    (N'0000001008', N'Fernanda Souza', N'Vendedor', N'Comercial', N'Fernanda Rocha'),
    (N'0000001009', N'Ricardo Prado', N'Comprador', N'Compras', N'Paulo Martins'),
    (N'0000001010', N'Juliana Oliveira', N'Operador CNC', N'Produção', N'Ricardo Souza'),
    (N'0000001011', N'Daniel Alves', N'Analista Financeiro', N'Financeiro', N'Daniela Costa'),
    (N'0000001012', N'Renata Martins', N'Analista de RH', N'RH', N'Juliana Prado'),
    (N'0000001013', N'Paulo Pereira', N'Técnico de Manutenção', N'Manutenção', N'Eduardo Gomes'),
    (N'0000001014', N'Camila Gomes', N'Analista de TI', N'TI', N'José Oliveira'),
    (N'0000001015', N'André Silva', N'Vendedor', N'Comercial', N'Fernanda Rocha'),
    (N'0000001016', N'Larissa Costa', N'Comprador', N'Compras', N'Paulo Martins'),
    (N'0000001017', N'Rafael Lima', N'Operador CNC', N'Produção', N'Ricardo Souza'),
    (N'0000001018', N'Bianca Ferreira', N'Analista Financeiro', N'Financeiro', N'Daniela Costa'),
    (N'0000001019', N'Gustavo Santos', N'Analista de RH', N'RH', N'Juliana Prado'),
    (N'0000001020', N'Débora Mendes', N'Técnico de Manutenção', N'Manutenção', N'Eduardo Gomes'),
    (N'0000001021', N'Felipe Rocha', N'Analista de TI', N'TI', N'José Oliveira'),
    (N'0000001022', N'Aline Souza', N'Vendedor', N'Comercial', N'Fernanda Rocha'),
    (N'0000001023', N'Eduardo Prado', N'Comprador', N'Compras', N'Paulo Martins'),
    (N'0000001024', N'Mariana Oliveira', N'Operador CNC', N'Produção', N'Ricardo Souza'),
    (N'0000001025', N'Bruno Alves', N'Analista Financeiro', N'Financeiro', N'Daniela Costa'),
    (N'0000001026', N'Tatiana Martins', N'Analista de RH', N'RH', N'Juliana Prado'),
    (N'0000001027', N'Rodrigo Pereira', N'Técnico de Manutenção', N'Manutenção', N'Eduardo Gomes'),
    (N'0000001028', N'Vanessa Gomes', N'Analista de TI', N'TI', N'José Oliveira');
GO

INSERT INTO Maquinas (Patrimonio, NomeMaquina, Fabricante, TipoMaquina, Setor, Responsavel) VALUES
    (N'M0001', N'Centro CNC 01', N'Romi', N'CNC', N'Produção', NULL),
    (N'M0002', N'Corte Laser 02', N'Trumpf', N'Laser', N'Produção', N'Ana Costa'),
    (N'M0003', N'Prensa Hidráulica 03', N'Hidromec', N'Prensa', N'Produção', N'Pedro Lima'),
    (N'M0004', N'Torno CNC 04', N'Romi', N'Torno', N'Produção', N'João Ferreira'),
    (N'M0005', N'Compressor 05', N'Schulz', N'Compressor', N'Manutenção', N'Lucas Santos'),
    (N'M0006', N'Servidor 06', N'Dell', N'Servidor', N'TI', NULL),
    (N'M0007', N'Notebook 07', N'Lenovo', N'Notebook', N'Administrativo', N'Patrícia Rocha'),
    (N'M0008', N'Centro CNC 08', N'Romi', N'CNC', N'Produção', N'Fernanda Souza'),
    (N'M0009', N'Corte Laser 09', N'Trumpf', N'Laser', N'Produção', N'Ricardo Prado'),
    (N'M0010', N'Prensa Hidráulica 10', N'Hidromec', N'Prensa', N'Produção', N'Juliana Oliveira'),
    (N'M0011', N'Torno CNC 11', N'Romi', N'Torno', N'Produção', NULL),
    (N'M0012', N'Compressor 12', N'Schulz', N'Compressor', N'Manutenção', N'Renata Martins'),
    (N'M0013', N'Servidor 13', N'Dell', N'Servidor', N'TI', N'Paulo Pereira'),
    (N'M0014', N'Notebook 14', N'Lenovo', N'Notebook', N'Administrativo', N'Camila Gomes'),
    (N'M0015', N'Centro CNC 15', N'Romi', N'CNC', N'Produção', N'André Silva'),
    (N'M0016', N'Corte Laser 16', N'Trumpf', N'Laser', N'Produção', NULL),
    (N'M0017', N'Prensa Hidráulica 17', N'Hidromec', N'Prensa', N'Produção', N'Rafael Lima'),
    (N'M0018', N'Torno CNC 18', N'Romi', N'Torno', N'Produção', N'Bianca Ferreira'),
    (N'M0019', N'Compressor 19', N'Schulz', N'Compressor', N'Manutenção', N'Gustavo Santos'),
    (N'M0020', N'Servidor 20', N'Dell', N'Servidor', N'TI', N'Débora Mendes'),
    (N'M0021', N'Notebook 21', N'Lenovo', N'Notebook', N'Administrativo', NULL),
    (N'M0022', N'Centro CNC 22', N'Romi', N'CNC', N'Produção', N'Aline Souza'),
    (N'M0023', N'Corte Laser 23', N'Trumpf', N'Laser', N'Produção', N'Eduardo Prado'),
    (N'M0024', N'Prensa Hidráulica 24', N'Hidromec', N'Prensa', N'Produção', N'Mariana Oliveira');
GO

INSERT INTO ClientesEnderecos (ClienteFK, EnderecoFK, Numero) VALUES

    (1, 1, '107'),
    (2, 2, '114'),
    (3, 3, '121'),
    (4, 4, '128'),
    (5, 5, '135'),
    (6, 6, '142'),
    (7, 7, '149'),
    (8, 8, '156'),
    (9, 9, '163'),
    (10, 10, '170'),
    (11, 11, '177'),
    (12, 12, '184'),
    (13, 13, '191'),
    (14, 14, '198'),
    (15, 15, '205'),
    (16, 16, '212'),
    (17, 17, '219'),
    (18, 18, '226'),
    (19, 19, '233'),
    (20, 20, '240'),
    (21, 21, '247'),
    (22, 22, '254'),
    (23, 23, '261'),
    (24, 24, '268'),
    (25, 25, '275'),
    (26, 26, '282'),
    (27, 27, '289'),
    (28, 28, '296'),
    (29, 29, '303'),
    (30, 30, '310'),
    (1, 32, '501'),
    (2, 33, '502'),
    (3, 34, '503'),
    (4, 35, '504'),
    (5, 36, '505'),
    (6, 37, '506'),
    (7, 38, '507'),
    (8, 39, '508'),
    (9, 40, '509'),
    (10, 31, '510');
GO

INSERT INTO ClientesContatos (ClienteFK, ContatoFK) VALUES

    (1, 1),
    (2, 2),
    (3, 3),
    (4, 4),
    (5, 5),
    (6, 6),
    (7, 7),
    (8, 8),
    (9, 9),
    (10, 10),
    (11, 11),
    (12, 12),
    (13, 13),
    (14, 14),
    (15, 15),
    (16, 16),
    (17, 17),
    (18, 18),
    (19, 19),
    (20, 20),
    (21, 21),
    (22, 22),
    (23, 23),
    (24, 24),
    (25, 25),
    (26, 26),
    (27, 27),
    (28, 28),
    (29, 29),
    (30, 30),
    (1, 41),
    (2, 42),
    (3, 43),
    (4, 44),
    (5, 45),
    (6, 46),
    (7, 47),
    (8, 48),
    (9, 49),
    (10, 50);
GO

INSERT INTO FornecedoresEnderecos (FornecedorFK, EnderecoFK, Numero) VALUES

    (1, 11, '205'),
    (2, 12, '210'),
    (3, 13, '215'),
    (4, 14, '220'),
    (5, 15, '225'),
    (6, 16, '230'),
    (7, 17, '235'),
    (8, 18, '240'),
    (9, 19, '245'),
    (10, 20, '250'),
    (11, 21, '255'),
    (12, 22, '260'),
    (13, 23, '265'),
    (14, 24, '270'),
    (15, 25, '275'),
    (16, 26, '280'),
    (17, 27, '285'),
    (18, 28, '290'),
    (19, 29, '295'),
    (20, 30, '300');
GO

INSERT INTO FornecedoresContatos (FornecedorFK, ContatoFK) VALUES

    (1, 31),
    (2, 32),
    (3, 33),
    (4, 34),
    (5, 35),
    (6, 36),
    (7, 37),
    (8, 38),
    (9, 39),
    (10, 40),
    (11, 41),
    (12, 42),
    (13, 43),
    (14, 44),
    (15, 45),
    (16, 46),
    (17, 47),
    (18, 48),
    (19, 49),
    (20, 50);
GO

INSERT INTO TransportadorasEnderecos (TransportadoraFK, EnderecoFK, Numero) VALUES

    (1, 21, '60'),
    (2, 22, '70'),
    (3, 23, '80'),
    (4, 24, '90'),
    (5, 25, '100'),
    (6, 26, '110'),
    (7, 27, '120'),
    (8, 28, '130'),
    (9, 29, '140'),
    (10, 30, '150'),
    (11, 31, '160'),
    (12, 32, '170');
GO

INSERT INTO TransportadorasContatos (TransportadoraFK, ContatoFK) VALUES

    (1, 51),
    (2, 52),
    (3, 53),
    (4, 54),
    (5, 55),
    (6, 56),
    (7, 57),
    (8, 58),
    (9, 59),
    (10, 60),
    (11, 61),
    (12, 62);
GO

INSERT INTO FuncionariosEnderecos (FuncionarioFK, EnderecoFK, Numero) VALUES

    (1, 6, '13'),
    (2, 7, '16'),
    (3, 8, '19'),
    (4, 9, '22'),
    (5, 10, '25'),
    (6, 11, '28'),
    (7, 12, '31'),
    (8, 13, '34'),
    (9, 14, '37'),
    (10, 15, '40'),
    (11, 16, '43'),
    (12, 17, '46'),
    (13, 18, '49'),
    (14, 19, '52'),
    (15, 20, '55'),
    (16, 21, '58'),
    (17, 22, '61'),
    (18, 23, '64'),
    (19, 24, '67'),
    (20, 25, '70'),
    (21, 26, '73'),
    (22, 27, '76'),
    (23, 28, '79'),
    (24, 29, '82'),
    (25, 30, '85'),
    (26, 31, '88'),
    (27, 32, '91'),
    (28, 33, '94');
GO

INSERT INTO FuncionariosContatos (FuncionarioFK, ContatoFK) VALUES

    (1, 9),
    (2, 10),
    (3, 11),
    (4, 12),
    (5, 13),
    (6, 14),
    (7, 15),
    (8, 16),
    (9, 17),
    (10, 18),
    (11, 19),
    (12, 20),
    (13, 21),
    (14, 22),
    (15, 23),
    (16, 24),
    (17, 25),
    (18, 26),
    (19, 27),
    (20, 28),
    (21, 29),
    (22, 30),
    (23, 31),
    (24, 32),
    (25, 33),
    (26, 34),
    (27, 35),
    (28, 36);
GO


-- Validação da carga
SELECT 'Clientes' AS Tabela, COUNT(*) AS Quantidade FROM Clientes
UNION ALL SELECT 'Fornecedores', COUNT(*) FROM Fornecedores
UNION ALL SELECT 'Transportadoras', COUNT(*) FROM Transportadoras
UNION ALL SELECT 'Funcionarios', COUNT(*) FROM Funcionarios
UNION ALL SELECT 'Maquinas', COUNT(*) FROM Maquinas
UNION ALL SELECT 'Enderecos', COUNT(*) FROM Enderecos
UNION ALL SELECT 'Contatos', COUNT(*) FROM Contatos;
GO
