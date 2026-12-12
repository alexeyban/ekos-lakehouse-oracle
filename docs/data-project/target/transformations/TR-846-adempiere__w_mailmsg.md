---
title: "TR-846 ADEMPIERE__W_MAILMSG"
order: 1245
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ec57ea
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-846 ADEMPIERE__W_MAILMSG

How `silver_ADEMPIERE.W_MAILMSG` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-846 |
| Input | `bronze_idem_ADEMPIERE.W_MAILMSG` (from [ADEMPIERE.W_MAILMSG](../../source/data-model/w/w_mailmsg.md)) |
| Output | `silver_ADEMPIERE.W_MAILMSG` — [model page](../../target/silver/tables/adempiere__w_mailmsg.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.W_MAILMSG`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `W_MAILMSG_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `W_MAILMSG_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `W_MAILMSG_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `W_STORE_ID`, `MAILMSGTYPE`, `SUBJECT` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2237 | `silver_ADEMPIERE.W_MAILMSG`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `MAILMSGTYPE`, `MESSAGE`, `NAME`, `SUBJECT`, `UPDATED`, `UPDATEDBY`, `W_MAILMSG_ID`, `W_STORE_ID` never NULL. | not_null (13 columns): not run 13 |
| CON-3080 | `silver_ADEMPIERE.W_MAILMSG` has one row per `W_MAILMSG_ID`. | unique: not run |
| CON-6471 | `ADEMPIERE__W_MAILMSG`.`W_STORE_ID` references ADEMPIERE__W_STORE."W_STORE_ID". | relationships → ADEMPIERE__W_STORE."W_STORE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each W_MAILMSG_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.W_MAILMSG` — [model page](../../target/silver/tables/adempiere__w_mailmsg.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__w_mailmsg-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
