---
title: "TR-369 ADEMPIERE__C_BANKTRANSFER"
order: 768
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9ac81b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-369 ADEMPIERE__C_BANKTRANSFER

How `silver_ADEMPIERE.C_BANKTRANSFER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-369 |
| Input | `bronze_idem_ADEMPIERE.C_BANKTRANSFER` (from [ADEMPIERE.C_BANKTRANSFER](../../source/data-model/c/c_banktransfer.md)) |
| Output | `silver_ADEMPIERE.C_BANKTRANSFER` — [model page](../../target/silver/tables/adempiere__c_banktransfer.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BANKTRANSFER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BANKTRANSFER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BANKTRANSFER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISOVERRIDECURRENCYRATE` = computed as `CASE "ISOVERRIDECURRENCYRATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `C_BANKTRANSFER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `C_BANKTRANSFER_UU`, `UPDATED`, `UPDATEDBY` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1762 | `silver_ADEMPIERE.C_BANKTRANSFER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BANKTRANSFER_ID`, `DATEACCT`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `FROM_AD_ORG_ID`, `FROM_AMT`, `FROM_C_BANKACCOUNT_ID`, `FROM_C_BPARTNER_ID`, `FROM_C_CHARGE_ID`, `FROM_C_CURRENCY_ID`, `FROM_TENDERTYPE`, `ISACTIVE`, `ISOVERRIDECURRENCYRATE`, `PAYDATE`, `PROCESSED`, `RATE`, `TO_AD_ORG_ID`, `TO_AMT`, `TO_C_BANKACCOUNT_ID`, `TO_C_BPARTNER_ID`, `TO_C_CHARGE_ID`, `TO_C_CURRENCY_ID`, `TO_TENDERTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (30 columns): not run 30 |
| CON-242 | `ADEMPIERE__C_BANKTRANSFER`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-243 | `ADEMPIERE__C_BANKTRANSFER`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-244 | `ADEMPIERE__C_BANKTRANSFER`.`FROM_TENDERTYPE`: accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash (from application code). | accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash: not run |
| CON-245 | `ADEMPIERE__C_BANKTRANSFER`.`TO_TENDERTYPE`: accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash (from application code). | accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash: not run |
| CON-2606 | `silver_ADEMPIERE.C_BANKTRANSFER` has one row per `C_BANKTRANSFER_ID`. | unique: not run |

- **11 foreign key rules** of one kind, like `ADEMPIERE__C_BANKTRANSFER`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" on `C_CONVERSIONTYPE_ID`, `FROM_AD_ORG_ID`, `FROM_C_BANKACCOUNT_ID`, `FROM_C_BPARTNER_ID`, `FROM_C_CHARGE_ID`, `FROM_C_CURRENCY_ID`, `TO_AD_ORG_ID`, `TO_C_BANKACCOUNT_ID`, `TO_C_BPARTNER_ID`, `TO_C_CHARGE_ID`, `TO_C_CURRENCY_ID` (CON-4400 to CON-4410; tests: not run 11).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BANKTRANSFER_ID; rows deleted in the source (tombstones).
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_BANKTRANSFER` — [model page](../../target/silver/tables/adempiere__c_banktransfer.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_banktransfer-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
