---
title: "TR-564 ADEMPIERE__GL_JOURNALGENERATOR"
order: 963
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.982069
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-564 ADEMPIERE__GL_JOURNALGENERATOR

|  |  |
|---|---|
| ID | TR-564 |
| Input | `bronze_idem_ADEMPIERE.GL_JOURNALGENERATOR` (from [ADEMPIERE.GL_JOURNALGENERATOR](../../source/tables/adempiere.gl_journalgenerator.md)) |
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
| BR-362 | `ADEMPIERE__GL_JOURNALGENERATOR`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1415 | `silver_ADEMPIERE.GL_JOURNALGENERATOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `GL_JOURNALGENERATOR_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2258 | `silver_ADEMPIERE.GL_JOURNALGENERATOR` has one row per `GL_JOURNALGENERATOR_ID`. | unique: not run |
| CON-4776 | `ADEMPIERE__GL_JOURNALGENERATOR`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4777 | `ADEMPIERE__GL_JOURNALGENERATOR`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4778 | `ADEMPIERE__GL_JOURNALGENERATOR`.`C_ELEMENTVALUEADJUSTCR_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4779 | `ADEMPIERE__GL_JOURNALGENERATOR`.`C_ELEMENTVALUEADJUSTDR_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4780 | `ADEMPIERE__GL_JOURNALGENERATOR`.`GL_CATEGORY_ID` references ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID". | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each GL_JOURNALGENERATOR_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.GL_JOURNALGENERATOR` — [model page](../../target/silver/tables/adempiere__gl_journalgenerator.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__gl_journalgenerator-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
