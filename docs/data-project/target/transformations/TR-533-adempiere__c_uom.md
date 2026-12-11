---
title: "TR-533 ADEMPIERE__C_UOM"
order: 932
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e34857
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-533 ADEMPIERE__C_UOM

|  |  |
|---|---|
| ID | TR-533 |
| Input | `bronze_idem_ADEMPIERE.C_UOM` (from [ADEMPIERE.C_UOM](../../source/tables/adempiere.c_uom.md)) |
| Output | `silver_ADEMPIERE.C_UOM` — [model page](../../target/silver/tables/adempiere__c_uom.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_UOM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_UOM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_UOM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_UOM_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `UPDATED`, `CREATEDBY`, `UPDATEDBY`, `X12DE355`, `UOMSYMBOL`, `NAME`, `DESCRIPTION`, `STDPRECISION` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-342 | `ADEMPIERE__C_UOM`.`UOMTYPE`: accepted_values ['AN', 'AR', 'CU', 'DE', 'DS', 'DV', 'EN', 'FO', 'FR', 'KI', 'LE', 'OT', 'PO', 'PR', 'TE', 'TM', 'TO', 'VD', 'VE', 'VL', 'WE'] (from application code). | accepted_values ['AN', 'AR', 'CU', 'DE', 'DS', 'DV', 'EN', 'FO', 'FR', 'KI', 'LE', 'OT', 'PO', 'PR', 'TE', 'TM', 'TO', 'VD', 'VE', 'VL', 'WE']: not run |
| CON-1385 | `silver_ADEMPIERE.C_UOM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `COSTINGPRECISION`, `CREATED`, `CREATEDBY`, `C_UOM_ID`, `ISACTIVE`, `ISDEFAULT`, `NAME`, `STDPRECISION`, `UPDATED`, `UPDATEDBY`, `X12DE355` never NULL. | not_null (13 columns): not run 13 |
| CON-2229 | `silver_ADEMPIERE.C_UOM` has one row per `C_UOM_ID`. | unique: not run |
| CON-4595 | `ADEMPIERE__C_UOM`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4596 | `ADEMPIERE__C_UOM`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_UOM_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_UOM` — [model page](../../target/silver/tables/adempiere__c_uom.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_uom-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
