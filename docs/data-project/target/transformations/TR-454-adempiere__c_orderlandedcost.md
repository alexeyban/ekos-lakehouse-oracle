---
title: "TR-454 ADEMPIERE__C_ORDERLANDEDCOST"
order: 853
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d5e671
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-454 ADEMPIERE__C_ORDERLANDEDCOST

How `silver_ADEMPIERE.C_ORDERLANDEDCOST` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-454 |
| Input | `bronze_idem_ADEMPIERE.C_ORDERLANDEDCOST` (from [ADEMPIERE.C_ORDERLANDEDCOST](../../source/data-model/c/c_orderlandedcost.md)) |
| Output | `silver_ADEMPIERE.C_ORDERLANDEDCOST` — [model page](../../target/silver/tables/adempiere__c_orderlandedcost.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ORDERLANDEDCOST`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ORDERLANDEDCOST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ORDERLANDEDCOST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_ORDERLANDEDCOST_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `C_ORDERLANDEDCOST_UU`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `LANDEDCOSTDISTRIBUTION`, `M_COSTELEMENT_ID`, `UPDATED`, `UPDATEDBY`, `C_ORDER_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1847 | `silver_ADEMPIERE.C_ORDERLANDEDCOST`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMT`, `CREATED`, `CREATEDBY`, `C_ORDERLANDEDCOST_ID`, `C_ORDER_ID`, `ISACTIVE`, `LANDEDCOSTDISTRIBUTION`, `M_COSTELEMENT_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2691 | `silver_ADEMPIERE.C_ORDERLANDEDCOST` has one row per `C_ORDERLANDEDCOST_ID`. | unique: not run |
| CON-297 | `ADEMPIERE__C_ORDERLANDEDCOST`.`LANDEDCOSTDISTRIBUTION`: accepted values `C` Costs, `L` Line, `Q` Quantity, `V` Volume, `W` Weight (from application code). | accepted values `C` Costs, `L` Line, `Q` Quantity, `V` Volume, `W` Weight: not run |
| CON-4819 | `ADEMPIERE__C_ORDERLANDEDCOST`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4820 | `ADEMPIERE__C_ORDERLANDEDCOST`.`M_COSTELEMENT_ID` references ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID". | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ORDERLANDEDCOST_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_ORDERLANDEDCOST` — [model page](../../target/silver/tables/adempiere__c_orderlandedcost.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_orderlandedcost-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
