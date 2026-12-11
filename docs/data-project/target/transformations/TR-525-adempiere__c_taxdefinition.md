---
title: "TR-525 ADEMPIERE__C_TAXDEFINITION"
order: 924
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.10b087
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-525 ADEMPIERE__C_TAXDEFINITION

|  |  |
|---|---|
| ID | TR-525 |
| Input | `bronze_idem_ADEMPIERE.C_TAXDEFINITION` (from [ADEMPIERE.C_TAXDEFINITION](../../source/tables/adempiere.c_taxdefinition.md)) |
| Output | `silver_ADEMPIERE.C_TAXDEFINITION` — [model page](../../target/silver/tables/adempiere__c_taxdefinition.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_TAXDEFINITION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_TAXDEFINITION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_TAXDEFINITION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISINVOICED` = computed as `CASE "ISINVOICED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `VALIDFROM`, `VALIDTO`, `NAME`, `C_BP_GROUP_ID`, `C_BPARTNER_ID`, `C_TAXBASE_ID`, `C_TAXCATEGORY_ID`, `C_TAXDEFINITION_ID`, `C_TAXGROUP_ID`, `C_TAXTYPE_ID`, `C_TAX_ID`, `CREATED` and 15 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1377 | `silver_ADEMPIERE.C_TAXDEFINITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAXDEFINITION_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (10 columns): not run 10 |
| CON-2221 | `silver_ADEMPIERE.C_TAXDEFINITION` has one row per `C_TAXDEFINITION_ID`. | unique: not run |
| CON-4566 | `ADEMPIERE__C_TAXDEFINITION`.`AD_ORGTYPE_ID` references ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID". | relationships → ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID": not run |
| CON-4567 | `ADEMPIERE__C_TAXDEFINITION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4568 | `ADEMPIERE__C_TAXDEFINITION`.`C_BP_GROUP_ID` references ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID". | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID": not run |
| CON-4569 | `ADEMPIERE__C_TAXDEFINITION`.`C_TAXBASE_ID` references ADEMPIERE__C_TAXBASE."C_TAXBASE_ID". | relationships → ADEMPIERE__C_TAXBASE."C_TAXBASE_ID": not run |
| CON-4570 | `ADEMPIERE__C_TAXDEFINITION`.`C_TAXCATEGORY_ID` references ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID". | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID": not run |
| CON-4571 | `ADEMPIERE__C_TAXDEFINITION`.`C_TAXGROUP_ID` references ADEMPIERE__C_TAXGROUP."C_TAXGROUP_ID". | relationships → ADEMPIERE__C_TAXGROUP."C_TAXGROUP_ID": not run |
| CON-4572 | `ADEMPIERE__C_TAXDEFINITION`.`C_TAXTYPE_ID` references ADEMPIERE__C_TAXTYPE."C_TAXTYPE_ID". | relationships → ADEMPIERE__C_TAXTYPE."C_TAXTYPE_ID": not run |
| CON-4573 | `ADEMPIERE__C_TAXDEFINITION`.`C_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |
| CON-4574 | `ADEMPIERE__C_TAXDEFINITION`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |
| CON-4575 | `ADEMPIERE__C_TAXDEFINITION`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_TAXDEFINITION_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_TAXDEFINITION` — [model page](../../target/silver/tables/adempiere__c_taxdefinition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_taxdefinition-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
