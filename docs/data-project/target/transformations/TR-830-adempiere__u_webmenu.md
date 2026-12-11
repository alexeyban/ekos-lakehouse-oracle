---
title: "TR-830 ADEMPIERE__U_WEBMENU"
order: 1229
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.2735c5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-830 ADEMPIERE__U_WEBMENU

|  |  |
|---|---|
| ID | TR-830 |
| Input | `bronze_idem_ADEMPIERE.U_WEBMENU` (from [ADEMPIERE.U_WEBMENU](../../source/tables/adempiere.u_webmenu.md)) |
| Output | `silver_ADEMPIERE.U_WEBMENU` — [model page](../../target/silver/tables/adempiere__u_webmenu.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.U_WEBMENU`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `U_WEBMENU_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `U_WEBMENU_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `HASSUBMENU` = computed as `CASE "HASSUBMENU" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `U_WEBMENU_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `MENULINK`, `MODULE`, `PARENTMENU_ID`, `DESCRIPTION` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1680 | `silver_ADEMPIERE.U_WEBMENU`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HASSUBMENU`, `ISACTIVE`, `MENULINK`, `MODULE`, `NAME`, `UPDATED`, `UPDATEDBY`, `U_WEBMENU_ID` never NULL. | not_null (12 columns): not run 12 |
| CON-2523 | `silver_ADEMPIERE.U_WEBMENU` has one row per `U_WEBMENU_ID`. | unique: not run |
| CON-5901 | `ADEMPIERE__U_WEBMENU`.`PARENTMENU_ID` references ADEMPIERE__U_WEBMENU."U_WEBMENU_ID". | relationships → ADEMPIERE__U_WEBMENU."U_WEBMENU_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each U_WEBMENU_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.U_WEBMENU` — [model page](../../target/silver/tables/adempiere__u_webmenu.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__u_webmenu-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
