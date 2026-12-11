---
title: "TR-068 ADEMPIERE__AD_LABELCATEGORY_TRL"
order: 467
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a3a486
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-068 ADEMPIERE__AD_LABELCATEGORY_TRL

|  |  |
|---|---|
| ID | TR-068 |
| Input | `bronze_idem_ADEMPIERE.AD_LABELCATEGORY_TRL` (from [ADEMPIERE.AD_LABELCATEGORY_TRL](../../source/tables/adempiere.ad_labelcategory_trl.md)) |
| Output | `silver_ADEMPIERE.AD_LABELCATEGORY_TRL` — [model page](../../target/silver/tables/adempiere__ad_labelcategory_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_LABELCATEGORY_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_LANGUAGE`, `AD_LABELCATEGORY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_LANGUAGE`, `AD_LABELCATEGORY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_LABELCATEGORY_ID`, `AD_LABELCATEGORY_TRL_UU`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `NAME`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1767 | `silver_ADEMPIERE.AD_LABELCATEGORY_TRL` has one row per `AD_LANGUAGE`, `AD_LABELCATEGORY_ID`. | unique combination (AD_LANGUAGE, AD_LABELCATEGORY_ID): not run |
| CON-2765 | `ADEMPIERE__AD_LABELCATEGORY_TRL`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2766 | `ADEMPIERE__AD_LABELCATEGORY_TRL`.`AD_LABELCATEGORY_ID` references ADEMPIERE__AD_LABELCATEGORY."AD_LABELCATEGORY_ID". | relationships → ADEMPIERE__AD_LABELCATEGORY."AD_LABELCATEGORY_ID": not run |
| CON-2767 | `ADEMPIERE__AD_LABELCATEGORY_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-2768 | `ADEMPIERE__AD_LABELCATEGORY_TRL`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2769 | `ADEMPIERE__AD_LABELCATEGORY_TRL`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2770 | `ADEMPIERE__AD_LABELCATEGORY_TRL`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-921 | `silver_ADEMPIERE.AD_LABELCATEGORY_TRL`: `AD_CLIENT_ID`, `AD_LABELCATEGORY_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_LANGUAGE, AD_LABELCATEGORY_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_LABELCATEGORY_TRL` — [model page](../../target/silver/tables/adempiere__ad_labelcategory_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_labelcategory_trl-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
