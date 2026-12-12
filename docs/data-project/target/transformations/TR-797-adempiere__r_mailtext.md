---
title: "TR-797 ADEMPIERE__R_MAILTEXT"
order: 1196
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d9fa6a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-797 ADEMPIERE__R_MAILTEXT

How `silver_ADEMPIERE.R_MAILTEXT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-797 |
| Input | `bronze_idem_ADEMPIERE.R_MAILTEXT` (from [ADEMPIERE.R_MAILTEXT](../../source/data-model/r/r_mailtext.md)) |
| Output | `silver_ADEMPIERE.R_MAILTEXT` — [model page](../../target/silver/tables/adempiere__r_mailtext.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_MAILTEXT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_MAILTEXT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_MAILTEXT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISHTML` = computed as `CASE "ISHTML" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `R_MAILTEXT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `MAILHEADER`, `MAILTEXT2`, `MAILTEXT3`, `R_MAILTEXT_UU` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2188 | `silver_ADEMPIERE.R_MAILTEXT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISHTML`, `NAME`, `R_MAILTEXT_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-3031 | `silver_ADEMPIERE.R_MAILTEXT` has one row per `R_MAILTEXT_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_MAILTEXT_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_MAILTEXT` — [model page](../../target/silver/tables/adempiere__r_mailtext.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__r_mailtext-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
