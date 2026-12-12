---
title: "TR-488 ADEMPIERE__C_RECURRING"
order: 887
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.8ef4dc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-488 ADEMPIERE__C_RECURRING

How `silver_ADEMPIERE.C_RECURRING` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-488 |
| Input | `bronze_idem_ADEMPIERE.C_RECURRING` (from [ADEMPIERE.C_RECURRING](../../source/data-model/c/c_recurring.md)) |
| Output | `silver_ADEMPIERE.C_RECURRING` — [model page](../../target/silver/tables/adempiere__c_recurring.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RECURRING`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RECURRING_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RECURRING_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_RECURRING_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `RECURRINGTYPE`, `C_ORDER_ID` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1881 | `silver_ADEMPIERE.C_RECURRING`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_RECURRING_ID`, `FREQUENCYTYPE`, `ISACTIVE`, `NAME`, `RECURRINGTYPE`, `RUNSMAX`, `RUNSREMAINING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2725 | `silver_ADEMPIERE.C_RECURRING` has one row per `C_RECURRING_ID`. | unique: not run |
| CON-333 | `ADEMPIERE__C_RECURRING`.`FREQUENCYTYPE`: accepted values `D` Daily, `M` Monthly, `Q` Quarterly, `W` Weekly (from application code). | accepted values `D` Daily, `M` Monthly, `Q` Quarterly, `W` Weekly: not run |
| CON-334 | `ADEMPIERE__C_RECURRING`.`RECURRINGTYPE`: accepted values `G` GL Journal, `I` Invoice, `J` Project, `O` Order, `P` Payment (from application code). | accepted values `G` GL Journal, `I` Invoice, `J` Project, `O` Order, `P` Payment: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__C_RECURRING`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID" on `C_INVOICE_ID`, `C_ORDER_ID`, `C_PAYMENT_ID`, `C_PROJECT_ID`, `C_RECURRINGGROUP_ID`, `GL_JOURNALBATCH_ID` (CON-4993 to CON-4998; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RECURRING_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_RECURRING` — [model page](../../target/silver/tables/adempiere__c_recurring.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_recurring-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
