---
title: "TR-543 ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE"
order: 942
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b45372
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-543 ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE

How `silver_ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-543 |
| Input | `bronze_idem_ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE` (from [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE](../../source/data-model/dd/dd_networkdistributionline.md)) |
| Output | `silver_ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE` — [model page](../../target/silver/tables/adempiere__dd_networkdistributionline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `DD_NETWORKDISTRIBUTIONLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `DD_NETWORKDISTRIBUTIONLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DD_NETWORKDISTRIBUTIONLINE_ID`, `M_SHIPPER_ID`, `M_WAREHOUSESOURCE_ID`, `PERCENT`, `TRANSFERTTIME`, `UPDATED`, `UPDATEDBY`, `VALIDTO` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1935 | `silver_ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DD_NETWORKDISTRIBUTIONLINE_ID`, `DD_NETWORKDISTRIBUTION_ID`, `ISACTIVE`, `M_SHIPPER_ID`, `M_WAREHOUSESOURCE_ID`, `M_WAREHOUSE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2779 | `silver_ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE` has one row per `DD_NETWORKDISTRIBUTIONLINE_ID`. | unique: not run |
| CON-5172 | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE`.`DD_NETWORKDISTRIBUTION_ID` references ADEMPIERE__DD_NETWORKDISTRIBUTION."DD_NETWORKDISTRIBUTION_ID". | relationships → ADEMPIERE__DD_NETWORKDISTRIBUTION."DD_NETWORKDISTRIBUTION_ID": not run |
| CON-5173 | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |
| CON-5174 | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE`.`M_WAREHOUSESOURCE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5175 | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each DD_NETWORKDISTRIBUTIONLINE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE` — [model page](../../target/silver/tables/adempiere__dd_networkdistributionline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__dd_networkdistributionline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
