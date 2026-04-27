# 🛒 Olist — Análise de E-commerce com SQL

Projeto de análise de dados do marketplace **Olist**, utilizando SQL para explorar padrões de vendas, comportamento de clientes, desempenho de vendedores e logística de entregas.

---

## 📌 Visão Geral

O dataset público da Olist contém informações reais de pedidos realizados entre 2016 e 2018 no Brasil, abrangendo clientes, vendedores, produtos, pagamentos, avaliações e geolocalização.

Este projeto aplica SQL para responder perguntas de negócio relevantes, como:

- Qual a distribuição dos pedidos por status?
- Como evolui a receita ao longo dos meses?
- Quais estados têm maior tempo médio de entrega?
- Quais categorias de produtos dominam em cada estado?
- Quem são os clientes e vendedores com melhor desempenho?

---

## 🗂️ Estrutura do Projeto

```
olist-sql/
│
├── README.md
│
├── SQL/
│   ├── DDL_olist.sql                                  # Criação das tabelas (schema)
│   ├── Percentual de Pedidos por Status.sql
│   ├── Receita Total por Mês.sql
│   ├── Tempo Médio de Entrega por Estado.sql
│   ├── Ticket Médio por Estado.sql
│   ├── Top 10 Clientes que Mais Gastaram.sql
│   ├── Top 5 Categorias por Estado.sql
│   └── Vendedores com Melhor Desempenho por Categoria.sql
│
├── pictures/                                          # Screenshots dos resultados das queries
│   ├── Percentual de Pedidos por Status.png
│   ├── Receita Total por Mês.png
│   ├── Tempo Médio de Entrega por Estado.png
│   ├── Ticket Médio por Estado.png
│   ├── Top 10 Clientes que Mais Gastaram.png
│   ├── Top 5 Categorias por Estado.png
│   └── Vendedores com Melhor Desempenho por Categoria.png
│
├── raw_data/                                          # Dados brutos (não versionados)
│   ├── olist_customers_dataset.csv
│   ├── olist_geolocation_dataset.csv
│   ├── olist_order_items_dataset.csv
│   ├── olist_order_payments_dataset.csv
│   ├── olist_order_reviews_dataset.csv
│   ├── olist_orders_dataset.csv
│   ├── olist_products_dataset.csv
│   ├── olist_sellers_dataset.csv
│   └── product_category_name_translation.csv
│
├── relatórios/                                        # Relatórios descritivos dos DataFrames
│   ├── df_customers.txt
│   ├── df_geolocation.txt
│   ├── df_order_items.txt
│   ├── df_order_payments.txt
│   ├── df_order_reviews.txt
│   ├── df_orders.txt
│   ├── df_products.txt
│   └── df_sellers.txt
│
├── estrutura.py                                       # Utilitário para listar arquivos do projeto
└── relatorios.py                                      # Script gerador dos relatórios descritivos
```

---

## 🗃️ Modelo de Dados

O schema relacional é composto por 9 tabelas, definidas em `SQL/DDL_olist.sql`:

| Tabela | Descrição | Linhas |
|--------|-----------|--------|
| `customer` | Dados dos clientes | 99.441 |
| `orders` | Pedidos e seus status | 99.441 |
| `order_item` | Itens de cada pedido | 112.650 |
| `payment` | Pagamentos por pedido | 103.886 |
| `review` | Avaliações dos clientes | 99.224 |
| `product` | Catálogo de produtos | 32.951 |
| `seller` | Dados dos vendedores | 3.095 |
| `geolocation` | Coordenadas por CEP | 1.000.163 |
| `product_category_translation` | Tradução das categorias | — |

### Relacionamentos principais

```
customer ──< orders ──< order_item >── product
                   └──< payment         >── seller
                   └──< review
```

---

## 📊 Queries Analíticas

### 1. Percentual de Pedidos por Status
Distribuição percentual de todos os pedidos agrupados por `order_status` (delivered, shipped, canceled, etc.).

