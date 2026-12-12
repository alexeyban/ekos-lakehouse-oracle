---
title: "TR-378 ADEMPIERE__C_BP_GROUP_ACCT"
order: 777
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ac9ad8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-378 ADEMPIERE__C_BP_GROUP_ACCT

How `silver_ADEMPIERE.C_BP_GROUP_ACCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-378 |
| Input | `bronze_idem_ADEMPIERE.C_BP_GROUP_ACCT` (from [ADEMPIERE.C_BP_GROUP_ACCT](../../source/data-model/c/c_bp_group_acct.md)) |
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
| CON-1771 | `silver_ADEMPIERE.C_BP_GROUP_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `C_BP_GROUP_ID`, `C_PREPAYMENT_ACCT`, `C_RECEIVABLE_ACCT`, `ISACTIVE`, `NOTINVOICEDRECEIPTS_ACCT`, `PAYDISCOUNT_EXP_ACCT`, `PAYDISCOUNT_REV_ACCT`, `UPDATED`, `UPDATEDBY`, `V_LIABILITY_ACCT`, `V_PREPAYMENT_ACCT`, `WRITEOFF_ACCT` never NULL. | not_null (17 columns): not run 17 |
| CON-2615 | `silver_ADEMPIERE.C_BP_GROUP_ACCT` has one row per `C_ACCTSCHEMA_ID`, `C_BP_GROUP_ID`. | unique combination (C_ACCTSCHEMA_ID, C_BP_GROUP_ID): not run |

- **15 foreign key rules** of one kind, like `ADEMPIERE__C_BP_GROUP_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" on `C_ACCTSCHEMA_ID`, `C_BP_GROUP_ID`, `C_PREPAYMENT_ACCT`, `C_RECEIVABLE_ACCT`, `C_RECEIVABLE_SERVICES_ACCT`, `NOTINVOICEDRECEIPTS_ACCT`, `NOTINVOICEDRECEIVABLES_ACCT`, `NOTINVOICEDREVENUE_ACCT`, `PAYDISCOUNT_EXP_ACCT`, `PAYDISCOUNT_REV_ACCT`, `UNEARNEDREVENUE_ACCT`, `V_LIABILITY_ACCT`, `V_LIABILITY_SERVICES_ACCT`, `V_PREPAYMENT_ACCT`, `WRITEOFF_ACCT` (CON-4460 to CON-4474; tests: not run 15).

## Error handling

- No row is dropped by a filter.
- 33 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BP_GROUP_ACCT` — [model page](../../target/silver/tables/adempiere__c_bp_group_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_bp_group_acct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
