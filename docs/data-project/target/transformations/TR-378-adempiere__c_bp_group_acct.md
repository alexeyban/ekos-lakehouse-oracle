---
title: "TR-378 ADEMPIERE__C_BP_GROUP_ACCT"
order: 777
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.bc8736
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-378 ADEMPIERE__C_BP_GROUP_ACCT

|  |  |
|---|---|
| ID | TR-378 |
| Input | `bronze_idem_ADEMPIERE.C_BP_GROUP_ACCT` (from [ADEMPIERE.C_BP_GROUP_ACCT](../../source/tables/adempiere.c_bp_group_acct.md)) |
| Output | `silver_ADEMPIERE.C_BP_GROUP_ACCT` — [model page](../../target/silver/tables/adempiere__c_bp_group_acct.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BP_GROUP_ACCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
7. (result) Pass through `C_ACCTSCHEMA_ID`, `C_BP_GROUP_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_RECEIVABLE_ACCT`, `C_PREPAYMENT_ACCT`, `V_LIABILITY_ACCT`, `V_LIABILITY_SERVICES_ACCT` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1230 | `silver_ADEMPIERE.C_BP_GROUP_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_BP_GROUP_ID`, `C_PREPAYMENT_ACCT`, `C_RECEIVABLE_ACCT`, `ISACTIVE`, `NOTINVOICEDRECEIPTS_ACCT`, `PAYDISCOUNT_EXP_ACCT`, `PAYDISCOUNT_REV_ACCT`, `UPDATED`, `UPDATEDBY`, `V_LIABILITY_ACCT`, `V_PREPAYMENT_ACCT`, `WRITEOFF_ACCT` never NULL. | not_null (17 columns): not run 17 |
| CON-2074 | `silver_ADEMPIERE.C_BP_GROUP_ACCT` has one row per `C_ACCTSCHEMA_ID`, `C_BP_GROUP_ID`. | unique combination (C_ACCTSCHEMA_ID, C_BP_GROUP_ID): not run |
| CON-3919 | `ADEMPIERE__C_BP_GROUP_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3920 | `ADEMPIERE__C_BP_GROUP_ACCT`.`C_BP_GROUP_ID` references ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID". | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID": not run |
| CON-3921 | `ADEMPIERE__C_BP_GROUP_ACCT`.`C_PREPAYMENT_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3922 | `ADEMPIERE__C_BP_GROUP_ACCT`.`C_RECEIVABLE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3923 | `ADEMPIERE__C_BP_GROUP_ACCT`.`C_RECEIVABLE_SERVICES_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3924 | `ADEMPIERE__C_BP_GROUP_ACCT`.`NOTINVOICEDRECEIPTS_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3925 | `ADEMPIERE__C_BP_GROUP_ACCT`.`NOTINVOICEDRECEIVABLES_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3926 | `ADEMPIERE__C_BP_GROUP_ACCT`.`NOTINVOICEDREVENUE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3927 | `ADEMPIERE__C_BP_GROUP_ACCT`.`PAYDISCOUNT_EXP_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3928 | `ADEMPIERE__C_BP_GROUP_ACCT`.`PAYDISCOUNT_REV_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3929 | `ADEMPIERE__C_BP_GROUP_ACCT`.`UNEARNEDREVENUE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3930 | `ADEMPIERE__C_BP_GROUP_ACCT`.`V_LIABILITY_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3931 | `ADEMPIERE__C_BP_GROUP_ACCT`.`V_LIABILITY_SERVICES_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3932 | `ADEMPIERE__C_BP_GROUP_ACCT`.`V_PREPAYMENT_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3933 | `ADEMPIERE__C_BP_GROUP_ACCT`.`WRITEOFF_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- No row is dropped by a filter.
- 33 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BP_GROUP_ACCT` — [model page](../../target/silver/tables/adempiere__c_bp_group_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bp_group_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
