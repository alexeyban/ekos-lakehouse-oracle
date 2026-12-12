---
title: "TR-711 ADEMPIERE__M_SHIPPERCFG"
order: 1110
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.368eaf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-711 ADEMPIERE__M_SHIPPERCFG

How `silver_ADEMPIERE.M_SHIPPERCFG` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-711 |
| Input | `bronze_idem_ADEMPIERE.M_SHIPPERCFG` (from [ADEMPIERE.M_SHIPPERCFG](../../source/data-model/m/m_shippercfg.md)) |
| Output | `silver_ADEMPIERE.M_SHIPPERCFG` — [model page](../../target/silver/tables/adempiere__m_shippercfg.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_SHIPPERCFG`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_SHIPPERCFG_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_SHIPPERCFG_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISINTERNATIONAL` = computed as `CASE "ISINTERNATIONAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISONLINE` = computed as `CASE "ISONLINE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISRESIDENTIAL` = computed as `CASE "ISRESIDENTIAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISSATURDAYDELIVERY` = computed as `CASE "ISSATURDAYDELIVERY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `NAME`, `SHIPPINGSERVICECODE`, `TRACKINGURL`, `UPDATED`, `UPDATEDBY`, `M_SHIPPERCFG_ID`, `M_SHIPPERCFG_UU` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2102 | `silver_ADEMPIERE.M_SHIPPERCFG`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISINTERNATIONAL`, `ISONLINE`, `ISRESIDENTIAL`, `ISSATURDAYDELIVERY`, `M_SHIPPERCFG_ID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2945 | `silver_ADEMPIERE.M_SHIPPERCFG` has one row per `M_SHIPPERCFG_ID`. | unique: not run |
| CON-5932 | `ADEMPIERE__M_SHIPPERCFG`.`M_SHIPPINGPROCESSORCFG_ID` references ADEMPIERE__M_SHIPPINGPROCESSORCFG."M_SHIPPINGPROCESSORCFG_ID". | relationships → ADEMPIERE__M_SHIPPINGPROCESSORCFG."M_SHIPPINGPROCESSORCFG_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_SHIPPERCFG_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_SHIPPERCFG` — [model page](../../target/silver/tables/adempiere__m_shippercfg.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_shippercfg-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
