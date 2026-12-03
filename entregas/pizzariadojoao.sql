CREATE DATABASE pizzariadojoao CHARACTER SET utf8mb4;
USE pizzariadojoao;

CREATE TABLE clientes (
    id     INT AUTO_INCREMENT,
    nome   VARCHAR(100) NOT NULL,
    rua    VARCHAR(100),
    numero VARCHAR(10),
    bairro VARCHAR(60),
    cidade VARCHAR(60) NOT NULL,
    CONSTRAINT pkCliente PRIMARY KEY (id)
);

CREATE TABLE telefones_cliente (
    cliente_id INT NOT NULL,
    numero     VARCHAR(20) NOT NULL,
    CONSTRAINT pkTelefone PRIMARY KEY (cliente_id, numero),
    CONSTRAINT ukTelefone UNIQUE (numero),
    CONSTRAINT fkTelCliente FOREIGN KEY (cliente_id)
        REFERENCES clientes (id) ON DELETE CASCADE
);

CREATE TABLE pizzas (
    id        INT AUTO_INCREMENT,
    nome      VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco     DECIMAL(6,2) NOT NULL,
    CONSTRAINT pkPizza PRIMARY KEY (id),
    CONSTRAINT ukPizzaNome UNIQUE (nome),
    CONSTRAINT chkPizzaPreco CHECK (preco > 0)
);

CREATE TABLE ingredientes (
    id   INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    CONSTRAINT pkIngrediente PRIMARY KEY (id),
    CONSTRAINT ukIngredienteNome UNIQUE (nome)
);

CREATE TABLE pizza_ingredientes (
    pizza_id       INT NOT NULL,
    ingrediente_id INT NOT NULL,
    CONSTRAINT pkPizzaIng PRIMARY KEY (pizza_id, ingrediente_id),
    CONSTRAINT fkPizIngPizza FOREIGN KEY (pizza_id)
        REFERENCES pizzas (id) ON DELETE CASCADE,
    CONSTRAINT fkPizIngIng FOREIGN KEY (ingrediente_id)
        REFERENCES ingredientes (id)
);

CREATE TABLE pedidos (
    id          INT AUTO_INCREMENT,
    cliente_id  INT NOT NULL,
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    total       DECIMAL(8,2) DEFAULT 0,
    status      VARCHAR(50) NOT NULL DEFAULT 'Pendente',
    CONSTRAINT pkPedido PRIMARY KEY (id),
    CONSTRAINT fkPedCliente FOREIGN KEY (cliente_id)
        REFERENCES clientes (id),
    CONSTRAINT chkPedStatus CHECK (status IN
        ('Pendente','Em preparo','Saiu para entrega','Entregue','Cancelado'))
);

CREATE TABLE itens_pedido (
    id             INT AUTO_INCREMENT,
    pedido_id      INT NOT NULL,
    pizza_id       INT NOT NULL,
    quantidade     INT NOT NULL DEFAULT 1,
    preco_unitario DECIMAL(6,2) NOT NULL,
    CONSTRAINT pkItem PRIMARY KEY (id),
    CONSTRAINT ukItem UNIQUE (pedido_id, pizza_id),
    CONSTRAINT chkItemQtd CHECK (quantidade > 0),
    CONSTRAINT fkItemPedido FOREIGN KEY (pedido_id)
        REFERENCES pedidos (id) ON DELETE CASCADE,
    CONSTRAINT fkItemPizza FOREIGN KEY (pizza_id)
        REFERENCES pizzas (id)
);

INSERT INTO clientes (nome, rua, numero, bairro, cidade) VALUES
('João Silva',     'Rua das Laranjeiras', '100',  NULL,           'Recife'),
('Maria Souza',    'Av. Boa Viagem',      '1500', 'Boa Viagem',   'Recife'),
('Pedro Lima',     'Rua do Sol',          '45',   'Carmo',        'Olinda'),
('Ana Costa',      'Rua da Aurora',       '300',  'Boa Vista',    'Recife'),
('Carlos Mendes',  'Rua Nova',            '12',   'Casa Amarela', 'Recife'),
('Beatriz Alves',  'Av. Caxangá',         '2000', 'Cordeiro',     'Recife'),
('Lucas Pereira',  'Rua Bela Vista',      '80',   'Janga',        'Paulista'),
('Fernanda Rocha', 'Rua das Flores',      '7',    'Piedade',      'Jaboatão dos Guararapes');

