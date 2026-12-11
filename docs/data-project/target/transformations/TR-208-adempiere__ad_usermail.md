---
title: "TR-208 ADEMPIERE__AD_USERMAIL"
order: 607
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f1742d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-208 ADEMPIERE__AD_USERMAIL

|  |  |
|---|---|
| ID | TR-208 |
| Input | `bronze_idem_ADEMPIERE.AD_USERMAIL` (from [ADEMPIERE.AD_USERMAIL](../../source/tables/adempiere.ad_usermail.md)) |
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
| BR-127 | `ADEMPIERE__AD_USERMAIL`.`ISDELIVERED`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| CON-1061 | `silver_ADEMPIERE.AD_USERMAIL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USERMAIL_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-1906 | `silver_ADEMPIERE.AD_USERMAIL` has one row per `AD_USERMAIL_ID`. | unique: not run |
| CON-3250 | `ADEMPIERE__AD_USERMAIL`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3251 | `ADEMPIERE__AD_USERMAIL`.`R_MAILTEXT_ID` references ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID". | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID": not run |
| CON-3252 | `ADEMPIERE__AD_USERMAIL`.`W_MAILMSG_ID` references ADEMPIERE__W_MAILMSG."W_MAILMSG_ID". | relationships → ADEMPIERE__W_MAILMSG."W_MAILMSG_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERMAIL_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USERMAIL` — [model page](../../target/silver/tables/adempiere__ad_usermail.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_usermail-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
