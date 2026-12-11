---
title: "TR-815 ADEMPIERE__S_RESOURCETYPE"
order: 1214
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.1a9fbf
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-815 ADEMPIERE__S_RESOURCETYPE

|  |  |
|---|---|
| ID | TR-815 |
| Input | `bronze_idem_ADEMPIERE.S_RESOURCETYPE` (from [ADEMPIERE.S_RESOURCETYPE](../../source/tables/adempiere.s_resourcetype.md)) |
| Output | `silver_ADEMPIERE.S_RESOURCETYPE` — [model page](../../target/silver/tables/adempiere__s_resourcetype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.S_RESOURCETYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `S_RESOURCETYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `S_RESOURCETYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSINGLEASSIGNMENT` = computed as `CASE "ISSINGLEASSIGNMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ALLOWUOMFRACTIONS` = computed as `CASE "ALLOWUOMFRACTIONS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISTIMESLOT` = computed as `CASE "ISTIMESLOT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISDATESLOT` = computed as `CASE "ISDATESLOT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ONSUNDAY` = computed as `CASE "ONSUNDAY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ONMONDAY` = computed as `CASE "ONMONDAY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ONTUESDAY` = computed as `CASE "ONTUESDAY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ONWEDNESDAY` = computed as `CASE "ONWEDNESDAY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ONTHURSDAY` = computed as `CASE "ONTHURSDAY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ONFRIDAY` = computed as `CASE "ONFRIDAY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ONSATURDAY` = computed as `CASE "ONSATURDAY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
22. (result) Pass through `S_RESOURCETYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `C_UOM_ID`, `TIMESLOTSTART` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1665 | `silver_ADEMPIERE.S_RESOURCETYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ALLOWUOMFRACTIONS`, `CREATED`, `CREATEDBY`, `C_TAXCATEGORY_ID`, `C_UOM_ID`, `ISACTIVE`, `ISDATESLOT`, `ISSINGLEASSIGNMENT`, `ISTIMESLOT`, `M_PRODUCT_CATEGORY_ID`, `NAME`, `ONFRIDAY`, `ONMONDAY`, `ONSATURDAY`, `ONSUNDAY`, `ONTHURSDAY`, `ONTUESDAY`, `ONWEDNESDAY`, `S_RESOURCETYPE_ID`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (24 columns): not run 24 |
| CON-2508 | `silver_ADEMPIERE.S_RESOURCETYPE` has one row per `S_RESOURCETYPE_ID`. | unique: not run |
| CON-5838 | `ADEMPIERE__S_RESOURCETYPE`.`C_TAXCATEGORY_ID` references ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID". | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID": not run |
| CON-5839 | `ADEMPIERE__S_RESOURCETYPE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5840 | `ADEMPIERE__S_RESOURCETYPE`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each S_RESOURCETYPE_ID; rows deleted in the source (tombstones).
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.S_RESOURCETYPE` — [model page](../../target/silver/tables/adempiere__s_resourcetype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__s_resourcetype-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
