---
title: "TR-059 ADEMPIERE__AD_INFORELATED"
order: 458
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.534ebc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-059 ADEMPIERE__AD_INFORELATED

|  |  |
|---|---|
| ID | TR-059 |
| Input | `bronze_idem_ADEMPIERE.AD_INFORELATED` (from [ADEMPIERE.AD_INFORELATED](../../source/tables/adempiere.ad_inforelated.md)) |
| Output | `silver_ADEMPIERE.AD_INFORELATED` — [model page](../../target/silver/tables/adempiere__ad_inforelated.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_INFORELATED`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_INFORELATED_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_INFORELATED_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_INFORELATED_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_INFOWINDOW_ID`, `SEQNO` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1758 | `silver_ADEMPIERE.AD_INFORELATED` has one row per `AD_INFORELATED_ID`. | unique: not run |
| CON-2730 | `ADEMPIERE__AD_INFORELATED`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-2731 | `ADEMPIERE__AD_INFORELATED`.`AD_INFOWINDOW_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-2732 | `ADEMPIERE__AD_INFORELATED`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-2733 | `ADEMPIERE__AD_INFORELATED`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-2734 | `ADEMPIERE__AD_INFORELATED`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-2735 | `ADEMPIERE__AD_INFORELATED`.`PARENTRELATEDCOLUMN_ID` references ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID". | relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID": not run |
| CON-2736 | `ADEMPIERE__AD_INFORELATED`.`RELATEDCOLUMN_ID` references ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID". | relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID": not run |
| CON-2737 | `ADEMPIERE__AD_INFORELATED`.`RELATEDINFO_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-2738 | `ADEMPIERE__AD_INFORELATED`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-912 | `silver_ADEMPIERE.AD_INFORELATED`: `AD_CLIENT_ID`, `AD_INFORELATED_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `RELATEDCOLUMN_ID`, `RELATEDINFO_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_INFORELATED_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_INFORELATED` — [model page](../../target/silver/tables/adempiere__ad_inforelated.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_inforelated-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
