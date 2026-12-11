---
title: "TR-264 ADEMPIERE__A_ASSET_DISPOSED"
order: 663
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.44cdd0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-264 ADEMPIERE__A_ASSET_DISPOSED

|  |  |
|---|---|
| ID | TR-264 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_DISPOSED` (from [ADEMPIERE.A_ASSET_DISPOSED](../../source/tables/adempiere.a_asset_disposed.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_DISPOSED` — [model page](../../target/silver/tables/adempiere__a_asset_disposed.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_DISPOSED`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_DISPOSED_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_DISPOSED_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISDISPOSED` = computed as `CASE "ISDISPOSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
16. (result) Pass through `A_ASSET_DISPOSED_ID`, `AD_CLIENT_ID`, `A_ASSET_ID`, `A_DISPOSED_DATE`, `A_DISPOSED_REASON`, `C_PERIOD_ID`, `CREATEDBY`, `DATEDOC`, `UPDATEDBY`, `UPDATED`, `DATEACCT`, `CREATED` and 21 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-179 | `ADEMPIERE__A_ASSET_DISPOSED`.`A_ACTIVATION_METHOD`: accepted_values ['AA'] (from application code). | accepted_values ['AA']: not run |
| BR-180 | `ADEMPIERE__A_ASSET_DISPOSED`.`A_ASSET_STATUS`: accepted_values ['AC', 'DI', 'DP', 'NW', 'PR', 'RE', 'SO'] (from application code). | accepted_values ['AC', 'DI', 'DP', 'NW', 'PR', 'RE', 'SO']: not run |
| BR-181 | `ADEMPIERE__A_ASSET_DISPOSED`.`A_DISPOSED_METHOD`: accepted_values ['C', 'C_', 'PD', 'PR', 'S', 'S_', 'T1', 'T2'] (from application code). | accepted_values ['C', 'C_', 'PD', 'PR', 'S', 'S_', 'T1', 'T2']: not run |
| BR-182 | `ADEMPIERE__A_ASSET_DISPOSED`.`A_DISPOSED_REASON`: accepted_values ['C', 'D', 'S', 'S1', 'S2', 'T'] (from application code). | accepted_values ['C', 'D', 'S', 'S1', 'S2', 'T']: not run |
| BR-183 | `ADEMPIERE__A_ASSET_DISPOSED`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-184 | `ADEMPIERE__A_ASSET_DISPOSED`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-185 | `ADEMPIERE__A_ASSET_DISPOSED`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1117 | `silver_ADEMPIERE.A_ASSET_DISPOSED`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMULATED_DEPR`, `A_ACCUMULATED_DEPR_DELTA`, `A_ACTIVATION_METHOD`, `A_ASSET_DISPOSED_ID`, `A_ASSET_ID`, `A_DISPOSAL_AMT`, `A_DISPOSED_DATE`, `A_DISPOSED_METHOD`, `CREATED`, `CREATEDBY`, `DATEACCT`, `DATEDOC`, `DOCUMENTNO`, `EXPENSE`, `ISACTIVE`, `ISAPPROVED`, `POSTED`, `POSTINGTYPE`, `PROCESSED`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (24 columns): not run 24 |
| CON-1962 | `silver_ADEMPIERE.A_ASSET_DISPOSED` has one row per `A_ASSET_DISPOSED_ID`. | unique: not run |
| CON-3496 | `ADEMPIERE__A_ASSET_DISPOSED`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3497 | `ADEMPIERE__A_ASSET_DISPOSED`.`A_ASSET_TRADE_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3498 | `ADEMPIERE__A_ASSET_DISPOSED`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-3499 | `ADEMPIERE__A_ASSET_DISPOSED`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-3500 | `ADEMPIERE__A_ASSET_DISPOSED`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-3501 | `ADEMPIERE__A_ASSET_DISPOSED`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_DISPOSED_ID; rows deleted in the source (tombstones).
- 31 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 7 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_DISPOSED` — [model page](../../target/silver/tables/adempiere__a_asset_disposed.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_disposed-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
