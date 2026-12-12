---
title: "TR-215 ADEMPIERE__AD_VERIFYMIGRATION"
order: 614
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.79187f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-215 ADEMPIERE__AD_VERIFYMIGRATION

How `silver_ADEMPIERE.AD_VERIFYMIGRATION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-215 |
| Input | `bronze_idem_ADEMPIERE.AD_VERIFYMIGRATION` (from [ADEMPIERE.AD_VERIFYMIGRATION](../../source/data-model/ad/ad_verifymigration.md)) |
| Output | `silver_ADEMPIERE.AD_VERIFYMIGRATION` — [model page](../../target/silver/tables/adempiere__ad_verifymigration.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_VERIFYMIGRATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_VERIFYMIGRATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_VERIFYMIGRATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISIGNORE` = computed as `CASE "ISIGNORE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_VERIFYMIGRATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_VERIFYMIGRATION_UU`, `HELP`, `AD_PINSTANCE_ID`, `AD_TABLE_ID`, `RECORD_ID` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-130 | `ADEMPIERE__AD_VERIFYMIGRATION`.`PRIORITYRULE`: accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor (from application code). | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor: not run |
| CON-1609 | `silver_ADEMPIERE.AD_VERIFYMIGRATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PINSTANCE_ID`, `AD_TABLE_ID`, `AD_VERIFYMIGRATION_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISIGNORE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2454 | `silver_ADEMPIERE.AD_VERIFYMIGRATION` has one row per `AD_VERIFYMIGRATION_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__AD_VERIFYMIGRATION`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_ORG_ID`, `AD_PINSTANCE_ID`, `AD_TABLE_ID`, `CREATEDBY`, `UPDATEDBY` (CON-3815 to CON-3821; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_VERIFYMIGRATION_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_VERIFYMIGRATION` — [model page](../../target/silver/tables/adempiere__ad_verifymigration.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_verifymigration-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
