---
title: "TR-744 ADEMPIERE__PA_MEASURECALC"
order: 1143
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.310531
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-744 ADEMPIERE__PA_MEASURECALC

How `silver_ADEMPIERE.PA_MEASURECALC` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-744 |
| Input | `bronze_idem_ADEMPIERE.PA_MEASURECALC` (from [ADEMPIERE.PA_MEASURECALC](../../source/data-model/pa/pa_measurecalc.md)) |
| Output | `silver_ADEMPIERE.PA_MEASURECALC` — [model page](../../target/silver/tables/adempiere__pa_measurecalc.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_MEASURECALC`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_MEASURECALC_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_MEASURECALC_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_MEASURECALC_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `SELECTCLAUSE`, `WHERECLAUSE`, `DATECOLUMN` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2135 | `silver_ADEMPIERE.PA_MEASURECALC`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `DATECOLUMN`, `ENTITYTYPE`, `ISACTIVE`, `KEYCOLUMN`, `NAME`, `ORGCOLUMN`, `PA_MEASURECALC_ID`, `SELECTCLAUSE`, `UPDATED`, `UPDATEDBY`, `WHERECLAUSE` never NULL. | not_null (16 columns): not run 16 |
| CON-2978 | `silver_ADEMPIERE.PA_MEASURECALC` has one row per `PA_MEASURECALC_ID`. | unique: not run |
| CON-6079 | `ADEMPIERE__PA_MEASURECALC`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-6080 | `ADEMPIERE__PA_MEASURECALC`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_MEASURECALC_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_MEASURECALC` — [model page](../../target/silver/tables/adempiere__pa_measurecalc.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_measurecalc-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
