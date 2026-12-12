---
title: "TR-555 ADEMPIERE__GL_BUDGETCONTROL"
order: 954
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9d4cf7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-555 ADEMPIERE__GL_BUDGETCONTROL

How `silver_ADEMPIERE.GL_BUDGETCONTROL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-555 |
| Input | `bronze_idem_ADEMPIERE.GL_BUDGETCONTROL` (from [ADEMPIERE.GL_BUDGETCONTROL](../../source/data-model/gl/gl_budgetcontrol.md)) |
| Output | `silver_ADEMPIERE.GL_BUDGETCONTROL` — [model page](../../target/silver/tables/adempiere__gl_budgetcontrol.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.GL_BUDGETCONTROL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `GL_BUDGETCONTROL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `GL_BUDGETCONTROL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISBEFOREAPPROVAL` = computed as `CASE "ISBEFOREAPPROVAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `GL_BUDGETCONTROL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `C_ACCTSCHEMA_ID`, `GL_BUDGET_ID` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1947 | `silver_ADEMPIERE.GL_BUDGETCONTROL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `BUDGETCONTROLSCOPE`, `COMMITMENTTYPE`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `GL_BUDGETCONTROL_ID`, `GL_BUDGET_ID`, `ISACTIVE`, `ISBEFOREAPPROVAL`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2790 | `silver_ADEMPIERE.GL_BUDGETCONTROL` has one row per `GL_BUDGETCONTROL_ID`. | unique: not run |
| CON-352 | `ADEMPIERE__GL_BUDGETCONTROL`.`BUDGETCONTROLSCOPE`: accepted values `P` Period only, `T` Total, `Y` Year To Date (from application code). | accepted values `P` Period only, `T` Total, `Y` Year To Date: not run |
| CON-353 | `ADEMPIERE__GL_BUDGETCONTROL`.`COMMITMENTTYPE`: accepted values `A` PO/SO Commitment &amp; Reservation, `B` PO Commitment &amp; Reservation, `C` PO Commitment only, `N` None, `O` PO/SO Commitment, `S` SO Commitment only (from application code). | accepted values `A` PO/SO Commitment &amp; Reservation, `B` PO Commitment &amp; Reservation, `C` PO Commitment only, `N` None, `O` PO/SO Commitment, `S` SO Commitment only: not run |
| CON-5261 | `ADEMPIERE__GL_BUDGETCONTROL`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-5262 | `ADEMPIERE__GL_BUDGETCONTROL`.`GL_BUDGET_ID` references ADEMPIERE__GL_BUDGET."GL_BUDGET_ID". | relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each GL_BUDGETCONTROL_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.GL_BUDGETCONTROL` — [model page](../../target/silver/tables/adempiere__gl_budgetcontrol.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__gl_budgetcontrol-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
