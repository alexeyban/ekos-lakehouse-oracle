---
title: "TR-531 ADEMPIERE__C_TAX_ACCT"
order: 930
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c2e420
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-531 ADEMPIERE__C_TAX_ACCT

|  |  |
|---|---|
| ID | TR-531 |
| Input | `bronze_idem_ADEMPIERE.C_TAX_ACCT` (from [ADEMPIERE.C_TAX_ACCT](../../source/tables/adempiere.c_tax_acct.md)) |
| Output | `silver_ADEMPIERE.C_TAX_ACCT` — [model page](../../target/silver/tables/adempiere__c_tax_acct.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_TAX_ACCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_TAX_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `T_DUE_ACCT`, `T_LIABILITY_ACCT`, `T_CREDIT_ACCT`, `T_RECEIVABLES_ACCT` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1383 | `silver_ADEMPIERE.C_TAX_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_TAX_ID`, `ISACTIVE`, `T_CREDIT_ACCT`, `T_DUE_ACCT`, `T_EXPENSE_ACCT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2227 | `silver_ADEMPIERE.C_TAX_ACCT` has one row per `C_TAX_ID`, `C_ACCTSCHEMA_ID`. | unique combination (C_TAX_ID, C_ACCTSCHEMA_ID): not run |
| CON-4586 | `ADEMPIERE__C_TAX_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4587 | `ADEMPIERE__C_TAX_ACCT`.`C_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |
| CON-4588 | `ADEMPIERE__C_TAX_ACCT`.`T_CREDIT_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4589 | `ADEMPIERE__C_TAX_ACCT`.`T_DUE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4590 | `ADEMPIERE__C_TAX_ACCT`.`T_EXPENSE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4591 | `ADEMPIERE__C_TAX_ACCT`.`T_LIABILITY_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4592 | `ADEMPIERE__C_TAX_ACCT`.`T_RECEIVABLES_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- No row is dropped by a filter.
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_TAX_ACCT` — [model page](../../target/silver/tables/adempiere__c_tax_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_tax_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
