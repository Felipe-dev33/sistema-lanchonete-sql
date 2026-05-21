CREATE TABLE Endereco (
id_endereco INT AUTO_INCREMENT PRIMARY KEY,
rua VARCHAR(100),
numero INT,
complemento VARCHAR(20),
bairro VARCHAR(50),
cidade VARCHAR(50),
cep CHAR(8)
);

CREATE TABLE Cliente (
id_cliente INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(60) NOT NULL,
telefone VARCHAR(20),
cpf CHAR(11) NOT NULL UNIQUE,
id_endereco INT NOT NULL,
FOREIGN KEY (id_endereco) REFERENCES Endereco(id_endereco)
);

CREATE TABLE Entregador (
id_entregador INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(80),
telefone VARCHAR(20)
);

CREATE TABLE Sanduiche (
id_sanduiche INT AUTO_INCREMENT PRIMARY KEY,
nome_sanduiche VARCHAR(100),
preco DECIMAL(10,2)
);

CREATE TABLE Pedido (
id_pedido INT AUTO_INCREMENT PRIMARY KEY,
data_pedido DATE DEFAULT (CURRENT_DATE),
status INT NOT NULL,
id_cliente INT NOT NULL,
id_entregador INT,
FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
FOREIGN KEY (id_entregador) REFERENCES Entregador(id_entregador)
);

CREATE TABLE Item_pedido (
id_pedido INT,
id_sanduiche INT,
quantidade INT,
PRIMARY KEY (id_pedido, id_sanduiche),
FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido),
FOREIGN KEY (id_sanduiche) REFERENCES Sanduiche(id_sanduiche)
);