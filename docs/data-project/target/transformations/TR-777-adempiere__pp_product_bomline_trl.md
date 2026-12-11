---
title: "TR-777 ADEMPIERE__PP_PRODUCT_BOMLINE_TRL"
order: 1176
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e03cc8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-777 ADEMPIERE__PP_PRODUCT_BOMLINE_TRL

|  |  |
|---|---|
| ID | TR-777 |
| Input | `bronze_idem_ADEMPIERE.PP_PRODUCT_BOMLINE_TRL` (from [ADEMPIERE.PP_PRODUCT_BOMLINE_TRL](../../source/tables/adempiere.pp_product_bomline_trl.md)) |
| Output | `silver_ADEMPIERE.PP_PRODUCT_BOMLINE_TRL` — [model page](../../target/silver/tables/adempiere__pp_product_bomline_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_PRODUCT_BOMLINE_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_LANGUAGE`, `PP_PRODUCT_BOMLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_LANGUAGE`, `PP_PRODUCT_BOMLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `PP_PRODUCT_BOMLINE_ID`, `UPDATED`, `UPDATEDBY`, `PP_PRODUCT_BOMLINE_TRL_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1627 | `silver_ADEMPIERE.PP_PRODUCT_BOMLINE_TRL`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `PP_PRODUCT_BOMLINE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2470 | `silver_ADEMPIERE.PP_PRODUCT_BOMLINE_TRL` has one row per `AD_LANGUAGE`, `PP_PRODUCT_BOMLINE_ID`. | unique combination (AD_LANGUAGE, PP_PRODUCT_BOMLINE_ID): not run |
| CON-5724 | `ADEMPIERE__PP_PRODUCT_BOMLINE_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-5725 | `ADEMPIERE__PP_PRODUCT_BOMLINE_TRL`.`PP_PRODUCT_BOMLINE_ID` references ADEMPIERE__PP_PRODUCT_BOMLINE."PP_PRODUCT_BOMLINE_ID". | relationships → ADEMPIERE__PP_PRODUCT_BOMLINE."PP_PRODUCT_BOMLINE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_LANGUAGE, PP_PRODUCT_BOMLINE_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PP_PRODUCT_BOMLINE_TRL` — [model page](../../target/silver/tables/adempiere__pp_product_bomline_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pp_product_bomline_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
