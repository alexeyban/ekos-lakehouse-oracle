---
title: "TR-239 ADEMPIERE__AD_WORKFLOW"
order: 638
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7ecbea
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-239 ADEMPIERE__AD_WORKFLOW

How `silver_ADEMPIERE.AD_WORKFLOW` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-239 |
| Input | `bronze_idem_ADEMPIERE.AD_WORKFLOW` (from [ADEMPIERE.AD_WORKFLOW](../../source/data-model/ad/ad_workflow.md)) |
| Output | `silver_ADEMPIERE.AD_WORKFLOW` — [model page](../../target/silver/tables/adempiere__ad_workflow.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WORKFLOW`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISBETAFUNCTIONALITY` = computed as `CASE "ISBETAFUNCTIONALITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `AD_WORKFLOW_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `ACCESSLEVEL`, `AD_WF_NODE_ID`, `ENTITYTYPE` and 32 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-150 | `ADEMPIERE__AD_WORKFLOW`.`ACCESSLEVEL`: accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All (from application code). | accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All: not run |
| CON-151 | `ADEMPIERE__AD_WORKFLOW`.`DURATIONUNIT`: accepted values `D` Day, `M` Month, `Y` Year, `h` hour, `m` minute, `s` second (from application code). | accepted values `D` Day, `M` Month, `Y` Year, `h` hour, `m` minute, `s` second: not run |
| CON-152 | `ADEMPIERE__AD_WORKFLOW`.`PROCESSTYPE`: accepted values `BF` Batch Flow, `CF` Continuous Flow, `DR` Dedicate Repetititive Flow, `JS` Job Shop, `MR` Mixed Repetitive Flow, `PL` Plant (from application code). | accepted values `BF` Batch Flow, `CF` Continuous Flow, `DR` Dedicate Repetititive Flow, `JS` Job Shop, `MR` Mixed Repetitive Flow, `PL` Plant: not run |
| CON-153 | `ADEMPIERE__AD_WORKFLOW`.`PUBLISHSTATUS`: accepted values `R` Released, `T` Test, `U` Under Revision, `V` Void (from application code). | accepted values `R` Released, `T` Test, `U` Under Revision, `V` Void: not run |
| CON-154 | `ADEMPIERE__AD_WORKFLOW`.`WORKFLOWTYPE`: accepted values `G` General, `M` Manufacturing, `P` Document Process, `Q` Quality, `V` Document Value, `W` Wizard (from application code). | accepted values `G` General, `M` Manufacturing, `P` Document Process, `Q` Quality, `V` Document Value, `W` Wizard: not run |
| CON-1633 | `silver_ADEMPIERE.AD_WORKFLOW`: `ACCESSLEVEL`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `AUTHOR`, `COST`, `CREATED`, `CREATEDBY`, `DURATION`, `ENTITYTYPE`, `ISACTIVE`, `ISBETAFUNCTIONALITY`, `ISDEFAULT`, `ISVALID`, `NAME`, `PUBLISHSTATUS`, `UPDATED`, `UPDATEDBY`, `VALUE`, `VERSION`, `WAITINGTIME`, `WORKFLOWTYPE`, `WORKINGTIME` never NULL. | not_null (23 columns): not run 23 |
| CON-2478 | `silver_ADEMPIERE.AD_WORKFLOW` has one row per `AD_WORKFLOW_ID`. | unique: not run |

- **9 foreign key rules** of one kind, like `ADEMPIERE__AD_WORKFLOW`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_CTXHELP_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_WF_NODE_ID`, `AD_WF_RESPONSIBLE_ID`, `AD_WORKFLOWPROCESSOR_ID`, `ENTITYTYPE`, `S_RESOURCE_ID` (CON-3913 to CON-3921; tests: not run 9).

## Error handling

- No row is dropped by a filter.
- 33 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_WORKFLOW` — [model page](../../target/silver/tables/adempiere__ad_workflow.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_workflow-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
