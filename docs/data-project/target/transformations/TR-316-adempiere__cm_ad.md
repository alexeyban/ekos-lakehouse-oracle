---
title: "TR-316 ADEMPIERE__CM_AD"
order: 715
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e6225e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-316 ADEMPIERE__CM_AD

How `silver_ADEMPIERE.CM_AD` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-316 |
| Input | `bronze_idem_ADEMPIERE.CM_AD` (from [ADEMPIERE.CM_AD](../../source/data-model/cm/cm_ad.md)) |
| Output | `silver_ADEMPIERE.CM_AD` — [model page](../../target/silver/tables/adempiere__cm_ad.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_AD`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_AD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_AD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISADFLAG` = computed as `CASE "ISADFLAG" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISLOGGED` = computed as `CASE "ISLOGGED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `CM_AD_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `CM_AD_CAT_ID`, `CM_MEDIA_ID` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1710 | `silver_ADEMPIERE.CM_AD`: `ACTUALCLICK`, `ACTUALIMPRESSION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CM_AD_CAT_ID`, `CM_AD_ID`, `CM_MEDIA_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISADFLAG`, `ISLOGGED`, `MAXCLICK`, `MAXIMPRESSION`, `NAME`, `STARTDATE`, `STARTIMPRESSION`, `TARGET_FRAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (20 columns): not run 20 |
| CON-2554 | `silver_ADEMPIERE.CM_AD` has one row per `CM_AD_ID`. | unique: not run |
| CON-4170 | `ADEMPIERE__CM_AD`.`CM_AD_CAT_ID` references ADEMPIERE__CM_AD_CAT."CM_AD_CAT_ID". | relationships → ADEMPIERE__CM_AD_CAT."CM_AD_CAT_ID": not run |
| CON-4171 | `ADEMPIERE__CM_AD`.`CM_MEDIA_ID` references ADEMPIERE__CM_MEDIA."CM_MEDIA_ID". | relationships → ADEMPIERE__CM_MEDIA."CM_MEDIA_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_AD_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_AD` — [model page](../../target/silver/tables/adempiere__cm_ad.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__cm_ad-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
