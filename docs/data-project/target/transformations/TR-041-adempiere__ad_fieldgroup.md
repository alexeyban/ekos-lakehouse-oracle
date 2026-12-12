---
title: "TR-041 ADEMPIERE__AD_FIELDGROUP"
order: 440
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.fb2ec5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-041 ADEMPIERE__AD_FIELDGROUP

How `silver_ADEMPIERE.AD_FIELDGROUP` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-041 |
| Input | `bronze_idem_ADEMPIERE.AD_FIELDGROUP` (from [ADEMPIERE.AD_FIELDGROUP](../../source/data-model/ad/ad_fieldgroup.md)) |
| Output | `silver_ADEMPIERE.AD_FIELDGROUP` — [model page](../../target/silver/tables/adempiere__ad_fieldgroup.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_FIELDGROUP`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_FIELDGROUP_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_FIELDGROUP_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCOLLAPSEDBYDEFAULT` = computed as `CASE "ISCOLLAPSEDBYDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_FIELDGROUP_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `ENTITYTYPE`, `FIELDGROUPTYPE`, `AD_FIELDGROUP_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-030 | `ADEMPIERE__AD_FIELDGROUP`.`FIELDGROUPTYPE`: accepted values `C` Collapse, `D` Do Nothing, `L` Label, `T` Tab (from application code). | accepted values `C` Collapse, `D` Do Nothing, `L` Label, `T` Tab: not run |
| CON-1435 | `silver_ADEMPIERE.AD_FIELDGROUP`: `AD_CLIENT_ID`, `AD_FIELDGROUP_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2281 | `silver_ADEMPIERE.AD_FIELDGROUP` has one row per `AD_FIELDGROUP_ID`. | unique: not run |
| CON-3221 | `ADEMPIERE__AD_FIELDGROUP`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_FIELDGROUP_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_FIELDGROUP` — [model page](../../target/silver/tables/adempiere__ad_fieldgroup.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_fieldgroup-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
