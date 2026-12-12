---
title: "TR-208 ADEMPIERE__AD_USERMAIL"
order: 607
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.eac532
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-208 ADEMPIERE__AD_USERMAIL

How `silver_ADEMPIERE.AD_USERMAIL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-208 |
| Input | `bronze_idem_ADEMPIERE.AD_USERMAIL` (from [ADEMPIERE.AD_USERMAIL](../../source/data-model/ad/ad_usermail.md)) |
| Output | `silver_ADEMPIERE.AD_USERMAIL` — [model page](../../target/silver/tables/adempiere__ad_usermail.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERMAIL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERMAIL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERMAIL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_USERMAIL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USER_ID`, `R_MAILTEXT_ID`, `W_MAILMSG_ID`, `MESSAGEID`, `DELIVERYCONFIRMATION` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-127 | `ADEMPIERE__AD_USERMAIL`.`ISDELIVERED`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-1602 | `silver_ADEMPIERE.AD_USERMAIL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USERMAIL_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2447 | `silver_ADEMPIERE.AD_USERMAIL` has one row per `AD_USERMAIL_ID`. | unique: not run |
| CON-3791 | `ADEMPIERE__AD_USERMAIL`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3792 | `ADEMPIERE__AD_USERMAIL`.`R_MAILTEXT_ID` references ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID". | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID": not run |
| CON-3793 | `ADEMPIERE__AD_USERMAIL`.`W_MAILMSG_ID` references ADEMPIERE__W_MAILMSG."W_MAILMSG_ID". | relationships → ADEMPIERE__W_MAILMSG."W_MAILMSG_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERMAIL_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USERMAIL` — [model page](../../target/silver/tables/adempiere__ad_usermail.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_usermail-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
