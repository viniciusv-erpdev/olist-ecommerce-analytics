# Olist Analytics — PostgreSQL & Excel

## Sobre o projeto

Projeto de portfólio de Análise de Dados utilizando PostgreSQL e Microsoft Excel.

O objetivo é explorar dados reais de comércio eletrônico brasileiro, desenvolver consultas SQL e apresentar indicadores de negócio em um dashboard interativo.

## Tecnologias

- PostgreSQL
- pgAdmin 4
- SQL
- Microsoft Excel
- Git e GitHub

## Fonte dos dados

**Brazilian E-Commerce Public Dataset by Olist**

Fonte: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

A base contém aproximadamente 100 mil pedidos de comércio eletrônico brasileiro, realizados entre 2016 e 2018.

Os arquivos CSV originais não estão incluídos neste repositório. 

## Como reproduzir o projeto

### 1. Pré-requisitos

- PostgreSQL instalado
- Cliente `psql`
- Git
- Arquivos CSV originais da Olist

### 2. Clonar o repositório

```bash
git clone https://github.com/viniciusv-erpdev/olist-ecommerce-analytics
cd olist_ecommerce_analytics
```

### 3. Preparar os dados

```bash
mkdir -p data/raw
```

Baixe a base no Kaggle e extraia os nove arquivos CSV para:

`data/raw/`

Mantenha os nomes originais dos arquivos.

### 4. Criar o banco

Utilizando uma conta administrativa do PostgreSQL, crie um usuário com LOGIN e um banco vazio chamado `olist_analytics`, pertencente a esse usuário.

O nome do usuário pode ser escolhido livremente.

### 5. Criar as tabelas

Conecte-se ao banco recém-criado e execute:

`sql/01_create_tables.sql`

### 6. Importar os dados

No terminal, a partir da pasta raiz do repositório:

```bash
psql -h localhost -U SEU_USUARIO -d olist_analytics -v ON_ERROR_STOP=1 -1 -f sql/02_import_data.psql
```

O comando solicita a senha do usuário PostgreSQL.

Execute a importação apenas uma vez em tabelas vazias.

### 7. Validar a importação

Execute o arquivo:

`sql/02_validate_import.sql`

Confira se os registros foram importados corretamente.

## Análises SQL

As consultas SQL foram desenvolvidas no PostgreSQL com o objetivo de investigar diferentes aspectos do desempenho comercial e operacional do e-commerce.

As análises foram organizadas em quatro áreas:

### 1. Desempenho comercial
- Evolução mensal do faturamento e volume de vendas.
- Identificação dos períodos com maior e menor volume de vendas.
- Estados com maior número de vendas.
- Relação entre faturamento e número de pedidos.

### 2. Produtos e categorias
- Identificação das categorias com maior faturamento.
- Análise da quantidade de itens vendidos por categoria.
- Análise da participação das categorias no faturamento total.
- Identificação de valor médio da categoria por item vendido.

### 3. Comportamento dos clientes
- Identificação do ticket médio dos pedidos.
- Identificação de clientes recorrentes e clientes com apenas uma compra.
- Análise do ticket médio por estado.
- Identificação dos clientes com maiores gastos.

### 4. Desempenho operacional
- Cálculo do tempo médio de entrega dos pedidos.
- Análise dos pedidos entregues dentro e fora do prazo estimado.
- Investigação da relação entre atrasos nas entregas e avaliações dos clientes.
- Indentificação de estados com maior tempo médio de entrega.

### Recursos SQL utilizados

Durante o desenvolvimento das consultas, foram utilizados recursos do PostgreSQL, incluindo:

- Agregações: `SUM()`, `COUNT()`, `AVG()`.
- Agrupamentos e filtros: `GROUP BY`, `HAVING`, `WHERE`.
- Relacionamentos entre tabelas: `INNER JOIN`, `LEFT JOIN`.
- Expressões condicionais: `CASE WHEN`.
- Subconsultas e CTEs (`WITH`).
- Funções de data: `DATE_TRUNC()` e operações com intervalos.

