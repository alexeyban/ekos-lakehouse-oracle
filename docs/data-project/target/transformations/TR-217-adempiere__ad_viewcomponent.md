---
title: "TR-217 ADEMPIERE__AD_VIEWCOMPONENT"
order: 616
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d545ff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-217 ADEMPIERE__AD_VIEWCOMPONENT

How `silver_ADEMPIERE.AD_VIEWCOMPONENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-217 |
| Input | `bronze_idem_ADEMPIERE.AD_VIEWCOMPONENT` (from [ADEMPIERE.AD_VIEWCOMPONENT](../../source/data-model/ad/ad_viewcomponent.md)) |
| Output | `silver_ADEMPIERE.AD_VIEWCOMPONENT` — [model page](../../target/silver/tables/adempiere__ad_viewcomponent.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_VIEWCOMPONENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_VIEWCOMPONENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_VIEWCOMPONENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISUNIONALL` = computed as `CASE "ISUNIONALL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISDISTINCT` = computed as `CASE "ISDISTINCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_VIEWCOMPONENT_ID`, `AD_VIEWCOMPONENT_UU`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `ENTITYTYPE`, `FROMCLAUSE`, `HELP`, `NAME` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1611 | `silver_ADEMPIERE.AD_VIEWCOMPONENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_VIEWCOMPONENT_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `FROMCLAUSE`, `ISACTIVE`, `ISDISTINCT`, `ISUNIONALL`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2456 | `silver_ADEMPIERE.AD_VIEWCOMPONENT` has one row per `AD_VIEWCOMPONENT_ID`. | unique: not run |
| CON-3824 | `ADEMPIERE__AD_VIEWCOMPONENT`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3825 | `ADEMPIERE__AD_VIEWCOMPONENT`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-3826 | `ADEMPIERE__AD_VIEWCOMPONENT`.`REFERENCED_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_VIEWCOMPONENT_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_VIEWCOMPONENT` — [model page](../../target/silver/tables/adempiere__ad_viewcomponent.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_viewcomponent-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
