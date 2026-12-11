---
title: "TR-355 ADEMPIERE__C_ADDRESSTRANSACTION"
order: 754
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ebb25b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-355 ADEMPIERE__C_ADDRESSTRANSACTION

|  |  |
|---|---|
| ID | TR-355 |
| Input | `bronze_idem_ADEMPIERE.C_ADDRESSTRANSACTION` (from [ADEMPIERE.C_ADDRESSTRANSACTION](../../source/tables/adempiere.c_addresstransaction.md)) |
| Output | `silver_ADEMPIERE.C_ADDRESSTRANSACTION` — [model page](../../target/silver/tables/adempiere__c_addresstransaction.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ADDRESSTRANSACTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ADDRESSTRANSACTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ADDRESSTRANSACTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `ADDRESS1`, `ADDRESS2`, `ADDRESS3`, `ADDRESS4`, `C_ADDRESSTRANSACTION_ID`, `C_ADDRESSTRANSACTION_UU`, `C_ADDRESSVALIDATION_ID`, `C_LOCATION_ID`, `CITY`, `CREATED` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1207 | `silver_ADEMPIERE.C_ADDRESSTRANSACTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ADDRESSTRANSACTION_ID`, `C_ADDRESSVALIDATION_ID`, `ISACTIVE`, `ISVALID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2051 | `silver_ADEMPIERE.C_ADDRESSTRANSACTION` has one row per `C_ADDRESSTRANSACTION_ID`. | unique: not run |
| CON-3801 | `ADEMPIERE__C_ADDRESSTRANSACTION`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3802 | `ADEMPIERE__C_ADDRESSTRANSACTION`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3803 | `ADEMPIERE__C_ADDRESSTRANSACTION`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3804 | `ADEMPIERE__C_ADDRESSTRANSACTION`.`C_ADDRESSVALIDATION_ID` references ADEMPIERE__C_ADDRESSVALIDATION."C_ADDRESSVALIDATION_ID". | relationships → ADEMPIERE__C_ADDRESSVALIDATION."C_ADDRESSVALIDATION_ID": not run |
| CON-3805 | `ADEMPIERE__C_ADDRESSTRANSACTION`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-3806 | `ADEMPIERE__C_ADDRESSTRANSACTION`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ADDRESSTRANSACTION_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ADDRESSTRANSACTION` — [model page](../../target/silver/tables/adempiere__c_addresstransaction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_addresstransaction-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
