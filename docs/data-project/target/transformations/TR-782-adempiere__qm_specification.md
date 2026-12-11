---
title: "TR-782 ADEMPIERE__QM_SPECIFICATION"
order: 1181
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b07e71
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-782 ADEMPIERE__QM_SPECIFICATION

|  |  |
|---|---|
| ID | TR-782 |
| Input | `bronze_idem_ADEMPIERE.QM_SPECIFICATION` (from [ADEMPIERE.QM_SPECIFICATION](../../source/tables/adempiere.qm_specification.md)) |
| Output | `silver_ADEMPIERE.QM_SPECIFICATION` — [model page](../../target/silver/tables/adempiere__qm_specification.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.QM_SPECIFICATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `QM_SPECIFICATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `QM_SPECIFICATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `QM_SPECIFICATION_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `M_PRODUCT_ID`, `PP_PRODUCT_BOM_ID`, `AD_WORKFLOW_ID` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1632 | `silver_ADEMPIERE.QM_SPECIFICATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_ATTRIBUTESET_ID`, `M_PRODUCT_ID`, `QM_SPECIFICATION_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2475 | `silver_ADEMPIERE.QM_SPECIFICATION` has one row per `QM_SPECIFICATION_ID`. | unique: not run |
| CON-5740 | `ADEMPIERE__QM_SPECIFICATION`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-5741 | `ADEMPIERE__QM_SPECIFICATION`.`M_ATTRIBUTESET_ID` references ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID". | relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID": not run |
| CON-5742 | `ADEMPIERE__QM_SPECIFICATION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-5743 | `ADEMPIERE__QM_SPECIFICATION`.`PP_PRODUCT_BOM_ID` references ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID". | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each QM_SPECIFICATION_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.QM_SPECIFICATION` — [model page](../../target/silver/tables/adempiere__qm_specification.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__qm_specification-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
