---
title: "TR-531 ADEMPIERE__C_TAX_ACCT"
order: 930
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e4a3b3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-531 ADEMPIERE__C_TAX_ACCT

How `silver_ADEMPIERE.C_TAX_ACCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-531 |
| Input | `bronze_idem_ADEMPIERE.C_TAX_ACCT` (from [ADEMPIERE.C_TAX_ACCT](../../source/data-model/c/c_tax_acct.md)) |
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
| CON-1924 | `silver_ADEMPIERE.C_TAX_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_TAX_ID`, `ISACTIVE`, `T_CREDIT_ACCT`, `T_DUE_ACCT`, `T_EXPENSE_ACCT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2768 | `silver_ADEMPIERE.C_TAX_ACCT` has one row per `C_TAX_ID`, `C_ACCTSCHEMA_ID`. | unique combination (C_TAX_ID, C_ACCTSCHEMA_ID): not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__C_TAX_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" on `C_ACCTSCHEMA_ID`, `C_TAX_ID`, `T_CREDIT_ACCT`, `T_DUE_ACCT`, `T_EXPENSE_ACCT`, `T_LIABILITY_ACCT`, `T_RECEIVABLES_ACCT` (CON-5127 to CON-5133; tests: not run 7).

## Error handling

- No row is dropped by a filter.
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_TAX_ACCT` — [model page](../../target/silver/tables/adempiere__c_tax_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_tax_acct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
