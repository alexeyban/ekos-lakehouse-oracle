---
title: "TR-214 ADEMPIERE__AD_VAL_RULE"
order: 613
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0b2376
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-214 ADEMPIERE__AD_VAL_RULE

|  |  |
|---|---|
| ID | TR-214 |
| Input | `bronze_idem_ADEMPIERE.AD_VAL_RULE` (from [ADEMPIERE.AD_VAL_RULE](../../source/tables/adempiere.ad_val_rule.md)) |
| Output | `silver_ADEMPIERE.AD_VAL_RULE` — [model page](../../target/silver/tables/adempiere__ad_val_rule.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_VAL_RULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_VAL_RULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_VAL_RULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_VAL_RULE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `TYPE`, `CODE`, `ENTITYTYPE` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-129 | `ADEMPIERE__AD_VAL_RULE`.`TYPE`: accepted_values ['E', 'J', 'S'] (from application code). | accepted_values ['E', 'J', 'S']: not run |
| CON-1067 | `silver_ADEMPIERE.AD_VAL_RULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_VAL_RULE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-1912 | `silver_ADEMPIERE.AD_VAL_RULE` has one row per `AD_VAL_RULE_ID`. | unique: not run |
| CON-3271 | `ADEMPIERE__AD_VAL_RULE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3272 | `ADEMPIERE__AD_VAL_RULE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3273 | `ADEMPIERE__AD_VAL_RULE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_VAL_RULE_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_VAL_RULE` — [model page](../../target/silver/tables/adempiere__ad_val_rule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_val_rule-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
