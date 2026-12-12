---
title: "TR-617 ADEMPIERE__M_BOMPRODUCT"
order: 1016
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ee89f1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-617 ADEMPIERE__M_BOMPRODUCT

How `silver_ADEMPIERE.M_BOMPRODUCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-617 |
| Input | `bronze_idem_ADEMPIERE.M_BOMPRODUCT` (from [ADEMPIERE.M_BOMPRODUCT](../../source/data-model/m/m_bomproduct.md)) |
| Output | `silver_ADEMPIERE.M_BOMPRODUCT` — [model page](../../target/silver/tables/adempiere__m_bomproduct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_BOMPRODUCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_BOMPRODUCT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_BOMPRODUCT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPHANTOM` = computed as `CASE "ISPHANTOM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `M_BOMPRODUCT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `LINE`, `M_BOM_ID`, `BOMPRODUCTTYPE`, `M_PRODUCTBOM_ID`, `M_CHANGENOTICE_ID` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2008 | `silver_ADEMPIERE.M_BOMPRODUCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `BOMPRODUCTTYPE`, `BOMQTY`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISPHANTOM`, `LEADTIMEOFFSET`, `LINE`, `M_BOMPRODUCT_ID`, `M_BOM_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2851 | `silver_ADEMPIERE.M_BOMPRODUCT` has one row per `M_BOMPRODUCT_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__M_BOMPRODUCT`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" on `M_ATTRIBUTESETINSTANCE_ID`, `M_BOMALTERNATIVE_ID`, `M_BOM_ID`, `M_CHANGENOTICE_ID`, `M_PRODUCTBOM_ID`, `M_PRODUCTOPERATION_ID` (CON-5488 to CON-5493; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_BOMPRODUCT_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_BOMPRODUCT` — [model page](../../target/silver/tables/adempiere__m_bomproduct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_bomproduct-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
