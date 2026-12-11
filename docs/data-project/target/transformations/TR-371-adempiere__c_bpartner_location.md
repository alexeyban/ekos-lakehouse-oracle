---
title: "TR-371 ADEMPIERE__C_BPARTNER_LOCATION"
order: 770
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.58c08f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-371 ADEMPIERE__C_BPARTNER_LOCATION

|  |  |
|---|---|
| ID | TR-371 |
| Input | `bronze_idem_ADEMPIERE.C_BPARTNER_LOCATION` (from [ADEMPIERE.C_BPARTNER_LOCATION](../../source/tables/adempiere.c_bpartner_location.md)) |
| Output | `silver_ADEMPIERE.C_BPARTNER_LOCATION` — [model page](../../target/silver/tables/adempiere__c_bpartner_location.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_BPARTNER_LOCATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_BPARTNER_LOCATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_BPARTNER_LOCATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISBILLTO` = computed as `CASE "ISBILLTO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSHIPTO` = computed as `CASE "ISSHIPTO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISPAYFROM` = computed as `CASE "ISPAYFROM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISREMITTO` = computed as `CASE "ISREMITTO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISPRESERVECUSTOMNAME` = computed as `CASE "ISPRESERVECUSTOMNAME" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
16. (result) Pass through `C_BPARTNER_LOCATION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `PHONE`, `PHONE2`, `FAX`, `ISDN` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1223 | `silver_ADEMPIERE.C_BPARTNER_LOCATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `ISACTIVE`, `ISBILLTO`, `ISPAYFROM`, `ISPRESERVECUSTOMNAME`, `ISREMITTO`, `ISSHIPTO`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2067 | `silver_ADEMPIERE.C_BPARTNER_LOCATION` has one row per `C_BPARTNER_LOCATION_ID`. | unique: not run |
| CON-3890 | `ADEMPIERE__C_BPARTNER_LOCATION`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3891 | `ADEMPIERE__C_BPARTNER_LOCATION`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3892 | `ADEMPIERE__C_BPARTNER_LOCATION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3893 | `ADEMPIERE__C_BPARTNER_LOCATION`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-3894 | `ADEMPIERE__C_BPARTNER_LOCATION`.`C_SALESREGION_ID` references ADEMPIERE__C_SALESREGION."C_SALESREGION_ID". | relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_BPARTNER_LOCATION_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_BPARTNER_LOCATION` — [model page](../../target/silver/tables/adempiere__c_bpartner_location.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_bpartner_location-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
