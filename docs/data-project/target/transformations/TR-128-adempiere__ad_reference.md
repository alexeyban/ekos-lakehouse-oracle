---
title: "TR-128 ADEMPIERE__AD_REFERENCE"
order: 527
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4e2b05
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-128 ADEMPIERE__AD_REFERENCE

How `silver_ADEMPIERE.AD_REFERENCE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-128 |
| Input | `bronze_idem_ADEMPIERE.AD_REFERENCE` (from [ADEMPIERE.AD_REFERENCE](../../source/data-model/ad/ad_reference.md)) |
| Output | `silver_ADEMPIERE.AD_REFERENCE` — [model page](../../target/silver/tables/adempiere__ad_reference.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_REFERENCE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_REFERENCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_REFERENCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISORDERBYVALUE` = computed as `CASE "ISORDERBYVALUE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_REFERENCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `VALIDATIONTYPE`, `VFORMAT` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-070 | `ADEMPIERE__AD_REFERENCE`.`SHOWINACTIVE`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-071 | `ADEMPIERE__AD_REFERENCE`.`VALIDATIONTYPE`: accepted values `D` DataType, `L` List Validation, `T` Table Validation (from application code). | accepted values `D` DataType, `L` List Validation, `T` Table Validation: not run |
| CON-1522 | `silver_ADEMPIERE.AD_REFERENCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `SHOWINACTIVE`, `UPDATED`, `UPDATEDBY`, `VALIDATIONTYPE` never NULL. | not_null (12 columns): not run 12 |
| CON-2368 | `silver_ADEMPIERE.AD_REFERENCE` has one row per `AD_REFERENCE_ID`. | unique: not run |
| CON-3529 | `ADEMPIERE__AD_REFERENCE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3530 | `ADEMPIERE__AD_REFERENCE`.`AD_ELEMENT_ID` references ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID". | relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID": not run |
| CON-3531 | `ADEMPIERE__AD_REFERENCE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3532 | `ADEMPIERE__AD_REFERENCE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_REFERENCE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_REFERENCE` — [model page](../../target/silver/tables/adempiere__ad_reference.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_reference-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
