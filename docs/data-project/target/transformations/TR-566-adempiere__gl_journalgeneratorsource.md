---
title: "TR-566 ADEMPIERE__GL_JOURNALGENERATORSOURCE"
order: 965
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ec3db1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-566 ADEMPIERE__GL_JOURNALGENERATORSOURCE

How `silver_ADEMPIERE.GL_JOURNALGENERATORSOURCE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-566 |
| Input | `bronze_idem_ADEMPIERE.GL_JOURNALGENERATORSOURCE` (from [ADEMPIERE.GL_JOURNALGENERATORSOURCE](../../source/data-model/gl/gl_journalgeneratorsource.md)) |
| Output | `silver_ADEMPIERE.GL_JOURNALGENERATORSOURCE` — [model page](../../target/silver/tables/adempiere__gl_journalgeneratorsource.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_JOURNALGENERATORSOURCE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `GL_JOURNALGENERATORSOURCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `GL_JOURNALGENERATORSOURCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `GL_JOURNALGENERATORSOURCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `HELP`, `UPDATED`, `UPDATEDBY`, `GL_JOURNALGENERATORLINE_ID`, `C_ELEMENTVALUE_ID`, `AMTMULTIPLIER`, `ROUNDFACTOR` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1958 | `silver_ADEMPIERE.GL_JOURNALGENERATORSOURCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AMTMULTIPLIER`, `CREATED`, `CREATEDBY`, `C_ELEMENTVALUE_ID`, `GL_JOURNALGENERATORLINE_ID`, `GL_JOURNALGENERATORSOURCE_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2801 | `silver_ADEMPIERE.GL_JOURNALGENERATORSOURCE` has one row per `GL_JOURNALGENERATORSOURCE_ID`. | unique: not run |
| CON-5326 | `ADEMPIERE__GL_JOURNALGENERATORSOURCE`.`C_ELEMENTVALUE_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5327 | `ADEMPIERE__GL_JOURNALGENERATORSOURCE`.`GL_CATEGORY_ID` references ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID". | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID": not run |
| CON-5328 | `ADEMPIERE__GL_JOURNALGENERATORSOURCE`.`GL_JOURNALGENERATORLINE_ID` references ADEMPIERE__GL_JOURNALGENERATORLINE."GL_JOURNALGENERATORLINE_ID". | relationships → ADEMPIERE__GL_JOURNALGENERATORLINE."GL_JOURNALGENERATORLINE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each GL_JOURNALGENERATORSOURCE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.GL_JOURNALGENERATORSOURCE` — [model page](../../target/silver/tables/adempiere__gl_journalgeneratorsource.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__gl_journalgeneratorsource-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
