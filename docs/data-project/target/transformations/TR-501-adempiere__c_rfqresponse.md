---
title: "TR-501 ADEMPIERE__C_RFQRESPONSE"
order: 900
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.cb0049
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-501 ADEMPIERE__C_RFQRESPONSE

|  |  |
|---|---|
| ID | TR-501 |
| Input | `bronze_idem_ADEMPIERE.C_RFQRESPONSE` (from [ADEMPIERE.C_RFQRESPONSE](../../source/tables/adempiere.c_rfqresponse.md)) |
| Output | `silver_ADEMPIERE.C_RFQRESPONSE` — [model page](../../target/silver/tables/adempiere__c_rfqresponse.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RFQRESPONSE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RFQRESPONSE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RFQRESPONSE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISCOMPLETE` = computed as `CASE "ISCOMPLETE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISSELECTEDWINNER` = computed as `CASE "ISSELECTEDWINNER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
16. (result) Pass through `C_RFQRESPONSE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_RFQ_ID`, `NAME`, `DESCRIPTION`, `HELP`, `C_BPARTNER_ID` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1353 | `silver_ADEMPIERE.C_RFQRESPONSE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_RFQRESPONSE_ID`, `C_RFQ_ID`, `ISACTIVE`, `ISCOMPLETE`, `ISSELECTEDWINNER`, `ISSELFSERVICE`, `NAME`, `PRICE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |
| CON-2197 | `silver_ADEMPIERE.C_RFQRESPONSE` has one row per `C_RFQRESPONSE_ID`. | unique: not run |
| CON-4503 | `ADEMPIERE__C_RFQRESPONSE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4504 | `ADEMPIERE__C_RFQRESPONSE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4505 | `ADEMPIERE__C_RFQRESPONSE`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4506 | `ADEMPIERE__C_RFQRESPONSE`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4507 | `ADEMPIERE__C_RFQRESPONSE`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4508 | `ADEMPIERE__C_RFQRESPONSE`.`C_RFQ_ID` references ADEMPIERE__C_RFQ."C_RFQ_ID". | relationships → ADEMPIERE__C_RFQ."C_RFQ_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RFQRESPONSE_ID; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_RFQRESPONSE` — [model page](../../target/silver/tables/adempiere__c_rfqresponse.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_rfqresponse-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
