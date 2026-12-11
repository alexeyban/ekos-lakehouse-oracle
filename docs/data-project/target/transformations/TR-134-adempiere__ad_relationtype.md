---
title: "TR-134 ADEMPIERE__AD_RELATIONTYPE"
order: 533
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.dc506b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-134 ADEMPIERE__AD_RELATIONTYPE

|  |  |
|---|---|
| ID | TR-134 |
| Input | `bronze_idem_ADEMPIERE.AD_RELATIONTYPE` (from [ADEMPIERE.AD_RELATIONTYPE](../../source/tables/adempiere.ad_relationtype.md)) |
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
| BR-072 | `ADEMPIERE__AD_RELATIONTYPE`.`ROLE_SOURCE`: accepted_values ['Invoice', 'Order'] (from application code). | accepted_values ['Invoice', 'Order']: not run |
| BR-073 | `ADEMPIERE__AD_RELATIONTYPE`.`ROLE_TARGET`: accepted_values ['Invoice', 'Order'] (from application code). | accepted_values ['Invoice', 'Order']: not run |
| BR-074 | `ADEMPIERE__AD_RELATIONTYPE`.`TYPE`: accepted_values ['E', 'I'] (from application code). | accepted_values ['E', 'I']: not run |
| CON-1833 | `silver_ADEMPIERE.AD_RELATIONTYPE` has one row per `AD_RELATIONTYPE_ID`. | unique: not run |
| CON-3011 | `ADEMPIERE__AD_RELATIONTYPE`.`AD_REFERENCE_SOURCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3012 | `ADEMPIERE__AD_RELATIONTYPE`.`AD_REFERENCE_TARGET_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3013 | `ADEMPIERE__AD_RELATIONTYPE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-987 | `silver_ADEMPIERE.AD_RELATIONTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_RELATIONTYPE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDIRECTED`, `NAME`, `TYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_RELATIONTYPE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_RELATIONTYPE` — [model page](../../target/silver/tables/adempiere__ad_relationtype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_relationtype-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
