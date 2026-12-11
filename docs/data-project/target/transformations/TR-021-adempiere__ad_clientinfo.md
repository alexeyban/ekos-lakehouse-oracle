---
title: "TR-021 ADEMPIERE__AD_CLIENTINFO"
order: 420
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.016660
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-021 ADEMPIERE__AD_CLIENTINFO

|  |  |
|---|---|
| ID | TR-021 |
| Input | `bronze_idem_ADEMPIERE.AD_CLIENTINFO` (from [ADEMPIERE.AD_CLIENTINFO](../../source/tables/adempiere.ad_clientinfo.md)) |
| Output | `silver_ADEMPIERE.AD_CLIENTINFO` — [model page](../../target/silver/tables/adempiere__ad_clientinfo.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_CLIENTINFO`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISDISCOUNTLINEAMT` = computed as `CASE "ISDISCOUNTLINEAMT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISCONFIRMONDOCCLOSE` = computed as `CASE "ISCONFIRMONDOCCLOSE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISCONFIRMONDOCVOID` = computed as `CASE "ISCONFIRMONDOCVOID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_CALENDAR_ID`, `C_ACCTSCHEMA1_ID`, `C_UOM_VOLUME_ID`, `C_UOM_WEIGHT_ID`, `C_UOM_LENGTH_ID`, `C_UOM_TIME_ID` and 21 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1720 | `silver_ADEMPIERE.AD_CLIENTINFO` has one row per `AD_CLIENT_ID`. | unique: not run |
| CON-2592 | `ADEMPIERE__AD_CLIENTINFO`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2593 | `ADEMPIERE__AD_CLIENTINFO`.`AD_STORAGEPROVIDER_ID` references ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID". | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID": not run |
| CON-2594 | `ADEMPIERE__AD_CLIENTINFO`.`AD_TREE_ACTIVITY_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-2595 | `ADEMPIERE__AD_CLIENTINFO`.`AD_TREE_BPARTNER_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-2596 | `ADEMPIERE__AD_CLIENTINFO`.`AD_TREE_CAMPAIGN_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-2597 | `ADEMPIERE__AD_CLIENTINFO`.`AD_TREE_MENU_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-2598 | `ADEMPIERE__AD_CLIENTINFO`.`AD_TREE_ORG_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-2599 | `ADEMPIERE__AD_CLIENTINFO`.`AD_TREE_PRODUCT_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-2600 | `ADEMPIERE__AD_CLIENTINFO`.`AD_TREE_PROJECT_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-2601 | `ADEMPIERE__AD_CLIENTINFO`.`AD_TREE_SALESREGION_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-2602 | `ADEMPIERE__AD_CLIENTINFO`.`C_ACCTSCHEMA1_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-2603 | `ADEMPIERE__AD_CLIENTINFO`.`C_BPARTNERCASHTRX_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-2604 | `ADEMPIERE__AD_CLIENTINFO`.`C_CALENDAR_ID` references ADEMPIERE__C_CALENDAR."C_CALENDAR_ID". | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID": not run |
| CON-2605 | `ADEMPIERE__AD_CLIENTINFO`.`C_CHARGEFREIGHT_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-2606 | `ADEMPIERE__AD_CLIENTINFO`.`C_UOM_LENGTH_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-2607 | `ADEMPIERE__AD_CLIENTINFO`.`C_UOM_TIME_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-2608 | `ADEMPIERE__AD_CLIENTINFO`.`C_UOM_VOLUME_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-2609 | `ADEMPIERE__AD_CLIENTINFO`.`C_UOM_WEIGHT_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-2610 | `ADEMPIERE__AD_CLIENTINFO`.`LOGOREPORT_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-2611 | `ADEMPIERE__AD_CLIENTINFO`.`LOGOWEB_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-2612 | `ADEMPIERE__AD_CLIENTINFO`.`LOGO_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-2613 | `ADEMPIERE__AD_CLIENTINFO`.`M_PRODUCTFREIGHT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-2614 | `ADEMPIERE__AD_CLIENTINFO`.`STORAGEARCHIVE_ID` references ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID". | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID": not run |
| CON-2615 | `ADEMPIERE__AD_CLIENTINFO`.`STORAGEIMAGE_ID` references ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID". | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID": not run |
| CON-874 | `silver_ADEMPIERE.AD_CLIENTINFO`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCONFIRMONDOCCLOSE`, `ISCONFIRMONDOCVOID`, `ISDISCOUNTLINEAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |

## Error handling

- No row is dropped by a filter.
- 35 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_CLIENTINFO` — [model page](../../target/silver/tables/adempiere__ad_clientinfo.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_clientinfo-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
