---
title: "TR-752 ADEMPIERE__PA_REPORTLINE"
order: 1151
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b3e117
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-752 ADEMPIERE__PA_REPORTLINE

|  |  |
|---|---|
| ID | TR-752 |
| Input | `bronze_idem_ADEMPIERE.PA_REPORTLINE` (from [ADEMPIERE.PA_REPORTLINE](../../source/tables/adempiere.pa_reportline.md)) |
| Output | `silver_ADEMPIERE.PA_REPORTLINE` — [model page](../../target/silver/tables/adempiere__pa_reportline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_REPORTLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_REPORTLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_REPORTLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISINVERSEDEBITCREDITONLY` = computed as `CASE "ISINVERSEDEBITCREDITONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISSHOWOPPOSITESIGN` = computed as `CASE "ISSHOWOPPOSITESIGN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `PA_REPORTLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `PA_REPORTLINESET_ID`, `NAME`, `SEQNO`, `DESCRIPTION`, `PARENT_ID` and 15 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-467 | `ADEMPIERE__PA_REPORTLINE`.`CALCULATIONTYPE`: accepted_values ['A', 'P', 'R', 'S'] (from application code). | accepted_values ['A', 'P', 'R', 'S']: not run |
| BR-468 | `ADEMPIERE__PA_REPORTLINE`.`LINETYPE`: accepted_values ['B', 'C', 'S'] (from application code). | accepted_values ['B', 'C', 'S']: not run |
| BR-469 | `ADEMPIERE__PA_REPORTLINE`.`OVERLINESTROKETYPE`: accepted_values ['DDS', 'DDT', 'DS', 'DSD', 'DT', 'SD'] (from application code). | accepted_values ['DDS', 'DDT', 'DS', 'DSD', 'DT', 'SD']: not run |
| BR-470 | `ADEMPIERE__PA_REPORTLINE`.`PAAMOUNTTYPE`: accepted_values ['B', 'C', 'D', 'Q', 'R', 'S'] (from application code). | accepted_values ['B', 'C', 'D', 'Q', 'R', 'S']: not run |
| BR-471 | `ADEMPIERE__PA_REPORTLINE`.`PAPERIODTYPE`: accepted_values ['N', 'P', 'T', 'Y'] (from application code). | accepted_values ['N', 'P', 'T', 'Y']: not run |
| BR-472 | `ADEMPIERE__PA_REPORTLINE`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| BR-473 | `ADEMPIERE__PA_REPORTLINE`.`UNDERLINESTROKETYPE`: accepted_values ['DDS', 'DDT', 'DS', 'DSD', 'DT', 'SD'] (from application code). | accepted_values ['DDS', 'DDT', 'DS', 'DSD', 'DT', 'SD']: not run |
| CON-1602 | `silver_ADEMPIERE.PA_REPORTLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISINVERSEDEBITCREDITONLY`, `ISPRINTED`, `ISSUMMARY`, `LINETYPE`, `NAME`, `PA_REPORTLINESET_ID`, `PA_REPORTLINE_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2445 | `silver_ADEMPIERE.PA_REPORTLINE` has one row per `PA_REPORTLINE_ID`. | unique: not run |
| CON-5571 | `ADEMPIERE__PA_REPORTLINE`.`GL_BUDGET_ID` references ADEMPIERE__GL_BUDGET."GL_BUDGET_ID". | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID": not run |
| CON-5572 | `ADEMPIERE__PA_REPORTLINE`.`OPER_1_ID` references ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID". | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID": not run |
| CON-5573 | `ADEMPIERE__PA_REPORTLINE`.`OPER_2_ID` references ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID". | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID": not run |
| CON-5574 | `ADEMPIERE__PA_REPORTLINE`.`PARENT_ID` references ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID". | relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID": not run |
| CON-5575 | `ADEMPIERE__PA_REPORTLINE`.`PA_REPORTLINESET_ID` references ADEMPIERE__PA_REPORTLINESET."PA_REPORTLINESET_ID". | relationships → ADEMPIERE__PA_REPORTLINESET."PA_REPORTLINESET_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_REPORTLINE_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 7 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_REPORTLINE` — [model page](../../target/silver/tables/adempiere__pa_reportline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_reportline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