INSERT INTO telefones_cliente (cliente_id, numero) VALUES
(1, '(81) 99999-1234'), (1, '(81) 3333-1234'),
(2, '(81) 98888-2222'), (3, '(81) 97777-3333'),
(4, '(81) 96666-4444'), (5, '(81) 95555-5555'),
(6, '(81) 94444-6666'), (7, '(81) 93333-7777'),
(8, '(81) 92222-8888');

INSERT INTO pizzas (nome, descricao, preco) VALUES
('Calabresa',           'Calabresa, cebola, queijo',                  35.00),
('Marguerita',          'Queijo, tomate, manjericão',                 32.00),
('Frango com Catupiry', 'Frango desfiado e catupiry',                 38.00),
('Quatro Queijos',      'Mussarela, catupiry, gorgonzola e parmesão', 40.00),
('Portuguesa',          'Queijo, presunto, ovo, cebola e azeitona',   39.00),
('Chocolate',           'Chocolate ao leite',                         36.00),
('Napolitana',          'Queijo, tomate e azeitona',                  34.00);

INSERT INTO ingredientes (nome) VALUES
('Queijo mussarela'), ('Calabresa'), ('Cebola'), ('Tomate'), ('Manjericão'),
('Frango desfiado'), ('Catupiry'), ('Presunto'), ('Ovo'), ('Chocolate'),
('Azeitona'), ('Gorgonzola'), ('Parmesão'), ('Pimenta');

INSERT INTO pizza_ingredientes (pizza_id, ingrediente_id) VALUES
(1,1),(1,2),(1,3),
(2,1),(2,4),(2,5),
(3,6),(3,7),
(4,1),(4,7),(4,12),(4,13),
(5,1),(5,8),(5,9),(5,3),(5,11),
(6,10),
(7,1),(7,4),(7,11);

INSERT INTO pedidos (cliente_id, data_pedido, status) VALUES
(1, '2026-11-20 19:30:00', 'Entregue'),
(2, '2026-11-20 20:15:00', 'Entregue'),
(3, '2026-11-21 19:00:00', 'Entregue'),
(1, '2026-11-22 21:00:00', 'Entregue'),
(4, '2026-11-22 20:30:00', 'Entregue'),
(5, '2026-11-23 19:45:00', 'Cancelado'),
(6, '2026-11-24 20:00:00', 'Entregue'),
(2, '2026-11-25 19:20:00', 'Entregue'),
(3, '2026-11-26 21:10:00', 'Saiu para entrega'),
(4, '2026-11-27 20:40:00', 'Em preparo'),
(1, '2026-11-28 19:50:00', 'Pendente'),
(5, '2026-11-28 20:05:00', 'Pendente');

INSERT INTO itens_pedido (pedido_id, pizza_id, quantidade, preco_unitario) VALUES
(1, 1, 1, 35.00), (1, 2, 1, 32.00),
(2, 4, 1, 40.00), (2, 3, 1, 38.00),
(3, 5, 2, 39.00),
(4, 1, 2, 35.00), (4, 6, 1, 36.00),
(5, 2, 1, 32.00),
(6, 3, 1, 38.00),
(7, 4, 1, 40.00), (7, 1, 1, 35.00), (7, 6, 1, 36.00), (7, 2, 1, 32.00),
(8, 3, 2, 38.00),
(9, 5, 1, 39.00), (9, 1, 1, 35.00),
(10, 4, 2, 40.00),
(11, 1, 1, 35.00), (11, 3, 1, 38.00),
(12, 2, 3, 32.00);

UPDATE pedidos
SET total = (SELECT SUM(i.quantidade * i.preco_unitario)
             FROM itens_pedido i
             WHERE i.pedido_id = pedidos.id)
WHERE id > 0;

ALTER TABLE clientes ADD COLUMN email VARCHAR(100) UNIQUE;

UPDATE pedidos SET status = 'Em preparo' WHERE id = 11;
UPDATE pizzas SET preco = preco + 2.00 WHERE id = 6;

INSERT INTO clientes (nome, cidade) VALUES ('Cliente Teste', 'Recife');
DELETE FROM clientes WHERE nome = 'Cliente Teste' AND id > 0;

