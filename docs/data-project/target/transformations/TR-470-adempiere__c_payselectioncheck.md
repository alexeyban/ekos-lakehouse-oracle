---
title: "TR-470 ADEMPIERE__C_PAYSELECTIONCHECK"
order: 869
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.09992e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-470 ADEMPIERE__C_PAYSELECTIONCHECK

|  |  |
|---|---|
| ID | TR-470 |
| Input | `bronze_idem_ADEMPIERE.C_PAYSELECTIONCHECK` (from [ADEMPIERE.C_PAYSELECTIONCHECK](../../source/tables/adempiere.c_payselectioncheck.md)) |
| Output | `silver_ADEMPIERE.C_PAYSELECTIONCHECK` — [model page](../../target/silver/tables/adempiere__c_payselectioncheck.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PAYSELECTIONCHECK`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PAYSELECTIONCHECK_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PAYSELECTIONCHECK_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISRECEIPT` = computed as `CASE "ISRECEIPT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISGENERATEDDRAFT` = computed as `CASE "ISGENERATEDDRAFT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `C_PAYSELECTIONCHECK_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_PAYSELECTION_ID`, `C_BPARTNER_ID`, `PAYAMT`, `QTY`, `C_PAYMENT_ID` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-314 | `ADEMPIERE__C_PAYSELECTIONCHECK`.`PAYMENTRULE`: accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] (from application code). | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T']: not run |
| CON-1322 | `silver_ADEMPIERE.C_PAYSELECTIONCHECK`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_PAYSELECTIONCHECK_ID`, `C_PAYSELECTION_ID`, `DISCOUNTAMT`, `ISACTIVE`, `ISGENERATEDDRAFT`, `ISPRINTED`, `ISRECEIPT`, `PAYAMT`, `PAYMENTRULE`, `PROCESSED`, `QTY`, `UPDATED`, `UPDATEDBY`, `WRITEOFFAMT` never NULL. | not_null (19 columns): not run 19 |
| CON-2166 | `silver_ADEMPIERE.C_PAYSELECTIONCHECK` has one row per `C_PAYSELECTIONCHECK_ID`. | unique: not run |
| CON-4373 | `ADEMPIERE__C_PAYSELECTIONCHECK`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4374 | `ADEMPIERE__C_PAYSELECTIONCHECK`.`C_BP_BANKACCOUNT_ID` references ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID": not run |
| CON-4375 | `ADEMPIERE__C_PAYSELECTIONCHECK`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-4376 | `ADEMPIERE__C_PAYSELECTIONCHECK`.`C_PAYSELECTION_ID` references ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID". | relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PAYSELECTIONCHECK_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PAYSELECTIONCHECK` — [model page](../../target/silver/tables/adempiere__c_payselectioncheck.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_payselectioncheck-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
