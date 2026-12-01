# Sistema de Gerenciamento de Pequeno Mercado

## Sobre o projeto
Projeto de estudo desenvolvido com MySQL, com o objetivo de criar um banco de dados para gerenciamento de um pequeno mercado. A proposta é aplicar conhecimentos de modelagem de banco de dados, relacionamentos entre tabelas e consultas SQL em uma situação prática.

Todos os dados (produtos, fornecedores e vendas) são fictícios, criados para fins de estudo.

## Objetivos
- Cadastro de produtos
- Identificação por código de barras
- Gerenciamento de categorias e fornecedores
- Controle de estoque
- Registro de vendas
- Consultas e relatórios

## Tecnologias utilizadas
- MySQL
- SQL
- MySQL Workbench

## Estrutura do banco de dados
O banco possui cinco tabelas: `categorias`, `fornecedores`, `produtos`, `vendas` e `itens_vendas`.

- Cada produto pertence a uma categoria e a um fornecedor.
- Cada venda tem vários itens, e cada item aponta para um produto.
- A quantidade vendida é do tipo `decimal`, para permitir produtos vendidos por peso (por exemplo, 0,50 kg de carne).
- O `preco_unitario` guarda o preço cobrado no momento da venda.

## Arquivos e ordem de execução
Para criar o banco do zero, execute os arquivos nesta ordem:

| Arquivo | Conteúdo |
|---|---|
| `01_criacao_banco_categorias.sql` | Criação do banco e da tabela de categorias |
| `02_tabela_fornecedores_produtos.sql` | Tabelas de fornecedores e produtos |
| `03_tabela_vendas_itens.sql` | Tabelas de vendas e itens de venda |
| `04_insercao_dados_categorias_fornecedores.sql` | Dados de categorias e fornecedores |
| `05_insercao_dados_produtos.sql` | Produtos das categorias 1 a 4 |
| `06_insercao_dados_produtos.sql` | Produtos das categorias 5 a 7 |
| `07_insercao_dados_vendas_itens.sql` | Registro das vendas |
| `08_insercao_dados_tabela_itens_vendas.sql` | Itens de cada venda |
| `09_consultas.sql` | Consultas de análise |

Os arquivos 07 e 08 devem ser executados com as tabelas de vendas vazias, porque os itens usam os ids das vendas de 1 a 38.

## Dados cadastrados
![Tabela de categorias](imagens/tabela_categorias_preenchida.png)

![Tabela de fornecedores](imagens/tabela_fornecedores_preenchida.png)

Tabela de produtos, em três partes:

![Produtos, parte 1](imagens/tabela_produtos1.png)

![Produtos, parte 2](imagens/tabela_produtos2.png)

![Produtos, parte 3](imagens/tabela_produtos3.png)

## Consultas
As consultas estão no arquivo `09_consultas.sql`.

### 1. Resumo das vendas
Mostra a maior venda, a menor, o faturamento total, o ticket médio e a quantidade de vendas.

![Consulta 1](imagens/consulta1_resumo_vendas.png)

### 2. Total vendido por dia
Soma as vendas de cada dia, de 22 a 28/11/2026.

![Consulta 2](imagens/consulta2_total_por_dia.png)

### 3. Produtos com categoria e fornecedor
Junta três tabelas (JOIN) para mostrar cada produto com o nome da categoria e do fornecedor.

![Consulta 3, parte 1](imagens/consulta3_produtos_categoria_fornecedor1.png)

![Consulta 3, parte 2](imagens/consulta3_produtos_categoria_fornecedor2.png)

### 4. Produtos mais vendidos
Lista os 5 produtos com maior quantidade vendida. A quantidade mistura unidades e quilos.

![Consulta 4](imagens/consulta4_produtos_mais_vendidos.png)

### 5. Faturamento por categoria
Soma quantidade vezes preço unitário dos itens, agrupando por categoria.

![Consulta 5](imagens/consulta5_faturamento_categorias.png)

### 6. Conferência das vendas
Compara o total registrado de cada venda com a soma dos seus itens e mostra só as vendas com diferença. O resultado vazio é o esperado: significa que nenhuma venda tem diferença.

![Consulta 6, parte 1](imagens/consulta6_conferencia_vendas1.png)

![Consulta 6, parte 2](imagens/consulta6_conferencia_vendas2.png)

## Conhecimentos aplicados
- Criação de tabelas e escolha de tipos de dados (`decimal`, `date`)
- Chaves primárias e estrangeiras
- Relacionamentos 1:N
- Restrições com `CHECK`
- Comandos INSERT e SELECT
- Funções de agregação (`SUM`, `AVG`, `MAX`, `MIN`, `COUNT`)
- `GROUP BY`, `HAVING`, `ORDER BY` e `LIMIT`
- Consultas com JOIN de três e quatro tabelas

## Possíveis melhorias
- Atualizar o estoque automaticamente a cada venda
- Criar tabelas de clientes e funcionários
- Controlar o estoque dos produtos vendidos por peso em quilos

## Status do projeto
Concluído. Projeto desenvolvido como parte da minha jornada de aprendizado em Análise e Desenvolvimento de Sistemas.
