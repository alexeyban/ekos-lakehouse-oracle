---
title: "TR-199 ADEMPIERE__AD_USERDEF_INFO"
order: 598
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.8a2b26
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-199 ADEMPIERE__AD_USERDEF_INFO

|  |  |
|---|---|
| ID | TR-199 |
| Input | `bronze_idem_ADEMPIERE.AD_USERDEF_INFO` (from [ADEMPIERE.AD_USERDEF_INFO](../../source/tables/adempiere.ad_userdef_info.md)) |
| Output | `silver_ADEMPIERE.AD_USERDEF_INFO` — [model page](../../target/silver/tables/adempiere__ad_userdef_info.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERDEF_INFO`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERDEF_INFO_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERDEF_INFO_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSHOWINDASHBOARD` = computed as `CASE "ISSHOWINDASHBOARD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_USERDEF_INFO_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_ROLE_ID`, `AD_USER_ID`, `AD_INFOWINDOW_ID`, `NAME`, `DESCRIPTION` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1052 | `silver_ADEMPIERE.AD_USERDEF_INFO`: `AD_CLIENT_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_USERDEF_INFO_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-1897 | `silver_ADEMPIERE.AD_USERDEF_INFO` has one row per `AD_USERDEF_INFO_ID`. | unique: not run |
| CON-3208 | `ADEMPIERE__AD_USERDEF_INFO`.`AD_INFOWINDOW_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-3209 | `ADEMPIERE__AD_USERDEF_INFO`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-3210 | `ADEMPIERE__AD_USERDEF_INFO`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3211 | `ADEMPIERE__AD_USERDEF_INFO`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3212 | `ADEMPIERE__AD_USERDEF_INFO`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-3213 | `ADEMPIERE__AD_USERDEF_INFO`.`PO_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERDEF_INFO_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_USERDEF_INFO` — [model page](../../target/silver/tables/adempiere__ad_userdef_info.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_userdef_info-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