SELECT nome, preco FROM pizzas
WHERE preco BETWEEN 35 AND 39
ORDER BY preco;

SELECT nome FROM pizzas WHERE nome LIKE '%Queijo%';

SELECT nome, cidade FROM clientes
WHERE cidade IN ('Recife', 'Olinda') AND NOT bairro = 'Boa Viagem';

SELECT DISTINCT cidade FROM clientes;

SELECT nome FROM clientes WHERE bairro IS NULL;

SELECT MIN(preco) AS menor, MAX(preco) AS maior, AVG(preco) AS media
FROM pizzas;

SELECT DATE(data_pedido) AS data,
       COUNT(*) AS total_pedidos,
       SUM(total) AS valor_total_vendas
FROM pedidos
GROUP BY DATE(data_pedido)
ORDER BY data DESC;

SELECT p.nome AS pizza,
       SUM(i.quantidade) AS total_vendida,
       SUM(i.quantidade * i.preco_unitario) AS total_arrecadado
FROM itens_pedido i
JOIN pizzas p ON i.pizza_id = p.id
GROUP BY p.id, p.nome
ORDER BY total_arrecadado DESC;

SELECT pedido_id, COUNT(*) AS qtd_itens
FROM itens_pedido
GROUP BY pedido_id
HAVING COUNT(*) > 3;

SELECT nome FROM pizzas WHERE preco >= 38
UNION
SELECT nome FROM pizzas WHERE nome LIKE '%Queijo%';

SELECT c.nome AS cliente, pe.id AS pedido, pz.nome AS pizza, i.quantidade
FROM clientes c
JOIN pedidos pe     ON pe.cliente_id = c.id
JOIN itens_pedido i ON i.pedido_id   = pe.id
JOIN pizzas pz      ON pz.id         = i.pizza_id
ORDER BY c.nome, pe.id;

SELECT c.nome, COUNT(pe.id) AS qtd_pedidos
FROM clientes c
LEFT JOIN pedidos pe ON pe.cliente_id = c.id
GROUP BY c.id, c.nome;

SELECT c.nome
FROM clientes c
LEFT JOIN pedidos pe ON pe.cliente_id = c.id
WHERE pe.id IS NULL;

SELECT p.nome
FROM pizzas p
LEFT JOIN itens_pedido i ON i.pizza_id = p.id
WHERE i.id IS NULL;

SELECT i.nome
FROM pizza_ingredientes pi
RIGHT JOIN ingredientes i ON i.id = pi.ingrediente_id
WHERE pi.pizza_id IS NULL;

SELECT c.nome, pe.id AS pedido
FROM clientes c LEFT JOIN pedidos pe ON pe.cliente_id = c.id
UNION
SELECT c.nome, pe.id
FROM clientes c RIGHT JOIN pedidos pe ON pe.cliente_id = c.id;

SELECT c.nome AS cliente, p.nome AS pizza
FROM clientes c
CROSS JOIN pizzas p
WHERE c.id = 1;

SELECT nome, preco FROM pizzas
WHERE preco > (SELECT AVG(preco) FROM pizzas);

SELECT nome FROM clientes
WHERE id IN (SELECT pe.cliente_id
             FROM pedidos pe
             JOIN itens_pedido i ON i.pedido_id = pe.id
             JOIN pizzas pz      ON pz.id = i.pizza_id
             WHERE pz.nome = 'Quatro Queijos');

SELECT c.nome FROM clientes c
WHERE NOT EXISTS (SELECT 1 FROM pedidos pe WHERE pe.cliente_id = c.id);

SELECT p.nome,
       (SELECT COALESCE(SUM(i.quantidade), 0)
        FROM itens_pedido i WHERE i.pizza_id = p.id) AS vendidas
FROM pizzas p;

SELECT AVG(t.gasto) AS media_gasto_por_cliente
FROM (SELECT cliente_id, SUM(total) AS gasto
      FROM pedidos GROUP BY cliente_id) AS t;

SELECT p.nome, SUM(i.quantidade) AS vendidas
FROM itens_pedido i
JOIN pizzas p ON p.id = i.pizza_id
GROUP BY p.id, p.nome
HAVING SUM(i.quantidade) = (SELECT MAX(s.qtd)
                            FROM (SELECT SUM(quantidade) AS qtd
                                  FROM itens_pedido
                                  GROUP BY pizza_id) AS s);
