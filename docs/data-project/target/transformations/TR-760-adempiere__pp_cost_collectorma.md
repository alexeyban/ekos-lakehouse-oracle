---
title: "TR-760 ADEMPIERE__PP_COST_COLLECTORMA"
order: 1159
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.09a20d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-760 ADEMPIERE__PP_COST_COLLECTORMA

How `silver_ADEMPIERE.PP_COST_COLLECTORMA` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-760 |
| Input | `bronze_idem_ADEMPIERE.PP_COST_COLLECTORMA` (from [ADEMPIERE.PP_COST_COLLECTORMA](../../source/data-model/pp/pp_cost_collectorma.md)) |
| Output | `silver_ADEMPIERE.PP_COST_COLLECTORMA` — [model page](../../target/silver/tables/adempiere__pp_cost_collectorma.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_COST_COLLECTORMA`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_COST_COLLECTORMA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_COST_COLLECTORMA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `M_ATTRIBUTESETINSTANCE_ID`, `MOVEMENTQTY`, `PP_COST_COLLECTORMA_ID`, `PP_COST_COLLECTOR_ID`, `UPDATED`, `UPDATEDBY`, `PP_COST_COLLECTORMA_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2151 | `silver_ADEMPIERE.PP_COST_COLLECTORMA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `MOVEMENTQTY`, `M_ATTRIBUTESETINSTANCE_ID`, `PP_COST_COLLECTORMA_ID`, `PP_COST_COLLECTOR_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2994 | `silver_ADEMPIERE.PP_COST_COLLECTORMA` has one row per `PP_COST_COLLECTORMA_ID`. | unique: not run |
| CON-6154 | `ADEMPIERE__PP_COST_COLLECTORMA`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-6155 | `ADEMPIERE__PP_COST_COLLECTORMA`.`PP_COST_COLLECTOR_ID` references ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID". | relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_COST_COLLECTORMA_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PP_COST_COLLECTORMA` — [model page](../../target/silver/tables/adempiere__pp_cost_collectorma.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_cost_collectorma-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
