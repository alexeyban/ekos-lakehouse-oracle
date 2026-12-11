---
title: "TR-244 ADEMPIERE__ASP_CLIENTEXCEPTION"
order: 643
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.78cdcb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-244 ADEMPIERE__ASP_CLIENTEXCEPTION

|  |  |
|---|---|
| ID | TR-244 |
| Input | `bronze_idem_ADEMPIERE.ASP_CLIENTEXCEPTION` (from [ADEMPIERE.ASP_CLIENTEXCEPTION](../../source/tables/adempiere.asp_clientexception.md)) |
| Output | `silver_ADEMPIERE.ASP_CLIENTEXCEPTION` — [model page](../../target/silver/tables/adempiere__asp_clientexception.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.ASP_CLIENTEXCEPTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `ASP_CLIENTEXCEPTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `ASP_CLIENTEXCEPTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_FIELD_ID`, `AD_FORM_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_PROCESS_PARA_ID`, `AD_TAB_ID`, `AD_TASK_ID`, `AD_WF_NODE_ID`, `AD_WINDOW_ID`, `AD_WORKFLOW_ID`, `ASP_CLIENTEXCEPTION_ID` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-155 | `ADEMPIERE__ASP_CLIENTEXCEPTION`.`ASP_STATUS`: accepted_values ['H', 'S', 'U'] (from application code). | accepted_values ['H', 'S', 'U']: not run |
| CON-1097 | `silver_ADEMPIERE.ASP_CLIENTEXCEPTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ASP_CLIENTEXCEPTION_ID`, `ASP_STATUS`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-1942 | `silver_ADEMPIERE.ASP_CLIENTEXCEPTION` has one row per `ASP_CLIENTEXCEPTION_ID`. | unique: not run |
| CON-3392 | `ADEMPIERE__ASP_CLIENTEXCEPTION`.`AD_FIELD_ID` references ADEMPIERE__AD_FIELD."AD_FIELD_ID". | relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID": not run |
| CON-3393 | `ADEMPIERE__ASP_CLIENTEXCEPTION`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-3394 | `ADEMPIERE__ASP_CLIENTEXCEPTION`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-3395 | `ADEMPIERE__ASP_CLIENTEXCEPTION`.`AD_PROCESS_PARA_ID` references ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID". | relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID": not run |
| CON-3396 | `ADEMPIERE__ASP_CLIENTEXCEPTION`.`AD_TAB_ID` references ADEMPIERE__AD_TAB."AD_TAB_ID". | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID": not run |
| CON-3397 | `ADEMPIERE__ASP_CLIENTEXCEPTION`.`AD_TASK_ID` references ADEMPIERE__AD_TASK."AD_TASK_ID". | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID": not run |
| CON-3398 | `ADEMPIERE__ASP_CLIENTEXCEPTION`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-3399 | `ADEMPIERE__ASP_CLIENTEXCEPTION`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-3400 | `ADEMPIERE__ASP_CLIENTEXCEPTION`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each ASP_CLIENTEXCEPTION_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.ASP_CLIENTEXCEPTION` — [model page](../../target/silver/tables/adempiere__asp_clientexception.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__asp_clientexception-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
