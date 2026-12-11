---
title: "TR-025 ADEMPIERE__AD_COLUMN"
order: 424
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.82f373
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-025 ADEMPIERE__AD_COLUMN

|  |  |
|---|---|
| ID | TR-025 |
| Input | `bronze_idem_ADEMPIERE.AD_COLUMN` (from [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md)) |
| Output | `silver_ADEMPIERE.AD_COLUMN` — [model page](../../target/silver/tables/adempiere__ad_column.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_COLUMN`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISKEY` = computed as `CASE "ISKEY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISPARENT` = computed as `CASE "ISPARENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISMANDATORY` = computed as `CASE "ISMANDATORY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISUPDATEABLE` = computed as `CASE "ISUPDATEABLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISIDENTIFIER` = computed as `CASE "ISIDENTIFIER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISENCRYPTED` = computed as `CASE "ISENCRYPTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISSELECTIONCOLUMN` = computed as `CASE "ISSELECTIONCOLUMN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISSYNCDATABASE` = computed as `CASE "ISSYNCDATABASE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISALWAYSUPDATEABLE` = computed as `CASE "ISALWAYSUPDATEABLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISAUTOCOMPLETE` = computed as `CASE "ISAUTOCOMPLETE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISALLOWLOGGING` = computed as `CASE "ISALLOWLOGGING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISALLOWCOPY` = computed as `CASE "ISALLOWCOPY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISSECURE` = computed as `CASE "ISSECURE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISHTML` = computed as `CASE "ISHTML" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISPARTITIONKEY` = computed as `CASE "ISPARTITIONKEY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
22. (result) Pass through `AD_COLUMN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `UPDATED`, `CREATEDBY`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `VERSION`, `ENTITYTYPE` and 34 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-018 | `ADEMPIERE__AD_COLUMN`.`FKCONSTRAINTTYPE`: accepted_values ['C', 'D', 'M', 'N', 'O', 'S', 'T'] (from application code). | accepted_values ['C', 'D', 'M', 'N', 'O', 'S', 'T']: not run |
| BR-019 | `ADEMPIERE__AD_COLUMN`.`ISTOOLBARBUTTON`: accepted_values ['B', 'N', 'Y'] (from application code). | accepted_values ['B', 'N', 'Y']: not run |
| BR-020 | `ADEMPIERE__AD_COLUMN`.`PARTITIONINGMETHOD`: accepted_values ['L', 'R'] (from application code). | accepted_values ['L', 'R']: not run |
| CON-1724 | `silver_ADEMPIERE.AD_COLUMN` has one row per `AD_COLUMN_ID`. | unique: not run |
| CON-2626 | `ADEMPIERE__AD_COLUMN`.`AD_CHART_ID` references ADEMPIERE__AD_CHART."AD_CHART_ID". | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID": not run |
| CON-2627 | `ADEMPIERE__AD_COLUMN`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2628 | `ADEMPIERE__AD_COLUMN`.`AD_ELEMENT_ID` references ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID". | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID": not run |
| CON-2629 | `ADEMPIERE__AD_COLUMN`.`AD_INFOWINDOW_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-2630 | `ADEMPIERE__AD_COLUMN`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2631 | `ADEMPIERE__AD_COLUMN`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-2632 | `ADEMPIERE__AD_COLUMN`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-2633 | `ADEMPIERE__AD_COLUMN`.`AD_REFERENCE_VALUE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-2634 | `ADEMPIERE__AD_COLUMN`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-2635 | `ADEMPIERE__AD_COLUMN`.`AD_VAL_RULE_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |
| CON-2636 | `ADEMPIERE__AD_COLUMN`.`AD_VAL_RULE_LOOKUP_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |
| CON-2637 | `ADEMPIERE__AD_COLUMN`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-2638 | `ADEMPIERE__AD_COLUMN`.`FKCONSTRAINTMSG_ID` references ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID". | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID": not run |
| CON-2639 | `ADEMPIERE__AD_COLUMN`.`PA_DASHBOARDCONTENT_ID` references ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID". | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID": not run |
| CON-878 | `silver_ADEMPIERE.AD_COLUMN`: `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `AD_TABLE_ID`, `COLUMNNAME`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISALLOWCOPY`, `ISALWAYSUPDATEABLE`, `ISAUTOCOMPLETE`, `ISENCRYPTED`, `ISIDENTIFIER`, `ISKEY`, `ISMANDATORY`, `ISPARENT`, `ISPARTITIONKEY`, `ISSECURE`, `ISSELECTIONCOLUMN`, `ISTRANSLATED`, `ISUPDATEABLE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VERSION` never NULL. | not_null (27 columns): not run 27 |

## Error handling

- No row is dropped by a filter.
- 42 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_COLUMN` — [model page](../../target/silver/tables/adempiere__ad_column.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_column-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
