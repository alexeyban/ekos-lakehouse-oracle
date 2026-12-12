---
title: "TR-021 ADEMPIERE__AD_CLIENTINFO"
order: 420
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.8d881e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-021 ADEMPIERE__AD_CLIENTINFO

How `silver_ADEMPIERE.AD_CLIENTINFO` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-021 |
| Input | `bronze_idem_ADEMPIERE.AD_CLIENTINFO` (from [ADEMPIERE.AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md)) |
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
| CON-1415 | `silver_ADEMPIERE.AD_CLIENTINFO`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCONFIRMONDOCCLOSE`, `ISCONFIRMONDOCVOID`, `ISDISCOUNTLINEAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2261 | `silver_ADEMPIERE.AD_CLIENTINFO` has one row per `AD_CLIENT_ID`. | unique: not run |

- **24 foreign key rules** of one kind, like `ADEMPIERE__AD_CLIENTINFO`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_STORAGEPROVIDER_ID`, `AD_TREE_ACTIVITY_ID`, `AD_TREE_BPARTNER_ID`, `AD_TREE_CAMPAIGN_ID`, `AD_TREE_MENU_ID`, `AD_TREE_ORG_ID`, `AD_TREE_PRODUCT_ID`, `AD_TREE_PROJECT_ID`, `AD_TREE_SALESREGION_ID`, `C_ACCTSCHEMA1_ID`, `C_BPARTNERCASHTRX_ID`, `C_CALENDAR_ID`, `C_CHARGEFREIGHT_ID`, `C_UOM_LENGTH_ID`, `C_UOM_TIME_ID`, `C_UOM_VOLUME_ID`, `C_UOM_WEIGHT_ID`, `LOGOREPORT_ID`, `LOGOWEB_ID`, `LOGO_ID`, `M_PRODUCTFREIGHT_ID`, `STORAGEARCHIVE_ID`, `STORAGEIMAGE_ID` (CON-3133 to CON-3156; tests: not run 24).

## Error handling

- No row is dropped by a filter.
- 35 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_CLIENTINFO` — [model page](../../target/silver/tables/adempiere__ad_clientinfo.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_clientinfo-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
