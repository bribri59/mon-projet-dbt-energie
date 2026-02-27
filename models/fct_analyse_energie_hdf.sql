SELECT
    date_obs,
    heure,
    consommation_mw,
    production_nucleaire_mw,
    production_eolien_mw,
    production_solaire_mw,
    (production_eolien_mw + production_solaire_mw) as production_verte_totale_mw,
    safe_divide((production_eolien_mw + production_solaire_mw), consommation_mw) * 100 as part_renouvelable_pct,
    case when consommation_mw > 6000 then 'Pic de consommation' else 'Normal' end as statut_consommation
FROM {{ ref('stg_energy_hdf') }}
WHERE consommation_mw IS NOT NULL