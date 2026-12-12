---
title: "TR-257 ADEMPIERE__A_ASSET"
order: 656
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ce10d3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-257 ADEMPIERE__A_ASSET

How `silver_ADEMPIERE.A_ASSET` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-257 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET` (from [ADEMPIERE.A_ASSET](../../source/data-model/a/a_asset.md)) |
| Output | `silver_ADEMPIERE.A_ASSET` — [model page](../../target/silver/tables/adempiere__a_asset.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 8 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISOWNED`, `ISDISPOSED`, `ISINPOSESSION`, `PROCESSING`, `ISDEPRECIATED`, `ISFULLYDEPRECIATED`, `PROCESSED`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `HELP`, `A_ASSET_GROUP_ID` and 49 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-165 | `ADEMPIERE__A_ASSET`.`A_ASSET_ACTION`: accepted values `DI` Dispose, `IB` Inbound, `MD` Modify, `OB` Outbound, `RE` Reevaluate, `RT` Retire, `TR` Transfer (from application code). | accepted values `DI` Dispose, `IB` Inbound, `MD` Modify, `OB` Outbound, `RE` Reevaluate, `RT` Retire, `TR` Transfer: not run |
| CON-1651 | `silver_ADEMPIERE.A_ASSET`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSETTYPE`, `A_ASSET_ACTION`, `A_ASSET_GROUP_ID`, `A_ASSET_ID`, `A_ASSET_STATUS`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEPRECIATED`, `ISDISPOSED`, `ISFULLYDEPRECIATED`, `ISINPOSESSION`, `ISOWNED`, `M_PRODUCT_ID`, `NAME`, `PROCESSED`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (21 columns): not run 21 |
| CON-166 | `ADEMPIERE__A_ASSET`.`A_ASSET_STATUS`: accepted values `AC` Activated, `DI` Disposed, `DP` Depreciated, `NW` New, `PR` Preservation, `RE` Retired, `SO` Sold (from application code). | accepted values `AC` Activated, `DI` Disposed, `DP` Depreciated, `NW` New, `PR` Preservation, `RE` Retired, `SO` Sold: not run |
| CON-2496 | `silver_ADEMPIERE.A_ASSET` has one row per `A_ASSET_ID`. | unique: not run |

- **16 foreign key rules** of one kind, like `ADEMPIERE__A_ASSET`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID" on `AD_USER_ID`, `A_ASSET_CLASS_ID`, `A_ASSET_GROUP_ID`, `A_ASSET_TYPE_ID`, `A_PARENT_ASSET_ID`, `C_ACTIVITY_ID`, `C_BPARTNERSR_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_LOCATION_ID`, `C_PROJECT_ID`, `LEASE_BPARTNER_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_INOUTLINE_ID`, `M_LOCATOR_ID`, `M_PRODUCT_ID` (CON-3964 to CON-3979; tests: not run 16).

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_ID; rows deleted in the source (tombstones).
- 38 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET` — [model page](../../target/silver/tables/adempiere__a_asset.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
