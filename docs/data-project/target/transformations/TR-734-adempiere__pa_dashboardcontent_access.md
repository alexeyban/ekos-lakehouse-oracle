---
title: "TR-734 ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS"
order: 1133
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3c28ab
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-734 ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS

|  |  |
|---|---|
| ID | TR-734 |
| Input | `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` (from [ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS](../../source/tables/adempiere.pa_dashboardcontent_access.md)) |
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
| CON-1584 | `silver_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS`: `CREATED`, `PA_DASHBOARDCONTENT_ACCESS_ID`, `UPDATED` never NULL. | not_null (3 columns): not run 3 |
| CON-2427 | `silver_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` has one row per `PA_DASHBOARDCONTENT_ACCESS_ID`. | unique: not run |
| CON-5484 | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-5485 | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5486 | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-5487 | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5488 | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5489 | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS`.`PA_DASHBOARDCONTENT_ID` references ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID". | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID": not run |
| CON-5490 | `ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_DASHBOARDCONTENT_ACCESS_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS` — [model page](../../target/silver/tables/adempiere__pa_dashboardcontent_access.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_dashboardcontent_access-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
