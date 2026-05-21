# Sistema de Lanchonete SQL

Projeto acadêmico desenvolvido utilizando MySQL para simular o gerenciamento de uma lanchonete.

## Funcionalidades

- Cadastro de clientes
- Cadastro de endereços
- Cadastro de entregadores
- Cadastro de sanduíches
- Registro de pedidos
- Registro de itens do pedido
- Consultas utilizando JOIN

## Tecnologias utilizadas

- MySQL
- SQL
- BR Modelo

## Estrutura do projeto

```txt
sistema-lanchonete-sql/
│
├── script.sql
├── DER.png
└── README.md
```

## Consultas implementadas

### Pedidos em preparação

```sql
SELECT *
FROM Pedido
WHERE status = 0;
```

### Dados completos de pedidos e clientes

```sql
SELECT
Pedido.data_pedido,
Cliente.nome,
Entregador.nome
FROM Pedido
INNER JOIN Cliente
ON Pedido.id_cliente = Cliente.id_cliente
INNER JOIN Entregador
ON Pedido.id_entregador = Entregador.id_entregador;
```

## Autor

Felipe Alves
