---
title: "TR-363 ADEMPIERE__C_BANKACCOUNT_ACCT"
order: 762
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.28131a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-363 ADEMPIERE__C_BANKACCOUNT_ACCT

|  |  |
|---|---|
| ID | TR-363 |
| Input | `bronze_idem_ADEMPIERE.C_BANKACCOUNT_ACCT` (from [ADEMPIERE.C_BANKACCOUNT_ACCT](../../source/tables/adempiere.c_bankaccount_acct.md)) |
| Output | `silver_ADEMPIERE.C_BANKACCOUNT_ACCT` — [model page](../../target/silver/tables/adempiere__c_bankaccount_acct.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BANKACCOUNT_ACCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_BANKACCOUNT_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `B_INTRANSIT_ACCT`, `B_ASSET_ACCT`, `B_EXPENSE_ACCT`, `B_INTERESTREV_ACCT` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1215 | `silver_ADEMPIERE.C_BANKACCOUNT_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `B_ASSET_ACCT`, `B_INTERESTEXP_ACCT`, `B_INTERESTREV_ACCT`, `B_INTRANSIT_ACCT`, `B_PAYMENTSELECT_ACCT`, `B_UNALLOCATEDCASH_ACCT`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_BANKACCOUNT_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2059 | `silver_ADEMPIERE.C_BANKACCOUNT_ACCT` has one row per `C_BANKACCOUNT_ID`, `C_ACCTSCHEMA_ID`. | unique combination (C_BANKACCOUNT_ID, C_ACCTSCHEMA_ID): not run |
| CON-3832 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_ASSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3833 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_EXPENSE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3834 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_INTERESTEXP_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3835 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_INTERESTREV_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3836 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_INTRANSIT_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3837 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_PAYMENTSELECT_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3838 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_REVALUATIONGAIN_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3839 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_REVALUATIONLOSS_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3840 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_SETTLEMENTGAIN_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3841 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_SETTLEMENTLOSS_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3842 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_UNALLOCATEDCASH_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3843 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`B_UNIDENTIFIED_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3844 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3845 | `ADEMPIERE__C_BANKACCOUNT_ACCT`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |

## Error handling

- No row is dropped by a filter.
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BANKACCOUNT_ACCT` — [model page](../../target/silver/tables/adempiere__c_bankaccount_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bankaccount_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
