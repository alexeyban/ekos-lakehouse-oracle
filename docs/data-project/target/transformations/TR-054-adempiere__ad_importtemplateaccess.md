---
title: "TR-054 ADEMPIERE__AD_IMPORTTEMPLATEACCESS"
order: 453
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.42d27b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-054 ADEMPIERE__AD_IMPORTTEMPLATEACCESS

|  |  |
|---|---|
| ID | TR-054 |
| Input | `bronze_idem_ADEMPIERE.AD_IMPORTTEMPLATEACCESS` (from [ADEMPIERE.AD_IMPORTTEMPLATEACCESS](../../source/tables/adempiere.ad_importtemplateaccess.md)) |
| Output | `silver_ADEMPIERE.AD_IMPORTTEMPLATEACCESS` — [model page](../../target/silver/tables/adempiere__ad_importtemplateaccess.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_IMPORTTEMPLATEACCESS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_IMPORTTEMPLATEACCESS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_IMPORTTEMPLATEACCESS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISALLOWINSERT` = computed as `CASE "ISALLOWINSERT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISALLOWMERGE` = computed as `CASE "ISALLOWMERGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISALLOWUPDATE` = computed as `CASE "ISALLOWUPDATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `AD_CLIENT_ID`, `AD_IMPORTTEMPLATEACCESS_ID`, `AD_IMPORTTEMPLATEACCESS_UU`, `AD_IMPORTTEMPLATE_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1753 | `silver_ADEMPIERE.AD_IMPORTTEMPLATEACCESS` has one row per `AD_IMPORTTEMPLATEACCESS_ID`. | unique: not run |
| CON-2708 | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2709 | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS`.`AD_IMPORTTEMPLATE_ID` references ADEMPIERE__AD_IMPORTTEMPLATE."AD_IMPORTTEMPLATE_ID". | relationships → ADEMPIERE__AD_IMPORTTEMPLATE."AD_IMPORTTEMPLATE_ID": not run |
| CON-2710 | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2711 | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-2712 | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2713 | `ADEMPIERE__AD_IMPORTTEMPLATEACCESS`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-907 | `silver_ADEMPIERE.AD_IMPORTTEMPLATEACCESS`: `AD_IMPORTTEMPLATEACCESS_ID`, `CREATED`, `UPDATED` never NULL. | not_null (3 columns): not run 3 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_IMPORTTEMPLATEACCESS_ID; rows deleted in the source (tombstones).
- 10 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_IMPORTTEMPLATEACCESS` — [model page](../../target/silver/tables/adempiere__ad_importtemplateaccess.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_importtemplateaccess-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
