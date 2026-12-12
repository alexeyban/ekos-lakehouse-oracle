---
title: "TR-818 ADEMPIERE__S_TIMEEXPENSELINE"
order: 1217
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ff2346
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-818 ADEMPIERE__S_TIMEEXPENSELINE

How `silver_ADEMPIERE.S_TIMEEXPENSELINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-818 |
| Input | `bronze_idem_ADEMPIERE.S_TIMEEXPENSELINE` (from [ADEMPIERE.S_TIMEEXPENSELINE](../../source/data-model/s/s_timeexpenseline.md)) |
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
| CON-2209 | `silver_ADEMPIERE.S_TIMEEXPENSELINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISINVOICED`, `ISTIMEREPORT`, `LINE`, `PROCESSED`, `S_TIMEEXPENSELINE_ID`, `S_TIMEEXPENSE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-3052 | `silver_ADEMPIERE.S_TIMEEXPENSELINE` has one row per `S_TIMEEXPENSELINE_ID`. | unique: not run |

- **14 foreign key rules** of one kind, like `ADEMPIERE__S_TIMEEXPENSELINE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" on `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_CAMPAIGN_ID`, `C_CURRENCY_ID`, `C_INVOICELINE_ID`, `C_ORDERLINE_ID`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID`, `C_PROJECT_ID`, `C_UOM_ID`, `M_PRODUCT_ID`, `S_RESOURCEASSIGNMENT_ID`, `S_TIMEEXPENSE_ID`, `S_TIMETYPE_ID` (CON-6386 to CON-6399; tests: not run 14).

## Error handling

- No row is dropped by a filter.
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.S_TIMEEXPENSELINE` — [model page](../../target/silver/tables/adempiere__s_timeexpenseline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__s_timeexpenseline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
