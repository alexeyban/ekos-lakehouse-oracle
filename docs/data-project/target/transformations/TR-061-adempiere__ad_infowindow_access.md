---
title: "TR-061 ADEMPIERE__AD_INFOWINDOW_ACCESS"
order: 460
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.0a5405
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-061 ADEMPIERE__AD_INFOWINDOW_ACCESS

How `silver_ADEMPIERE.AD_INFOWINDOW_ACCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-061 |
| Input | `bronze_idem_ADEMPIERE.AD_INFOWINDOW_ACCESS` (from [ADEMPIERE.AD_INFOWINDOW_ACCESS](../../source/data-model/ad/ad_infowindow_access.md)) |
| Output | `silver_ADEMPIERE.AD_INFOWINDOW_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_infowindow_access.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_INFOWINDOW_ACCESS`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_CLIENT_ID`, `AD_INFOWINDOW_ACCESS_UU`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1455 | `silver_ADEMPIERE.AD_INFOWINDOW_ACCESS`: `AD_CLIENT_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2301 | `silver_ADEMPIERE.AD_INFOWINDOW_ACCESS` has one row per `AD_ROLE_ID`, `AD_INFOWINDOW_ID`. | unique combination (AD_ROLE_ID, AD_INFOWINDOW_ID): not run |
| CON-3286 | `ADEMPIERE__AD_INFOWINDOW_ACCESS`.`AD_INFOWINDOW_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-3287 | `ADEMPIERE__AD_INFOWINDOW_ACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_INFOWINDOW_ACCESS` — [model page](../../target/silver/tables/adempiere__ad_infowindow_access.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_infowindow_access-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
