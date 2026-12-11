---
title: "TR-436 ADEMPIERE__C_INVOICE"
order: 835
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.742cc5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-436 ADEMPIERE__C_INVOICE

|  |  |
|---|---|
| ID | TR-436 |
| Input | `bronze_idem_ADEMPIERE.C_INVOICE` (from [ADEMPIERE.C_INVOICE](../../source/tables/adempiere.c_invoice.md)) |
| Output | `silver_ADEMPIERE.C_INVOICE` — [model page](../../target/silver/tables/adempiere__c_invoice.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_INVOICE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSFERRED` = computed as `CASE "ISTRANSFERRED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISDISCOUNTPRINTED` = computed as `CASE "ISDISCOUNTPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISTAXINCLUDED` = computed as `CASE "ISTAXINCLUDED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISPAID` = computed as `CASE "ISPAID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `CREATEFROM` = computed as `CASE "CREATEFROM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `GENERATETO` = computed as `CASE "GENERATETO" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `SENDEMAIL` = computed as `CASE "SENDEMAIL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISPAYSCHEDULEVALID` = computed as `CASE "ISPAYSCHEDULEVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISINDISPUTE` = computed as `CASE "ISINDISPUTE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISFIXEDASSETINVOICE` = computed as `CASE "ISFIXEDASSETINVOICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `ISOVERRIDECURRENCYRATE` = computed as `CASE "ISOVERRIDECURRENCYRATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
24. (result) Pass through `C_INVOICE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DOCSTATUS`, `DOCACTION`, `C_DOCTYPE_ID`, `C_DOCTYPETARGET_ID` and 41 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-280 | `ADEMPIERE__C_INVOICE`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-281 | `ADEMPIERE__C_INVOICE`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-282 | `ADEMPIERE__C_INVOICE`.`INVOICECOLLECTIONTYPE`: accepted_values ['C', 'D', 'L', 'U'] (from application code). | accepted_values ['C', 'D', 'L', 'U']: not run |
| BR-283 | `ADEMPIERE__C_INVOICE`.`PAYMENTRULE`: accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] (from application code). | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T']: not run |
| CON-1288 | `silver_ADEMPIERE.C_INVOICE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_INVOICE_ID`, `C_PAYMENTTERM_ID`, `DATEACCT`, `DATEINVOICED`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `GRANDTOTAL`, `ISACTIVE`, `ISAPPROVED`, `ISDISCOUNTPRINTED`, `ISINDISPUTE`, `ISOVERRIDECURRENCYRATE`, `ISPAID`, `ISPAYSCHEDULEVALID`, `ISPRINTED`, `ISSELFSERVICE`, `ISSOTRX`, `ISTAXINCLUDED`, `ISTRANSFERRED`, `M_PRICELIST_ID`, `PAYMENTRULE`, `POSTED`, `PROCESSED`, `SENDEMAIL`, `TOTALLINES`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (37 columns): not run 37 |
| CON-2132 | `silver_ADEMPIERE.C_INVOICE` has one row per `C_INVOICE_ID`. | unique: not run |
| CON-4134 | `ADEMPIERE__C_INVOICE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4135 | `ADEMPIERE__C_INVOICE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4136 | `ADEMPIERE__C_INVOICE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4137 | `ADEMPIERE__C_INVOICE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4138 | `ADEMPIERE__C_INVOICE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4139 | `ADEMPIERE__C_INVOICE`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4140 | `ADEMPIERE__C_INVOICE`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4141 | `ADEMPIERE__C_INVOICE`.`C_CASHLINE_ID` references ADEMPIERE__C_CASHLINE."C_CASHLINE_ID". | relationships → ADEMPIERE__C_CASHLINE."C_CASHLINE_ID": not run |
| CON-4142 | `ADEMPIERE__C_INVOICE`.`C_CASHPLANLINE_ID` references ADEMPIERE__C_CASHPLANLINE."C_CASHPLANLINE_ID". | relationships → ADEMPIERE__C_CASHPLANLINE."C_CASHPLANLINE_ID": not run |
| CON-4143 | `ADEMPIERE__C_INVOICE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-4144 | `ADEMPIERE__C_INVOICE`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID". | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID": not run |
| CON-4145 | `ADEMPIERE__C_INVOICE`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4146 | `ADEMPIERE__C_INVOICE`.`C_DOCTYPETARGET_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4147 | `ADEMPIERE__C_INVOICE`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4148 | `ADEMPIERE__C_INVOICE`.`C_DUNNINGLEVEL_ID` references ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID". | relationships → ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID": not run |
| CON-4149 | `ADEMPIERE__C_INVOICE`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4150 | `ADEMPIERE__C_INVOICE`.`C_PAYMENTTERM_ID` references ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID". | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID": not run |
| CON-4151 | `ADEMPIERE__C_INVOICE`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-4152 | `ADEMPIERE__C_INVOICE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4153 | `ADEMPIERE__C_INVOICE`.`M_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-4154 | `ADEMPIERE__C_INVOICE`.`M_RMA_ID` references ADEMPIERE__M_RMA."M_RMA_ID". | relationships → ADEMPIERE__M_RMA."M_RMA_ID": not run |
| CON-4155 | `ADEMPIERE__C_INVOICE`.`REF_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4156 | `ADEMPIERE__C_INVOICE`.`RELATEDINVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4157 | `ADEMPIERE__C_INVOICE`.`REVERSAL_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4158 | `ADEMPIERE__C_INVOICE`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4159 | `ADEMPIERE__C_INVOICE`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4160 | `ADEMPIERE__C_INVOICE`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 65 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_INVOICE` — [model page](../../target/silver/tables/adempiere__c_invoice.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_invoice-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
