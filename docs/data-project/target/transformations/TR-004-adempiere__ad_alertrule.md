---
title: "TR-004 ADEMPIERE__AD_ALERTRULE"
order: 403
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7ab1fa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-004 ADEMPIERE__AD_ALERTRULE

How `silver_ADEMPIERE.AD_ALERTRULE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-004 |
| Input | `bronze_idem_ADEMPIERE.AD_ALERTRULE` (from [ADEMPIERE.AD_ALERTRULE](../../source/data-model/ad/ad_alertrule.md)) |
| Output | `silver_ADEMPIERE.AD_ALERTRULE` — [model page](../../target/silver/tables/adempiere__ad_alertrule.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ALERTRULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ALERTRULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ALERTRULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_ALERTRULE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `AD_ALERT_ID`, `SELECTCLAUSE`, `FROMCLAUSE`, `WHERECLAUSE` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1398 | `silver_ADEMPIERE.AD_ALERTRULE`: `AD_ALERTRULE_ID`, `AD_ALERT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `FROMCLAUSE`, `ISACTIVE`, `ISVALID`, `NAME`, `SELECTCLAUSE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2244 | `silver_ADEMPIERE.AD_ALERTRULE` has one row per `AD_ALERTRULE_ID`. | unique: not run |
| CON-3090 | `ADEMPIERE__AD_ALERTRULE`.`AD_ALERT_ID` references ADEMPIERE__AD_ALERT."AD_ALERT_ID". | relationships → ADEMPIERE__AD_ALERT."AD_ALERT_ID": not run |
| CON-3091 | `ADEMPIERE__AD_ALERTRULE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ALERTRULE_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ALERTRULE` — [model page](../../target/silver/tables/adempiere__ad_alertrule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_alertrule-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
