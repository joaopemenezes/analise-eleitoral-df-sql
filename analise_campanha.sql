USE analise_campanha;
-- Total de votos válidos para deputado distrital por zona eleitoral
SELECT
    nr_zona,
    SUM(qt_votos_nominais_validos) AS total_votos
FROM votacao_df
WHERE ds_cargo = 'Deputado Distrital'
GROUP BY nr_zona
ORDER BY total_votos DESC;
-- Candidatos a deputado distrital com registro por zona eleitoral
SELECT
    nr_zona,
    COUNT(DISTINCT sq_candidato) AS qtd_candidatos
FROM votacao_df
WHERE ds_cargo = 'Deputado Distrital'
GROUP BY nr_zona
ORDER BY nr_zona;
-- Ranking de candidatos a deputado distrital por zona eleitoral


WITH ranking AS (
    SELECT
        nr_zona,
        sq_candidato,
        nm_candidato,
        SUM(qt_votos_nominais_validos) AS votos,
        ROW_NUMBER() OVER (
            PARTITION BY nr_zona
            ORDER BY SUM(qt_votos_nominais_validos) DESC,
                     sq_candidato
        ) AS posicao
    FROM votacao_df
    WHERE ds_cargo = 'Deputado Distrital'
    GROUP BY nr_zona, sq_candidato, nm_candidato
)
SELECT * FROM ranking ORDER BY nr_zona, posicao;

-- Os três primeiros colocados em votação em cada zona eleitoral.

WITH ranking_top_3 AS (
    SELECT
        nr_zona,
        nm_candidato,
        SUM(qt_votos_nominais_validos) AS votos,
        ROW_NUMBER() OVER (
            PARTITION BY nr_zona
            ORDER BY SUM(qt_votos_nominais_validos) DESC,
                     sq_candidato
        ) AS posicao
    FROM votacao_df
    WHERE ds_cargo = 'Deputado Distrital'
    GROUP BY nr_zona, sq_candidato, nm_candidato
)

SELECT *
FROM ranking_top_3
WHERE posicao <= 3
ORDER BY nr_zona, posicao;
-- identificar os dois candidatos mais votados em cada zona e calcular a diferença de votos entre eles.

WITH ranking AS (
    SELECT
        nr_zona,
        sq_candidato,
        nm_candidato,
        SUM(qt_votos_nominais_validos) AS votos,
        ROW_NUMBER() OVER (
            PARTITION BY nr_zona
            ORDER BY SUM(qt_votos_nominais_validos) DESC,
                     sq_candidato
        ) AS posicao
    FROM votacao_df
    WHERE ds_cargo = 'Deputado Distrital'
    GROUP BY nr_zona, sq_candidato, nm_candidato
)

SELECT
    a.nr_zona,
    a.nm_candidato AS primeiro,
    a.votos AS votos_primeiro,
    b.nm_candidato AS segundo,
    b.votos AS votos_segundo,
    a.votos - b.votos AS diferenca
FROM ranking a
JOIN ranking b
    ON a.nr_zona = b.nr_zona
WHERE a.posicao = 1
  AND b.posicao = 2
ORDER BY a.nr_zona;

-- Votos válidos para governador por candidato e zona eleitoral
SELECT
    nr_zona,
    sq_candidato,
    nm_candidato,
    SUM(qt_votos_nominais_validos) AS votos
FROM votacao_df
WHERE ds_cargo = 'Governador'
GROUP BY nr_zona, sq_candidato, nm_candidato
HAVING SUM(qt_votos_nominais_validos) > 0
ORDER BY nr_zona, votos DESC, sq_candidato;

-- Participação percentual de cada candidato a deputado distrital na zona
WITH votos_por_candidato AS (
    SELECT
        nr_zona,
        sq_candidato,
        nm_candidato,
        SUM(qt_votos_nominais_validos) AS votos
    FROM votacao_df
    WHERE ds_cargo = 'Deputado Distrital'
    GROUP BY nr_zona, sq_candidato, nm_candidato
)
SELECT
    nr_zona,
    nm_candidato,
    votos,
    SUM(votos) OVER (PARTITION BY nr_zona) AS total_votos_zona,
    ROUND(
        100.0 * votos / NULLIF(SUM(votos) OVER (PARTITION BY nr_zona), 0),
        2
    ) AS percentual_votos
FROM votos_por_candidato
ORDER BY nr_zona, votos DESC, sq_candidato;
