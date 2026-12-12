---
title: "TR-578 ADEMPIERE__HR_LISTTYPE"
order: 977
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.74ac6e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-578 ADEMPIERE__HR_LISTTYPE

How `silver_ADEMPIERE.HR_LISTTYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-578 |
| Input | `bronze_idem_ADEMPIERE.HR_LISTTYPE` (from [ADEMPIERE.HR_LISTTYPE](../../source/data-model/hr/hr_listtype.md)) |
| Output | `silver_ADEMPIERE.HR_LISTTYPE` — [model page](../../target/silver/tables/adempiere__hr_listtype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.HR_LISTTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `HR_LISTTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `HR_LISTTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `NAME`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HR_LISTTYPE_ID`, `UPDATED`, `UPDATEDBY`, `AD_CLIENT_ID`, `VALUE`, `HR_LISTTYPE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1970 | `silver_ADEMPIERE.HR_LISTTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HR_LISTTYPE_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2813 | `silver_ADEMPIERE.HR_LISTTYPE` has one row per `HR_LISTTYPE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each HR_LISTTYPE_ID; rows deleted in the source (tombstones).
- 10 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.HR_LISTTYPE` — [model page](../../target/silver/tables/adempiere__hr_listtype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__hr_listtype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
