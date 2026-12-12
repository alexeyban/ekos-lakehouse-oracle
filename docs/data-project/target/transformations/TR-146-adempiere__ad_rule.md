---
title: "TR-146 ADEMPIERE__AD_RULE"
order: 545
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.950e18
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-146 ADEMPIERE__AD_RULE

How `silver_ADEMPIERE.AD_RULE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-146 |
| Input | `bronze_idem_ADEMPIERE.AD_RULE` (from [ADEMPIERE.AD_RULE](../../source/data-model/ad/ad_rule.md)) |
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
| CON-080 | `ADEMPIERE__AD_RULE`.`ACCESSLEVEL`: accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All (from application code). | accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All: not run |
| CON-081 | `ADEMPIERE__AD_RULE`.`EVENTTYPE`: accepted values `C` Callout, `D` Model Validator Document Event, `H` Human Resource &amp; Payroll, `L` Model Validator Login Event, `M` Measure for Performance Analysis, `P` Process, `R` GL Reconciliation, `T` Model Validator Table Event (from application code). | accepted values `C` Callout, `D` Model Validator Document Event, `H` Human Resource &amp; Payroll, `L` Model Validator Login Event, `M` Measure for Performance Analysis, `P` Process, `R` GL Reconciliation, `T` Model Validator Table Event: not run |
| CON-082 | `ADEMPIERE__AD_RULE`.`RULETYPE`: accepted values `A` Aspect Orient Program, `Q` SQL, `R` JSR 94 Rule Engine API, `S` JSR 223 Scripting APIs (from application code). | accepted values `A` Aspect Orient Program, `Q` SQL, `R` JSR 94 Rule Engine API, `S` JSR 223 Scripting APIs: not run |
| CON-1540 | `silver_ADEMPIERE.AD_RULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_RULE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (10 columns): not run 10 |
| CON-2386 | `silver_ADEMPIERE.AD_RULE` has one row per `AD_RULE_ID`. | unique: not run |
| CON-3586 | `ADEMPIERE__AD_RULE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_RULE_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_RULE` — [model page](../../target/silver/tables/adempiere__ad_rule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_rule-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
