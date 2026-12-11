---
title: "TR-101 ADEMPIERE__AD_PREFERENCE"
order: 500
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0bca3e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-101 ADEMPIERE__AD_PREFERENCE

|  |  |
|---|---|
| ID | TR-101 |
| Input | `bronze_idem_ADEMPIERE.AD_PREFERENCE` (from [ADEMPIERE.AD_PREFERENCE](../../source/tables/adempiere.ad_preference.md)) |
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
| BR-052 | `ADEMPIERE__AD_PREFERENCE`.`PREFERENCEFOR`: accepted_values ['I', 'P', 'W', 'X'] (from application code). | accepted_values ['I', 'P', 'W', 'X']: not run |
| CON-1800 | `silver_ADEMPIERE.AD_PREFERENCE` has one row per `AD_PREFERENCE_ID`. | unique: not run |
| CON-2878 | `ADEMPIERE__AD_PREFERENCE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2879 | `ADEMPIERE__AD_PREFERENCE`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-2880 | `ADEMPIERE__AD_PREFERENCE`.`AD_INFOWINDOW_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-2881 | `ADEMPIERE__AD_PREFERENCE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2882 | `ADEMPIERE__AD_PREFERENCE`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-2883 | `ADEMPIERE__AD_PREFERENCE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2884 | `ADEMPIERE__AD_PREFERENCE`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-954 | `silver_ADEMPIERE.AD_PREFERENCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PREFERENCE_ID`, `ATTRIBUTE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PREFERENCEFOR`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (11 columns): not run 11 |

## Error handling

- No row is dropped by a filter.
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PREFERENCE` — [model page](../../target/silver/tables/adempiere__ad_preference.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_preference-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
