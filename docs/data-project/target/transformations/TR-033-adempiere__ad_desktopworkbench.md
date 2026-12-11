---
title: "TR-033 ADEMPIERE__AD_DESKTOPWORKBENCH"
order: 432
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.173f36
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-033 ADEMPIERE__AD_DESKTOPWORKBENCH

|  |  |
|---|---|
| ID | TR-033 |
| Input | `bronze_idem_ADEMPIERE.AD_DESKTOPWORKBENCH` (from [ADEMPIERE.AD_DESKTOPWORKBENCH](../../source/tables/adempiere.ad_desktopworkbench.md)) |
| Output | `silver_ADEMPIERE.AD_DESKTOPWORKBENCH` — [model page](../../target/silver/tables/adempiere__ad_desktopworkbench.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_DESKTOPWORKBENCH`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_DESKTOPWORKBENCH_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_DESKTOPWORKBENCH_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_DESKTOPWORKBENCH_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_WORKBENCH_ID`, `AD_DESKTOP_ID`, `SEQNO`, `AD_DESKTOPWORKBENCH_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1732 | `silver_ADEMPIERE.AD_DESKTOPWORKBENCH` has one row per `AD_DESKTOPWORKBENCH_ID`. | unique: not run |
| CON-2655 | `ADEMPIERE__AD_DESKTOPWORKBENCH`.`AD_DESKTOP_ID` references ADEMPIERE__AD_DESKTOP."AD_DESKTOP_ID". | relationships → ADEMPIERE__AD_DESKTOP."AD_DESKTOP_ID": not run |
| CON-2656 | `ADEMPIERE__AD_DESKTOPWORKBENCH`.`AD_WORKBENCH_ID` references ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID". | relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID": not run |
| CON-886 | `silver_ADEMPIERE.AD_DESKTOPWORKBENCH`: `AD_CLIENT_ID`, `AD_DESKTOPWORKBENCH_ID`, `AD_DESKTOP_ID`, `AD_ORG_ID`, `AD_WORKBENCH_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_DESKTOPWORKBENCH_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_DESKTOPWORKBENCH` — [model page](../../target/silver/tables/adempiere__ad_desktopworkbench.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_desktopworkbench-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
