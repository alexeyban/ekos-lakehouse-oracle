---
title: "TR-818 ADEMPIERE__S_TIMEEXPENSELINE"
order: 1217
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.68b6e3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-818 ADEMPIERE__S_TIMEEXPENSELINE

|  |  |
|---|---|
| ID | TR-818 |
| Input | `bronze_idem_ADEMPIERE.S_TIMEEXPENSELINE` (from [ADEMPIERE.S_TIMEEXPENSELINE](../../source/tables/adempiere.s_timeexpenseline.md)) |
| Output | `silver_ADEMPIERE.S_TIMEEXPENSELINE` — [model page](../../target/silver/tables/adempiere__s_timeexpenseline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.S_TIMEEXPENSELINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISTIMEREPORT` = computed as `CASE "ISTIMEREPORT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISINVOICED` = computed as `CASE "ISINVOICED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `S_TIMEEXPENSELINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `S_TIMEEXPENSE_ID`, `LINE`, `DATEEXPENSE`, `M_PRODUCT_ID`, `QTY` and 23 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1668 | `silver_ADEMPIERE.S_TIMEEXPENSELINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISINVOICED`, `ISTIMEREPORT`, `LINE`, `PROCESSED`, `S_TIMEEXPENSELINE_ID`, `S_TIMEEXPENSE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2511 | `silver_ADEMPIERE.S_TIMEEXPENSELINE` has one row per `S_TIMEEXPENSELINE_ID`. | unique: not run |
| CON-5845 | `ADEMPIERE__S_TIMEEXPENSELINE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-5846 | `ADEMPIERE__S_TIMEEXPENSELINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5847 | `ADEMPIERE__S_TIMEEXPENSELINE`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-5848 | `ADEMPIERE__S_TIMEEXPENSELINE`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-5849 | `ADEMPIERE__S_TIMEEXPENSELINE`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-5850 | `ADEMPIERE__S_TIMEEXPENSELINE`.`C_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |
| CON-5851 | `ADEMPIERE__S_TIMEEXPENSELINE`.`C_PROJECTPHASE_ID` references ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID". | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID": not run |
| CON-5852 | `ADEMPIERE__S_TIMEEXPENSELINE`.`C_PROJECTTASK_ID` references ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID". | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID": not run |
| CON-5853 | `ADEMPIERE__S_TIMEEXPENSELINE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-5854 | `ADEMPIERE__S_TIMEEXPENSELINE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5855 | `ADEMPIERE__S_TIMEEXPENSELINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5856 | `ADEMPIERE__S_TIMEEXPENSELINE`.`S_RESOURCEASSIGNMENT_ID` references ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID". | relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID": not run |
| CON-5857 | `ADEMPIERE__S_TIMEEXPENSELINE`.`S_TIMEEXPENSE_ID` references ADEMPIERE__S_TIMEEXPENSE."S_TIMEEXPENSE_ID". | relationships → ADEMPIERE__S_TIMEEXPENSE."S_TIMEEXPENSE_ID": not run |
| CON-5858 | `ADEMPIERE__S_TIMEEXPENSELINE`.`S_TIMETYPE_ID` references ADEMPIERE__S_TIMETYPE."S_TIMETYPE_ID". | relationships → ADEMPIERE__S_TIMETYPE."S_TIMETYPE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.S_TIMEEXPENSELINE` — [model page](../../target/silver/tables/adempiere__s_timeexpenseline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__s_timeexpenseline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
