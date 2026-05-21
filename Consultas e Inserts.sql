-- INSERÇÃO DE DADOS

-- Inclusão dos endereços dos clientes
INSERT INTO Endereco (rua, numero, complemento, bairro, cidade, cep)
VALUES 
('Rua Pedro Gusso', 1022, NULL, 'Capão Raso', 'Curitiba', '80345510'),
('Rua Pedro Ivo', 122, NULL, 'Centro', 'Curitiba', '82200342');

-- Inclusão dos clientes
INSERT INTO Cliente (nome, telefone, cpf, id_endereco)
VALUES
('João Silva', '41999999999', '12345678901', 1),
('Roberto Carlos', '41988888888', '09845678333', 2);

-- Inclusão do entregador
INSERT INTO Entregador (nome, telefone)
VALUES
('Carlos Entregador', '41977777777');

-- Dados do cardápio
INSERT INTO Sanduiche (nome_sanduiche, preco)
VALUES
('X-Burger', 15.00),
('X-Salada', 18.00),
('X-Bacon', 20.00);

-- Inclusão de pedido
INSERT INTO Pedido (status, id_cliente, id_entregador)
VALUES
(0, 1, 1);

-- Itens do pedido
INSERT INTO Item_pedido (id_pedido, id_sanduiche, quantidade)
VALUES
(1, 1, 2),
(1, 3, 1);

-- CONSULTAS

-- Pedidos em preparação
SELECT
id_pedido AS 'Pedido',
data_pedido AS 'Data',
status AS 'Status',
id_cliente AS 'Cliente',
id_entregador AS 'Entregador'
FROM Pedido
WHERE status = 0;

-- Dados completos de pedidos e clientes
SELECT
Pedido.data_pedido AS 'Data',
Pedido.status,
Cliente.nome AS 'Nome do Cliente',
Cliente.cpf AS 'CPF do Cliente',
Entregador.nome AS 'Nome do Entregador'
FROM Pedido
INNER JOIN Cliente
ON Pedido.id_cliente = Cliente.id_cliente

INNER JOIN Entregador
ON Pedido.id_entregador = Entregador.id_entregador;