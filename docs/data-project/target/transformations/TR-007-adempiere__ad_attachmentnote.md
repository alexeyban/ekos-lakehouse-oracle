---
title: "TR-007 ADEMPIERE__AD_ATTACHMENTNOTE"
order: 406
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d39e96
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-007 ADEMPIERE__AD_ATTACHMENTNOTE

How `silver_ADEMPIERE.AD_ATTACHMENTNOTE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-007 |
| Input | `bronze_idem_ADEMPIERE.AD_ATTACHMENTNOTE` (from [ADEMPIERE.AD_ATTACHMENTNOTE](../../source/data-model/ad/ad_attachmentnote.md)) |
| Output | `silver_ADEMPIERE.AD_ATTACHMENTNOTE` — [model page](../../target/silver/tables/adempiere__ad_attachmentnote.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ATTACHMENTNOTE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ATTACHMENTNOTE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ATTACHMENTNOTE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_ATTACHMENTNOTE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_ATTACHMENT_ID`, `AD_USER_ID`, `TITLE`, `TEXTMSG`, `AD_ATTACHMENTNOTE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1401 | `silver_ADEMPIERE.AD_ATTACHMENTNOTE`: `AD_ATTACHMENTNOTE_ID`, `AD_ATTACHMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `TEXTMSG`, `TITLE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2247 | `silver_ADEMPIERE.AD_ATTACHMENTNOTE` has one row per `AD_ATTACHMENTNOTE_ID`. | unique: not run |
| CON-3098 | `ADEMPIERE__AD_ATTACHMENTNOTE`.`AD_ATTACHMENT_ID` references ADEMPIERE__AD_ATTACHMENT."AD_ATTACHMENT_ID". | relationships → ADEMPIERE__AD_ATTACHMENT."AD_ATTACHMENT_ID": not run |
| CON-3099 | `ADEMPIERE__AD_ATTACHMENTNOTE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ATTACHMENTNOTE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ATTACHMENTNOTE` — [model page](../../target/silver/tables/adempiere__ad_attachmentnote.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_attachmentnote-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
