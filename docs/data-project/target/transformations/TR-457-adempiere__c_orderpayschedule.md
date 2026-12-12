---
title: "TR-457 ADEMPIERE__C_ORDERPAYSCHEDULE"
order: 856
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.55f83a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-457 ADEMPIERE__C_ORDERPAYSCHEDULE

How `silver_ADEMPIERE.C_ORDERPAYSCHEDULE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-457 |
| Input | `bronze_idem_ADEMPIERE.C_ORDERPAYSCHEDULE` (from [ADEMPIERE.C_ORDERPAYSCHEDULE](../../source/data-model/c/c_orderpayschedule.md)) |
| Output | `silver_ADEMPIERE.C_ORDERPAYSCHEDULE` — [model page](../../target/silver/tables/adempiere__c_orderpayschedule.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ORDERPAYSCHEDULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ORDERPAYSCHEDULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ORDERPAYSCHEDULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_ORDER_ID`, `C_ORDERPAYSCHEDULE_ID`, `C_PAYSCHEDULE_ID`, `CREATED`, `CREATEDBY`, `DISCOUNTAMT`, `DISCOUNTDATE`, `DUEAMT`, `DUEDATE`, `UPDATED` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1850 | `silver_ADEMPIERE.C_ORDERPAYSCHEDULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ORDERPAYSCHEDULE_ID`, `C_ORDER_ID`, `DISCOUNTAMT`, `DISCOUNTDATE`, `DUEAMT`, `DUEDATE`, `ISACTIVE`, `ISVALID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2694 | `silver_ADEMPIERE.C_ORDERPAYSCHEDULE` has one row per `C_ORDERPAYSCHEDULE_ID`. | unique: not run |
| CON-4848 | `ADEMPIERE__C_ORDERPAYSCHEDULE`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4849 | `ADEMPIERE__C_ORDERPAYSCHEDULE`.`C_PAYSCHEDULE_ID` references ADEMPIERE__C_PAYSCHEDULE."C_PAYSCHEDULE_ID". | relationships → ADEMPIERE__C_PAYSCHEDULE."C_PAYSCHEDULE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ORDERPAYSCHEDULE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ORDERPAYSCHEDULE` — [model page](../../target/silver/tables/adempiere__c_orderpayschedule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_orderpayschedule-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
