---
title: "TR-123 ADEMPIERE__AD_PROCESS_PARA"
order: 522
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.1ba363
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-123 ADEMPIERE__AD_PROCESS_PARA

|  |  |
|---|---|
| ID | TR-123 |
| Input | `bronze_idem_ADEMPIERE.AD_PROCESS_PARA` (from [ADEMPIERE.AD_PROCESS_PARA](../../source/tables/adempiere.ad_process_para.md)) |
| Output | `silver_ADEMPIERE.AD_PROCESS_PARA` — [model page](../../target/silver/tables/adempiere__ad_process_para.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PROCESS_PARA`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISCENTRALLYMAINTAINED` = computed as `CASE "ISCENTRALLYMAINTAINED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISMANDATORY` = computed as `CASE "ISMANDATORY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISRANGE` = computed as `CASE "ISRANGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISENCRYPTED` = computed as `CASE "ISENCRYPTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISAUTOCOMPLETE` = computed as `CASE "ISAUTOCOMPLETE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSHOWNEGATEBUTTON` = computed as `CASE "ISSHOWNEGATEBUTTON" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_PROCESS_PARA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_PROCESS_ID`, `SEQNO` and 21 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-069 | `ADEMPIERE__AD_PROCESS_PARA`.`DATERANGEOPTION`: accepted_values ['D', 'T'] (from application code). | accepted_values ['D', 'T']: not run |
| CON-1822 | `silver_ADEMPIERE.AD_PROCESS_PARA` has one row per `AD_PROCESS_PARA_ID`. | unique: not run |
| CON-2970 | `ADEMPIERE__AD_PROCESS_PARA`.`AD_ELEMENT_ID` references ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID". | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID": not run |
| CON-2971 | `ADEMPIERE__AD_PROCESS_PARA`.`AD_FIELDGROUP_ID` references ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID". | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID": not run |
| CON-2972 | `ADEMPIERE__AD_PROCESS_PARA`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-2973 | `ADEMPIERE__AD_PROCESS_PARA`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-2974 | `ADEMPIERE__AD_PROCESS_PARA`.`AD_REFERENCE_VALUE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-2975 | `ADEMPIERE__AD_PROCESS_PARA`.`AD_VAL_RULE_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |
| CON-2976 | `ADEMPIERE__AD_PROCESS_PARA`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-976 | `silver_ADEMPIERE.AD_PROCESS_PARA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_PROCESS_PARA_ID`, `AD_REFERENCE_ID`, `COLUMNNAME`, `CREATED`, `CREATEDBY`, `DATERANGEOPTION`, `ENTITYTYPE`, `FIELDLENGTH`, `ISACTIVE`, `ISAUTOCOMPLETE`, `ISCENTRALLYMAINTAINED`, `ISENCRYPTED`, `ISMANDATORY`, `ISRANGE`, `ISSHOWNEGATEBUTTON`, `NAME`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |

## Error handling

- No row is dropped by a filter.
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PROCESS_PARA` — [model page](../../target/silver/tables/adempiere__ad_process_para.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_process_para-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
