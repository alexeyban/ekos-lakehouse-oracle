---
title: "TR-829 ADEMPIERE__U_ROLEMENU"
order: 1228
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.9721a4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-829 ADEMPIERE__U_ROLEMENU

|  |  |
|---|---|
| ID | TR-829 |
| Input | `bronze_idem_ADEMPIERE.U_ROLEMENU` (from [ADEMPIERE.U_ROLEMENU](../../source/tables/adempiere.u_rolemenu.md)) |
| Output | `silver_ADEMPIERE.U_ROLEMENU` — [model page](../../target/silver/tables/adempiere__u_rolemenu.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.U_ROLEMENU`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `U_ROLEMENU_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `U_ROLEMENU_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `U_ROLEMENU_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_ROLE_ID`, `U_WEBMENU_ID`, `U_ROLEMENU_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1679 | `silver_ADEMPIERE.U_ROLEMENU`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY`, `U_ROLEMENU_ID`, `U_WEBMENU_ID` never NULL. | not_null (10 columns): not run 10 |
| CON-2522 | `silver_ADEMPIERE.U_ROLEMENU` has one row per `U_ROLEMENU_ID`. | unique: not run |
| CON-5899 | `ADEMPIERE__U_ROLEMENU`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-5900 | `ADEMPIERE__U_ROLEMENU`.`U_WEBMENU_ID` references ADEMPIERE__U_WEBMENU."U_WEBMENU_ID". | relationships → ADEMPIERE__U_WEBMENU."U_WEBMENU_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each U_ROLEMENU_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.U_ROLEMENU` — [model page](../../target/silver/tables/adempiere__u_rolemenu.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__u_rolemenu-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
