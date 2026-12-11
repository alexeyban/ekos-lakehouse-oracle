---
title: "TR-803 ADEMPIERE__R_REQUESTTYPE"
order: 1202
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b59eda
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-803 ADEMPIERE__R_REQUESTTYPE

|  |  |
|---|---|
| ID | TR-803 |
| Input | `bronze_idem_ADEMPIERE.R_REQUESTTYPE` (from [ADEMPIERE.R_REQUESTTYPE](../../source/tables/adempiere.r_requesttype.md)) |
| Output | `silver_ADEMPIERE.R_REQUESTTYPE` — [model page](../../target/silver/tables/adempiere__r_requesttype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_REQUESTTYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_REQUESTTYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_REQUESTTYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISEMAILWHENOVERDUE` = computed as `CASE "ISEMAILWHENOVERDUE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISEMAILWHENDUE` = computed as `CASE "ISEMAILWHENDUE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISINVOICED` = computed as `CASE "ISINVOICED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISAUTOCHANGEREQUEST` = computed as `CASE "ISAUTOCHANGEREQUEST" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISCONFIDENTIALINFO` = computed as `CASE "ISCONFIDENTIALINFO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISINDEXED` = computed as `CASE "ISINDEXED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
19. (result) Pass through `R_REQUESTTYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `DUEDATETOLERANCE`, `AUTODUEDATEDAYS`, `CONFIDENTIALTYPE` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-525 | `ADEMPIERE__R_REQUESTTYPE`.`CONFIDENTIALTYPE`: accepted_values ['A', 'C', 'I', 'P'] (from application code). | accepted_values ['A', 'C', 'I', 'P']: not run |
| CON-1653 | `silver_ADEMPIERE.R_REQUESTTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONFIDENTIALTYPE`, `CREATED`, `CREATEDBY`, `DUEDATETOLERANCE`, `ISACTIVE`, `ISAUTOCHANGEREQUEST`, `ISCONFIDENTIALINFO`, `ISDEFAULT`, `ISEMAILWHENDUE`, `ISEMAILWHENOVERDUE`, `ISINDEXED`, `ISSELFSERVICE`, `NAME`, `R_REQUESTTYPE_ID`, `R_STATUSCATEGORY_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-2496 | `silver_ADEMPIERE.R_REQUESTTYPE` has one row per `R_REQUESTTYPE_ID`. | unique: not run |
| CON-5821 | `ADEMPIERE__R_REQUESTTYPE`.`R_STATUSCATEGORY_ID` references ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID". | relationships → ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_REQUESTTYPE_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.R_REQUESTTYPE` — [model page](../../target/silver/tables/adempiere__r_requesttype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__r_requesttype-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