### 2. Receita Total por Mês
Evolução mensal da receita (`SUM(price)`) considerando apenas pedidos com status `delivered`.

### 3. Tempo Médio de Entrega por Estado
Média de dias entre a data de compra e a data de entrega ao cliente, segmentada por estado (`customer_state`).

### 4. Ticket Médio por Estado
Valor médio por item vendido em pedidos entregues, agrupado por estado do cliente.

### 5. Top 10 Clientes que Mais Gastaram
Ranking dos 10 clientes únicos com maior soma de compras em pedidos entregues.

### 6. Top 5 Categorias por Estado
As 5 categorias de produto com maior receita em cada estado, usando `ROW_NUMBER() OVER (PARTITION BY ...)`.

### 7. Vendedores com Melhor Desempenho por Categoria
Top 3 vendedores por receita dentro de cada categoria de produto, usando `RANK() OVER (PARTITION BY ...)`.

---

## 🖼️ Screenshots dos Resultados

Os resultados visuais de cada query estão disponíveis na pasta [`pictures/`](./pictures/).

| Query | Screenshot |
|-------|-----------|
| Percentual de Pedidos por Status | [ver](./pictures/Percentual%20de%20Pedidos%20por%20Status.png) |
| Receita Total por Mês | [ver](./pictures/Receita%20Total%20por%20M%C3%AAs.png) |
| Tempo Médio de Entrega por Estado | [ver](./pictures/Tempo%20M%C3%A9dio%20de%20Entrega%20por%20Estado.png) |
| Ticket Médio por Estado | [ver](./pictures/Ticket%20M%C3%A9dio%20por%20Estado.png) |
| Top 10 Clientes que Mais Gastaram | [ver](./pictures/Top%2010%20Clientes%20que%20Mais%20Gastaram.png) |
| Top 5 Categorias por Estado | [ver](./pictures/Top%205%20Categorias%20por%20Estado.png) |
| Vendedores com Melhor Desempenho por Categoria | [ver](./pictures/Vendedores%20com%20Melhor%20Desempenho%20por%20Categoria.png) |

---

## 📈 Principais Indicadores do Dataset

| Métrica | Valor |
|---------|-------|
| Total de pedidos | 99.441 |
| Pedidos entregues | ~96.478 (97%) |
| Ticket médio por item | R$ 120,65 |
| Frete médio | R$ 19,99 |
| Avaliação média | 4,09 / 5,00 |
| Forma de pagamento mais comum | Cartão de crédito (74%) |
| Estado com mais clientes | SP (41.746 clientes) |

---

## 🚀 Como Reproduzir

### Pré-requisitos

- PostgreSQL 13+ (ou outro banco compatível com SQL padrão)
- Python 3.8+ (para geração dos relatórios descritivos)

### 1. Criar o schema

```sql
-- Execute o DDL no seu banco de dados
\i SQL/DDL_olist.sql
```

### 2. Carregar os dados

Importe os CSVs da pasta `raw_data/` para as respectivas tabelas. Exemplo com PostgreSQL:

```sql
COPY customer FROM 'raw_data/olist_customers_dataset.csv'
DELIMITER ',' CSV HEADER;
```

### 3. Executar as queries

Abra qualquer arquivo `.sql` da pasta `SQL/` no seu cliente de banco de dados (DBeaver, pgAdmin, etc.) e execute.

### 4. Gerar relatórios descritivos (opcional)

```bash
python relatorios.py
```

Os arquivos `.txt` serão gerados na pasta `relatórios/`.

---

## 📦 Fonte dos Dados

Os dados são públicos, disponibilizados pela **Olist** no Kaggle:

🔗 [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

---

## 📄 Licença

Os dados são disponibilizados pela Olist sob licença **CC BY-NC-SA 4.0**.
O código deste repositório está disponível sob a licença **MIT**.