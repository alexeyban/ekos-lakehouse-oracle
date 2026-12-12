---
title: "TR-101 ADEMPIERE__AD_PREFERENCE"
order: 500
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.37dd3b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-101 ADEMPIERE__AD_PREFERENCE

How `silver_ADEMPIERE.AD_PREFERENCE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-101 |
| Input | `bronze_idem_ADEMPIERE.AD_PREFERENCE` (from [ADEMPIERE.AD_PREFERENCE](../../source/data-model/ad/ad_preference.md)) |
| Output | `silver_ADEMPIERE.AD_PREFERENCE` — [model page](../../target/silver/tables/adempiere__ad_preference.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PREFERENCE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_PREFERENCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_WINDOW_ID`, `AD_USER_ID`, `ATTRIBUTE`, `VALUE`, `AD_PREFERENCE_UU` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-052 | `ADEMPIERE__AD_PREFERENCE`.`PREFERENCEFOR`: accepted values `I` Info Window, `P` Process, `W` Window, `X` Form (from application code). | accepted values `I` Info Window, `P` Process, `W` Window, `X` Form: not run |
| CON-1495 | `silver_ADEMPIERE.AD_PREFERENCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PREFERENCE_ID`, `ATTRIBUTE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PREFERENCEFOR`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (11 columns): not run 11 |
| CON-2341 | `silver_ADEMPIERE.AD_PREFERENCE` has one row per `AD_PREFERENCE_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__AD_PREFERENCE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_FORM_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_USER_ID`, `AD_WINDOW_ID` (CON-3419 to CON-3425; tests: not run 7).

## Error handling

- No row is dropped by a filter.
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PREFERENCE` — [model page](../../target/silver/tables/adempiere__ad_preference.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_preference-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
