---
title: "TR-388 ADEMPIERE__C_CASHBOOK_ACCT"
order: 787
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.370feb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-388 ADEMPIERE__C_CASHBOOK_ACCT

|  |  |
|---|---|
| ID | TR-388 |
| Input | `bronze_idem_ADEMPIERE.C_CASHBOOK_ACCT` (from [ADEMPIERE.C_CASHBOOK_ACCT](../../source/tables/adempiere.c_cashbook_acct.md)) |
| Output | `silver_ADEMPIERE.C_CASHBOOK_ACCT` — [model page](../../target/silver/tables/adempiere__c_cashbook_acct.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CASHBOOK_ACCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_CASHBOOK_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `CB_ASSET_ACCT`, `CB_CASHTRANSFER_ACCT`, `CB_DIFFERENCES_ACCT`, `CB_EXPENSE_ACCT` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1240 | `silver_ADEMPIERE.C_CASHBOOK_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CASHBOOK_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2084 | `silver_ADEMPIERE.C_CASHBOOK_ACCT` has one row per `C_CASHBOOK_ID`, `C_ACCTSCHEMA_ID`. | unique combination (C_CASHBOOK_ID, C_ACCTSCHEMA_ID): not run |
| CON-3966 | `ADEMPIERE__C_CASHBOOK_ACCT`.`CB_ASSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3967 | `ADEMPIERE__C_CASHBOOK_ACCT`.`CB_CASHTRANSFER_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3968 | `ADEMPIERE__C_CASHBOOK_ACCT`.`CB_DIFFERENCES_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3969 | `ADEMPIERE__C_CASHBOOK_ACCT`.`CB_EXPENSE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3970 | `ADEMPIERE__C_CASHBOOK_ACCT`.`CB_RECEIPT_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3971 | `ADEMPIERE__C_CASHBOOK_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3972 | `ADEMPIERE__C_CASHBOOK_ACCT`.`C_CASHBOOK_ID` references ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID". | relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID": not run |

## Error handling

- No row is dropped by a filter.
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CASHBOOK_ACCT` — [model page](../../target/silver/tables/adempiere__c_cashbook_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_cashbook_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
