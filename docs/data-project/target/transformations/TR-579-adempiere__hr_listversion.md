---
title: "TR-579 ADEMPIERE__HR_LISTVERSION"
order: 978
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.8e0f87
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-579 ADEMPIERE__HR_LISTVERSION

How `silver_ADEMPIERE.HR_LISTVERSION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-579 |
| Input | `bronze_idem_ADEMPIERE.HR_LISTVERSION` (from [ADEMPIERE.HR_LISTVERSION](../../source/data-model/hr/hr_listversion.md)) |
| Output | `silver_ADEMPIERE.HR_LISTVERSION` — [model page](../../target/silver/tables/adempiere__hr_listversion.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_LISTVERSION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_LISTVERSION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_LISTVERSION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `NAME`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HR_LISTBASE_ID`, `HR_LISTVERSION_ID`, `HR_LIST_ID`, `UPDATED`, `UPDATEDBY`, `VALIDFROM`, `AD_CLIENT_ID` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1971 | `silver_ADEMPIERE.HR_LISTVERSION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HR_LISTVERSION_ID`, `HR_LIST_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALIDFROM`, `VALIDTO` never NULL. | not_null (12 columns): not run 12 |
| CON-2814 | `silver_ADEMPIERE.HR_LISTVERSION` has one row per `HR_LISTVERSION_ID`. | unique: not run |
| CON-5390 | `ADEMPIERE__HR_LISTVERSION`.`HR_LISTBASE_ID` references ADEMPIERE__HR_LIST."HR_LIST_ID". | relationships → ADEMPIERE__HR_LIST."HR_LIST_ID": not run |
| CON-5391 | `ADEMPIERE__HR_LISTVERSION`.`HR_LIST_ID` references ADEMPIERE__HR_LIST."HR_LIST_ID". | relationships → ADEMPIERE__HR_LIST."HR_LIST_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_LISTVERSION_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_LISTVERSION` — [model page](../../target/silver/tables/adempiere__hr_listversion.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_listversion-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
