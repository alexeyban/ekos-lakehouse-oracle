---
title: "TR-009 ADEMPIERE__AD_ATTRIBUTE_VALUE"
order: 408
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b873d7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-009 ADEMPIERE__AD_ATTRIBUTE_VALUE

How `silver_ADEMPIERE.AD_ATTRIBUTE_VALUE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-009 |
| Input | `bronze_idem_ADEMPIERE.AD_ATTRIBUTE_VALUE` (from [ADEMPIERE.AD_ATTRIBUTE_VALUE](../../source/data-model/ad/ad_attribute_value.md)) |
| Output | `silver_ADEMPIERE.AD_ATTRIBUTE_VALUE` — [model page](../../target/silver/tables/adempiere__ad_attribute_value.md) |
| Type | pass-through |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ATTRIBUTE_VALUE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
5. (result) Pass through `AD_ATTRIBUTE_ID`, `RECORD_ID`, `V_NUMBER`, `V_DATE`, `V_STRING`, `AD_ATTRIBUTE_VALUE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1403 | `silver_ADEMPIERE.AD_ATTRIBUTE_VALUE`: `AD_ATTRIBUTE_ID`, `RECORD_ID` never NULL. | not_null (2 columns): not run 2 |
| CON-2249 | `silver_ADEMPIERE.AD_ATTRIBUTE_VALUE` has one row per `AD_ATTRIBUTE_ID`, `RECORD_ID`. | unique combination (AD_ATTRIBUTE_ID, RECORD_ID): not run |
| CON-3104 | `ADEMPIERE__AD_ATTRIBUTE_VALUE`.`AD_ATTRIBUTE_ID` references ADEMPIERE__AD_ATTRIBUTE."AD_ATTRIBUTE_ID". | relationships → ADEMPIERE__AD_ATTRIBUTE."AD_ATTRIBUTE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 4 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ATTRIBUTE_VALUE` — [model page](../../target/silver/tables/adempiere__ad_attribute_value.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_attribute_value-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
