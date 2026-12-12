---
title: "TR-244 ADEMPIERE__ASP_CLIENTEXCEPTION"
order: 643
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7a3fd0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-244 ADEMPIERE__ASP_CLIENTEXCEPTION

How `silver_ADEMPIERE.ASP_CLIENTEXCEPTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-244 |
| Input | `bronze_idem_ADEMPIERE.ASP_CLIENTEXCEPTION` (from [ADEMPIERE.ASP_CLIENTEXCEPTION](../../source/data-model/asp/asp_clientexception.md)) |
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
| CON-155 | `ADEMPIERE__ASP_CLIENTEXCEPTION`.`ASP_STATUS`: accepted values `H` Hide, `S` Show, `U` Undefined (from application code). | accepted values `H` Hide, `S` Show, `U` Undefined: not run |
| CON-1638 | `silver_ADEMPIERE.ASP_CLIENTEXCEPTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ASP_CLIENTEXCEPTION_ID`, `ASP_STATUS`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2483 | `silver_ADEMPIERE.ASP_CLIENTEXCEPTION` has one row per `ASP_CLIENTEXCEPTION_ID`. | unique: not run |

- **9 foreign key rules** of one kind, like `ADEMPIERE__ASP_CLIENTEXCEPTION`.`AD_FIELD_ID` references ADEMPIERE__AD_FIELD."AD_FIELD_ID" on `AD_FIELD_ID`, `AD_FORM_ID`, `AD_PROCESS_ID`, `AD_PROCESS_PARA_ID`, `AD_TAB_ID`, `AD_TASK_ID`, `AD_WF_NODE_ID`, `AD_WINDOW_ID`, `AD_WORKFLOW_ID` (CON-3933 to CON-3941; tests: not run 9).

## Error handling

- Rows dropped, not kept anywhere: older versions of each ASP_CLIENTEXCEPTION_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.ASP_CLIENTEXCEPTION` — [model page](../../target/silver/tables/adempiere__asp_clientexception.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__asp_clientexception-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
