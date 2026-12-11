---
title: "TR-165 ADEMPIERE__AD_TABLE"
order: 564
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.2f56fb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-165 ADEMPIERE__AD_TABLE

|  |  |
|---|---|
| ID | TR-165 |
| Input | `bronze_idem_ADEMPIERE.AD_TABLE` (from [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md)) |
| Output | `silver_ADEMPIERE.AD_TABLE` — [model page](../../target/silver/tables/adempiere__ad_table.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TABLE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISVIEW` = computed as `CASE "ISVIEW" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISSECURITYENABLED` = computed as `CASE "ISSECURITYENABLED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISDELETEABLE` = computed as `CASE "ISDELETEABLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISHIGHVOLUME` = computed as `CASE "ISHIGHVOLUME" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISCHANGELOG` = computed as `CASE "ISCHANGELOG" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCENTRALLYMAINTAINED` = computed as `CASE "ISCENTRALLYMAINTAINED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISSHOWINDRILLOPTIONS` = computed as `CASE "ISSHOWINDRILLOPTIONS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISPARTITION` = computed as `CASE "ISPARTITION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `AD_TABLE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `TABLENAME`, `ACCESSLEVEL` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-095 | `ADEMPIERE__AD_TABLE`.`ACCESSLEVEL`: accepted_values ['1', '2', '3', '4', '6', '7'] (from application code). | accepted_values ['1', '2', '3', '4', '6', '7']: not run |
| BR-096 | `ADEMPIERE__AD_TABLE`.`REPLICATIONTYPE`: accepted_values ['B', 'L', 'M', 'R'] (from application code). | accepted_values ['B', 'L', 'M', 'R']: not run |
| CON-1018 | `silver_ADEMPIERE.AD_TABLE`: `ACCESSLEVEL`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISCHANGELOG`, `ISDELETEABLE`, `ISHIGHVOLUME`, `ISPARTITION`, `ISSECURITYENABLED`, `ISVIEW`, `NAME`, `REPLICATIONTYPE`, `TABLENAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-1864 | `silver_ADEMPIERE.AD_TABLE` has one row per `AD_TABLE_ID`. | unique: not run |
| CON-3109 | `ADEMPIERE__AD_TABLE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3110 | `ADEMPIERE__AD_TABLE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3111 | `ADEMPIERE__AD_TABLE`.`AD_VAL_RULE_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |
| CON-3112 | `ADEMPIERE__AD_TABLE`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-3113 | `ADEMPIERE__AD_TABLE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-3114 | `ADEMPIERE__AD_TABLE`.`PO_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |

## Error handling

- No row is dropped by a filter.
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_TABLE` — [model page](../../target/silver/tables/adempiere__ad_table.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_table-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
