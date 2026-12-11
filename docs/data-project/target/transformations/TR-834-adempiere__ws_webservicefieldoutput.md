---
title: "TR-834 ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT"
order: 1233
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.5e084e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-834 ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT

|  |  |
|---|---|
| ID | TR-834 |
| Input | `bronze_idem_ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT` (from [ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT](../../source/tables/adempiere.ws_webservicefieldoutput.md)) |
| Output | `silver_ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT` — [model page](../../target/silver/tables/adempiere__ws_webservicefieldoutput.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `WS_WEBSERVICEFIELDOUTPUT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `WS_WEBSERVICEFIELDOUTPUT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `WS_WEBSERVICEFIELDOUTPUT_ID`, `WS_WEBSERVICETYPE_ID`, `WS_WEBSERVICEFIELDOUTPUT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1684 | `silver_ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `ISACTIVE`, `UPDATED`, `WS_WEBSERVICEFIELDOUTPUT_ID`, `WS_WEBSERVICETYPE_ID` never NULL. | not_null (7 columns): not run 7 |
| CON-2527 | `silver_ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT` has one row per `WS_WEBSERVICEFIELDOUTPUT_ID`. | unique: not run |
| CON-5906 | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-5907 | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT`.`WS_WEBSERVICETYPE_ID` references ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID". | relationships → ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each WS_WEBSERVICEFIELDOUTPUT_ID; rows deleted in the source (tombstones).
- 10 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT` — [model page](../../target/silver/tables/adempiere__ws_webservicefieldoutput.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ws_webservicefieldoutput-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
