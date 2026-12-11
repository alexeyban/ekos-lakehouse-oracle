---
title: "TR-478 ADEMPIERE__C_POSPAYMENT"
order: 877
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.114f16
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-478 ADEMPIERE__C_POSPAYMENT

|  |  |
|---|---|
| ID | TR-478 |
| Input | `bronze_idem_ADEMPIERE.C_POSPAYMENT` (from [ADEMPIERE.C_POSPAYMENT](../../source/tables/adempiere.c_pospayment.md)) |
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
| BR-321 | `ADEMPIERE__C_POSPAYMENT`.`CHECKSTATUS`: accepted_values ['C', 'D', 'P', 'R', 'T'] (from application code). | accepted_values ['C', 'D', 'P', 'R', 'T']: not run |
| BR-322 | `ADEMPIERE__C_POSPAYMENT`.`CREDITCARDTYPE`: accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V'] (from application code). | accepted_values ['A', 'C', 'D', 'M', 'N', 'P', 'V']: not run |
| BR-323 | `ADEMPIERE__C_POSPAYMENT`.`TENDERTYPE`: accepted_values ['A', 'C', 'D', 'K', 'T', 'X'] (from application code). | accepted_values ['A', 'C', 'D', 'K', 'T', 'X']: not run |
| CON-1330 | `silver_ADEMPIERE.C_POSPAYMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ORDER_ID`, `C_POSPAYMENT_ID`, `C_POSTENDERTYPE_ID`, `ISACTIVE`, `ISPOSTDATED`, `PAYAMT`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2174 | `silver_ADEMPIERE.C_POSPAYMENT` has one row per `C_POSPAYMENT_ID`. | unique: not run |
| CON-4404 | `ADEMPIERE__C_POSPAYMENT`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4405 | `ADEMPIERE__C_POSPAYMENT`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-4406 | `ADEMPIERE__C_POSPAYMENT`.`C_POSTENDERTYPE_ID` references ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID". | relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_POSPAYMENT_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_POSPAYMENT` — [model page](../../target/silver/tables/adempiere__c_pospayment.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_pospayment-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
