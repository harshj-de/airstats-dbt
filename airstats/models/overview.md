{% docs __overview__ %}
# AirStats dbt project

This project turns the OurAirports open dataset into clean, tested tables in Snowflake.

## Layers
- **Bronze** (`src_*`, ephemeral): renames the raw columns. Nothing is created in Snowflake.
- **Silver** (`silver_*`, tables): cleaned data with tests and documentation.
- **Snapshots** (`scd_*`): history of changes to airports and runways (SCD Type 2).

## How the silver tables connect

```
silver_runways ──┐
                 ├──► silver_airports (airport_ident)
silver_airport_comments ──┘
```

- **silver_airports** is the centre. One row per airport, keyed by `airport_ident`.
- **silver_runways** links to an airport through `airport_ident`. An airport can have many runways.
- **silver_airport_comments** links to an airport through `airport_ident`. An airport can have many comments.

## Known data issues
- About 9% of comments (1,367) point to airports that are no longer in `silver_airports`, most likely deleted or re-coded airports. The relationships test is set to **warn**, and the failing rows are stored in the `dbt_test__audit` schema.
- Runways with an empty surface are labelled `__UNKNOWN__`.
{% enddocs %}