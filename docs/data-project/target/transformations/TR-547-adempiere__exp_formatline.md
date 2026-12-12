---
title: "TR-547 ADEMPIERE__EXP_FORMATLINE"
order: 946
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.510fe4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-547 ADEMPIERE__EXP_FORMATLINE

How `silver_ADEMPIERE.EXP_FORMATLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-547 |
| Input | `bronze_idem_ADEMPIERE.EXP_FORMATLINE` (from [ADEMPIERE.EXP_FORMATLINE](../../source/data-model/exp/exp_formatline.md)) |
| Output | `silver_ADEMPIERE.EXP_FORMATLINE` — [model page](../../target/silver/tables/adempiere__exp_formatline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.EXP_FORMATLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `EXP_FORMATLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `EXP_FORMATLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISMANDATORY` = computed as `CASE "ISMANDATORY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISPARTUNIQUEINDEX` = computed as `CASE "ISPARTUNIQUEINDEX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `EXP_FORMATLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `HELP`, `EXP_FORMAT_ID` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1939 | `silver_ADEMPIERE.EXP_FORMATLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `EXP_FORMATLINE_ID`, `ISACTIVE`, `NAME`, `TYPE`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (11 columns): not run 11 |
| CON-2783 | `silver_ADEMPIERE.EXP_FORMATLINE` has one row per `EXP_FORMATLINE_ID`. | unique: not run |
| CON-349 | `ADEMPIERE__EXP_FORMATLINE`.`TYPE`: accepted values `A` XML Attribute, `E` XML Element, `M` Embedded EXP Format, `R` Referenced EXP Format (from application code). | accepted values `A` XML Attribute, `E` XML Element, `M` Embedded EXP Format, `R` Referenced EXP Format: not run |
| CON-5209 | `ADEMPIERE__EXP_FORMATLINE`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-5210 | `ADEMPIERE__EXP_FORMATLINE`.`EXP_EMBEDDEDFORMAT_ID` references ADEMPIERE__EXP_FORMAT."EXP_FORMAT_ID". | relationships → ADEMPIERE__EXP_FORMAT."EXP_FORMAT_ID": not run |
| CON-5211 | `ADEMPIERE__EXP_FORMATLINE`.`EXP_FORMAT_ID` references ADEMPIERE__EXP_FORMAT."EXP_FORMAT_ID". | relationships → ADEMPIERE__EXP_FORMAT."EXP_FORMAT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each EXP_FORMATLINE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.EXP_FORMATLINE` — [model page](../../target/silver/tables/adempiere__exp_formatline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__exp_formatline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
