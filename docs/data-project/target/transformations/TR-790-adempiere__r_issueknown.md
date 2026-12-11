---
title: "TR-790 ADEMPIERE__R_ISSUEKNOWN"
order: 1189
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.3c2276
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-790 ADEMPIERE__R_ISSUEKNOWN

|  |  |
|---|---|
| ID | TR-790 |
| Input | `bronze_idem_ADEMPIERE.R_ISSUEKNOWN` (from [ADEMPIERE.R_ISSUEKNOWN](../../source/tables/adempiere.r_issueknown.md)) |
| Output | `silver_ADEMPIERE.R_ISSUEKNOWN` — [model page](../../target/silver/tables/adempiere__r_issueknown.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_ISSUEKNOWN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_ISSUEKNOWN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_ISSUEKNOWN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `R_ISSUEKNOWN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ISSUESUMMARY`, `RELEASENO`, `SOURCECLASSNAME`, `SOURCEMETHODNAME`, `LOGGERNAME` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1640 | `silver_ADEMPIERE.R_ISSUEKNOWN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSUESUMMARY`, `RELEASENO`, `R_ISSUEKNOWN_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2483 | `silver_ADEMPIERE.R_ISSUEKNOWN` has one row per `R_ISSUEKNOWN_ID`. | unique: not run |
| CON-5756 | `ADEMPIERE__R_ISSUEKNOWN`.`R_ISSUERECOMMENDATION_ID` references ADEMPIERE__R_ISSUERECOMMENDATION."R_ISSUERECOMMENDATION_ID". | relationships → ADEMPIERE__R_ISSUERECOMMENDATION."R_ISSUERECOMMENDATION_ID": not run |
| CON-5757 | `ADEMPIERE__R_ISSUEKNOWN`.`R_ISSUESTATUS_ID` references ADEMPIERE__R_ISSUESTATUS."R_ISSUESTATUS_ID". | relationships → ADEMPIERE__R_ISSUESTATUS."R_ISSUESTATUS_ID": not run |
| CON-5758 | `ADEMPIERE__R_ISSUEKNOWN`.`R_REQUEST_ID` references ADEMPIERE__R_REQUEST."R_REQUEST_ID". | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_ISSUEKNOWN_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_ISSUEKNOWN` — [model page](../../target/silver/tables/adempiere__r_issueknown.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__r_issueknown-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
