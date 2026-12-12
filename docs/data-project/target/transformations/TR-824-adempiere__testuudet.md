---
title: "TR-824 ADEMPIERE__TESTUUDET"
order: 1223
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.33c025
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-824 ADEMPIERE__TESTUUDET

How `silver_ADEMPIERE.TESTUUDET` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-824 |
| Input | `bronze_idem_ADEMPIERE.TESTUUDET` (from [ADEMPIERE.TESTUUDET](../../source/data-model/other/testuudet.md)) |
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
| CON-2215 | `silver_ADEMPIERE.TESTUUDET`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `TESTUUDET_UU`, `TESTUU_UU`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-3058 | `silver_ADEMPIERE.TESTUUDET` has one row per `TESTUUDET_UU`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__TESTUUDET`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `ALTTESTUU_UU`, `CREATEDBY`, `TESTUU_UU`, `UPDATEDBY` (CON-6411 to CON-6416; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each TESTUUDET_UU; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.TESTUUDET` — [model page](../../target/silver/tables/adempiere__testuudet.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__testuudet-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
