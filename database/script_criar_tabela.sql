-- Script SQL para criar a tabela de produtos com todos os campos necessários
-- Execute este script no seu banco de dados MySQL
CREATE DATABASE IF NOT EXISTS empresas;

USE empresas;

-- Criar tabela de produtos se não existir
CREATE TABLE IF NOT EXISTS produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10,2) NOT NULL,
    categoria VARCHAR(100),
    marca VARCHAR(100),
    codigo_barras VARCHAR(50),
    peso DECIMAL(8,3),
    dimensoes VARCHAR(100),
    fornecedor VARCHAR(255),
    data_validade DATE,
    status ENUM('ATIVO', 'INATIVO', 'DESCONTINUADO') DEFAULT 'ATIVO',
    estoque_minimo INT DEFAULT 0,
    quantidade_estoque INT DEFAULT 0,
    data_cadastro DATE DEFAULT (CURRENT_DATE),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Inserir alguns dados de exemplo
INSERT INTO produtos (nome, descricao, preco, categoria, marca, codigo_barras, peso, dimensoes, fornecedor, data_validade, status, estoque_minimo, quantidade_estoque) VALUES
('Smartphone Samsung Galaxy S24', 'Smartphone Android com tela de 6.2 polegadas, 128GB de armazenamento', 1299.99, 'Eletrônicos', 'Samsung', '7891234567890', 0.168, '15.5x7.0x0.8 cm', 'Samsung Brasil', '2026-12-31', 'ATIVO', 5, 25),
('Notebook Dell Inspiron 15', 'Notebook Intel Core i5, 8GB RAM, SSD 256GB', 2499.99, 'Eletrônicos', 'Dell', '7891234567891', 1.8, '35.8x24.2x1.9 cm', 'Dell Brasil', '2027-06-30', 'ATIVO', 3, 12),
('Camiseta Polo Masculina', 'Camiseta polo 100% algodão, disponível em várias cores', 89.90, 'Roupas', 'Lacoste', '7891234567892', 0.2, 'Tamanho M', 'Lacoste Store', NULL, 'ATIVO', 10, 50),
('Tênis Nike Air Max', 'Tênis esportivo com tecnologia Air Max', 399.99, 'Esportes', 'Nike', '7891234567893', 0.3, 'Tamanho 42', 'Nike Brasil', NULL, 'ATIVO', 8, 30),
('Livro Java 24 Completo', 'Livro sobre programação Java versão 24', 79.90, 'Livros', 'Editora Tech', '9781234567890', 0.5, '23x16x3 cm', 'Editora Tech', NULL, 'ATIVO', 5, 20),
('Cafeteira Elétrica', 'Cafeteira elétrica com timer e função keep warm', 159.90, 'Casa e Jardim', 'Philips', '7891234567894', 1.2, '25x20x30 cm', 'Philips Brasil', '2026-03-15', 'ATIVO', 3, 8),
('Suplemento Whey Protein', 'Proteína em pó sabor chocolate, 1kg', 89.90, 'Saúde', 'Growth', '7891234567895', 1.0, 'Embalagem 1kg', 'Growth Supplements', '2025-12-31', 'ATIVO', 5, 15),
('Óleo de Motor 5W30', 'Óleo sintético para motor, 4L', 45.90, 'Automotivo', 'Castrol', '7891234567896', 3.5, 'Garrafa 4L', 'Castrol Brasil', '2027-01-31', 'ATIVO', 10, 25),
('Mouse Gamer RGB', 'Mouse gamer com iluminação RGB e 6 botões', 129.90, 'Eletrônicos', 'Logitech', '7891234567897', 0.1, '12x6x4 cm', 'Logitech Brasil', NULL, 'ATIVO', 5, 18),
('Mesa de Escritório', 'Mesa de escritório em MDF, 120x60cm', 299.90, 'Casa e Jardim', 'Tok&Stok', '7891234567898', 15.0, '120x60x75 cm', 'Tok&Stok', NULL, 'ATIVO', 2, 6);

-- Verificar se os dados foram inseridos
SELECT COUNT(*) as total_produtos FROM produtos;

-- Mostrar alguns produtos para verificação
SELECT id, nome, categoria, preco, quantidade_estoque, status FROM produtos LIMIT 5;
