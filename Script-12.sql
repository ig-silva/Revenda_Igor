CREATE DATABASE db_revenda_Igor;

CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    data_cadastro DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(10) NOT NULL DEFAULT 'ativo'
        CHECK (status IN ('ativo','inativo'))
);


CREATE TABLE fornecedores (
    id_fornecedor SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj CHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    cidade VARCHAR(100),
    estado CHAR(2) NOT NULL
);


CREATE TABLE produtos (
    id_produto SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100),
    preco NUMERIC(10,2) NOT NULL CHECK (preco > 0),
    estoque INT DEFAULT 0 CHECK (estoque >= 0),
    id_fornecedor INT NOT NULL,
    FOREIGN KEY (id_fornecedor) REFERENCES fornecedores(id_fornecedor)
);


CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    data_pedido DATE NOT NULL DEFAULT CURRENT_DATE,
    valor_total NUMERIC(10,2) DEFAULT 0,
    status VARCHAR(10) NOT NULL DEFAULT 'aberto'
        CHECK (status IN ('aberto','pago','cancelado')),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);


CREATE TABLE pedidos_produtos (
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario NUMERIC(10,2) NOT NULL CHECK (preco_unitario > 0),
    PRIMARY KEY (id_pedido, id_produto),
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);


CREATE TABLE pagamentos (
    id_pagamento SERIAL PRIMARY KEY,
    id_pedido INT NOT NULL,
    data_pagamento DATE NOT NULL,
    valor_pago NUMERIC(10,2) NOT NULL CHECK (valor_pago > 0),
    metodo VARCHAR(10) NOT NULL
        CHECK (metodo IN ('cartao','pix','boleto')),
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
);

INSERT INTO clientes (nome, email, telefone) VALUES
('Ana Souza','ana@email.com','11999990001'),
('Carlos Lima','carlos@email.com','11999990002'),
('Mariana Oliveira','mariana@email.com','11999990003'),
('João Silva','joao@email.com','11999990004'),
('Fernanda Costa','fernanda@email.com','11999990005'),
('Pedro Santos','pedro@email.com','11999990006'),
('Juliana Alves','juliana@email.com','11999990007'),
('Rafael Martins','rafael@email.com','11999990008'),
('Beatriz Rocha','beatriz@email.com','11999990009'),
('Lucas Mendes','lucas@email.com','11999990010');

INSERT INTO fornecedores (nome, cnpj, telefone, cidade, estado) VALUES
('Livros SP','12345678000101','1133334444','São Paulo','SP'),
('Editoras RJ','12345678000102','2133334444','Rio de Janeiro','RJ'),
('Sebo Central','12345678000103','3133334444','Belo Horizonte','MG'),
('BookHouse','12345678000104','4133334444','Curitiba','PR'),
('Literatus','12345678000105','5133334444','Porto Alegre','RS'),
('Mundo dos Livros','12345678000106','6133334444','Brasília','DF'),
('Sebo Cultural','12345678000107','8133334444','Recife','PE'),
('Letras Vivas','12345678000108','7133334444','Salvador','BA'),
('Editora Sul','12345678000109','4833334444','Florianópolis','SC'),
('Books Manaus','12345678000110','9233334444','Manaus','AM');

INSERT INTO produtos (titulo, autor, preco, estoque, id_fornecedor) VALUES
('Dom Casmurro','Machado de Assis',25.00,50,1),
('O Cortiço','Aluísio Azevedo',20.00,30,2),
('Memórias Póstumas de Brás Cubas','Machado de Assis',22.00,40,3),
('Capitães da Areia','Jorge Amado',18.00,20,4),
('A Hora da Estrela','Clarice Lispector',28.00,25,5),
('Grande Sertão: Veredas','Guimarães Rosa',35.00,15,6),
('Iracema','José de Alencar',15.00,50,7),
('Vidas Secas','Graciliano Ramos',27.00,30,8),
('Quincas Borba','Machado de Assis',24.00,20,9),
('O Guarani','José de Alencar',19.00,25,10);

INSERT INTO pedidos (id_cliente, valor_total, status) VALUES
(1,50.00,'pago'),
(2,40.00,'pago'),
(3,35.00,'aberto'),
(4,28.00,'pago'),
(5,27.00,'pago'),
(6,18.00,'cancelado'),
(7,60.00,'pago'),
(8,35.00,'aberto'),
(9,24.00,'pago'),
(10,45.00,'pago');

INSERT INTO pedidos_produtos (id_pedido,id_produto,quantidade,preco_unitario) VALUES
(1,1,2,25.00),
(2,2,2,20.00),
(3,3,1,35.00),
(4,5,1,28.00),
(5,8,1,27.00),
(6,4,1,18.00),
(7,6,2,30.00),
(8,7,1,15.00),
(9,9,1,24.00),
(10,10,3,15.00);

INSERT INTO pagamentos (id_pedido, data_pagamento, valor_pago, metodo) VALUES
(1,'2025-01-10',50.00,'cartao'),
(2,'2025-01-11',40.00,'pix'),
(4,'2025-01-12',28.00,'boleto'),
(5,'2025-01-13',27.00,'pix'),
(7,'2025-01-14',60.00,'cartao'),
(9,'2025-01-15',24.00,'pix'),
(10,'2025-01-16',45.00,'cartao'),
(1,'2025-01-17',50.00,'pix'),
(2,'2025-01-18',40.00,'boleto'),
(4,'2025-01-19',28.00,'pix');

CREATE VIEW vw_pedidos_clientes AS
SELECT p.id_pedido, c.nome AS cliente, p.data_pedido, p.valor_total, p.status
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente;

CREATE VIEW vw_itens_pedidos AS
SELECT pp.id_pedido, pr.titulo, pr.autor, pp.quantidade, pp.preco_unitario
FROM pedidos_produtos pp
JOIN produtos pr ON pp.id_produto = pr.id_produto;

SELECT * FROM vw_pedidos_clientes;
SELECT * FROM vw_itens_pedidos;