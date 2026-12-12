---
title: "TR-757 ADEMPIERE__PA_SLA_GOAL"
order: 1156
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.3909a7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-757 ADEMPIERE__PA_SLA_GOAL

How `silver_ADEMPIERE.PA_SLA_GOAL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-757 |
| Input | `bronze_idem_ADEMPIERE.PA_SLA_GOAL` (from [ADEMPIERE.PA_SLA_GOAL](../../source/data-model/pa/pa_sla_goal.md)) |
| Output | `silver_ADEMPIERE.PA_SLA_GOAL` — [model page](../../target/silver/tables/adempiere__pa_sla_goal.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_SLA_GOAL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_SLA_GOAL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_SLA_GOAL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `PA_SLA_GOAL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `PA_SLA_CRITERIA_ID`, `C_BPARTNER_ID` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2148 | `silver_ADEMPIERE.PA_SLA_GOAL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `ISACTIVE`, `MEASUREACTUAL`, `MEASURETARGET`, `NAME`, `PA_SLA_CRITERIA_ID`, `PA_SLA_GOAL_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2991 | `silver_ADEMPIERE.PA_SLA_GOAL` has one row per `PA_SLA_GOAL_ID`. | unique: not run |
| CON-6130 | `ADEMPIERE__PA_SLA_GOAL`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-6131 | `ADEMPIERE__PA_SLA_GOAL`.`PA_SLA_CRITERIA_ID` references ADEMPIERE__PA_SLA_CRITERIA."PA_SLA_CRITERIA_ID". | relationships → ADEMPIERE__PA_SLA_CRITERIA."PA_SLA_CRITERIA_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_SLA_GOAL_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_SLA_GOAL` — [model page](../../target/silver/tables/adempiere__pa_sla_goal.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_sla_goal-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
