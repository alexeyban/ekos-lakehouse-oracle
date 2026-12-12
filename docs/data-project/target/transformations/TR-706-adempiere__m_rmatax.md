---
title: "TR-706 ADEMPIERE__M_RMATAX"
order: 1105
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9c0913
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-706 ADEMPIERE__M_RMATAX

How `silver_ADEMPIERE.M_RMATAX` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-706 |
| Input | `bronze_idem_ADEMPIERE.M_RMATAX` (from [ADEMPIERE.M_RMATAX](../../source/data-model/m/m_rmatax.md)) |
| Output | `silver_ADEMPIERE.M_RMATAX` — [model page](../../target/silver/tables/adempiere__m_rmatax.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_RMATAX`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_TAX_ID`, `M_RMA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_TAX_ID`, `M_RMA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTAXINCLUDED` = computed as `CASE "ISTAXINCLUDED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_TAX_ID`, `CREATED`, `CREATEDBY`, `M_RMA_ID`, `M_RMATAX_UU`, `TAXAMT`, `TAXBASEAMT`, `UPDATED`, `UPDATEDBY`, `C_TAXPROVIDER_ID`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2097 | `silver_ADEMPIERE.M_RMATAX`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAX_ID`, `ISACTIVE`, `ISTAXINCLUDED`, `M_RMA_ID`, `PROCESSED`, `TAXAMT`, `TAXBASEAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2940 | `silver_ADEMPIERE.M_RMATAX` has one row per `C_TAX_ID`, `M_RMA_ID`. | unique combination (C_TAX_ID, M_RMA_ID): not run |
| CON-5924 | `ADEMPIERE__M_RMATAX`.`C_TAXPROVIDER_ID` references ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID". | relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID": not run |
| CON-5925 | `ADEMPIERE__M_RMATAX`.`C_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |
| CON-5926 | `ADEMPIERE__M_RMATAX`.`M_RMA_ID` references ADEMPIERE__M_RMA."M_RMA_ID". | relationships → ADEMPIERE__M_RMA."M_RMA_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_TAX_ID, M_RMA_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_RMATAX` — [model page](../../target/silver/tables/adempiere__m_rmatax.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_rmatax-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
