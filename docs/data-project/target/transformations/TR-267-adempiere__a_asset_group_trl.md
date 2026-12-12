---
title: "TR-267 ADEMPIERE__A_ASSET_GROUP_TRL"
order: 666
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.3c4db7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-267 ADEMPIERE__A_ASSET_GROUP_TRL

How `silver_ADEMPIERE.A_ASSET_GROUP_TRL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-267 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_GROUP_TRL` (from [ADEMPIERE.A_ASSET_GROUP_TRL](../../source/data-model/a/a_asset_group_trl.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_GROUP_TRL` — [model page](../../target/silver/tables/adempiere__a_asset_group_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_GROUP_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_GROUP_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_GROUP_ID`, `AD_LANGUAGE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `A_ASSET_GROUP_ID`, `A_ASSET_GROUP_TRL_UU`, `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `NAME`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1661 | `silver_ADEMPIERE.A_ASSET_GROUP_TRL`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `A_ASSET_GROUP_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2506 | `silver_ADEMPIERE.A_ASSET_GROUP_TRL` has one row per `A_ASSET_GROUP_ID`, `AD_LANGUAGE`. | unique combination (A_ASSET_GROUP_ID, AD_LANGUAGE): not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__A_ASSET_GROUP_TRL`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `A_ASSET_GROUP_ID`, `CREATEDBY`, `UPDATEDBY` (CON-4065 to CON-4070; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_GROUP_ID, AD_LANGUAGE; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_ASSET_GROUP_TRL` — [model page](../../target/silver/tables/adempiere__a_asset_group_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_group_trl-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
