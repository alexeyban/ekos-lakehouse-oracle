---
title: "TR-815 ADEMPIERE__S_RESOURCETYPE"
order: 1214
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.5e429c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-815 ADEMPIERE__S_RESOURCETYPE

How `silver_ADEMPIERE.S_RESOURCETYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-815 |
| Input | `bronze_idem_ADEMPIERE.S_RESOURCETYPE` (from [ADEMPIERE.S_RESOURCETYPE](../../source/data-model/s/s_resourcetype.md)) |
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
9. 12 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISSINGLEASSIGNMENT`, `ALLOWUOMFRACTIONS`, `ISTIMESLOT`, `ISDATESLOT`, `ONSUNDAY`, `ONMONDAY`, `ONTUESDAY`, `ONWEDNESDAY`, `ONTHURSDAY`, `ONFRIDAY`, `ONSATURDAY`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `S_RESOURCETYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `C_UOM_ID`, `TIMESLOTSTART` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2206 | `silver_ADEMPIERE.S_RESOURCETYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ALLOWUOMFRACTIONS`, `CREATED`, `CREATEDBY`, `C_TAXCATEGORY_ID`, `C_UOM_ID`, `ISACTIVE`, `ISDATESLOT`, `ISSINGLEASSIGNMENT`, `ISTIMESLOT`, `M_PRODUCT_CATEGORY_ID`, `NAME`, `ONFRIDAY`, `ONMONDAY`, `ONSATURDAY`, `ONSUNDAY`, `ONTHURSDAY`, `ONTUESDAY`, `ONWEDNESDAY`, `S_RESOURCETYPE_ID`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (24 columns): not run 24 |
| CON-3049 | `silver_ADEMPIERE.S_RESOURCETYPE` has one row per `S_RESOURCETYPE_ID`. | unique: not run |
| CON-6379 | `ADEMPIERE__S_RESOURCETYPE`.`C_TAXCATEGORY_ID` references ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID". | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID": not run |
| CON-6380 | `ADEMPIERE__S_RESOURCETYPE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-6381 | `ADEMPIERE__S_RESOURCETYPE`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each S_RESOURCETYPE_ID; rows deleted in the source (tombstones).
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.S_RESOURCETYPE` — [model page](../../target/silver/tables/adempiere__s_resourcetype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__s_resourcetype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
