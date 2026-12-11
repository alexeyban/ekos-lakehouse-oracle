---
title: "TR-356 ADEMPIERE__C_ADDRESSVALIDATION"
order: 755
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ef6677
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-356 ADEMPIERE__C_ADDRESSVALIDATION

|  |  |
|---|---|
| ID | TR-356 |
| Input | `bronze_idem_ADEMPIERE.C_ADDRESSVALIDATION` (from [ADEMPIERE.C_ADDRESSVALIDATION](../../source/tables/adempiere.c_addressvalidation.md)) |
| Output | `silver_ADEMPIERE.C_ADDRESSVALIDATION` — [model page](../../target/silver/tables/adempiere__c_addressvalidation.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ADDRESSVALIDATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ADDRESSVALIDATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ADDRESSVALIDATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_ADDRESSVALIDATION_ID`, `C_ADDRESSVALIDATION_UU`, `C_ADDRESSVALIDATIONCFG_ID`, `CONNECTIONKEY`, `CONNECTIONPASSWORD`, `CREATED`, `CREATEDBY`, `NAME`, `UPDATED`, `UPDATEDBY` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1208 | `silver_ADEMPIERE.C_ADDRESSVALIDATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONNECTIONPASSWORD`, `CREATED`, `CREATEDBY`, `C_ADDRESSVALIDATIONCFG_ID`, `C_ADDRESSVALIDATION_ID`, `ISACTIVE`, `NAME`, `SEQNO`, `UPDATED`, `UPDATEDBY`, `USERID` never NULL. | not_null (13 columns): not run 13 |
| CON-2052 | `silver_ADEMPIERE.C_ADDRESSVALIDATION` has one row per `C_ADDRESSVALIDATION_ID`. | unique: not run |
| CON-3807 | `ADEMPIERE__C_ADDRESSVALIDATION`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3808 | `ADEMPIERE__C_ADDRESSVALIDATION`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3809 | `ADEMPIERE__C_ADDRESSVALIDATION`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3810 | `ADEMPIERE__C_ADDRESSVALIDATION`.`C_ADDRESSVALIDATIONCFG_ID` references ADEMPIERE__C_ADDRESSVALIDATIONCFG."C_ADDRESSVALIDATIONCFG_ID". | relationships → ADEMPIERE__C_ADDRESSVALIDATIONCFG."C_ADDRESSVALIDATIONCFG_ID": not run |
| CON-3811 | `ADEMPIERE__C_ADDRESSVALIDATION`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ADDRESSVALIDATION_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ADDRESSVALIDATION` — [model page](../../target/silver/tables/adempiere__c_addressvalidation.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_addressvalidation-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
