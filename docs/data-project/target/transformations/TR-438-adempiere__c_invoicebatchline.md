---
title: "TR-438 ADEMPIERE__C_INVOICEBATCHLINE"
order: 837
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b06438
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-438 ADEMPIERE__C_INVOICEBATCHLINE

How `silver_ADEMPIERE.C_INVOICEBATCHLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-438 |
| Input | `bronze_idem_ADEMPIERE.C_INVOICEBATCHLINE` (from [ADEMPIERE.C_INVOICEBATCHLINE](../../source/data-model/c/c_invoicebatchline.md)) |
| Output | `silver_ADEMPIERE.C_INVOICEBATCHLINE` — [model page](../../target/silver/tables/adempiere__c_invoicebatchline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_INVOICEBATCHLINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISTAXINCLUDED` = computed as `CASE "ISTAXINCLUDED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
8. (result) Pass through `C_INVOICEBATCHLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_INVOICEBATCH_ID`, `LINE`, `C_DOCTYPE_ID`, `DOCUMENTNO`, `DATEINVOICED` and 20 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1831 | `silver_ADEMPIERE.C_INVOICEBATCHLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CHARGE_ID`, `C_DOCTYPE_ID`, `C_INVOICEBATCHLINE_ID`, `C_INVOICEBATCH_ID`, `C_TAX_ID`, `DATEACCT`, `DATEINVOICED`, `DOCUMENTNO`, `ISACTIVE`, `ISTAXINCLUDED`, `LINE`, `LINENETAMT`, `LINETOTALAMT`, `PRICEENTERED`, `PROCESSED`, `QTYENTERED`, `TAXAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (25 columns): not run 25 |
| CON-2675 | `silver_ADEMPIERE.C_INVOICEBATCHLINE` has one row per `C_INVOICEBATCHLINE_ID`. | unique: not run |

- **15 foreign key rules** of one kind, like `ADEMPIERE__C_INVOICEBATCHLINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_ORG_ID`, `AD_USER_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CHARGE_ID`, `C_DOCTYPE_ID`, `C_INVOICEBATCH_ID`, `C_INVOICELINE_ID`, `C_INVOICE_ID`, `C_PROJECT_ID`, `C_TAX_ID`, `USER1_ID`, `USER2_ID` (CON-4705 to CON-4719; tests: not run 15).

## Error handling

- No row is dropped by a filter.
- 41 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_INVOICEBATCHLINE` — [model page](../../target/silver/tables/adempiere__c_invoicebatchline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_invoicebatchline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
