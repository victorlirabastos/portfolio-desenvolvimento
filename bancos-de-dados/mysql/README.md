# Bancos de dados com MySQL

| Projeto | Conteúdo |
| --- | --- |
| [Controle financeiro](controle-financeiro/schema-e-operacoes.sql) | Contas, movimentações e operações DML com dados sintéticos. |
| [Supermercado](supermercado/schema-e-consultas.sql) | Produtos, vendas, itens e consultas de validação. |
| [Imobiliária](imobiliaria/schema-e-integridade.sql) | Modelagem relacional, cadastros sintéticos e testes de chave estrangeira e unicidade. |
| [Análise de vendas](analise-de-vendas/) | Junções, agregações, subconsultas, classificação e operações de atualização. |

Execute os scripts em um banco descartável. Alguns criam tabelas e alteram dados. Os scripts de análise de vendas usam o esquema `bd_vendas`, que precisa ser carregado antes da execução e tem distribuição independente.

Os scripts foram executados no MySQL 8.0.46. Os exemplos opcionais da imobiliária demonstram as rejeições de chave estrangeira e de chave duplicada. A consulta de maior preço por pedido calcula o máximo uma vez por pedido e preserva itens empatados.
