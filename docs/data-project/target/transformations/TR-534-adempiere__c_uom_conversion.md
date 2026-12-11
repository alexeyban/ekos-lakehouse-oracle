---
title: "TR-534 ADEMPIERE__C_UOM_CONVERSION"
order: 933
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b84851
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-534 ADEMPIERE__C_UOM_CONVERSION

|  |  |
|---|---|
| ID | TR-534 |
| Input | `bronze_idem_ADEMPIERE.C_UOM_CONVERSION` (from [ADEMPIERE.C_UOM_CONVERSION](../../source/tables/adempiere.c_uom_conversion.md)) |
| Output | `silver_ADEMPIERE.C_UOM_CONVERSION` — [model page](../../target/silver/tables/adempiere__c_uom_conversion.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_UOM_CONVERSION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_UOM_CONVERSION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_UOM_CONVERSION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_UOM_CONVERSION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_UOM_ID`, `C_UOM_TO_ID`, `MULTIPLYRATE`, `DIVIDERATE`, `M_PRODUCT_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1386 | `silver_ADEMPIERE.C_UOM_CONVERSION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_UOM_CONVERSION_ID`, `C_UOM_ID`, `C_UOM_TO_ID`, `DIVIDERATE`, `ISACTIVE`, `MULTIPLYRATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2230 | `silver_ADEMPIERE.C_UOM_CONVERSION` has one row per `C_UOM_CONVERSION_ID`. | unique: not run |
| CON-4597 | `ADEMPIERE__C_UOM_CONVERSION`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4598 | `ADEMPIERE__C_UOM_CONVERSION`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4599 | `ADEMPIERE__C_UOM_CONVERSION`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-4600 | `ADEMPIERE__C_UOM_CONVERSION`.`C_UOM_TO_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-4601 | `ADEMPIERE__C_UOM_CONVERSION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_UOM_CONVERSION_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_UOM_CONVERSION` — [model page](../../target/silver/tables/adempiere__c_uom_conversion.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_uom_conversion-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
