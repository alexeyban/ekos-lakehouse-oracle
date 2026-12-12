---
title: "TR-773 ADEMPIERE__PP_ORDER_WORKFLOW"
order: 1172
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4acc6a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-773 ADEMPIERE__PP_ORDER_WORKFLOW

How `silver_ADEMPIERE.PP_ORDER_WORKFLOW` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-773 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_WORKFLOW` (from [ADEMPIERE.PP_ORDER_WORKFLOW](../../source/data-model/pp/pp_order_workflow.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER_WORKFLOW` — [model page](../../target/silver/tables/adempiere__pp_order_workflow.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER_WORKFLOW`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_WORKFLOW_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_WORKFLOW_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `WORKFLOWTYPE`, `NAME`, `AD_TABLE_ID`, `AD_WF_NODE_ID`, `AD_WF_RESPONSIBLE_ID`, `AD_WORKFLOWPROCESSOR_ID`, `AD_WORKFLOW_ID`, `ACCESSLEVEL`, `AUTHOR`, `COST`, `CREATED`, `CREATEDBY` and 33 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2164 | `silver_ADEMPIERE.PP_ORDER_WORKFLOW`: `ACCESSLEVEL`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `AUTHOR`, `CREATED`, `CREATEDBY`, `DURATION`, `DURATIONUNIT`, `ENTITYTYPE`, `ISACTIVE`, `LIMIT`, `NAME`, `PP_ORDER_ID`, `PP_ORDER_WORKFLOW_ID`, `PRIORITY`, `PUBLISHSTATUS`, `UPDATED`, `UPDATEDBY`, `VERSION`, `WAITINGTIME` never NULL. | not_null (21 columns): not run 21 |
| CON-3007 | `silver_ADEMPIERE.PP_ORDER_WORKFLOW` has one row per `PP_ORDER_WORKFLOW_ID`. | unique: not run |
| CON-497 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`ACCESSLEVEL`: accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All (from application code). | accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All: not run |
| CON-498 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`DURATIONUNIT`: accepted values `D` Day, `M` Month, `Y` Year, `h` hour, `m` minute, `s` second (from application code). | accepted values `D` Day, `M` Month, `Y` Year, `h` hour, `m` minute, `s` second: not run |
| CON-499 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`PROCESSTYPE`: accepted values `BF` Batch Flow, `CF` Continuous Flow, `DR` Dedicate Repetititive Flow, `JS` Job Shop, `MR` Mixed Repetitive Flow, `PL` Plant (from application code). | accepted values `BF` Batch Flow, `CF` Continuous Flow, `DR` Dedicate Repetititive Flow, `JS` Job Shop, `MR` Mixed Repetitive Flow, `PL` Plant: not run |
| CON-500 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`PUBLISHSTATUS`: accepted values `R` Released, `T` Test, `U` Under Revision, `V` Void (from application code). | accepted values `R` Released, `T` Test, `U` Under Revision, `V` Void: not run |
| CON-501 | `ADEMPIERE__PP_ORDER_WORKFLOW`.`WORKFLOWTYPE`: accepted values `M` Maintain, `Q` Query Only, `S` Single Record, `T` Transaction (from application code). | accepted values `M` Maintain, `Q` Query Only, `S` Single Record, `T` Transaction: not run |

- **9 foreign key rules** of one kind, like `ADEMPIERE__PP_ORDER_WORKFLOW`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID" on `AD_TABLE_ID`, `AD_WF_NODE_ID`, `AD_WF_RESPONSIBLE_ID`, `AD_WORKFLOWPROCESSOR_ID`, `AD_WORKFLOW_ID`, `ENTITYTYPE`, `PP_ORDER_ID`, `PP_ORDER_NODE_ID`, `S_RESOURCE_ID` (CON-6245 to CON-6253; tests: not run 9).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_WORKFLOW_ID; rows deleted in the source (tombstones).
- 31 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_WORKFLOW` — [model page](../../target/silver/tables/adempiere__pp_order_workflow.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_order_workflow-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
