---
title: "TR-438 ADEMPIERE__C_INVOICEBATCHLINE"
order: 837
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.997191
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-438 ADEMPIERE__C_INVOICEBATCHLINE

|  |  |
|---|---|
| ID | TR-438 |
| Input | `bronze_idem_ADEMPIERE.C_INVOICEBATCHLINE` (from [ADEMPIERE.C_INVOICEBATCHLINE](../../source/tables/adempiere.c_invoicebatchline.md)) |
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
| CON-1290 | `silver_ADEMPIERE.C_INVOICEBATCHLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CHARGE_ID`, `C_DOCTYPE_ID`, `C_INVOICEBATCHLINE_ID`, `C_INVOICEBATCH_ID`, `C_TAX_ID`, `DATEACCT`, `DATEINVOICED`, `DOCUMENTNO`, `ISACTIVE`, `ISTAXINCLUDED`, `LINE`, `LINENETAMT`, `LINETOTALAMT`, `PRICEENTERED`, `PROCESSED`, `QTYENTERED`, `TAXAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (25 columns): not run 25 |
| CON-2134 | `silver_ADEMPIERE.C_INVOICEBATCHLINE` has one row per `C_INVOICEBATCHLINE_ID`. | unique: not run |
| CON-4164 | `ADEMPIERE__C_INVOICEBATCHLINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4165 | `ADEMPIERE__C_INVOICEBATCHLINE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4166 | `ADEMPIERE__C_INVOICEBATCHLINE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4167 | `ADEMPIERE__C_INVOICEBATCHLINE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4168 | `ADEMPIERE__C_INVOICEBATCHLINE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4169 | `ADEMPIERE__C_INVOICEBATCHLINE`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4170 | `ADEMPIERE__C_INVOICEBATCHLINE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-4171 | `ADEMPIERE__C_INVOICEBATCHLINE`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4172 | `ADEMPIERE__C_INVOICEBATCHLINE`.`C_INVOICEBATCH_ID` references ADEMPIERE__C_INVOICEBATCH."C_INVOICEBATCH_ID". | relationships → ADEMPIERE__C_INVOICEBATCH."C_INVOICEBATCH_ID": not run |
| CON-4173 | `ADEMPIERE__C_INVOICEBATCHLINE`.`C_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-4174 | `ADEMPIERE__C_INVOICEBATCHLINE`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4175 | `ADEMPIERE__C_INVOICEBATCHLINE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4176 | `ADEMPIERE__C_INVOICEBATCHLINE`.`C_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |
| CON-4177 | `ADEMPIERE__C_INVOICEBATCHLINE`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4178 | `ADEMPIERE__C_INVOICEBATCHLINE`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 41 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_INVOICEBATCHLINE` — [model page](../../target/silver/tables/adempiere__c_invoicebatchline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_invoicebatchline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
