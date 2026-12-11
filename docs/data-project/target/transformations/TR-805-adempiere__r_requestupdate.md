---
title: "TR-805 ADEMPIERE__R_REQUESTUPDATE"
order: 1204
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.02a285
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-805 ADEMPIERE__R_REQUESTUPDATE

|  |  |
|---|---|
| ID | TR-805 |
| Input | `bronze_idem_ADEMPIERE.R_REQUESTUPDATE` (from [ADEMPIERE.R_REQUESTUPDATE](../../source/tables/adempiere.r_requestupdate.md)) |
| Output | `silver_ADEMPIERE.R_REQUESTUPDATE` — [model page](../../target/silver/tables/adempiere__r_requestupdate.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_REQUESTUPDATE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_REQUESTUPDATE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_REQUESTUPDATE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `R_REQUESTUPDATE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `R_REQUEST_ID`, `CONFIDENTIALTYPEENTRY`, `STARTTIME`, `ENDTIME`, `QTYSPENT` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-526 | `ADEMPIERE__R_REQUESTUPDATE`.`CONFIDENTIALTYPEENTRY`: accepted_values ['A', 'C', 'I', 'P'] (from application code). | accepted_values ['A', 'C', 'I', 'P']: not run |
| CON-1655 | `silver_ADEMPIERE.R_REQUESTUPDATE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONFIDENTIALTYPEENTRY`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `R_REQUESTUPDATE_ID`, `R_REQUEST_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2498 | `silver_ADEMPIERE.R_REQUESTUPDATE` has one row per `R_REQUESTUPDATE_ID`. | unique: not run |
| CON-5824 | `ADEMPIERE__R_REQUESTUPDATE`.`M_PRODUCTSPENT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5825 | `ADEMPIERE__R_REQUESTUPDATE`.`R_REQUEST_ID` references ADEMPIERE__R_REQUEST."R_REQUEST_ID". | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_REQUESTUPDATE_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.R_REQUESTUPDATE` — [model page](../../target/silver/tables/adempiere__r_requestupdate.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__r_requestupdate-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
