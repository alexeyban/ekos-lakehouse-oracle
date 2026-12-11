---
title: "TR-038 ADEMPIERE__AD_ENTITYTYPE"
order: 437
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.8f7a00
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-038 ADEMPIERE__AD_ENTITYTYPE

|  |  |
|---|---|
| ID | TR-038 |
| Input | `bronze_idem_ADEMPIERE.AD_ENTITYTYPE` (from [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md)) |
| Output | `silver_ADEMPIERE.AD_ENTITYTYPE` — [model page](../../target/silver/tables/adempiere__ad_entitytype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ENTITYTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `ENTITYTYPE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `ENTITYTYPE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `ENTITYTYPE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ENTITYTYPE_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `VERSION` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1737 | `silver_ADEMPIERE.AD_ENTITYTYPE` has one row per `ENTITYTYPE`. | unique: not run |
| CON-891 | `silver_ADEMPIERE.AD_ENTITYTYPE`: `AD_CLIENT_ID`, `AD_ENTITYTYPE_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each ENTITYTYPE; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ENTITYTYPE` — [model page](../../target/silver/tables/adempiere__ad_entitytype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_entitytype-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
