---
title: "TR-478 ADEMPIERE__C_POSPAYMENT"
order: 877
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ac7f8c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-478 ADEMPIERE__C_POSPAYMENT

How `silver_ADEMPIERE.C_POSPAYMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-478 |
| Input | `bronze_idem_ADEMPIERE.C_POSPAYMENT` (from [ADEMPIERE.C_POSPAYMENT](../../source/data-model/c/c_pospayment.md)) |
| Output | `silver_ADEMPIERE.C_POSPAYMENT` — [model page](../../target/silver/tables/adempiere__c_pospayment.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_POSPAYMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_POSPAYMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_POSPAYMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPOSTDATED` = computed as `CASE "ISPOSTDATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `ACCOUNTNO`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_NAME`, `CHECKNO`, `CHECKSTATUS`, `C_ORDER_ID`, `C_PAYMENT_ID`, `C_POSPAYMENT_ID`, `C_POSPAYMENT_UU`, `C_POSTENDERTYPE_ID`, `CREATED` and 15 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1871 | `silver_ADEMPIERE.C_POSPAYMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ORDER_ID`, `C_POSPAYMENT_ID`, `C_POSTENDERTYPE_ID`, `ISACTIVE`, `ISPOSTDATED`, `PAYAMT`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2715 | `silver_ADEMPIERE.C_POSPAYMENT` has one row per `C_POSPAYMENT_ID`. | unique: not run |
| CON-321 | `ADEMPIERE__C_POSPAYMENT`.`CHECKSTATUS`: accepted values `C` Charged, `D` Delayed, `P` Replaced, `R` Received, `T` Returned (from application code). | accepted values `C` Charged, `D` Delayed, `P` Replaced, `R` Received, `T` Returned: not run |
| CON-322 | `ADEMPIERE__C_POSPAYMENT`.`CREDITCARDTYPE`: accepted values `A` Amex, `C` ATM, `D` Diners, `M` MasterCard, `N` Discover, `P` Purchase Card, `V` Visa (from application code). | accepted values `A` Amex, `C` ATM, `D` Diners, `M` MasterCard, `N` Discover, `P` Purchase Card, `V` Visa: not run |
| CON-323 | `ADEMPIERE__C_POSPAYMENT`.`TENDERTYPE`: accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash (from application code). | accepted values `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, `K` Check, `T` Account, `X` Cash: not run |
| CON-4945 | `ADEMPIERE__C_POSPAYMENT`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4946 | `ADEMPIERE__C_POSPAYMENT`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-4947 | `ADEMPIERE__C_POSPAYMENT`.`C_POSTENDERTYPE_ID` references ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID". | relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_POSPAYMENT_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_POSPAYMENT` — [model page](../../target/silver/tables/adempiere__c_pospayment.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_pospayment-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
