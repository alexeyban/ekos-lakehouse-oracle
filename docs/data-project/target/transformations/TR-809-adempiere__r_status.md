---
title: "TR-809 ADEMPIERE__R_STATUS"
order: 1208
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ade0f8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-809 ADEMPIERE__R_STATUS

|  |  |
|---|---|
| ID | TR-809 |
| Input | `bronze_idem_ADEMPIERE.R_STATUS` (from [ADEMPIERE.R_STATUS](../../source/tables/adempiere.r_status.md)) |
| Output | `silver_ADEMPIERE.R_STATUS` — [model page](../../target/silver/tables/adempiere__r_status.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_STATUS`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISOPEN` = computed as `CASE "ISOPEN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISCLOSED` = computed as `CASE "ISCLOSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISWEBCANUPDATE` = computed as `CASE "ISWEBCANUPDATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISFINALCLOSE` = computed as `CASE "ISFINALCLOSE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `R_STATUS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `VALUE`, `NEXT_STATUS_ID` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1659 | `silver_ADEMPIERE.R_STATUS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCLOSED`, `ISDEFAULT`, `ISFINALCLOSE`, `ISOPEN`, `ISWEBCANUPDATE`, `NAME`, `R_STATUSCATEGORY_ID`, `R_STATUS_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (17 columns): not run 17 |
| CON-2502 | `silver_ADEMPIERE.R_STATUS` has one row per `R_STATUS_ID`. | unique: not run |
| CON-5828 | `ADEMPIERE__R_STATUS`.`NEXT_STATUS_ID` references ADEMPIERE__R_STATUS."R_STATUS_ID". | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID": not run |
| CON-5829 | `ADEMPIERE__R_STATUS`.`R_STATUSCATEGORY_ID` references ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID". | relationships → ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID": not run |
| CON-5830 | `ADEMPIERE__R_STATUS`.`UPDATE_STATUS_ID` references ADEMPIERE__R_STATUS."R_STATUS_ID". | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID": not run |

## Error handling

- No row is dropped by a filter.
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_STATUS` — [model page](../../target/silver/tables/adempiere__r_status.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__r_status-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
