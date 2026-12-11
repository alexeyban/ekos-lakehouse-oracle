---
title: "TR-340 ADEMPIERE__CM_TEMPLATE"
order: 739
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.fcc985
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-340 ADEMPIERE__CM_TEMPLATE

|  |  |
|---|---|
| ID | TR-340 |
| Input | `bronze_idem_ADEMPIERE.CM_TEMPLATE` (from [ADEMPIERE.CM_TEMPLATE](../../source/tables/adempiere.cm_template.md)) |
| Output | `silver_ADEMPIERE.CM_TEMPLATE` — [model page](../../target/silver/tables/adempiere__cm_template.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_TEMPLATE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_TEMPLATE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_TEMPLATE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISINCLUDE` = computed as `CASE "ISINCLUDE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISUSEAD` = computed as `CASE "ISUSEAD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISNEWS` = computed as `CASE "ISNEWS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `CM_TEMPLATE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `CM_WEBPROJECT_ID`, `VALUE` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1193 | `silver_ADEMPIERE.CM_TEMPLATE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CM_TEMPLATE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISINCLUDE`, `ISNEWS`, `ISSUMMARY`, `ISUSEAD`, `ISVALID`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (15 columns): not run 15 |
| CON-2037 | `silver_ADEMPIERE.CM_TEMPLATE` has one row per `CM_TEMPLATE_ID`. | unique: not run |
| CON-3673 | `ADEMPIERE__CM_TEMPLATE`.`CM_WEBPROJECT_ID` references ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID". | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_TEMPLATE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_TEMPLATE` — [model page](../../target/silver/tables/adempiere__cm_template.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__cm_template-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
