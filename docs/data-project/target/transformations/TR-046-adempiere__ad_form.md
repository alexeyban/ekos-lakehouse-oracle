---
title: "TR-046 ADEMPIERE__AD_FORM"
order: 445
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c998f5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-046 ADEMPIERE__AD_FORM

|  |  |
|---|---|
| ID | TR-046 |
| Input | `bronze_idem_ADEMPIERE.AD_FORM` (from [ADEMPIERE.AD_FORM](../../source/tables/adempiere.ad_form.md)) |
| Output | `silver_ADEMPIERE.AD_FORM` — [model page](../../target/silver/tables/adempiere__ad_form.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_FORM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_FORM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_FORM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISBETAFUNCTIONALITY` = computed as `CASE "ISBETAFUNCTIONALITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_FORM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `ACCESSLEVEL`, `CLASSNAME` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-034 | `ADEMPIERE__AD_FORM`.`ACCESSLEVEL`: accepted_values ['1', '2', '3', '4', '6', '7'] (from application code). | accepted_values ['1', '2', '3', '4', '6', '7']: not run |
| CON-1745 | `silver_ADEMPIERE.AD_FORM` has one row per `AD_FORM_ID`. | unique: not run |
| CON-2690 | `ADEMPIERE__AD_FORM`.`AD_CTXHELP_ID` references ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID". | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID": not run |
| CON-2691 | `ADEMPIERE__AD_FORM`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-899 | `silver_ADEMPIERE.AD_FORM`: `ACCESSLEVEL`, `AD_CLIENT_ID`, `AD_FORM_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISBETAFUNCTIONALITY`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_FORM_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_FORM` — [model page](../../target/silver/tables/adempiere__ad_form.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_form-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
