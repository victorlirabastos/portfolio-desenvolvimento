# Ambiente de Dados

| Artefato | Conteúdo e status |
| --- | --- |
| [Exercício DML](atividades/dml.sql) | Esquema bancário, dados de exemplo e comandos de manipulação. |
| [Supermercado](atividades/supermercado.sql) | Esquema relacional, dados de exemplo e consultas de validação. |
| [Imobiliária AV1](trabalhos/av1/imobiliaria.sql) | DDL, cadastro de exemplo e testes de integridade opcionais. |
| [Trabalho AV2](trabalhos/av2/) | Soluções separadas por tema e script de verificações. Requer uma instância didática de `bd_vendas`. |
| [Prova AV2](provas/av2-respostas.sql) | Respostas SQL registradas para as questões 1, 2, 3 e 5. A questão 4 ficou em branco. |
| Imobiliária AV3 | Diagramas localizados. SQL final pendente de localização. |

Use uma instância descartável do MySQL. Alguns scripts criam ou removem tabelas e alteram dados. Os cadastros de exemplo com campos pessoais foram substituídos por valores sintéticos. Carregue o esquema e os dados didáticos de `bd_vendas` fornecidos pela disciplina antes de executar a AV2. A base foi usada localmente e fica fora do repositório.


## Validação no MySQL 8.0.46

- **DML e Supermercado.** Os dois scripts rodaram sem erros em uma instância temporária.
- **Imobiliária AV1.** O script corrigido concluiu o cadastro e verificou o telefone com o ID gerado na sessão. Os testes negativos ficam comentados e podem ser executados individualmente. A versão original demonstrou os erros esperados 1452 (chave estrangeira) e 1062 (chave duplicada).
- **Trabalho AV2, questão 3 de Subconsultas.** O maior preço é calculado uma vez por pedido. A junção retorna todos os itens empatados nesse preço.
- **Trabalho e prova AV2.** Os sete scripts do trabalho e o arquivo com as respostas registradas da prova rodaram sem erros SQL usando a base didática. A execução da prova foi revertida ao final do teste.
