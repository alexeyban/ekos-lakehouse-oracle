---
title: "TR-198 ADEMPIERE__AD_USERDEF_FIELD"
order: 597
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e27c0a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-198 ADEMPIERE__AD_USERDEF_FIELD

|  |  |
|---|---|
| ID | TR-198 |
| Input | `bronze_idem_ADEMPIERE.AD_USERDEF_FIELD` (from [ADEMPIERE.AD_USERDEF_FIELD](../../source/tables/adempiere.ad_userdef_field.md)) |
| Output | `silver_ADEMPIERE.AD_USERDEF_FIELD` — [model page](../../target/silver/tables/adempiere__ad_userdef_field.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERDEF_FIELD`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERDEF_FIELD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERDEF_FIELD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDISPLAYED` = computed as `CASE "ISDISPLAYED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISREADONLY` = computed as `CASE "ISREADONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISSAMELINE` = computed as `CASE "ISSAMELINE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISUPDATEABLE` = computed as `CASE "ISUPDATEABLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISAUTOCOMPLETE` = computed as `CASE "ISAUTOCOMPLETE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
16. (result) Pass through `AD_USERDEF_FIELD_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USERDEF_TAB_ID`, `AD_FIELD_ID`, `NAME`, `DESCRIPTION`, `HELP` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-111 | `ADEMPIERE__AD_USERDEF_FIELD`.`ISALWAYSUPDATEABLE`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-112 | `ADEMPIERE__AD_USERDEF_FIELD`.`ISDISPLAYEDGRID`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-113 | `ADEMPIERE__AD_USERDEF_FIELD`.`ISHTML`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-114 | `ADEMPIERE__AD_USERDEF_FIELD`.`ISMANDATORY`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-115 | `ADEMPIERE__AD_USERDEF_FIELD`.`ISTOOLBARBUTTON`: accepted_values ['B', 'N', 'Y'] (from application code). | accepted_values ['B', 'N', 'Y']: not run |
| CON-1051 | `silver_ADEMPIERE.AD_USERDEF_FIELD`: `AD_CLIENT_ID`, `AD_FIELD_ID`, `AD_ORG_ID`, `AD_USERDEF_FIELD_ID`, `AD_USERDEF_TAB_ID`, `CREATED`, `CREATEDBY`, `DISPLAYLENGTH`, `ISACTIVE`, `SEQNO`, `SEQNOGRID`, `SORTNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-1896 | `silver_ADEMPIERE.AD_USERDEF_FIELD` has one row per `AD_USERDEF_FIELD_ID`. | unique: not run |
| CON-3197 | `ADEMPIERE__AD_USERDEF_FIELD`.`AD_CHART_ID` references ADEMPIERE__AD_CHART."AD_CHART_ID". | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID": not run |
| CON-3198 | `ADEMPIERE__AD_USERDEF_FIELD`.`AD_FIELDGROUP_ID` references ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID". | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID": not run |
| CON-3199 | `ADEMPIERE__AD_USERDEF_FIELD`.`AD_FIELDSTYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID". | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID": not run |
| CON-3200 | `ADEMPIERE__AD_USERDEF_FIELD`.`AD_FIELD_ID` references ADEMPIERE__AD_FIELD."AD_FIELD_ID". | relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID": not run |
| CON-3201 | `ADEMPIERE__AD_USERDEF_FIELD`.`AD_LABELSTYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID". | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID": not run |
| CON-3202 | `ADEMPIERE__AD_USERDEF_FIELD`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3203 | `ADEMPIERE__AD_USERDEF_FIELD`.`AD_REFERENCE_VALUE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3204 | `ADEMPIERE__AD_USERDEF_FIELD`.`AD_USERDEF_TAB_ID` references ADEMPIERE__AD_USERDEF_TAB."AD_USERDEF_TAB_ID". | relationships → ADEMPIERE__AD_USERDEF_TAB."AD_USERDEF_TAB_ID": not run |
| CON-3205 | `ADEMPIERE__AD_USERDEF_FIELD`.`AD_VAL_RULE_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |
| CON-3206 | `ADEMPIERE__AD_USERDEF_FIELD`.`AD_VAL_RULE_LOOKUP_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |
| CON-3207 | `ADEMPIERE__AD_USERDEF_FIELD`.`PA_DASHBOARDCONTENT_ID` references ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID". | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERDEF_FIELD_ID; rows deleted in the source (tombstones).
- 26 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USERDEF_FIELD` — [model page](../../target/silver/tables/adempiere__ad_userdef_field.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_userdef_field-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
