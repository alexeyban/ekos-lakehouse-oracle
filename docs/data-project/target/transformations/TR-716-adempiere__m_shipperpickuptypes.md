---
title: "TR-716 ADEMPIERE__M_SHIPPERPICKUPTYPES"
order: 1115
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.41c012
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-716 ADEMPIERE__M_SHIPPERPICKUPTYPES

How `silver_ADEMPIERE.M_SHIPPERPICKUPTYPES` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-716 |
| Input | `bronze_idem_ADEMPIERE.M_SHIPPERPICKUPTYPES` (from [ADEMPIERE.M_SHIPPERPICKUPTYPES](../../source/data-model/m/m_shipperpickuptypes.md)) |
| Output | `silver_ADEMPIERE.M_SHIPPERPICKUPTYPES` — [model page](../../target/silver/tables/adempiere__m_shipperpickuptypes.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_SHIPPERPICKUPTYPES`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_SHIPPERPICKUPTYPES_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_SHIPPERPICKUPTYPES_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `M_SHIPPER_ID`, `M_SHIPPERPICKUPTYPES_ID`, `M_SHIPPERPICKUPTYPES_UU`, `UPDATED`, `UPDATEDBY`, `M_SHIPPERPICKUPTYPESCFG_ID`, `NAME`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2107 | `silver_ADEMPIERE.M_SHIPPERPICKUPTYPES`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `M_SHIPPERPICKUPTYPESCFG_ID`, `M_SHIPPERPICKUPTYPES_ID`, `M_SHIPPER_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2950 | `silver_ADEMPIERE.M_SHIPPERPICKUPTYPES` has one row per `M_SHIPPERPICKUPTYPES_ID`. | unique: not run |
| CON-5939 | `ADEMPIERE__M_SHIPPERPICKUPTYPES`.`M_SHIPPERPICKUPTYPESCFG_ID` references ADEMPIERE__M_SHIPPERPICKUPTYPESCFG."M_SHIPPERPICKUPTYPESCFG_ID". | relationships → ADEMPIERE__M_SHIPPERPICKUPTYPESCFG."M_SHIPPERPICKUPTYPESCFG_ID": not run |
| CON-5940 | `ADEMPIERE__M_SHIPPERPICKUPTYPES`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_SHIPPERPICKUPTYPES_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_SHIPPERPICKUPTYPES` — [model page](../../target/silver/tables/adempiere__m_shipperpickuptypes.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_shipperpickuptypes-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
