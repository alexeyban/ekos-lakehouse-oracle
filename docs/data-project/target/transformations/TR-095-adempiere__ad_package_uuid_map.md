---
title: "TR-095 ADEMPIERE__AD_PACKAGE_UUID_MAP"
order: 494
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e25f96
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-095 ADEMPIERE__AD_PACKAGE_UUID_MAP

How `silver_ADEMPIERE.AD_PACKAGE_UUID_MAP` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-095 |
| Input | `bronze_idem_ADEMPIERE.AD_PACKAGE_UUID_MAP` (from [ADEMPIERE.AD_PACKAGE_UUID_MAP](../../source/data-model/ad/ad_package_uuid_map.md)) |
| Output | `silver_ADEMPIERE.AD_PACKAGE_UUID_MAP` — [model page](../../target/silver/tables/adempiere__ad_package_uuid_map.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PACKAGE_UUID_MAP`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PACKAGE_UUID_MAP_ID`, `AD_PACKAGE_UUID_MAP_UU`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `SOURCE_UUID`, `TARGET_UUID`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1489 | `silver_ADEMPIERE.AD_PACKAGE_UUID_MAP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PACKAGE_UUID_MAP_ID`, `AD_PACKAGE_UUID_MAP_UU`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `SOURCE_UUID`, `TARGET_UUID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2335 | `silver_ADEMPIERE.AD_PACKAGE_UUID_MAP` has one row per `AD_PACKAGE_UUID_MAP_ID`. | unique: not run |
| CON-3401 | `ADEMPIERE__AD_PACKAGE_UUID_MAP`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PACKAGE_UUID_MAP` — [model page](../../target/silver/tables/adempiere__ad_package_uuid_map.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_package_uuid_map-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
