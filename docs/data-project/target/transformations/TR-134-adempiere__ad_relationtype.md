---
title: "TR-134 ADEMPIERE__AD_RELATIONTYPE"
order: 533
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.43200b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-134 ADEMPIERE__AD_RELATIONTYPE

How `silver_ADEMPIERE.AD_RELATIONTYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-134 |
| Input | `bronze_idem_ADEMPIERE.AD_RELATIONTYPE` (from [ADEMPIERE.AD_RELATIONTYPE](../../source/data-model/ad/ad_relationtype.md)) |
| Output | `silver_ADEMPIERE.AD_RELATIONTYPE` — [model page](../../target/silver/tables/adempiere__ad_relationtype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_RELATIONTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_RELATIONTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_RELATIONTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDIRECTED` = computed as `CASE "ISDIRECTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_REFERENCE_SOURCE_ID`, `AD_REFERENCE_TARGET_ID`, `AD_RELATIONTYPE_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `NAME`, `ROLE_SOURCE`, `ROLE_TARGET`, `TYPE` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-072 | `ADEMPIERE__AD_RELATIONTYPE`.`ROLE_SOURCE`: accepted values `Invoice` Invoice, `Order` Order (from application code). | accepted values `Invoice` Invoice, `Order` Order: not run |
| CON-073 | `ADEMPIERE__AD_RELATIONTYPE`.`ROLE_TARGET`: accepted values `Invoice` Invoice, `Order` Order (from application code). | accepted values `Invoice` Invoice, `Order` Order: not run |
| CON-074 | `ADEMPIERE__AD_RELATIONTYPE`.`TYPE`: accepted values `E` Explicit, `I` Implicit (from application code). | accepted values `E` Explicit, `I` Implicit: not run |
| CON-1528 | `silver_ADEMPIERE.AD_RELATIONTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_RELATIONTYPE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDIRECTED`, `NAME`, `TYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2374 | `silver_ADEMPIERE.AD_RELATIONTYPE` has one row per `AD_RELATIONTYPE_ID`. | unique: not run |
| CON-3552 | `ADEMPIERE__AD_RELATIONTYPE`.`AD_REFERENCE_SOURCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3553 | `ADEMPIERE__AD_RELATIONTYPE`.`AD_REFERENCE_TARGET_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3554 | `ADEMPIERE__AD_RELATIONTYPE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_RELATIONTYPE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_RELATIONTYPE` — [model page](../../target/silver/tables/adempiere__ad_relationtype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_relationtype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
