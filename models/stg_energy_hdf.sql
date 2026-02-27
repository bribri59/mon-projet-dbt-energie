WITH raw_data AS (
    SELECT * FROM {{ source('raw_energy_source', 'energy_hdf_raw') }}
)

SELECT
    `Région` as region, 
    `Code INSEE région` as code_insee,
    cast(Date as DATE) as date_obs,
    Heure as heure,
    cast(`Consommation _MW_` as INT64) as consommation_mw,
    cast(`Thermique _MW_` as INT64) as production_thermique_mw,
    cast(`Nucléaire _MW_` as INT64) as production_nucleaire_mw,
    safe_cast(nullif(`Eolien _MW_`, 'ND') as INT64) as production_eolien_mw,
    cast(`Solaire _MW_` as INT64) as production_solaire_mw
FROM raw_data