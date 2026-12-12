---
title: "TR-319 ADEMPIERE__CM_CHAT"
order: 718
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b0eb63
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-319 ADEMPIERE__CM_CHAT

How `silver_ADEMPIERE.CM_CHAT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-319 |
| Input | `bronze_idem_ADEMPIERE.CM_CHAT` (from [ADEMPIERE.CM_CHAT](../../source/data-model/cm/cm_chat.md)) |
| Output | `silver_ADEMPIERE.CM_CHAT` — [model page](../../target/silver/tables/adempiere__cm_chat.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_CHAT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_CHAT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_CHAT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `CM_CHAT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `AD_TABLE_ID`, `RECORD_ID`, `CONFIDENTIALTYPE`, `CM_CHATTYPE_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1713 | `silver_ADEMPIERE.CM_CHAT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CM_CHAT_ID`, `CONFIDENTIALTYPE`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-224 | `ADEMPIERE__CM_CHAT`.`CONFIDENTIALTYPE`: accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information (from application code). | accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information: not run |
| CON-225 | `ADEMPIERE__CM_CHAT`.`MODERATIONTYPE`: accepted values `A` After Publishing, `B` Before Publishing, `N` Not moderated (from application code). | accepted values `A` After Publishing, `B` Before Publishing, `N` Not moderated: not run |
| CON-2557 | `silver_ADEMPIERE.CM_CHAT` has one row per `CM_CHAT_ID`. | unique: not run |
| CON-4174 | `ADEMPIERE__CM_CHAT`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-4175 | `ADEMPIERE__CM_CHAT`.`CM_CHATTYPE_ID` references ADEMPIERE__CM_CHATTYPE."CM_CHATTYPE_ID". | relationships → ADEMPIERE__CM_CHATTYPE."CM_CHATTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_CHAT_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.CM_CHAT` — [model page](../../target/silver/tables/adempiere__cm_chat.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__cm_chat-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
