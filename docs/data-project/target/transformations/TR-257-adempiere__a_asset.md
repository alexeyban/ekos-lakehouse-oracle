---
title: "TR-257 ADEMPIERE__A_ASSET"
order: 656
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.4a8c86
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-257 ADEMPIERE__A_ASSET

|  |  |
|---|---|
| ID | TR-257 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET` (from [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md)) |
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
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISOWNED` = computed as `CASE "ISOWNED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISDISPOSED` = computed as `CASE "ISDISPOSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISINPOSESSION` = computed as `CASE "ISINPOSESSION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISDEPRECIATED` = computed as `CASE "ISDEPRECIATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISFULLYDEPRECIATED` = computed as `CASE "ISFULLYDEPRECIATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
18. (result) Pass through `A_ASSET_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `HELP`, `A_ASSET_GROUP_ID` and 49 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-165 | `ADEMPIERE__A_ASSET`.`A_ASSET_ACTION`: accepted_values ['DI', 'IB', 'MD', 'OB', 'RE', 'RT', 'TR'] (from application code). | accepted_values ['DI', 'IB', 'MD', 'OB', 'RE', 'RT', 'TR']: not run |
| BR-166 | `ADEMPIERE__A_ASSET`.`A_ASSET_STATUS`: accepted_values ['AC', 'DI', 'DP', 'NW', 'PR', 'RE', 'SO'] (from application code). | accepted_values ['AC', 'DI', 'DP', 'NW', 'PR', 'RE', 'SO']: not run |
| CON-1110 | `silver_ADEMPIERE.A_ASSET`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSETTYPE`, `A_ASSET_ACTION`, `A_ASSET_GROUP_ID`, `A_ASSET_ID`, `A_ASSET_STATUS`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEPRECIATED`, `ISDISPOSED`, `ISFULLYDEPRECIATED`, `ISINPOSESSION`, `ISOWNED`, `M_PRODUCT_ID`, `NAME`, `PROCESSED`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (21 columns): not run 21 |
| CON-1955 | `silver_ADEMPIERE.A_ASSET` has one row per `A_ASSET_ID`. | unique: not run |
| CON-3423 | `ADEMPIERE__A_ASSET`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3424 | `ADEMPIERE__A_ASSET`.`A_ASSET_CLASS_ID` references ADEMPIERE__A_ASSET_CLASS."A_ASSET_CLASS_ID". | relationships → ADEMPIERE__A_ASSET_CLASS."A_ASSET_CLASS_ID": not run |
| CON-3425 | `ADEMPIERE__A_ASSET`.`A_ASSET_GROUP_ID` references ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID". | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID": not run |
| CON-3426 | `ADEMPIERE__A_ASSET`.`A_ASSET_TYPE_ID` references ADEMPIERE__A_ASSET_TYPE."A_ASSET_TYPE_ID". | relationships → ADEMPIERE__A_ASSET_TYPE."A_ASSET_TYPE_ID": not run |
| CON-3427 | `ADEMPIERE__A_ASSET`.`A_PARENT_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3428 | `ADEMPIERE__A_ASSET`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-3429 | `ADEMPIERE__A_ASSET`.`C_BPARTNERSR_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3430 | `ADEMPIERE__A_ASSET`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3431 | `ADEMPIERE__A_ASSET`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-3432 | `ADEMPIERE__A_ASSET`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-3433 | `ADEMPIERE__A_ASSET`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-3434 | `ADEMPIERE__A_ASSET`.`LEASE_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3435 | `ADEMPIERE__A_ASSET`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-3436 | `ADEMPIERE__A_ASSET`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-3437 | `ADEMPIERE__A_ASSET`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-3438 | `ADEMPIERE__A_ASSET`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_ID; rows deleted in the source (tombstones).
- 38 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET` — [model page](../../target/silver/tables/adempiere__a_asset.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
