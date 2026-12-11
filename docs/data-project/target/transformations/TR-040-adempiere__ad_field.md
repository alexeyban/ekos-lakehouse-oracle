---
title: "TR-040 ADEMPIERE__AD_FIELD"
order: 439
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a45907
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-040 ADEMPIERE__AD_FIELD

|  |  |
|---|---|
| ID | TR-040 |
| Input | `bronze_idem_ADEMPIERE.AD_FIELD` (from [ADEMPIERE.AD_FIELD](../../source/tables/adempiere.ad_field.md)) |
| Output | `silver_ADEMPIERE.AD_FIELD` — [model page](../../target/silver/tables/adempiere__ad_field.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_FIELD`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISCENTRALLYMAINTAINED` = computed as `CASE "ISCENTRALLYMAINTAINED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISDISPLAYED` = computed as `CASE "ISDISPLAYED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISREADONLY` = computed as `CASE "ISREADONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISSAMELINE` = computed as `CASE "ISSAMELINE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISHEADING` = computed as `CASE "ISHEADING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISFIELDONLY` = computed as `CASE "ISFIELDONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISENCRYPTED` = computed as `CASE "ISENCRYPTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISDISPLAYEDGRID` = computed as `CASE "ISDISPLAYEDGRID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISQUICKENTRY` = computed as `CASE "ISQUICKENTRY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISADVANCEDFIELD` = computed as `CASE "ISADVANCEDFIELD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISDEFAULTFOCUS` = computed as `CASE "ISDEFAULTFOCUS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISQUICKFORM` = computed as `CASE "ISQUICKFORM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
18. (result) Pass through `AD_FIELD_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_TAB_ID`, `AD_COLUMN_ID` and 35 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-022 | `ADEMPIERE__AD_FIELD`.`ISALLOWCOPY`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-023 | `ADEMPIERE__AD_FIELD`.`ISALWAYSUPDATEABLE`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-024 | `ADEMPIERE__AD_FIELD`.`ISHTML`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-025 | `ADEMPIERE__AD_FIELD`.`ISMANDATORY`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-026 | `ADEMPIERE__AD_FIELD`.`ISSELECTIONCOLUMN`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-027 | `ADEMPIERE__AD_FIELD`.`ISTOOLBARBUTTON`: accepted_values ['B', 'N', 'Y'] (from application code). | accepted_values ['B', 'N', 'Y']: not run |
| BR-028 | `ADEMPIERE__AD_FIELD`.`ISUPDATEABLE`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-029 | `ADEMPIERE__AD_FIELD`.`OBSCURETYPE`: accepted_values ['904', '944', 'A04', 'A44'] (from application code). | accepted_values ['904', '944', 'A04', 'A44']: not run |
| CON-1739 | `silver_ADEMPIERE.AD_FIELD` has one row per `AD_FIELD_ID`. | unique: not run |
| CON-2666 | `ADEMPIERE__AD_FIELD`.`AD_CHART_ID` references ADEMPIERE__AD_CHART."AD_CHART_ID". | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID": not run |
| CON-2667 | `ADEMPIERE__AD_FIELD`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2668 | `ADEMPIERE__AD_FIELD`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-2669 | `ADEMPIERE__AD_FIELD`.`AD_FIELDGROUP_ID` references ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID". | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID": not run |
| CON-2670 | `ADEMPIERE__AD_FIELD`.`AD_FIELDSTYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID". | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID": not run |
| CON-2671 | `ADEMPIERE__AD_FIELD`.`AD_LABELSTYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID". | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID": not run |
| CON-2672 | `ADEMPIERE__AD_FIELD`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2673 | `ADEMPIERE__AD_FIELD`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-2674 | `ADEMPIERE__AD_FIELD`.`AD_REFERENCE_VALUE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-2675 | `ADEMPIERE__AD_FIELD`.`AD_TAB_ID` references ADEMPIERE__AD_TAB."AD_TAB_ID". | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID": not run |
| CON-2676 | `ADEMPIERE__AD_FIELD`.`AD_VAL_RULE_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |
| CON-2677 | `ADEMPIERE__AD_FIELD`.`AD_VAL_RULE_LOOKUP_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |
| CON-2678 | `ADEMPIERE__AD_FIELD`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-2679 | `ADEMPIERE__AD_FIELD`.`INCLUDED_TAB_ID` references ADEMPIERE__AD_TAB."AD_TAB_ID". | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID": not run |
| CON-893 | `silver_ADEMPIERE.AD_FIELD`: `AD_CLIENT_ID`, `AD_FIELD_ID`, `AD_ORG_ID`, `AD_TAB_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISCENTRALLYMAINTAINED`, `ISDEFAULTFOCUS`, `ISDISPLAYED`, `ISENCRYPTED`, `ISFIELDONLY`, `ISHEADING`, `ISQUICKENTRY`, `ISQUICKFORM`, `ISREADONLY`, `ISSAMELINE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (21 columns): not run 21 |

## Error handling

- No row is dropped by a filter.
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 8 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_FIELD` — [model page](../../target/silver/tables/adempiere__ad_field.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_field-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
