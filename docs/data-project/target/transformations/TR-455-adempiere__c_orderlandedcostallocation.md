---
title: "TR-455 ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION"
order: 854
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b30afb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-455 ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION

How `silver_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-455 |
| Input | `bronze_idem_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION` (from [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION](../../source/data-model/c/c_orderlandedcostallocation.md)) |
| Output | `silver_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION` — [model page](../../target/silver/tables/adempiere__c_orderlandedcostallocation.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ORDERLANDEDCOSTALLOCATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ORDERLANDEDCOSTALLOCATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_ORDERLANDEDCOSTALLOCATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AMT`, `BASE`, `C_ORDERLANDEDCOSTALLOCATION_UU`, `CREATED`, `CREATEDBY`, `QTY`, `UPDATED`, `UPDATEDBY`, `C_ORDERLANDEDCOST_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1848 | `silver_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMT`, `BASE`, `CREATED`, `CREATEDBY`, `C_ORDERLANDEDCOSTALLOCATION_ID`, `C_ORDERLANDEDCOST_ID`, `C_ORDERLINE_ID`, `ISACTIVE`, `PROCESSED`, `QTY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2692 | `silver_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION` has one row per `C_ORDERLANDEDCOSTALLOCATION_ID`. | unique: not run |
| CON-4821 | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION`.`C_ORDERLANDEDCOST_ID` references ADEMPIERE__C_ORDERLANDEDCOST."C_ORDERLANDEDCOST_ID". | relationships → ADEMPIERE__C_ORDERLANDEDCOST."C_ORDERLANDEDCOST_ID": not run |
| CON-4822 | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION`.`C_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ORDERLANDEDCOSTALLOCATION_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION` — [model page](../../target/silver/tables/adempiere__c_orderlandedcostallocation.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_orderlandedcostallocation-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
