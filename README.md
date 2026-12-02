# Análise da votação por zona eleitoral no DF com MySQL

Usei SQL para analisar como os votos válidos se distribuíram entre 19 zonas eleitorais do Distrito Federal. Para deputado distrital, comparei o volume de votos por zona, montei o ranking dos candidatos e calculei a diferença entre os dois primeiros colocados. Também analisei a votação para governador por candidato e zona.

## O que encontrei

- A **zona 15** teve o maior total de votos nominais válidos para deputado distrital na base, com **126.960 votos**.
- A **zona 17** teve a menor diferença entre os dois primeiros colocados: **2 votos**. O primeiro recebeu 6.537 votos e o segundo, 6.535.

Além da contagem de votos, calculei quanto cada candidato a deputado distrital recebeu do total de votos válidos para o cargo na própria zona. Para montar o ranking, usei `ROW_NUMBER()` e ordenei os empates pelo código do candidato.

## Base de dados

Trabalhei com o arquivo `votacao_df_2026_compativel_workbench.csv`, que tem 11.381 registros identificados como do primeiro turno de 2026. Os resultados acima foram calculados com esse arquivo. A origem exata dessa versão e a permissão para redistribuí-la ainda precisam ser confirmadas.

Para aplicar as mesmas consultas à base oficial, acesse [Resultados 2026 no Portal de Dados Abertos do TSE](https://dadosabertos.tse.jus.br/dataset/resultados-2026), baixe **Votação nominal por município e zona** e filtre o DF e o primeiro turno. Os resultados podem variar conforme a base utilizada.

## Como rodar

1. No MySQL Workbench, conecte-se a um servidor MySQL 8.0 ou superior e crie o banco com `CREATE DATABASE IF NOT EXISTS analise_campanha CHARACTER SET utf8mb4;`.
2. Se usar o CSV de trabalho, converta-o de Windows-1252 para UTF-8 e mantenha o cabeçalho e o separador por vírgula.
3. Use o **Table Data Import Wizard** para importar os dados como `votacao_df`. O script usa estas cinco colunas:

   | Coluna | Tipo |
   | --- | --- |
   | `nr_zona` | `INT` |
   | `sq_candidato` | `BIGINT` |
   | `nm_candidato` | Texto |
   | `ds_cargo` | Texto |
   | `qt_votos_nominais_validos` | `INT` |

4. Abra o arquivo [analise_campanha.sql](analise_campanha.sql) no Workbench e execute as sete consultas.
