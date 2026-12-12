---
title: "TR-431 ADEMPIERE__C_ELEMENTVALUE"
order: 830
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.18b1bd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-431 ADEMPIERE__C_ELEMENTVALUE

How `silver_ADEMPIERE.C_ELEMENTVALUE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-431 |
| Input | `bronze_idem_ADEMPIERE.C_ELEMENTVALUE` (from [ADEMPIERE.C_ELEMENTVALUE](../../source/data-model/c/c_elementvalue.md)) |
| Output | `silver_ADEMPIERE.C_ELEMENTVALUE` — [model page](../../target/silver/tables/adempiere__c_elementvalue.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ELEMENTVALUE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ELEMENTVALUE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ELEMENTVALUE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 11 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISDOCCONTROLLED`, `ISSUMMARY`, `POSTACTUAL`, `POSTBUDGET`, `POSTENCUMBRANCE`, `POSTSTATISTICAL`, `ISBANKACCOUNT`, `ISFOREIGNCURRENCY`, `ISDETAILBPARTNER`, `ISDETAILPRODUCT`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_ELEMENTVALUE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `ACCOUNTTYPE`, `ACCOUNTSIGN` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1824 | `silver_ADEMPIERE.C_ELEMENTVALUE`: `ACCOUNTSIGN`, `ACCOUNTTYPE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ELEMENTVALUE_ID`, `C_ELEMENT_ID`, `ISACTIVE`, `ISDETAILBPARTNER`, `ISDETAILPRODUCT`, `ISSUMMARY`, `NAME`, `POSTACTUAL`, `POSTBUDGET`, `POSTENCUMBRANCE`, `POSTSTATISTICAL`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (20 columns): not run 20 |
| CON-2668 | `silver_ADEMPIERE.C_ELEMENTVALUE` has one row per `C_ELEMENTVALUE_ID`. | unique: not run |
| CON-277 | `ADEMPIERE__C_ELEMENTVALUE`.`ACCOUNTSIGN`: accepted values `C` Credit, `D` Debit, `N` Natural (from application code). | accepted values `C` Credit, `D` Debit, `N` Natural: not run |
| CON-278 | `ADEMPIERE__C_ELEMENTVALUE`.`ACCOUNTTYPE`: accepted values `A` Asset, `E` Expense, `L` Liability, `M` Memo, `O` Owner&#039;s Equity, `R` Revenue (from application code). | accepted values `A` Asset, `E` Expense, `L` Liability, `M` Memo, `O` Owner&#039;s Equity, `R` Revenue: not run |
| CON-279 | `ADEMPIERE__C_ELEMENTVALUE`.`BPARTNERTYPE`: accepted values `C` Customer, `E` Employee, `V` Vendor (from application code). | accepted values `C` Customer, `E` Employee, `V` Vendor: not run |
| CON-4661 | `ADEMPIERE__C_ELEMENTVALUE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4662 | `ADEMPIERE__C_ELEMENTVALUE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4663 | `ADEMPIERE__C_ELEMENTVALUE`.`C_BANKACCOUNT_ID` references ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID". | relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID": not run |
| CON-4664 | `ADEMPIERE__C_ELEMENTVALUE`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4665 | `ADEMPIERE__C_ELEMENTVALUE`.`C_ELEMENT_ID` references ADEMPIERE__C_ELEMENT."C_ELEMENT_ID". | relationships → ADEMPIERE__C_ELEMENT."C_ELEMENT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ELEMENTVALUE_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_ELEMENTVALUE` — [model page](../../target/silver/tables/adempiere__c_elementvalue.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_elementvalue-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
