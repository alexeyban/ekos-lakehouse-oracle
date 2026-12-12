---
title: "TR-810 ADEMPIERE__R_STATUSCATEGORY"
order: 1209
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.0d39d5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-810 ADEMPIERE__R_STATUSCATEGORY

How `silver_ADEMPIERE.R_STATUSCATEGORY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-810 |
| Input | `bronze_idem_ADEMPIERE.R_STATUSCATEGORY` (from [ADEMPIERE.R_STATUSCATEGORY](../../source/data-model/r/r_statuscategory.md)) |
| Output | `silver_ADEMPIERE.R_STATUSCATEGORY` — [model page](../../target/silver/tables/adempiere__r_statuscategory.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_STATUSCATEGORY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_STATUSCATEGORY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_STATUSCATEGORY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `R_STATUSCATEGORY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `R_STATUSCATEGORY_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2201 | `silver_ADEMPIERE.R_STATUSCATEGORY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `NAME`, `R_STATUSCATEGORY_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-3044 | `silver_ADEMPIERE.R_STATUSCATEGORY` has one row per `R_STATUSCATEGORY_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_STATUSCATEGORY_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_STATUSCATEGORY` — [model page](../../target/silver/tables/adempiere__r_statuscategory.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__r_statuscategory-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
