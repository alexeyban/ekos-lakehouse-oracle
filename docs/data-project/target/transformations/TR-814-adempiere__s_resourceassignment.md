---
title: "TR-814 ADEMPIERE__S_RESOURCEASSIGNMENT"
order: 1213
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.681811
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-814 ADEMPIERE__S_RESOURCEASSIGNMENT

How `silver_ADEMPIERE.S_RESOURCEASSIGNMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-814 |
| Input | `bronze_idem_ADEMPIERE.S_RESOURCEASSIGNMENT` (from [ADEMPIERE.S_RESOURCEASSIGNMENT](../../source/data-model/s/s_resourceassignment.md)) |
| Output | `silver_ADEMPIERE.S_RESOURCEASSIGNMENT` — [model page](../../target/silver/tables/adempiere__s_resourceassignment.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.S_RESOURCEASSIGNMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `S_RESOURCEASSIGNMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `S_RESOURCEASSIGNMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCONFIRMED` = computed as `CASE "ISCONFIRMED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `S_RESOURCEASSIGNMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `S_RESOURCE_ID`, `NAME`, `DESCRIPTION`, `ASSIGNDATEFROM`, `ASSIGNDATETO` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2205 | `silver_ADEMPIERE.S_RESOURCEASSIGNMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ASSIGNDATEFROM`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCONFIRMED`, `NAME`, `S_RESOURCEASSIGNMENT_ID`, `S_RESOURCE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-3048 | `silver_ADEMPIERE.S_RESOURCEASSIGNMENT` has one row per `S_RESOURCEASSIGNMENT_ID`. | unique: not run |
| CON-6378 | `ADEMPIERE__S_RESOURCEASSIGNMENT`.`S_RESOURCE_ID` references ADEMPIERE__S_RESOURCE."S_RESOURCE_ID". | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each S_RESOURCEASSIGNMENT_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.S_RESOURCEASSIGNMENT` — [model page](../../target/silver/tables/adempiere__s_resourceassignment.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__s_resourceassignment-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
