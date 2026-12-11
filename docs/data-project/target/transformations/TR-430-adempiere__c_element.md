---
title: "TR-430 ADEMPIERE__C_ELEMENT"
order: 829
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.27674d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-430 ADEMPIERE__C_ELEMENT

|  |  |
|---|---|
| ID | TR-430 |
| Input | `bronze_idem_ADEMPIERE.C_ELEMENT` (from [ADEMPIERE.C_ELEMENT](../../source/tables/adempiere.c_element.md)) |
| Output | `silver_ADEMPIERE.C_ELEMENT` — [model page](../../target/silver/tables/adempiere__c_element.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ELEMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ELEMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ELEMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISBALANCING` = computed as `CASE "ISBALANCING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISNATURALACCOUNT` = computed as `CASE "ISNATURALACCOUNT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_ELEMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `VFORMAT`, `ELEMENTTYPE`, `AD_TREE_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-276 | `ADEMPIERE__C_ELEMENT`.`ELEMENTTYPE`: accepted_values ['A', 'U'] (from application code). | accepted_values ['A', 'U']: not run |
| CON-1282 | `silver_ADEMPIERE.C_ELEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_ELEMENT_ID`, `ELEMENTTYPE`, `ISACTIVE`, `ISBALANCING`, `ISNATURALACCOUNT`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2126 | `silver_ADEMPIERE.C_ELEMENT` has one row per `C_ELEMENT_ID`. | unique: not run |
| CON-4117 | `ADEMPIERE__C_ELEMENT`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4118 | `ADEMPIERE__C_ELEMENT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4119 | `ADEMPIERE__C_ELEMENT`.`AD_TREE_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ELEMENT_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_ELEMENT` — [model page](../../target/silver/tables/adempiere__c_element.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_element-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
