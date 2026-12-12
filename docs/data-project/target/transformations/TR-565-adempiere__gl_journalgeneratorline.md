---
title: "TR-565 ADEMPIERE__GL_JOURNALGENERATORLINE"
order: 964
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.abd56c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-565 ADEMPIERE__GL_JOURNALGENERATORLINE

How `silver_ADEMPIERE.GL_JOURNALGENERATORLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-565 |
| Input | `bronze_idem_ADEMPIERE.GL_JOURNALGENERATORLINE` (from [ADEMPIERE.GL_JOURNALGENERATORLINE](../../source/data-model/gl/gl_journalgeneratorline.md)) |
| Output | `silver_ADEMPIERE.GL_JOURNALGENERATORLINE` — [model page](../../target/silver/tables/adempiere__gl_journalgeneratorline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_JOURNALGENERATORLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `GL_JOURNALGENERATORLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `GL_JOURNALGENERATORLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCOPYALLDIMENSIONS` = computed as `CASE "ISCOPYALLDIMENSIONS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSAMEPRODUCT` = computed as `CASE "ISSAMEPRODUCT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `GL_JOURNALGENERATORLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `GL_JOURNALGENERATOR_ID`, `UPDATED`, `UPDATEDBY`, `SEQNO`, `C_ELEMENTVALUEDR_ID` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1957 | `silver_ADEMPIERE.GL_JOURNALGENERATORLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `GL_JOURNALGENERATORLINE_ID`, `GL_JOURNALGENERATOR_ID`, `ISACTIVE`, `ISCOPYALLDIMENSIONS`, `ISSAMEPRODUCT`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2800 | `silver_ADEMPIERE.GL_JOURNALGENERATORLINE` has one row per `GL_JOURNALGENERATORLINE_ID`. | unique: not run |
| CON-363 | `ADEMPIERE__GL_JOURNALGENERATORLINE`.`BPDIMENSIONTYPE`: accepted values `C` Column, `F` Fixed, `S` Same (from application code). | accepted values `C` Column, `F` Fixed, `S` Same: not run |
| CON-5322 | `ADEMPIERE__GL_JOURNALGENERATORLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5323 | `ADEMPIERE__GL_JOURNALGENERATORLINE`.`C_ELEMENTVALUECR_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5324 | `ADEMPIERE__GL_JOURNALGENERATORLINE`.`C_ELEMENTVALUEDR_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5325 | `ADEMPIERE__GL_JOURNALGENERATORLINE`.`GL_JOURNALGENERATOR_ID` references ADEMPIERE__GL_JOURNALGENERATOR."GL_JOURNALGENERATOR_ID". | relationships → ADEMPIERE__GL_JOURNALGENERATOR."GL_JOURNALGENERATOR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each GL_JOURNALGENERATORLINE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.GL_JOURNALGENERATORLINE` — [model page](../../target/silver/tables/adempiere__gl_journalgeneratorline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__gl_journalgeneratorline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
