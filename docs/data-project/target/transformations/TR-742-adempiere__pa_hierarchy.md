---
title: "TR-742 ADEMPIERE__PA_HIERARCHY"
order: 1141
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e9b8fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-742 ADEMPIERE__PA_HIERARCHY

How `silver_ADEMPIERE.PA_HIERARCHY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-742 |
| Input | `bronze_idem_ADEMPIERE.PA_HIERARCHY` (from [ADEMPIERE.PA_HIERARCHY](../../source/data-model/pa/pa_hierarchy.md)) |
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
| CON-2133 | `silver_ADEMPIERE.PA_HIERARCHY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TREE_ACCOUNT_ID`, `AD_TREE_ACTIVITY_ID`, `AD_TREE_BPARTNER_ID`, `AD_TREE_CAMPAIGN_ID`, `AD_TREE_ORG_ID`, `AD_TREE_PRODUCT_ID`, `AD_TREE_PROJECT_ID`, `AD_TREE_SALESREGION_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `PA_HIERARCHY_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (17 columns): not run 17 |
| CON-2976 | `silver_ADEMPIERE.PA_HIERARCHY` has one row per `PA_HIERARCHY_ID`. | unique: not run |

- **8 foreign key rules** of one kind, like `ADEMPIERE__PA_HIERARCHY`.`AD_TREE_ACCOUNT_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID" on `AD_TREE_ACCOUNT_ID`, `AD_TREE_ACTIVITY_ID`, `AD_TREE_BPARTNER_ID`, `AD_TREE_CAMPAIGN_ID`, `AD_TREE_ORG_ID`, `AD_TREE_PRODUCT_ID`, `AD_TREE_PROJECT_ID`, `AD_TREE_SALESREGION_ID` (CON-6065 to CON-6072; tests: not run 8).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_HIERARCHY_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_HIERARCHY` — [model page](../../target/silver/tables/adempiere__pa_hierarchy.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_hierarchy-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
