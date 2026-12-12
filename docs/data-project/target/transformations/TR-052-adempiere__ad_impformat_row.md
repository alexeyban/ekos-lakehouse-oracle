---
title: "TR-052 ADEMPIERE__AD_IMPFORMAT_ROW"
order: 451
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.269aef
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-052 ADEMPIERE__AD_IMPFORMAT_ROW

How `silver_ADEMPIERE.AD_IMPFORMAT_ROW` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-052 |
| Input | `bronze_idem_ADEMPIERE.AD_IMPFORMAT_ROW` (from [ADEMPIERE.AD_IMPFORMAT_ROW](../../source/data-model/ad/ad_impformat_row.md)) |
| Output | `silver_ADEMPIERE.AD_IMPFORMAT_ROW` — [model page](../../target/silver/tables/adempiere__ad_impformat_row.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_IMPFORMAT_ROW`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_IMPFORMAT_ROW_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_IMPFORMAT_ROW_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `DIVIDEBY100` = computed as `CASE "DIVIDEBY100" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_IMPFORMAT_ROW_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_IMPFORMAT_ID`, `SEQNO`, `NAME`, `AD_COLUMN_ID`, `STARTNO` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-036 | `ADEMPIERE__AD_IMPFORMAT_ROW`.`DATATYPE`: accepted values `C` Constant, `D` Date, `N` Number, `S` String (from application code). | accepted values `C` Constant, `D` Date, `N` Number, `S` String: not run |
| CON-1446 | `silver_ADEMPIERE.AD_IMPFORMAT_ROW`: `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_IMPFORMAT_ID`, `AD_IMPFORMAT_ROW_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DATATYPE`, `DECIMALPOINT`, `DIVIDEBY100`, `ISACTIVE`, `NAME`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2292 | `silver_ADEMPIERE.AD_IMPFORMAT_ROW` has one row per `AD_IMPFORMAT_ROW_ID`. | unique: not run |
| CON-3241 | `ADEMPIERE__AD_IMPFORMAT_ROW`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3242 | `ADEMPIERE__AD_IMPFORMAT_ROW`.`AD_IMPFORMAT_ID` references ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID". | relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_IMPFORMAT_ROW_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_IMPFORMAT_ROW` — [model page](../../target/silver/tables/adempiere__ad_impformat_row.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_impformat_row-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
