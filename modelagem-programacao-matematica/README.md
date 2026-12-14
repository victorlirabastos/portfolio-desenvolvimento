# Modelagem em Programação Matemática

Cinco [modelos LINGO](simulado-2/) extraídos do arquivo de soluções do Simulado 2. Há um modelo para a questão 1(c), três cenários para a questão 2(e) e um modelo para a questão 3(c). Os modelos incluem uma função de minimização e restrições lineares.

## Validação matemática

Os cinco modelos foram resolvidos como problemas de transporte por fluxo de custo mínimo, com aritmética exata. A verificação conferiu todas as restrições de oferta e demanda, a não negatividade e a ausência de ciclos de custo negativo na rede residual, que certifica a otimalidade.

| Modelo | Valor ótimo |
| --- | ---: |
| [1(c)](simulado-2/1c.lng) | 360 |
| [2(e), cenário a](simulado-2/2e-a.lng) | 1.427 |
| [2(e), cenário b](simulado-2/2e-b.lng) | 627 |
| [2(e), cenário c](simulado-2/2e-c.lng) | 1.397 |
| [3(c)](simulado-2/3c.lng) | 30.600.000 |

A validação das expressões foi feita com um algoritmo independente. A abertura e execução dos arquivos no LINGO seguem pendentes porque o aplicativo não estava instalado e o download oficial retornou HTTP 406. Ao abrir cada arquivo no LINGO, compare o valor objetivo com a tabela.
