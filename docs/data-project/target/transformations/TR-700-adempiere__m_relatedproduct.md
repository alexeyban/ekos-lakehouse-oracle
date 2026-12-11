---
title: "TR-700 ADEMPIERE__M_RELATEDPRODUCT"
order: 1099
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.872c22
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-700 ADEMPIERE__M_RELATEDPRODUCT

|  |  |
|---|---|
| ID | TR-700 |
| Input | `bronze_idem_ADEMPIERE.M_RELATEDPRODUCT` (from [ADEMPIERE.M_RELATEDPRODUCT](../../source/tables/adempiere.m_relatedproduct.md)) |
| Output | `silver_ADEMPIERE.M_RELATEDPRODUCT` — [model page](../../target/silver/tables/adempiere__m_relatedproduct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_RELATEDPRODUCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRODUCT_ID`, `RELATEDPRODUCT_ID`, `RELATEDPRODUCTTYPE` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRODUCT_ID`, `RELATEDPRODUCT_ID`, `RELATEDPRODUCTTYPE` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_PRODUCT_ID`, `RELATEDPRODUCT_ID`, `RELATEDPRODUCTTYPE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `M_RELATEDPRODUCT_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-427 | `ADEMPIERE__M_RELATEDPRODUCT`.`RELATEDPRODUCTTYPE`: accepted_values ['A', 'P', 'S'] (from application code). | accepted_values ['A', 'P', 'S']: not run |
| CON-1550 | `silver_ADEMPIERE.M_RELATEDPRODUCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_PRODUCT_ID`, `NAME`, `RELATEDPRODUCTTYPE`, `RELATEDPRODUCT_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2393 | `silver_ADEMPIERE.M_RELATEDPRODUCT` has one row per `M_PRODUCT_ID`, `RELATEDPRODUCT_ID`, `RELATEDPRODUCTTYPE`. | unique combination (M_PRODUCT_ID, RELATEDPRODUCT_ID, RELATEDPRODUCTTYPE): not run |
| CON-5352 | `ADEMPIERE__M_RELATEDPRODUCT`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5353 | `ADEMPIERE__M_RELATEDPRODUCT`.`RELATEDPRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRODUCT_ID, RELATEDPRODUCT_ID, RELATEDPRODUCTTYPE; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_RELATEDPRODUCT` — [model page](../../target/silver/tables/adempiere__m_relatedproduct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_relatedproduct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
