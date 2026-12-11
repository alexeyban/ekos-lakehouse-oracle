---
title: "TR-268 ADEMPIERE__A_ASSET_INFO_FIN"
order: 667
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.662752
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-268 ADEMPIERE__A_ASSET_INFO_FIN

|  |  |
|---|---|
| ID | TR-268 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_INFO_FIN` (from [ADEMPIERE.A_ASSET_INFO_FIN](../../source/tables/adempiere.a_asset_info_fin.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_INFO_FIN` — [model page](../../target/silver/tables/adempiere__a_asset_info_fin.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_INFO_FIN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_INFO_FIN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_INFO_FIN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `A_PURCHASE_OPTION` = computed as `CASE "A_PURCHASE_OPTION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `A_ASSET_INFO_FIN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_DUE_ON`, `A_FINANCE_METH`, `A_PURCHASE_OPTION_CREDIT_PER`, `C_BPARTNER_ID`, `CREATEDBY`, `UPDATEDBY`, `UPDATED`, `TEXTMSG`, `CREATED` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-189 | `ADEMPIERE__A_ASSET_INFO_FIN`.`A_DUE_ON`: accepted_values ['15T', '1st', 'BEG', 'YER'] (from application code). | accepted_values ['15T', '1st', 'BEG', 'YER']: not run |
| BR-190 | `ADEMPIERE__A_ASSET_INFO_FIN`.`A_FINANCE_METH`: accepted_values ['CL', 'NL', 'OW', 'RE'] (from application code). | accepted_values ['CL', 'NL', 'OW', 'RE']: not run |
| CON-1121 | `silver_ADEMPIERE.A_ASSET_INFO_FIN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_ID`, `A_ASSET_INFO_FIN_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-1966 | `silver_ADEMPIERE.A_ASSET_INFO_FIN` has one row per `A_ASSET_INFO_FIN_ID`. | unique: not run |
| CON-3530 | `ADEMPIERE__A_ASSET_INFO_FIN`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3531 | `ADEMPIERE__A_ASSET_INFO_FIN`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_INFO_FIN_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_INFO_FIN` — [model page](../../target/silver/tables/adempiere__a_asset_info_fin.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_info_fin-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
