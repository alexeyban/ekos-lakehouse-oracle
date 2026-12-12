---
title: "TR-678 ADEMPIERE__M_PRODUCTIONLINEMA"
order: 1077
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.8d90cc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-678 ADEMPIERE__M_PRODUCTIONLINEMA

How `silver_ADEMPIERE.M_PRODUCTIONLINEMA` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-678 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCTIONLINEMA` (from [ADEMPIERE.M_PRODUCTIONLINEMA](../../source/data-model/m/m_productionlinema.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCTIONLINEMA` — [model page](../../target/silver/tables/adempiere__m_productionlinema.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCTIONLINEMA`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRODUCTIONLINE_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `DATEMATERIALPOLICY` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRODUCTIONLINE_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `DATEMATERIALPOLICY` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_PRODUCTIONLINE_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `MOVEMENTQTY`, `M_PRODUCTIONLINEMA_UU`, `DATEMATERIALPOLICY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2069 | `silver_ADEMPIERE.M_PRODUCTIONLINEMA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DATEMATERIALPOLICY`, `ISACTIVE`, `MOVEMENTQTY`, `M_ATTRIBUTESETINSTANCE_ID`, `M_PRODUCTIONLINE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2912 | `silver_ADEMPIERE.M_PRODUCTIONLINEMA` has one row per `M_PRODUCTIONLINE_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `DATEMATERIALPOLICY`. | unique combination (M_PRODUCTIONLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY): not run |
| CON-5790 | `ADEMPIERE__M_PRODUCTIONLINEMA`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5791 | `ADEMPIERE__M_PRODUCTIONLINEMA`.`M_PRODUCTIONLINE_ID` references ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID". | relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRODUCTIONLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PRODUCTIONLINEMA` — [model page](../../target/silver/tables/adempiere__m_productionlinema.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_productionlinema-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
