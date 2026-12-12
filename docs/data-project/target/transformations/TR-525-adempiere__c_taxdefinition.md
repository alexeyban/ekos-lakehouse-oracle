---
title: "TR-525 ADEMPIERE__C_TAXDEFINITION"
order: 924
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6d4738
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-525 ADEMPIERE__C_TAXDEFINITION

How `silver_ADEMPIERE.C_TAXDEFINITION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-525 |
| Input | `bronze_idem_ADEMPIERE.C_TAXDEFINITION` (from [ADEMPIERE.C_TAXDEFINITION](../../source/data-model/c/c_taxdefinition.md)) |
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
| CON-1918 | `silver_ADEMPIERE.C_TAXDEFINITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAXDEFINITION_ID`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (10 columns): not run 10 |
| CON-2762 | `silver_ADEMPIERE.C_TAXDEFINITION` has one row per `C_TAXDEFINITION_ID`. | unique: not run |

- **10 foreign key rules** of one kind, like `ADEMPIERE__C_TAXDEFINITION`.`AD_ORGTYPE_ID` references ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID" on `AD_ORGTYPE_ID`, `C_BPARTNER_ID`, `C_BP_GROUP_ID`, `C_TAXBASE_ID`, `C_TAXCATEGORY_ID`, `C_TAXGROUP_ID`, `C_TAXTYPE_ID`, `C_TAX_ID`, `M_PRODUCT_CATEGORY_ID`, `M_PRODUCT_ID` (CON-5107 to CON-5116; tests: not run 10).

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_TAXDEFINITION_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_TAXDEFINITION` — [model page](../../target/silver/tables/adempiere__c_taxdefinition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_taxdefinition-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
