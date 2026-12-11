---
title: "TR-056 ADEMPIERE__AD_INFOCOLUMN"
order: 455
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.4266e2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-056 ADEMPIERE__AD_INFOCOLUMN

|  |  |
|---|---|
| ID | TR-056 |
| Input | `bronze_idem_ADEMPIERE.AD_INFOCOLUMN` (from [ADEMPIERE.AD_INFOCOLUMN](../../source/tables/adempiere.ad_infocolumn.md)) |
| Output | `silver_ADEMPIERE.AD_INFOCOLUMN` — [model page](../../target/silver/tables/adempiere__ad_infocolumn.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_INFOCOLUMN`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISDISPLAYED` = computed as `CASE "ISDISPLAYED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISQUERYCRITERIA` = computed as `CASE "ISQUERYCRITERIA" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISCENTRALLYMAINTAINED` = computed as `CASE "ISCENTRALLYMAINTAINED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISIDENTIFIER` = computed as `CASE "ISIDENTIFIER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISMANDATORY` = computed as `CASE "ISMANDATORY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISKEY` = computed as `CASE "ISKEY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISREADONLY` = computed as `CASE "ISREADONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISAUTOCOMPLETE` = computed as `CASE "ISAUTOCOMPLETE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISQUERYAFTERCHANGE` = computed as `CASE "ISQUERYAFTERCHANGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISRANGE` = computed as `CASE "ISRANGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
16. (result) Pass through `AD_INFOCOLUMN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_INFOWINDOW_ID`, `ENTITYTYPE` and 18 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-038 | `ADEMPIERE__AD_INFOCOLUMN`.`QUERYOPERATOR`: accepted_values ['!=', '<', '<=', '=', '>', '>=', 'LIKE', 'Like'] (from application code). | accepted_values ['!=', '<', '<=', '=', '>', '>=', 'LIKE', 'Like']: not run |
| CON-1755 | `silver_ADEMPIERE.AD_INFOCOLUMN` has one row per `AD_INFOCOLUMN_ID`. | unique: not run |
| CON-2717 | `ADEMPIERE__AD_INFOCOLUMN`.`AD_ELEMENT_ID` references ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID". | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID": not run |
| CON-2718 | `ADEMPIERE__AD_INFOCOLUMN`.`AD_FIELDSTYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID". | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID": not run |
| CON-2719 | `ADEMPIERE__AD_INFOCOLUMN`.`AD_INFOWINDOW_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-2720 | `ADEMPIERE__AD_INFOCOLUMN`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-2721 | `ADEMPIERE__AD_INFOCOLUMN`.`AD_REFERENCE_VALUE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-2722 | `ADEMPIERE__AD_INFOCOLUMN`.`AD_VAL_RULE_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |
| CON-2723 | `ADEMPIERE__AD_INFOCOLUMN`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-909 | `silver_ADEMPIERE.AD_INFOCOLUMN`: `AD_CLIENT_ID`, `AD_INFOCOLUMN_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `COLUMNNAME`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISAUTOCOMPLETE`, `ISCENTRALLYMAINTAINED`, `ISDISPLAYED`, `ISIDENTIFIER`, `ISMANDATORY`, `ISQUERYAFTERCHANGE`, `ISQUERYCRITERIA`, `ISRANGE`, `ISREADONLY`, `NAME`, `SELECTCLAUSE`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (24 columns): not run 24 |

## Error handling

- No row is dropped by a filter.
- 32 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_INFOCOLUMN` — [model page](../../target/silver/tables/adempiere__ad_infocolumn.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_infocolumn-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
