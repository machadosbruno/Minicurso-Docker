-- Apaga a base caso necessário

DROP DATABASE IF EXISTS Topicos;

-- Cria a base de dados com o nome de Topicos

CREATE DATABASE IF NOT EXISTS Topicos
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE Topicos;
SET NAMES 'utf8mb4';
SET CHARACTER SET utf8mb4;


-- Cria a tabela Clientes
CREATE TABLE Clientes (
    Id_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
    Endereco VARCHAR(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
    Cidade VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
    Telefone VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci
);

-- Inserir 30 registros fictícios (com acentos corretos)

SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;
INSERT INTO Clientes (Nome, Endereco, Cidade, Telefone) VALUES
('Ana Souza', 'Rua das Flores, 123', 'São Paulo', '(11) 91234-5678'),
('Carlos Pereira', 'Av. Paulista, 456', 'São Paulo', '(11) 99876-5432'),
('Mariana Lima', 'Rua Verde, 789', 'Rio de Janeiro', '(21) 93456-7890'),
('João Silva', 'Rua Azul, 12', 'Belo Horizonte', '(31) 98888-1111'),
('Fernanda Costa', 'Av. Brasil, 55', 'Curitiba', '(41) 97777-2222'),
('Ricardo Gomes', 'Rua das Palmeiras, 88', 'Salvador', '(71) 96666-3333'),
('Juliana Martins', 'Rua Central, 300', 'Fortaleza', '(85) 95555-4444'),
('Pedro Oliveira', 'Av. Atlântica, 1010', 'Rio de Janeiro', '(21) 94444-5555'),
('Camila Rocha', 'Rua Bela Vista, 22', 'São Paulo', '(11) 93333-6666'),
('Thiago Almeida', 'Rua do Sol, 15', 'Recife', '(81) 92222-7777'),
('Luciana Santos', 'Rua Norte, 400', 'Porto Alegre', '(51) 91111-8888'),
('Felipe Barros', 'Av. Getúlio Vargas, 90', 'Manaus', '(92) 98877-9999'),
('Vanessa Ferreira', 'Rua Nova, 11', 'Natal', '(84) 97766-0000'),
('Rafael Cardoso', 'Rua da Praia, 200', 'Florianópolis', '(48) 96655-1111'),
('Patrícia Melo', 'Av. Independência, 77', 'Porto Alegre', '(51) 95544-2222'),
('André Teixeira', 'Rua Rio Branco, 123', 'São Luís', '(98) 94433-3333'),
('Gabriela Castro', 'Rua das Oliveiras, 90', 'Vitória', '(27) 93322-4444'),
('Daniel Moreira', 'Rua do Comércio, 300', 'Campinas', '(19) 92211-5555'),
('Aline Barbosa', 'Rua Santa Clara, 75', 'Niterói', '(21) 91100-6666'),
('Gustavo Ribeiro', 'Av. das Américas, 5000', 'Rio de Janeiro', '(21) 98899-7777'),
('Sabrina Moura', 'Rua Imperial, 60', 'Recife', '(81) 97788-8888'),
('Eduardo Nunes', 'Rua XV de Novembro, 40', 'Curitiba', '(41) 96677-9999'),
('Larissa Dias', 'Rua Goiás, 18', 'Goiânia', '(62) 95566-0000'),
('Marcelo Fonseca', 'Rua Ceará, 27', 'Fortaleza', '(85) 94455-1111'),
('Tatiane Araújo', 'Rua Bahia, 300', 'Salvador', '(71) 93344-2222'),
('Bruno Carvalho', 'Rua Paraná, 12', 'Londrina', '(43) 92233-3333'),
('Isabela Pires', 'Rua Amazonas, 99', 'Manaus', '(92) 91122-4444'),
('Rodrigo Batista', 'Rua Sergipe, 45', 'Belo Horizonte', '(31) 98833-5555'),
('Carolina Mendes', 'Rua Espírito Santo, 80', 'Vitória', '(27) 97744-6666'),
('Lucas Faria', 'Rua Pernambuco, 15', 'Recife', '(81) 96655-7777');

-- Realiza um select para mostrar os dados inseridos 
SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;
SELECT * FROM Clientes;
