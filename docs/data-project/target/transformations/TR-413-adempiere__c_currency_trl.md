---
title: "TR-413 ADEMPIERE__C_CURRENCY_TRL"
order: 812
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c3b801
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-413 ADEMPIERE__C_CURRENCY_TRL

|  |  |
|---|---|
| ID | TR-413 |
| Input | `bronze_idem_ADEMPIERE.C_CURRENCY_TRL` (from [ADEMPIERE.C_CURRENCY_TRL](../../source/tables/adempiere.c_currency_trl.md)) |
| Output | `silver_ADEMPIERE.C_CURRENCY_TRL` — [model page](../../target/silver/tables/adempiere__c_currency_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CURRENCY_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_CURRENCY_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_CURRENCY_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_CURRENCY_ID`, `AD_LANGUAGE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `CURSYMBOL`, `DESCRIPTION`, `C_CURRENCY_TRL_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1265 | `silver_ADEMPIERE.C_CURRENCY_TRL`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `DESCRIPTION`, `ISACTIVE`, `ISTRANSLATED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2109 | `silver_ADEMPIERE.C_CURRENCY_TRL` has one row per `C_CURRENCY_ID`, `AD_LANGUAGE`. | unique combination (C_CURRENCY_ID, AD_LANGUAGE): not run |
| CON-4067 | `ADEMPIERE__C_CURRENCY_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-4068 | `ADEMPIERE__C_CURRENCY_TRL`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_CURRENCY_ID, AD_LANGUAGE; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CURRENCY_TRL` — [model page](../../target/silver/tables/adempiere__c_currency_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_currency_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
