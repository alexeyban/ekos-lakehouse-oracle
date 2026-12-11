---
title: "TR-146 ADEMPIERE__AD_RULE"
order: 545
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.35a415
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-146 ADEMPIERE__AD_RULE

|  |  |
|---|---|
| ID | TR-146 |
| Input | `bronze_idem_ADEMPIERE.AD_RULE` (from [ADEMPIERE.AD_RULE](../../source/tables/adempiere.ad_rule.md)) |
| Output | `silver_ADEMPIERE.AD_RULE` — [model page](../../target/silver/tables/adempiere__ad_rule.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_RULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_RULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_RULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_RULE_ID`, `ACCESSLEVEL`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `ENTITYTYPE`, `EVENTTYPE`, `HELP`, `NAME`, `RULETYPE` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-080 | `ADEMPIERE__AD_RULE`.`ACCESSLEVEL`: accepted_values ['1', '2', '3', '4', '6', '7'] (from application code). | accepted_values ['1', '2', '3', '4', '6', '7']: not run |
| BR-081 | `ADEMPIERE__AD_RULE`.`EVENTTYPE`: accepted_values ['C', 'D', 'H', 'L', 'M', 'P', 'R', 'T'] (from application code). | accepted_values ['C', 'D', 'H', 'L', 'M', 'P', 'R', 'T']: not run |
| BR-082 | `ADEMPIERE__AD_RULE`.`RULETYPE`: accepted_values ['A', 'Q', 'R', 'S'] (from application code). | accepted_values ['A', 'Q', 'R', 'S']: not run |
| CON-1845 | `silver_ADEMPIERE.AD_RULE` has one row per `AD_RULE_ID`. | unique: not run |
| CON-3045 | `ADEMPIERE__AD_RULE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-999 | `silver_ADEMPIERE.AD_RULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_RULE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (10 columns): not run 10 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_RULE_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_RULE` — [model page](../../target/silver/tables/adempiere__ad_rule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_rule-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
