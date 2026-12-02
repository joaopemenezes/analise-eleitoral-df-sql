# Análise da votação por zona eleitoral no DF (MySQL)

Análise em SQL da distribuição dos votos nominais válidos entre as 19 zonas eleitorais do Distrito Federal no primeiro turno de 2026. O foco é o cargo de **deputado distrital**, com uma análise complementar para **governador**.

**Tecnologias:** MySQL 8.0+ (CTEs e funções de janela) · MySQL Workbench

## Perguntas respondidas

| # | Pergunta | Técnicas |
|---|----------|----------|
| 1 | Quais zonas somaram mais votos para deputado distrital? | `SUM`, `GROUP BY` |
| 2 | Quantos candidatos distintos têm votos em cada zona? | `COUNT(DISTINCT)` |
| 3 | Qual o ranking de candidatos dentro de cada zona? | CTE, `ROW_NUMBER()` |
| 4 | Quem são os três mais votados em cada zona? | CTE, `ROW_NUMBER()` |
| 5 | Qual a diferença de votos entre o 1º e o 2º colocado em cada zona? | CTE, self join |
| 6 | Como foi a votação para governador por zona? | `GROUP BY`, `HAVING` |
| 7 | Que percentual dos votos da zona cada candidato obteve? | `SUM() OVER`, `NULLIF` |

Empates no ranking são desfeitos pelo código do candidato (`sq_candidato`), o que torna o resultado determinístico.

## Principais resultados

- **Zona 15:** maior total de votos nominais válidos para deputado distrital, com **126.960 votos**.
- **Zona 17:** disputa mais apertada entre os dois primeiros, com diferença de apenas **2 votos** (6.537 contra 6.535).

> Os percentuais da consulta 7 usam como denominador o total de votos nominais válidos para deputado distrital na zona, e não o total de votos válidos (que inclui votos de legenda).

## Base de dados

Os resultados acima foram calculados com `votacao_df_2026_compativel_workbench.csv`, que contém 11.381 registros do primeiro turno de 2026.

> **Atenção:** a origem exata dessa versão e a permissão para redistribuí-la ainda precisam ser confirmadas, por isso o arquivo não está incluído no repositório.

Para usar a base oficial:

1. Acesse [Resultados 2026 no Portal de Dados Abertos do TSE](https://dadosabertos.tse.jus.br/dataset/resultados-2026).
2. Baixe **Votação nominal por município e zona**.
3. Filtre **DF** e **primeiro turno**.

Os números podem variar conforme a base utilizada.

### Colunas utilizadas

`nr_zona`, `ds_cargo`, `sq_candidato`, `nm_candidato`, `qt_votos_nominais_validos`

## Como rodar

1. No MySQL Workbench, conecte-se a um servidor MySQL 8.0 ou superior e crie o banco:
   ```sql
   CREATE DATABASE IF NOT EXISTS analise_campanha CHARACTER SET utf8mb4;
   ```
2. Prepare o CSV: converta de Windows-1252 para UTF-8, mantendo o cabeçalho e o separador por vírgula.
3. Importe o CSV para uma tabela chamada `votacao_df` no banco `analise_campanha` (Workbench: *Table Data Import Wizard*).
4. Abra [`analise_campanha.sql`](analise_campanha.sql) e execute as sete consultas, uma de cada vez.

## Estrutura do repositório

```
├── analise_campanha.sql   # as sete consultas, comentadas
└── README.md
```
