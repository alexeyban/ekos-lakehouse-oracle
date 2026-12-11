---
title: "TR-022 ADEMPIERE__AD_CLIENTSHARE"
order: 421
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.8030c6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-022 ADEMPIERE__AD_CLIENTSHARE

|  |  |
|---|---|
| ID | TR-022 |
| Input | `bronze_idem_ADEMPIERE.AD_CLIENTSHARE` (from [ADEMPIERE.AD_CLIENTSHARE](../../source/tables/adempiere.ad_clientshare.md)) |
| Output | `silver_ADEMPIERE.AD_CLIENTSHARE` — [model page](../../target/silver/tables/adempiere__ad_clientshare.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_CLIENTSHARE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_CLIENTSHARE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_CLIENTSHARE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENTSHARE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `AD_TABLE_ID`, `SHARETYPE`, `AD_CLIENTSHARE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-015 | `ADEMPIERE__AD_CLIENTSHARE`.`SHARETYPE`: accepted_values ['C', 'O', 'x'] (from application code). | accepted_values ['C', 'O', 'x']: not run |
| CON-1721 | `silver_ADEMPIERE.AD_CLIENTSHARE` has one row per `AD_CLIENTSHARE_ID`. | unique: not run |
| CON-2616 | `ADEMPIERE__AD_CLIENTSHARE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2617 | `ADEMPIERE__AD_CLIENTSHARE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2618 | `ADEMPIERE__AD_CLIENTSHARE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-875 | `silver_ADEMPIERE.AD_CLIENTSHARE`: `AD_CLIENTSHARE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `SHARETYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_CLIENTSHARE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_CLIENTSHARE` — [model page](../../target/silver/tables/adempiere__ad_clientshare.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_clientshare-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
