---
title: "TR-664 ADEMPIERE__M_OPERATIONRESOURCE"
order: 1063
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.3c2acb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-664 ADEMPIERE__M_OPERATIONRESOURCE

How `silver_ADEMPIERE.M_OPERATIONRESOURCE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-664 |
| Input | `bronze_idem_ADEMPIERE.M_OPERATIONRESOURCE` (from [ADEMPIERE.M_OPERATIONRESOURCE](../../source/data-model/m/m_operationresource.md)) |
| Output | `silver_ADEMPIERE.M_OPERATIONRESOURCE` — [model page](../../target/silver/tables/adempiere__m_operationresource.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_OPERATIONRESOURCE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_OPERATIONRESOURCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_OPERATIONRESOURCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_OPERATIONRESOURCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `M_PRODUCTOPERATION_ID`, `NAME`, `DESCRIPTION`, `HELP`, `A_ASSET_ID` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2055 | `silver_ADEMPIERE.M_OPERATIONRESOURCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_OPERATIONRESOURCE_ID`, `M_PRODUCTOPERATION_ID`, `NAME`, `SETUPTIME`, `TEARDOWNTIME`, `UNITRUNTIME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2898 | `silver_ADEMPIERE.M_OPERATIONRESOURCE` has one row per `M_OPERATIONRESOURCE_ID`. | unique: not run |
| CON-5711 | `ADEMPIERE__M_OPERATIONRESOURCE`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-5712 | `ADEMPIERE__M_OPERATIONRESOURCE`.`C_JOB_ID` references ADEMPIERE__C_JOB."C_JOB_ID". | relationships → ADEMPIERE__C_JOB."C_JOB_ID": not run |
| CON-5713 | `ADEMPIERE__M_OPERATIONRESOURCE`.`M_PRODUCTOPERATION_ID` references ADEMPIERE__M_PRODUCTOPERATION."M_PRODUCTOPERATION_ID". | relationships → ADEMPIERE__M_PRODUCTOPERATION."M_PRODUCTOPERATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_OPERATIONRESOURCE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_OPERATIONRESOURCE` — [model page](../../target/silver/tables/adempiere__m_operationresource.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_operationresource-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
