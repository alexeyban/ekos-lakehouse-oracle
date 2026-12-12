---
title: "TR-320 ADEMPIERE__CM_CHATENTRY"
order: 719
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.13a89c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-320 ADEMPIERE__CM_CHATENTRY

How `silver_ADEMPIERE.CM_CHATENTRY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-320 |
| Input | `bronze_idem_ADEMPIERE.CM_CHATENTRY` (from [ADEMPIERE.CM_CHATENTRY](../../source/data-model/cm/cm_chatentry.md)) |
| Output | `silver_ADEMPIERE.CM_CHATENTRY` — [model page](../../target/silver/tables/adempiere__cm_chatentry.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_CHATENTRY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_CHATENTRY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_CHATENTRY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `CM_CHATENTRY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `CM_CHAT_ID`, `CONFIDENTIALTYPE`, `CHARACTERDATA`, `CM_CHATENTRYPARENT_ID`, `CM_CHATENTRYGRANDPARENT_ID` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1714 | `silver_ADEMPIERE.CM_CHATENTRY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CHATENTRYTYPE`, `CM_CHATENTRY_ID`, `CM_CHAT_ID`, `CONFIDENTIALTYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-226 | `ADEMPIERE__CM_CHATENTRY`.`CHATENTRYTYPE`: accepted values `F` Forum (threaded), `N` Note (flat), `W` Wiki (from application code). | accepted values `F` Forum (threaded), `N` Note (flat), `W` Wiki: not run |
| CON-227 | `ADEMPIERE__CM_CHATENTRY`.`CONFIDENTIALTYPE`: accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information (from application code). | accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information: not run |
| CON-228 | `ADEMPIERE__CM_CHATENTRY`.`MODERATORSTATUS`: accepted values `N` Not Displayed, `P` Published, `R` To be reviewed, `S` Suspicious (from application code). | accepted values `N` Not Displayed, `P` Published, `R` To be reviewed, `S` Suspicious: not run |
| CON-2558 | `silver_ADEMPIERE.CM_CHATENTRY` has one row per `CM_CHATENTRY_ID`. | unique: not run |
| CON-4176 | `ADEMPIERE__CM_CHATENTRY`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4177 | `ADEMPIERE__CM_CHATENTRY`.`CM_CHATENTRYGRANDPARENT_ID` references ADEMPIERE__CM_CHATENTRY."CM_CHATENTRY_ID". | relationships → ADEMPIERE__CM_CHATENTRY."CM_CHATENTRY_ID": not run |
| CON-4178 | `ADEMPIERE__CM_CHATENTRY`.`CM_CHATENTRYPARENT_ID` references ADEMPIERE__CM_CHATENTRY."CM_CHATENTRY_ID". | relationships → ADEMPIERE__CM_CHATENTRY."CM_CHATENTRY_ID": not run |
| CON-4179 | `ADEMPIERE__CM_CHATENTRY`.`CM_CHAT_ID` references ADEMPIERE__CM_CHAT."CM_CHAT_ID". | relationships → ADEMPIERE__CM_CHAT."CM_CHAT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_CHATENTRY_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.CM_CHATENTRY` — [model page](../../target/silver/tables/adempiere__cm_chatentry.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__cm_chatentry-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
