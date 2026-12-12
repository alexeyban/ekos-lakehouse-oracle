---
title: "TR-523 ADEMPIERE__C_TAXDECLARATIONACCT"
order: 922
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.910be1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-523 ADEMPIERE__C_TAXDECLARATIONACCT

How `silver_ADEMPIERE.C_TAXDECLARATIONACCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-523 |
| Input | `bronze_idem_ADEMPIERE.C_TAXDECLARATIONACCT` (from [ADEMPIERE.C_TAXDECLARATIONACCT](../../source/data-model/c/c_taxdeclarationacct.md)) |
| Output | `silver_ADEMPIERE.C_TAXDECLARATIONACCT` — [model page](../../target/silver/tables/adempiere__c_taxdeclarationacct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_TAXDECLARATIONACCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_TAXDECLARATIONACCT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_TAXDECLARATIONACCT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_TAXDECLARATIONACCT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `C_TAXDECLARATION_ID`, `FACT_ACCT_ID`, `C_ACCTSCHEMA_ID`, `LINE` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1916 | `silver_ADEMPIERE.C_TAXDECLARATIONACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_TAXDECLARATIONACCT_ID`, `C_TAXDECLARATION_ID`, `FACT_ACCT_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2760 | `silver_ADEMPIERE.C_TAXDECLARATIONACCT` has one row per `C_TAXDECLARATIONACCT_ID`. | unique: not run |
| CON-5097 | `ADEMPIERE__C_TAXDECLARATIONACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-5098 | `ADEMPIERE__C_TAXDECLARATIONACCT`.`C_TAXDECLARATION_ID` references ADEMPIERE__C_TAXDECLARATION."C_TAXDECLARATION_ID". | relationships → ADEMPIERE__C_TAXDECLARATION."C_TAXDECLARATION_ID": not run |
| CON-5099 | `ADEMPIERE__C_TAXDECLARATIONACCT`.`FACT_ACCT_ID` references ADEMPIERE__FACT_ACCT."FACT_ACCT_ID". | relationships → ADEMPIERE__FACT_ACCT."FACT_ACCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_TAXDECLARATIONACCT_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_TAXDECLARATIONACCT` — [model page](../../target/silver/tables/adempiere__c_taxdeclarationacct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_taxdeclarationacct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
