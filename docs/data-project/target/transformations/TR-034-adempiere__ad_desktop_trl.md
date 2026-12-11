---
title: "TR-034 ADEMPIERE__AD_DESKTOP_TRL"
order: 433
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.bdc222
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-034 ADEMPIERE__AD_DESKTOP_TRL

|  |  |
|---|---|
| ID | TR-034 |
| Input | `bronze_idem_ADEMPIERE.AD_DESKTOP_TRL` (from [ADEMPIERE.AD_DESKTOP_TRL](../../source/tables/adempiere.ad_desktop_trl.md)) |
| Output | `silver_ADEMPIERE.AD_DESKTOP_TRL` — [model page](../../target/silver/tables/adempiere__ad_desktop_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_DESKTOP_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_DESKTOP_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_DESKTOP_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_DESKTOP_ID`, `AD_LANGUAGE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_DESKTOP_TRL_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1733 | `silver_ADEMPIERE.AD_DESKTOP_TRL` has one row per `AD_DESKTOP_ID`, `AD_LANGUAGE`. | unique combination (AD_DESKTOP_ID, AD_LANGUAGE): not run |
| CON-2657 | `ADEMPIERE__AD_DESKTOP_TRL`.`AD_DESKTOP_ID` references ADEMPIERE__AD_DESKTOP."AD_DESKTOP_ID". | relationships → ADEMPIERE__AD_DESKTOP."AD_DESKTOP_ID": not run |
| CON-2658 | `ADEMPIERE__AD_DESKTOP_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-887 | `silver_ADEMPIERE.AD_DESKTOP_TRL`: `AD_CLIENT_ID`, `AD_DESKTOP_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_DESKTOP_ID, AD_LANGUAGE; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_DESKTOP_TRL` — [model page](../../target/silver/tables/adempiere__ad_desktop_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_desktop_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
