---
title: "TR-717 ADEMPIERE__M_SHIPPERPICKUPTYPESCFG"
order: 1116
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1b60ec
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-717 ADEMPIERE__M_SHIPPERPICKUPTYPESCFG

How `silver_ADEMPIERE.M_SHIPPERPICKUPTYPESCFG` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-717 |
| Input | `bronze_idem_ADEMPIERE.M_SHIPPERPICKUPTYPESCFG` (from [ADEMPIERE.M_SHIPPERPICKUPTYPESCFG](../../source/data-model/m/m_shipperpickuptypescfg.md)) |
| Output | `silver_ADEMPIERE.M_SHIPPERPICKUPTYPESCFG` — [model page](../../target/silver/tables/adempiere__m_shipperpickuptypescfg.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_SHIPPERPICKUPTYPESCFG`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_SHIPPERPICKUPTYPESCFG_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_SHIPPERPICKUPTYPESCFG_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE`, `M_SHIPPERCFG_ID`, `M_SHIPPERPICKUPTYPESCFG_ID`, `M_SHIPPERPICKUPTYPESCFG_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2108 | `silver_ADEMPIERE.M_SHIPPERPICKUPTYPESCFG`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `M_SHIPPERCFG_ID`, `M_SHIPPERPICKUPTYPESCFG_ID`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (12 columns): not run 12 |
| CON-2951 | `silver_ADEMPIERE.M_SHIPPERPICKUPTYPESCFG` has one row per `M_SHIPPERPICKUPTYPESCFG_ID`. | unique: not run |
| CON-5941 | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG`.`M_SHIPPERCFG_ID` references ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID". | relationships → ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_SHIPPERPICKUPTYPESCFG_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_SHIPPERPICKUPTYPESCFG` — [model page](../../target/silver/tables/adempiere__m_shipperpickuptypescfg.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_shipperpickuptypescfg-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
