# Análise da votação por zona eleitoral no Distrito Federal

Projeto em MySQL que analisa votos nominais válidos por zona eleitoral. O script reúne sete consultas sobre volume de votos, quantidade de candidatos com registro, ranking, três primeiros colocados, margem entre os dois primeiros e participação percentual por zona. Também apresenta os votos para governador por candidato e zona.

## Base de dados

A análise usa o arquivo de trabalho `votacao_df_2026_compativel_workbench.csv`, com 11.381 registros de 19 zonas do DF. O arquivo identifica os registros como referentes ao primeiro turno de 2026. A origem exata e a autorização de redistribuição dessa versão ainda precisam ser confirmadas.

O TSE disponibiliza a série **Votação nominal por município e zona** na página [Resultados 2026 do Portal de Dados Abertos](https://dadosabertos.tse.jus.br/dataset/resultados-2026). Os números abaixo foram calculados sobre o CSV de trabalho. Uma execução com a base oficial pode produzir outros valores.

## Dois resultados

| Análise | Resultado no CSV de trabalho |
| --- | --- |
| Zona com mais votos nominais válidos para deputado distrital | A zona 15 teve **126.960 votos**. |
| Menor margem entre os dois primeiros para deputado distrital | A zona 17 teve uma diferença de **2 votos**. O primeiro registrou 6.537 e o segundo, 6.535. |

## Como reproduzir

1. Use MySQL 8.0 ou superior e abra uma conexão no MySQL Workbench.
2. Crie o schema com `CREATE DATABASE IF NOT EXISTS analise_campanha CHARACTER SET utf8mb4;`.
3. Converta o CSV de trabalho de Windows-1252 para UTF-8, preservando o cabeçalho e a vírgula como delimitador.
4. No schema `analise_campanha`, use **Table Data Import Wizard** e importe o CSV convertido para a tabela `votacao_df`. Configure `sq_candidato` como `BIGINT`, `nr_zona` e `qt_votos_nominais_validos` como inteiros, e `nm_candidato` e `ds_cargo` como texto.
5. Abra [analise_campanha.sql](analise_campanha.sql) no Workbench e execute o script inteiro.

Para usar o arquivo do portal como alternativa, filtre o DF e o primeiro turno e mantenha os nomes das cinco colunas indicadas no passo 4. No ranking, candidatos empatados em votos são ordenados por `sq_candidato`. O percentual considera o total de votos nominais válidos para deputado distrital na respectiva zona.
