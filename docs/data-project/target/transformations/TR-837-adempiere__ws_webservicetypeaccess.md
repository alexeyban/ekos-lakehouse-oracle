---
title: "TR-837 ADEMPIERE__WS_WEBSERVICETYPEACCESS"
order: 1236
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a24671
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-837 ADEMPIERE__WS_WEBSERVICETYPEACCESS

|  |  |
|---|---|
| ID | TR-837 |
| Input | `bronze_idem_ADEMPIERE.WS_WEBSERVICETYPEACCESS` (from [ADEMPIERE.WS_WEBSERVICETYPEACCESS](../../source/tables/adempiere.ws_webservicetypeaccess.md)) |
| Output | `silver_ADEMPIERE.WS_WEBSERVICETYPEACCESS` — [model page](../../target/silver/tables/adempiere__ws_webservicetypeaccess.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.WS_WEBSERVICETYPEACCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ROLE_ID`, `WS_WEBSERVICETYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ROLE_ID`, `WS_WEBSERVICETYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISREADWRITE` = computed as `CASE "ISREADWRITE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `WS_WEBSERVICETYPE_ID`, `WS_WEBSERVICETYPEACCESS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1687 | `silver_ADEMPIERE.WS_WEBSERVICETYPEACCESS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISREADWRITE`, `UPDATED`, `UPDATEDBY`, `WS_WEBSERVICETYPE_ID` never NULL. | not_null (10 columns): not run 10 |
| CON-2530 | `silver_ADEMPIERE.WS_WEBSERVICETYPEACCESS` has one row per `AD_ROLE_ID`, `WS_WEBSERVICETYPE_ID`. | unique combination (AD_ROLE_ID, WS_WEBSERVICETYPE_ID): not run |
| CON-5912 | `ADEMPIERE__WS_WEBSERVICETYPEACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-5913 | `ADEMPIERE__WS_WEBSERVICETYPEACCESS`.`WS_WEBSERVICETYPE_ID` references ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID". | relationships → ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ROLE_ID, WS_WEBSERVICETYPE_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.WS_WEBSERVICETYPEACCESS` — [model page](../../target/silver/tables/adempiere__ws_webservicetypeaccess.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ws_webservicetypeaccess-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
