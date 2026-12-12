---
title: "TR-159 ADEMPIERE__AD_STORAGEPROVIDER"
order: 558
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.034891
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-159 ADEMPIERE__AD_STORAGEPROVIDER

How `silver_ADEMPIERE.AD_STORAGEPROVIDER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-159 |
| Input | `bronze_idem_ADEMPIERE.AD_STORAGEPROVIDER` (from [ADEMPIERE.AD_STORAGEPROVIDER](../../source/data-model/ad/ad_storageprovider.md)) |
| Output | `silver_ADEMPIERE.AD_STORAGEPROVIDER` — [model page](../../target/silver/tables/adempiere__ad_storageprovider.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_STORAGEPROVIDER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_STORAGEPROVIDER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_STORAGEPROVIDER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_STORAGEPROVIDER_ID`, `AD_STORAGEPROVIDER_UU`, `CREATED`, `CREATEDBY`, `FOLDER`, `METHOD`, `NAME`, `PASSWORD`, `UPDATED`, `UPDATEDBY` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-088 | `ADEMPIERE__AD_STORAGEPROVIDER`.`METHOD`: accepted values `DB` Database, `DB_LOB` Database with Large Object Support, `FileSystem` File System (from application code). | accepted values `DB` Database, `DB_LOB` Database with Large Object Support, `FileSystem` File System: not run |
| CON-1553 | `silver_ADEMPIERE.AD_STORAGEPROVIDER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_STORAGEPROVIDER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2399 | `silver_ADEMPIERE.AD_STORAGEPROVIDER` has one row per `AD_STORAGEPROVIDER_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_STORAGEPROVIDER_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_STORAGEPROVIDER` — [model page](../../target/silver/tables/adempiere__ad_storageprovider.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_storageprovider-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
