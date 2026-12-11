---
title: "TR-275 ADEMPIERE__A_ASSET_REVAL"
order: 674
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.8dc5d8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-275 ADEMPIERE__A_ASSET_REVAL

|  |  |
|---|---|
| ID | TR-275 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_REVAL` (from [ADEMPIERE.A_ASSET_REVAL](../../source/tables/adempiere.a_asset_reval.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_REVAL` — [model page](../../target/silver/tables/adempiere__a_asset_reval.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_REVAL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_REVAL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_REVAL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `A_ASSET_REVAL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_ID`, `CREATED`, `CREATEDBY`, `DATEACCT`, `DATEDOC`, `DOCSTATUS`, `DOCUMENTNO`, `POSTINGTYPE`, `UPDATED` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-192 | `ADEMPIERE__A_ASSET_REVAL`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-193 | `ADEMPIERE__A_ASSET_REVAL`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-194 | `ADEMPIERE__A_ASSET_REVAL`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1128 | `silver_ADEMPIERE.A_ASSET_REVAL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_COST_CHANGE`, `A_ASSET_ID`, `A_ASSET_REVAL_ID`, `A_CHANGE_ACUMULATED_DEPR`, `CREATED`, `CREATEDBY`, `DATEACCT`, `DOCACTION`, `DOCSTATUS`, `ISACTIVE`, `POSTINGTYPE`, `PROCESSED`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-1973 | `silver_ADEMPIERE.A_ASSET_REVAL` has one row per `A_ASSET_REVAL_ID`. | unique: not run |
| CON-3539 | `ADEMPIERE__A_ASSET_REVAL`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_REVAL_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_REVAL` — [model page](../../target/silver/tables/adempiere__a_asset_reval.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_reval-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
