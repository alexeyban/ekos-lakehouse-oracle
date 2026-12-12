---
title: "TR-821 ADEMPIERE__S_TRAINING_CLASS"
order: 1220
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e39978
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-821 ADEMPIERE__S_TRAINING_CLASS

How `silver_ADEMPIERE.S_TRAINING_CLASS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-821 |
| Input | `bronze_idem_ADEMPIERE.S_TRAINING_CLASS` (from [ADEMPIERE.S_TRAINING_CLASS](../../source/data-model/s/s_training_class.md)) |
| Output | `silver_ADEMPIERE.S_TRAINING_CLASS` — [model page](../../target/silver/tables/adempiere__s_training_class.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.S_TRAINING_CLASS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `S_TRAINING_CLASS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `S_TRAINING_CLASS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `S_TRAINING_CLASS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `S_TRAINING_ID`, `M_PRODUCT_ID`, `STARTDATE`, `ENDDATE`, `S_TRAINING_CLASS_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2212 | `silver_ADEMPIERE.S_TRAINING_CLASS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ENDDATE`, `ISACTIVE`, `M_PRODUCT_ID`, `STARTDATE`, `S_TRAINING_CLASS_ID`, `S_TRAINING_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-3055 | `silver_ADEMPIERE.S_TRAINING_CLASS` has one row per `S_TRAINING_CLASS_ID`. | unique: not run |
| CON-6403 | `ADEMPIERE__S_TRAINING_CLASS`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-6404 | `ADEMPIERE__S_TRAINING_CLASS`.`S_TRAINING_ID` references ADEMPIERE__S_TRAINING."S_TRAINING_ID". | relationships → ADEMPIERE__S_TRAINING."S_TRAINING_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each S_TRAINING_CLASS_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.S_TRAINING_CLASS` — [model page](../../target/silver/tables/adempiere__s_training_class.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__s_training_class-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
