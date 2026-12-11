---
title: "TR-376 ADEMPIERE__C_BP_EMPLOYEE_ACCT"
order: 775
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.191cd6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-376 ADEMPIERE__C_BP_EMPLOYEE_ACCT

|  |  |
|---|---|
| ID | TR-376 |
| Input | `bronze_idem_ADEMPIERE.C_BP_EMPLOYEE_ACCT` (from [ADEMPIERE.C_BP_EMPLOYEE_ACCT](../../source/tables/adempiere.c_bp_employee_acct.md)) |
| Output | `silver_ADEMPIERE.C_BP_EMPLOYEE_ACCT` — [model page](../../target/silver/tables/adempiere__c_bp_employee_acct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BP_EMPLOYEE_ACCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BPARTNER_ID`, `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BPARTNER_ID`, `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_BPARTNER_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `E_EXPENSE_ACCT`, `E_PREPAYMENT_ACCT`, `C_BP_EMPLOYEE_ACCT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1228 | `silver_ADEMPIERE.C_BP_EMPLOYEE_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_BPARTNER_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2072 | `silver_ADEMPIERE.C_BP_EMPLOYEE_ACCT` has one row per `C_BPARTNER_ID`, `C_ACCTSCHEMA_ID`. | unique combination (C_BPARTNER_ID, C_ACCTSCHEMA_ID): not run |
| CON-3909 | `ADEMPIERE__C_BP_EMPLOYEE_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3910 | `ADEMPIERE__C_BP_EMPLOYEE_ACCT`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3911 | `ADEMPIERE__C_BP_EMPLOYEE_ACCT`.`E_EXPENSE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3912 | `ADEMPIERE__C_BP_EMPLOYEE_ACCT`.`E_PREPAYMENT_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BPARTNER_ID, C_ACCTSCHEMA_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BP_EMPLOYEE_ACCT` — [model page](../../target/silver/tables/adempiere__c_bp_employee_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bp_employee_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