**Consultas:** [Acessar arquivos SQL](sql/analysis)

## Dashboard Excel

O projeto conta com um dashboard desenvolvido no Microsoft Excel, utilizando os resultados das consultas SQL executadas no PostgreSQL.

O objetivo é apresentar indicadores e análises relacionados ao desempenho comercial, comportamento dos clientes e eficiência operacional do e-commerce.

### Prévia do dashboard

![Dashboard de E-commerce](images/dashboard_preview.png)

Acesso ao dashboard

[Baixar arquivo Excel](dashboard/Dashboard%20e-commerce%20analysis.xlsx)

Análises desenvolvidas

Desempenho comercial: evolução das vendas, faturamento e ticket médio.

Clientes: comportamento de compra, recorrência e distribuição geográfica.

Produtos e categorias: desempenho e participação no faturamento.

Desempenho operacional: prazos de entrega e relação entre atrasos e avaliações dos clientes.

Ferramentas utilizadas

Microsoft Excel

PostgreSQL

## Conclusões

Ao analisar a base de dados de e-commerce da Olist, foi possível extrair informações importantes sobre o comportamento dos consumidores, a logística e os produtos comercializados. Entre as principais descobertas, destacam-se as diferenças no ticket médio entre os estados brasileiros, a relação entre entregas realizadas fora do prazo e avaliações negativas, e o percentual de clientes recorrentes.

A transformação desses dados em um dashboard facilita a visualização de métricas relevantes para o modelo de negócio analisado, contribuindo para a identificação de oportunidades e auxiliando na tomada de decisões estratégicas, considerando as características do mercado consumidor e as possibilidades logísticas.

A seguir, apresenta-se um breve resumo dos principais resultados identificados ao longo do projeto.

1. Ticket médio por estado

Durante essa análise, constatou-se que o estado da Paraíba possui o maior ticket médio entre os estados analisados, com R$ 266,60, mas apresenta uma quantidade relativamente baixa de pedidos, totalizando 517.

Esse resultado pode favorecer a investigação de estratégias para ampliar o volume de compras na região, como campanhas de marketing regional, benefícios para a primeira compra e programas de fidelização.

Já o estado de São Paulo apresentou o menor ticket médio, com R$ 142,48, porém registrou a maior quantidade de pedidos no período analisado, totalizando 40.500.

Esse cenário representa uma oportunidade para investigar estratégias de aumento do valor médio por compra, como recomendações personalizadas de produtos, ofertas de itens de maior valor agregado e condições especiais de frete.

2. Relação entre entregas fora do prazo e avaliações negativas

Uma das análises mais interessantes sobre o desempenho operacional foi o cruzamento entre os dados de avaliações dos clientes e os prazos de entrega dos pedidos.

A análise revelou que pedidos entregues fora do prazo apresentaram aproximadamente 73% de avaliações negativas, enquanto aqueles entregues dentro do prazo registraram cerca de 17%. Dessa forma, a proporção de avaliações negativas foi aproximadamente 4,3 vezes maior entre os pedidos atrasados.

Esse resultado evidencia uma associação relevante entre atrasos nas entregas e insatisfação dos clientes, indicando oportunidades de melhoria no planejamento e acompanhamento das operações logísticas.

3. Percentual de clientes recorrentes

Em relação à recorrência de compras, a análise revelou que apenas 3% dos clientes realizaram mais de uma compra durante o período analisado.

Esse resultado indica uma oportunidade de melhoria na retenção de clientes, incentivando a investigação de estratégias como programas de fidelização, benefícios para compras recorrentes e campanhas direcionadas a consumidores que já realizaram uma primeira compra.

## Autoria

Projeto independente de portfólio para demonstração de habilidades em SQL, PostgreSQL e análise de dados.

