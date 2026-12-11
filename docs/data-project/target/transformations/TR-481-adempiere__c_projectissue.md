---
title: "TR-481 ADEMPIERE__C_PROJECTISSUE"
order: 880
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.20b9dc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-481 ADEMPIERE__C_PROJECTISSUE

|  |  |
|---|---|
| ID | TR-481 |
| Input | `bronze_idem_ADEMPIERE.C_PROJECTISSUE` (from [ADEMPIERE.C_PROJECTISSUE](../../source/tables/adempiere.c_projectissue.md)) |
| Output | `silver_ADEMPIERE.C_PROJECTISSUE` — [model page](../../target/silver/tables/adempiere__c_projectissue.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PROJECTISSUE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PROJECTISSUE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PROJECTISSUE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `C_PROJECTISSUE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_PROJECT_ID`, `LINE`, `M_PRODUCT_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_LOCATOR_ID` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-328 | `ADEMPIERE__C_PROJECTISSUE`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-329 | `ADEMPIERE__C_PROJECTISSUE`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| CON-1333 | `silver_ADEMPIERE.C_PROJECTISSUE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PROJECTISSUE_ID`, `C_PROJECT_ID`, `DOCACTION`, `DOCSTATUS`, `ISACTIVE`, `ISAPPROVED`, `LINE`, `MOVEMENTDATE`, `MOVEMENTQTY`, `M_LOCATOR_ID`, `M_PRODUCT_ID`, `POSTED`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-2177 | `silver_ADEMPIERE.C_PROJECTISSUE` has one row per `C_PROJECTISSUE_ID`. | unique: not run |
| CON-4423 | `ADEMPIERE__C_PROJECTISSUE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4424 | `ADEMPIERE__C_PROJECTISSUE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-4425 | `ADEMPIERE__C_PROJECTISSUE`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-4426 | `ADEMPIERE__C_PROJECTISSUE`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-4427 | `ADEMPIERE__C_PROJECTISSUE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4428 | `ADEMPIERE__C_PROJECTISSUE`.`REVERSAL_ID` references ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID". | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID": not run |
| CON-4429 | `ADEMPIERE__C_PROJECTISSUE`.`S_TIMEEXPENSELINE_ID` references ADEMPIERE__S_TIMEEXPENSELINE."S_TIMEEXPENSELINE_ID". | relationships → ADEMPIERE__S_TIMEEXPENSELINE."S_TIMEEXPENSELINE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PROJECTISSUE_ID; rows deleted in the source (tombstones).
- 27 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PROJECTISSUE` — [model page](../../target/silver/tables/adempiere__c_projectissue.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_projectissue-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
