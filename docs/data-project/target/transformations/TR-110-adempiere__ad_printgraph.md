---
title: "TR-110 ADEMPIERE__AD_PRINTGRAPH"
order: 509
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.48690a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-110 ADEMPIERE__AD_PRINTGRAPH

|  |  |
|---|---|
| ID | TR-110 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTGRAPH` (from [ADEMPIERE.AD_PRINTGRAPH](../../source/tables/adempiere.ad_printgraph.md)) |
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
| BR-059 | `ADEMPIERE__AD_PRINTGRAPH`.`GRAPHTYPE`: accepted_values ['B', 'L', 'P'] (from application code). | accepted_values ['B', 'L', 'P']: not run |
| CON-1809 | `silver_ADEMPIERE.AD_PRINTGRAPH` has one row per `AD_PRINTGRAPH_ID`. | unique: not run |
| CON-2926 | `ADEMPIERE__AD_PRINTGRAPH`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-2927 | `ADEMPIERE__AD_PRINTGRAPH`.`DATA1_PRINTFORMATITEM_ID` references ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID". | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID": not run |
| CON-2928 | `ADEMPIERE__AD_PRINTGRAPH`.`DATA2_PRINTFORMATITEM_ID` references ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID". | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID": not run |
| CON-2929 | `ADEMPIERE__AD_PRINTGRAPH`.`DATA3_PRINTFORMATITEM_ID` references ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID". | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID": not run |
| CON-2930 | `ADEMPIERE__AD_PRINTGRAPH`.`DATA4_PRINTFORMATITEM_ID` references ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID". | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID": not run |
| CON-2931 | `ADEMPIERE__AD_PRINTGRAPH`.`DATA_PRINTFORMATITEM_ID` references ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID". | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID": not run |
| CON-2932 | `ADEMPIERE__AD_PRINTGRAPH`.`DESCRIPTION_PRINTFORMATITEM_ID` references ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID". | relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID": not run |
| CON-963 | `silver_ADEMPIERE.AD_PRINTGRAPH`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PRINTFORMAT_ID`, `AD_PRINTGRAPH_ID`, `CREATED`, `CREATEDBY`, `DATA_PRINTFORMATITEM_ID`, `DESCRIPTION_PRINTFORMATITEM_ID`, `GRAPHTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PRINTGRAPH_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PRINTGRAPH` — [model page](../../target/silver/tables/adempiere__ad_printgraph.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_printgraph-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
