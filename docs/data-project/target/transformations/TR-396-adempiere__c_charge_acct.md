---
title: "TR-396 ADEMPIERE__C_CHARGE_ACCT"
order: 795
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.abc975
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-396 ADEMPIERE__C_CHARGE_ACCT

How `silver_ADEMPIERE.C_CHARGE_ACCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-396 |
| Input | `bronze_idem_ADEMPIERE.C_CHARGE_ACCT` (from [ADEMPIERE.C_CHARGE_ACCT](../../source/data-model/c/c_charge_acct.md)) |
| Output | `silver_ADEMPIERE.C_CHARGE_ACCT` — [model page](../../target/silver/tables/adempiere__c_charge_acct.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CHARGE_ACCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_CHARGE_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `CH_EXPENSE_ACCT`, `CH_REVENUE_ACCT`, `C_CHARGE_ACCT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1789 | `silver_ADEMPIERE.C_CHARGE_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CH_EXPENSE_ACCT`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_CHARGE_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2633 | `silver_ADEMPIERE.C_CHARGE_ACCT` has one row per `C_CHARGE_ID`, `C_ACCTSCHEMA_ID`. | unique combination (C_CHARGE_ID, C_ACCTSCHEMA_ID): not run |
| CON-4545 | `ADEMPIERE__C_CHARGE_ACCT`.`CH_EXPENSE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4546 | `ADEMPIERE__C_CHARGE_ACCT`.`CH_REVENUE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-4547 | `ADEMPIERE__C_CHARGE_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4548 | `ADEMPIERE__C_CHARGE_ACCT`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CHARGE_ACCT` — [model page](../../target/silver/tables/adempiere__c_charge_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_charge_acct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
