---
title: "TR-110 ADEMPIERE__AD_PRINTGRAPH"
order: 509
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.99ba62
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-110 ADEMPIERE__AD_PRINTGRAPH

How `silver_ADEMPIERE.AD_PRINTGRAPH` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-110 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTGRAPH` (from [ADEMPIERE.AD_PRINTGRAPH](../../source/data-model/ad/ad_printgraph.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTGRAPH` — [model page](../../target/silver/tables/adempiere__ad_printgraph.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTGRAPH`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PRINTGRAPH_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PRINTGRAPH_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_PRINTGRAPH_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `GRAPHTYPE`, `DESCRIPTION_PRINTFORMATITEM_ID`, `DATA_PRINTFORMATITEM_ID` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-059 | `ADEMPIERE__AD_PRINTGRAPH`.`GRAPHTYPE`: accepted values `B` Bar Chart, `L` Line Chart, `P` Pie Chart (from application code). | accepted values `B` Bar Chart, `L` Line Chart, `P` Pie Chart: not run |
| CON-1504 | `silver_ADEMPIERE.AD_PRINTGRAPH`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PRINTFORMAT_ID`, `AD_PRINTGRAPH_ID`, `CREATED`, `CREATEDBY`, `DATA_PRINTFORMATITEM_ID`, `DESCRIPTION_PRINTFORMATITEM_ID`, `GRAPHTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2350 | `silver_ADEMPIERE.AD_PRINTGRAPH` has one row per `AD_PRINTGRAPH_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__AD_PRINTGRAPH`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" on `AD_PRINTFORMAT_ID`, `DATA1_PRINTFORMATITEM_ID`, `DATA2_PRINTFORMATITEM_ID`, `DATA3_PRINTFORMATITEM_ID`, `DATA4_PRINTFORMATITEM_ID`, `DATA_PRINTFORMATITEM_ID`, `DESCRIPTION_PRINTFORMATITEM_ID` (CON-3467 to CON-3473; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PRINTGRAPH_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PRINTGRAPH` — [model page](../../target/silver/tables/adempiere__ad_printgraph.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_printgraph-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
