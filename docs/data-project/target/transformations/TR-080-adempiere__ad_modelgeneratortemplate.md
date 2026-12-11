---
title: "TR-080 ADEMPIERE__AD_MODELGENERATORTEMPLATE"
order: 479
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f85474
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-080 ADEMPIERE__AD_MODELGENERATORTEMPLATE

|  |  |
|---|---|
| ID | TR-080 |
| Input | `bronze_idem_ADEMPIERE.AD_MODELGENERATORTEMPLATE` (from [ADEMPIERE.AD_MODELGENERATORTEMPLATE](../../source/tables/adempiere.ad_modelgeneratortemplate.md)) |
| Output | `silver_ADEMPIERE.AD_MODELGENERATORTEMPLATE` — [model page](../../target/silver/tables/adempiere__ad_modelgeneratortemplate.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_MODELGENERATORTEMPLATE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_MODELGENERATORTEMPLATE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_MODELGENERATORTEMPLATE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_MODELGENERATORTEMPLATE_ID`, `AD_MODELGENERATORTEMPLATE_UU`, `AD_ORG_ID`, `COLUMNENTITYTYPE`, `CREATED`, `CREATEDBY`, `FOLDER`, `NAME`, `PACKAGENAME`, `TABLEENTITYTYPE`, `TABLENAME` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1779 | `silver_ADEMPIERE.AD_MODELGENERATORTEMPLATE` has one row per `AD_MODELGENERATORTEMPLATE_ID`. | unique: not run |
| CON-2802 | `ADEMPIERE__AD_MODELGENERATORTEMPLATE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2803 | `ADEMPIERE__AD_MODELGENERATORTEMPLATE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2804 | `ADEMPIERE__AD_MODELGENERATORTEMPLATE`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2805 | `ADEMPIERE__AD_MODELGENERATORTEMPLATE`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-933 | `silver_ADEMPIERE.AD_MODELGENERATORTEMPLATE`: `AD_CLIENT_ID`, `AD_MODELGENERATORTEMPLATE_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_MODELGENERATORTEMPLATE_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_MODELGENERATORTEMPLATE` — [model page](../../target/silver/tables/adempiere__ad_modelgeneratortemplate.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_modelgeneratortemplate-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
