---
title: "TR-564 ADEMPIERE__GL_JOURNALGENERATOR"
order: 963
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.50559d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-564 ADEMPIERE__GL_JOURNALGENERATOR

How `silver_ADEMPIERE.GL_JOURNALGENERATOR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-564 |
| Input | `bronze_idem_ADEMPIERE.GL_JOURNALGENERATOR` (from [ADEMPIERE.GL_JOURNALGENERATOR](../../source/data-model/gl/gl_journalgenerator.md)) |
| Output | `silver_ADEMPIERE.GL_JOURNALGENERATOR` — [model page](../../target/silver/tables/adempiere__gl_journalgenerator.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_JOURNALGENERATOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `GL_JOURNALGENERATOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `GL_JOURNALGENERATOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `GL_JOURNALGENERATOR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `NAME`, `UPDATED`, `UPDATEDBY`, `C_ELEMENTVALUEADJUSTDR_ID`, `C_ELEMENTVALUEADJUSTCR_ID` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1956 | `silver_ADEMPIERE.GL_JOURNALGENERATOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `GL_JOURNALGENERATOR_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2799 | `silver_ADEMPIERE.GL_JOURNALGENERATOR` has one row per `GL_JOURNALGENERATOR_ID`. | unique: not run |
| CON-362 | `ADEMPIERE__GL_JOURNALGENERATOR`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-5317 | `ADEMPIERE__GL_JOURNALGENERATOR`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-5318 | `ADEMPIERE__GL_JOURNALGENERATOR`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-5319 | `ADEMPIERE__GL_JOURNALGENERATOR`.`C_ELEMENTVALUEADJUSTCR_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5320 | `ADEMPIERE__GL_JOURNALGENERATOR`.`C_ELEMENTVALUEADJUSTDR_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5321 | `ADEMPIERE__GL_JOURNALGENERATOR`.`GL_CATEGORY_ID` references ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID". | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each GL_JOURNALGENERATOR_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.GL_JOURNALGENERATOR` — [model page](../../target/silver/tables/adempiere__gl_journalgenerator.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__gl_journalgenerator-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
