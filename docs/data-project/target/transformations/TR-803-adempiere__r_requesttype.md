---
title: "TR-803 ADEMPIERE__R_REQUESTTYPE"
order: 1202
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a73c84
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-803 ADEMPIERE__R_REQUESTTYPE

How `silver_ADEMPIERE.R_REQUESTTYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-803 |
| Input | `bronze_idem_ADEMPIERE.R_REQUESTTYPE` (from [ADEMPIERE.R_REQUESTTYPE](../../source/data-model/r/r_requesttype.md)) |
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
9. 9 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISDEFAULT`, `ISSELFSERVICE`, `ISEMAILWHENOVERDUE`, `ISEMAILWHENDUE`, `ISINVOICED`, `ISAUTOCHANGEREQUEST`, `ISCONFIDENTIALINFO`, `ISINDEXED`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `R_REQUESTTYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `DUEDATETOLERANCE`, `AUTODUEDATEDAYS`, `CONFIDENTIALTYPE` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2194 | `silver_ADEMPIERE.R_REQUESTTYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CONFIDENTIALTYPE`, `CREATED`, `CREATEDBY`, `DUEDATETOLERANCE`, `ISACTIVE`, `ISAUTOCHANGEREQUEST`, `ISCONFIDENTIALINFO`, `ISDEFAULT`, `ISEMAILWHENDUE`, `ISEMAILWHENOVERDUE`, `ISINDEXED`, `ISSELFSERVICE`, `NAME`, `R_REQUESTTYPE_ID`, `R_STATUSCATEGORY_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-3037 | `silver_ADEMPIERE.R_REQUESTTYPE` has one row per `R_REQUESTTYPE_ID`. | unique: not run |
| CON-525 | `ADEMPIERE__R_REQUESTTYPE`.`CONFIDENTIALTYPE`: accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information (from application code). | accepted values `A` Public Information, `C` Partner Confidential, `I` Internal, `P` Private Information: not run |
| CON-6362 | `ADEMPIERE__R_REQUESTTYPE`.`R_STATUSCATEGORY_ID` references ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID". | relationships → ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_REQUESTTYPE_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.R_REQUESTTYPE` — [model page](../../target/silver/tables/adempiere__r_requesttype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__r_requesttype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
