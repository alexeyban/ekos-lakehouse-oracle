---
title: "TR-045 ADEMPIERE__AD_FIND"
order: 444
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.58b9a9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-045 ADEMPIERE__AD_FIND

How `silver_ADEMPIERE.AD_FIND` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-045 |
| Input | `bronze_idem_ADEMPIERE.AD_FIND` (from [ADEMPIERE.AD_FIND](../../source/data-model/ad/ad_find.md)) |
| Output | `silver_ADEMPIERE.AD_FIND` — [model page](../../target/silver/tables/adempiere__ad_find.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_FIND`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_FIND_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_FIND_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_FIND_ID`, `FIND_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ANDOR`, `AD_COLUMN_ID`, `OPERATION`, `VALUE` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-032 | `ADEMPIERE__AD_FIND`.`ANDOR`: accepted values `A` And, `O` Or (from application code). | accepted values `A` And, `O` Or: not run |
| CON-033 | `ADEMPIERE__AD_FIND`.`OPERATION`: accepted values `!=` !=, `<<` &lt;, `<=` &lt;=, `==` =, `>=` &gt;=, `>>` &gt;, `AB` |&lt;x&gt;|, `SQ` sql, `~~` ~ (from application code). | accepted values `!=` !=, `<<` &lt;, `<=` &lt;=, `==` =, `>=` &gt;=, `>>` &gt;, `AB` \|&lt;x&gt;\|, `SQ` sql, `~~` ~: not run |
| CON-1439 | `silver_ADEMPIERE.AD_FIND`: `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_FIND_ID`, `AD_ORG_ID`, `ANDOR`, `CREATED`, `CREATEDBY`, `FIND_ID`, `ISACTIVE`, `OPERATION`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (13 columns): not run 13 |
| CON-2285 | `silver_ADEMPIERE.AD_FIND` has one row per `AD_FIND_ID`. | unique: not run |
| CON-3230 | `ADEMPIERE__AD_FIND`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_FIND_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_FIND` — [model page](../../target/silver/tables/adempiere__ad_find.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_find-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
