---
title: "TR-166 ADEMPIERE__AD_TABLEINDEX"
order: 565
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7ce7a9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-166 ADEMPIERE__AD_TABLEINDEX

How `silver_ADEMPIERE.AD_TABLEINDEX` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-166 |
| Input | `bronze_idem_ADEMPIERE.AD_TABLEINDEX` (from [ADEMPIERE.AD_TABLEINDEX](../../source/data-model/ad/ad_tableindex.md)) |
| Output | `silver_ADEMPIERE.AD_TABLEINDEX` — [model page](../../target/silver/tables/adempiere__ad_tableindex.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TABLEINDEX`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TABLEINDEX_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TABLEINDEX_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCREATECONSTRAINT` = computed as `CASE "ISCREATECONSTRAINT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISUNIQUE` = computed as `CASE "ISUNIQUE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISKEY` = computed as `CASE "ISKEY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_TABLEINDEX_ID`, `AD_TABLEINDEX_UU`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `ENTITYTYPE`, `HELP`, `NAME`, `UPDATED` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1560 | `silver_ADEMPIERE.AD_TABLEINDEX`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLEINDEX_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISCREATECONSTRAINT`, `ISKEY`, `ISUNIQUE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2406 | `silver_ADEMPIERE.AD_TABLEINDEX` has one row per `AD_TABLEINDEX_ID`. | unique: not run |
| CON-3656 | `ADEMPIERE__AD_TABLEINDEX`.`AD_MESSAGE_ID` references ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID". | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID": not run |
| CON-3657 | `ADEMPIERE__AD_TABLEINDEX`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3658 | `ADEMPIERE__AD_TABLEINDEX`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TABLEINDEX_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_TABLEINDEX` — [model page](../../target/silver/tables/adempiere__ad_tableindex.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_tableindex-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
