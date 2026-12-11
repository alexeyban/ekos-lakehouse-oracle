---
title: "TR-425 ADEMPIERE__C_DUNNINGLEVEL"
order: 824
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.42423a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-425 ADEMPIERE__C_DUNNINGLEVEL

|  |  |
|---|---|
| ID | TR-425 |
| Input | `bronze_idem_ADEMPIERE.C_DUNNINGLEVEL` (from [ADEMPIERE.C_DUNNINGLEVEL](../../source/tables/adempiere.c_dunninglevel.md)) |
| Output | `silver_ADEMPIERE.C_DUNNINGLEVEL` — [model page](../../target/silver/tables/adempiere__c_dunninglevel.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_DUNNINGLEVEL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_DUNNINGLEVEL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_DUNNINGLEVEL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `CHARGEINTEREST` = computed as `CASE "CHARGEINTEREST" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `CHARGEFEE` = computed as `CASE "CHARGEFEE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISSHOWALLDUE` = computed as `CASE "ISSHOWALLDUE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISSHOWNOTDUE` = computed as `CASE "ISSHOWNOTDUE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISSETCREDITSTOP` = computed as `CASE "ISSETCREDITSTOP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISSETPAYMENTTERM` = computed as `CASE "ISSETPAYMENTTERM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISSTATEMENT` = computed as `CASE "ISSTATEMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
18. (result) Pass through `C_DUNNINGLEVEL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_DUNNING_ID`, `PRINTNAME`, `DAYSAFTERDUE`, `DAYSBETWEENDUNNING`, `NOTE` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-275 | `ADEMPIERE__C_DUNNINGLEVEL`.`INVOICECOLLECTIONTYPE`: accepted_values ['C', 'D', 'L', 'U'] (from application code). | accepted_values ['C', 'D', 'L', 'U']: not run |
| CON-1277 | `silver_ADEMPIERE.C_DUNNINGLEVEL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CHARGEFEE`, `CHARGEINTEREST`, `CREATED`, `CREATEDBY`, `C_DUNNINGLEVEL_ID`, `C_DUNNING_ID`, `DAYSAFTERDUE`, `DAYSBETWEENDUNNING`, `ISACTIVE`, `ISSETCREDITSTOP`, `ISSETPAYMENTTERM`, `ISSHOWALLDUE`, `ISSHOWNOTDUE`, `ISSTATEMENT`, `NAME`, `PRINTNAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (20 columns): not run 20 |
| CON-2121 | `silver_ADEMPIERE.C_DUNNINGLEVEL` has one row per `C_DUNNINGLEVEL_ID`. | unique: not run |
| CON-4099 | `ADEMPIERE__C_DUNNINGLEVEL`.`C_DUNNING_ID` references ADEMPIERE__C_DUNNING."C_DUNNING_ID". | relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID": not run |
| CON-4100 | `ADEMPIERE__C_DUNNINGLEVEL`.`C_PAYMENTTERM_ID` references ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID". | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID": not run |
| CON-4101 | `ADEMPIERE__C_DUNNINGLEVEL`.`DUNNING_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_DUNNINGLEVEL_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_DUNNINGLEVEL` — [model page](../../target/silver/tables/adempiere__c_dunninglevel.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_dunninglevel-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
