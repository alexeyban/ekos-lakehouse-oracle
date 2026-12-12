---
title: "TR-561 ADEMPIERE__GL_FUNDRESTRICTION"
order: 960
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.76659e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-561 ADEMPIERE__GL_FUNDRESTRICTION

How `silver_ADEMPIERE.GL_FUNDRESTRICTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-561 |
| Input | `bronze_idem_ADEMPIERE.GL_FUNDRESTRICTION` (from [ADEMPIERE.GL_FUNDRESTRICTION](../../source/data-model/gl/gl_fundrestriction.md)) |
| Output | `silver_ADEMPIERE.GL_FUNDRESTRICTION` — [model page](../../target/silver/tables/adempiere__gl_fundrestriction.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_FUNDRESTRICTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `GL_FUNDRESTRICTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `GL_FUNDRESTRICTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `GL_FUNDRESTRICTION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `GL_FUND_ID`, `C_ELEMENTVALUE_ID`, `GL_FUNDRESTRICTION_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1953 | `silver_ADEMPIERE.GL_FUNDRESTRICTION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ELEMENTVALUE_ID`, `GL_FUNDRESTRICTION_ID`, `GL_FUND_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2796 | `silver_ADEMPIERE.GL_FUNDRESTRICTION` has one row per `GL_FUNDRESTRICTION_ID`. | unique: not run |
| CON-5301 | `ADEMPIERE__GL_FUNDRESTRICTION`.`C_ELEMENTVALUE_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5302 | `ADEMPIERE__GL_FUNDRESTRICTION`.`GL_FUND_ID` references ADEMPIERE__GL_FUND."GL_FUND_ID". | relationships → ADEMPIERE__GL_FUND."GL_FUND_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each GL_FUNDRESTRICTION_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.GL_FUNDRESTRICTION` — [model page](../../target/silver/tables/adempiere__gl_fundrestriction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__gl_fundrestriction-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
