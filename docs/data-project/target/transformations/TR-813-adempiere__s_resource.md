---
title: "TR-813 ADEMPIERE__S_RESOURCE"
order: 1212
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3e9af8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-813 ADEMPIERE__S_RESOURCE

|  |  |
|---|---|
| ID | TR-813 |
| Input | `bronze_idem_ADEMPIERE.S_RESOURCE` (from [ADEMPIERE.S_RESOURCE](../../source/tables/adempiere.s_resource.md)) |
| Output | `silver_ADEMPIERE.S_RESOURCE` — [model page](../../target/silver/tables/adempiere__s_resource.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.S_RESOURCE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `S_RESOURCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `S_RESOURCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISAVAILABLE` = computed as `CASE "ISAVAILABLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISMANUFACTURINGRESOURCE` = computed as `CASE "ISMANUFACTURINGRESOURCE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `S_RESOURCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `S_RESOURCETYPE_ID`, `M_WAREHOUSE_ID` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-528 | `ADEMPIERE__S_RESOURCE`.`MANUFACTURINGRESOURCETYPE`: accepted_values ['PL', 'PT', 'WC', 'WS'] (from application code). | accepted_values ['PL', 'PT', 'WC', 'WS']: not run |
| CON-1663 | `silver_ADEMPIERE.S_RESOURCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISAVAILABLE`, `M_WAREHOUSE_ID`, `NAME`, `PERCENTUTILIZATION`, `S_RESOURCETYPE_ID`, `S_RESOURCE_ID`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (14 columns): not run 14 |
| CON-2506 | `silver_ADEMPIERE.S_RESOURCE` has one row per `S_RESOURCE_ID`. | unique: not run |
| CON-5834 | `ADEMPIERE__S_RESOURCE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5835 | `ADEMPIERE__S_RESOURCE`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5836 | `ADEMPIERE__S_RESOURCE`.`S_RESOURCETYPE_ID` references ADEMPIERE__S_RESOURCETYPE."S_RESOURCETYPE_ID". | relationships → ADEMPIERE__S_RESOURCETYPE."S_RESOURCETYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each S_RESOURCE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.S_RESOURCE` — [model page](../../target/silver/tables/adempiere__s_resource.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__s_resource-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
