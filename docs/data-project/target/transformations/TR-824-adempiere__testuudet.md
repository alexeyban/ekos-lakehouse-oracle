---
title: "TR-824 ADEMPIERE__TESTUUDET"
order: 1223
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.841bff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-824 ADEMPIERE__TESTUUDET

|  |  |
|---|---|
| ID | TR-824 |
| Input | `bronze_idem_ADEMPIERE.TESTUUDET` (from [ADEMPIERE.TESTUUDET](../../source/tables/adempiere.testuudet.md)) |
| Output | `silver_ADEMPIERE.TESTUUDET` — [model page](../../target/silver/tables/adempiere__testuudet.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.TESTUUDET`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `TESTUUDET_UU` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `TESTUUDET_UU` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `ALTTESTUU_UU`, `CREATED`, `CREATEDBY`, `NAME`, `TESTUUDET_UU`, `TESTUU_UU`, `UPDATED`, `UPDATEDBY`, `TESTUU_UUS`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1674 | `silver_ADEMPIERE.TESTUUDET`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `TESTUUDET_UU`, `TESTUU_UU`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2517 | `silver_ADEMPIERE.TESTUUDET` has one row per `TESTUUDET_UU`. | unique: not run |
| CON-5870 | `ADEMPIERE__TESTUUDET`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-5871 | `ADEMPIERE__TESTUUDET`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5872 | `ADEMPIERE__TESTUUDET`.`ALTTESTUU_UU` references ADEMPIERE__TESTUU."TESTUU_UU". | relationships → ADEMPIERE__TESTUU."TESTUU_UU": not run |
| CON-5873 | `ADEMPIERE__TESTUUDET`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5874 | `ADEMPIERE__TESTUUDET`.`TESTUU_UU` references ADEMPIERE__TESTUU."TESTUU_UU". | relationships → ADEMPIERE__TESTUU."TESTUU_UU": not run |
| CON-5875 | `ADEMPIERE__TESTUUDET`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each TESTUUDET_UU; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.TESTUUDET` — [model page](../../target/silver/tables/adempiere__testuudet.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__testuudet-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
