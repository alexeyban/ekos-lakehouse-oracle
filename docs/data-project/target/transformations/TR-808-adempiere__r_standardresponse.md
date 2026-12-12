---
title: "TR-808 ADEMPIERE__R_STANDARDRESPONSE"
order: 1207
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.36d389
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-808 ADEMPIERE__R_STANDARDRESPONSE

How `silver_ADEMPIERE.R_STANDARDRESPONSE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-808 |
| Input | `bronze_idem_ADEMPIERE.R_STANDARDRESPONSE` (from [ADEMPIERE.R_STANDARDRESPONSE](../../source/data-model/r/r_standardresponse.md)) |
| Output | `silver_ADEMPIERE.R_STANDARDRESPONSE` — [model page](../../target/silver/tables/adempiere__r_standardresponse.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_STANDARDRESPONSE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_STANDARDRESPONSE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_STANDARDRESPONSE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `R_STANDARDRESPONSE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `RESPONSETEXT`, `R_STANDARDRESPONSE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2199 | `silver_ADEMPIERE.R_STANDARDRESPONSE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `RESPONSETEXT`, `R_STANDARDRESPONSE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-3042 | `silver_ADEMPIERE.R_STANDARDRESPONSE` has one row per `R_STANDARDRESPONSE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_STANDARDRESPONSE_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_STANDARDRESPONSE` — [model page](../../target/silver/tables/adempiere__r_standardresponse.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__r_standardresponse-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
