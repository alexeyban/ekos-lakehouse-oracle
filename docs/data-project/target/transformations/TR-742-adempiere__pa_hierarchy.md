---
title: "TR-742 ADEMPIERE__PA_HIERARCHY"
order: 1141
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f88111
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-742 ADEMPIERE__PA_HIERARCHY

|  |  |
|---|---|
| ID | TR-742 |
| Input | `bronze_idem_ADEMPIERE.PA_HIERARCHY` (from [ADEMPIERE.PA_HIERARCHY](../../source/tables/adempiere.pa_hierarchy.md)) |
| Output | `silver_ADEMPIERE.PA_HIERARCHY` — [model page](../../target/silver/tables/adempiere__pa_hierarchy.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_HIERARCHY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_HIERARCHY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_HIERARCHY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_HIERARCHY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_TREE_ORG_ID`, `AD_TREE_BPARTNER_ID` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1592 | `silver_ADEMPIERE.PA_HIERARCHY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TREE_ACCOUNT_ID`, `AD_TREE_ACTIVITY_ID`, `AD_TREE_BPARTNER_ID`, `AD_TREE_CAMPAIGN_ID`, `AD_TREE_ORG_ID`, `AD_TREE_PRODUCT_ID`, `AD_TREE_PROJECT_ID`, `AD_TREE_SALESREGION_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `PA_HIERARCHY_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2435 | `silver_ADEMPIERE.PA_HIERARCHY` has one row per `PA_HIERARCHY_ID`. | unique: not run |
| CON-5524 | `ADEMPIERE__PA_HIERARCHY`.`AD_TREE_ACCOUNT_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-5525 | `ADEMPIERE__PA_HIERARCHY`.`AD_TREE_ACTIVITY_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-5526 | `ADEMPIERE__PA_HIERARCHY`.`AD_TREE_BPARTNER_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-5527 | `ADEMPIERE__PA_HIERARCHY`.`AD_TREE_CAMPAIGN_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-5528 | `ADEMPIERE__PA_HIERARCHY`.`AD_TREE_ORG_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-5529 | `ADEMPIERE__PA_HIERARCHY`.`AD_TREE_PRODUCT_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-5530 | `ADEMPIERE__PA_HIERARCHY`.`AD_TREE_PROJECT_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-5531 | `ADEMPIERE__PA_HIERARCHY`.`AD_TREE_SALESREGION_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_HIERARCHY_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_HIERARCHY` — [model page](../../target/silver/tables/adempiere__pa_hierarchy.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_hierarchy-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
