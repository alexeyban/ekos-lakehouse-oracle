---
title: "TR-734 ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS"
order: 1133
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2162dd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-734 ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS

How `silver_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-734 |
| Input | `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` (from [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS](../../source/data-model/pa/pa_dashboardcontent_access.md)) |
| Output | `silver_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` — [model page](../../target/silver/tables/adempiere__pa_dashboardcontent_access.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_DASHBOARDCONTENT_ACCESS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_DASHBOARDCONTENT_ACCESS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `PA_DASHBOARDCONTENT_ACCESS_ID`, `PA_DASHBOARDCONTENT_ACCESS_UU`, `PA_DASHBOARDCONTENT_ID`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2125 | `silver_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS`: `CREATED`, `PA_DASHBOARDCONTENT_ACCESS_ID`, `UPDATED` never NULL. | not_null (3 columns): not run 3 |
| CON-2968 | `silver_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` has one row per `PA_DASHBOARDCONTENT_ACCESS_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_USER_ID`, `CREATEDBY`, `PA_DASHBOARDCONTENT_ID`, `UPDATEDBY` (CON-6025 to CON-6031; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_DASHBOARDCONTENT_ACCESS_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` — [model page](../../target/silver/tables/adempiere__pa_dashboardcontent_access.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_dashboardcontent_access-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
