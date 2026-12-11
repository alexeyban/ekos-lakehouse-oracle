---
title: "TR-053 ADEMPIERE__AD_IMPORTTEMPLATE"
order: 452
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.29a842
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-053 ADEMPIERE__AD_IMPORTTEMPLATE

|  |  |
|---|---|
| ID | TR-053 |
| Input | `bronze_idem_ADEMPIERE.AD_IMPORTTEMPLATE` (from [ADEMPIERE.AD_IMPORTTEMPLATE](../../source/tables/adempiere.ad_importtemplate.md)) |
| Output | `silver_ADEMPIERE.AD_IMPORTTEMPLATE` — [model page](../../target/silver/tables/adempiere__ad_importtemplate.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_IMPORTTEMPLATE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_IMPORTTEMPLATE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_IMPORTTEMPLATE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_IMPORTTEMPLATE_ID`, `AD_IMPORTTEMPLATE_UU`, `AD_ORG_ID`, `AD_TAB_ID`, `AD_WINDOW_ID`, `CHARACTERSET`, `CREATED`, `CREATEDBY`, `CSVALIASHEADER`, `CSVHEADER`, `DESCRIPTION` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-037 | `ADEMPIERE__AD_IMPORTTEMPLATE`.`IMPORTTEMPLATETYPE`: accepted_values ['CSV', 'XLS', 'XLSX'] (from application code). | accepted_values ['CSV', 'XLS', 'XLSX']: not run |
| CON-1752 | `silver_ADEMPIERE.AD_IMPORTTEMPLATE` has one row per `AD_IMPORTTEMPLATE_ID`. | unique: not run |
| CON-2702 | `ADEMPIERE__AD_IMPORTTEMPLATE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2703 | `ADEMPIERE__AD_IMPORTTEMPLATE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2704 | `ADEMPIERE__AD_IMPORTTEMPLATE`.`AD_TAB_ID` references ADEMPIERE__AD_TAB."AD_TAB_ID". | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID": not run |
| CON-2705 | `ADEMPIERE__AD_IMPORTTEMPLATE`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-2706 | `ADEMPIERE__AD_IMPORTTEMPLATE`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2707 | `ADEMPIERE__AD_IMPORTTEMPLATE`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-906 | `silver_ADEMPIERE.AD_IMPORTTEMPLATE`: `AD_CLIENT_ID`, `AD_IMPORTTEMPLATE_ID`, `AD_ORG_ID`, `AD_TAB_ID`, `AD_WINDOW_ID`, `CHARACTERSET`, `CREATED`, `CREATEDBY`, `CSVHEADER`, `IMPORTTEMPLATETYPE`, `ISACTIVE`, `NAME`, `QUOTECHAR`, `SEPARATORCHAR`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_IMPORTTEMPLATE_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_IMPORTTEMPLATE` — [model page](../../target/silver/tables/adempiere__ad_importtemplate.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_importtemplate-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
