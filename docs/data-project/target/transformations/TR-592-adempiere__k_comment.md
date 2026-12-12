---
title: "TR-592 ADEMPIERE__K_COMMENT"
order: 991
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4182f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-592 ADEMPIERE__K_COMMENT

How `silver_ADEMPIERE.K_COMMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-592 |
| Input | `bronze_idem_ADEMPIERE.K_COMMENT` (from [ADEMPIERE.K_COMMENT](../../source/data-model/k/k_comment.md)) |
| Output | `silver_ADEMPIERE.K_COMMENT` — [model page](../../target/silver/tables/adempiere__k_comment.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.K_COMMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `K_COMMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `K_COMMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPUBLIC` = computed as `CASE "ISPUBLIC" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `K_COMMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `K_ENTRY_ID`, `RATING`, `AD_SESSION_ID`, `TEXTMSG`, `K_COMMENT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1983 | `silver_ADEMPIERE.K_COMMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISPUBLIC`, `K_COMMENT_ID`, `K_ENTRY_ID`, `RATING`, `TEXTMSG`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2826 | `silver_ADEMPIERE.K_COMMENT` has one row per `K_COMMENT_ID`. | unique: not run |
| CON-5438 | `ADEMPIERE__K_COMMENT`.`AD_SESSION_ID` references ADEMPIERE__AD_SESSION."AD_SESSION_ID". | relationships → ADEMPIERE__AD_SESSION."AD_SESSION_ID": not run |
| CON-5439 | `ADEMPIERE__K_COMMENT`.`K_ENTRY_ID` references ADEMPIERE__K_ENTRY."K_ENTRY_ID". | relationships → ADEMPIERE__K_ENTRY."K_ENTRY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each K_COMMENT_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.K_COMMENT` — [model page](../../target/silver/tables/adempiere__k_comment.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__k_comment-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
