---
title: "TR-453 ADEMPIERE__C_ORDER"
order: 852
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0b8772
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-453 ADEMPIERE__C_ORDER

|  |  |
|---|---|
| ID | TR-453 |
| Input | `bronze_idem_ADEMPIERE.C_ORDER` (from [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md)) |
| Output | `silver_ADEMPIERE.C_ORDER` — [model page](../../target/silver/tables/adempiere__c_order.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ORDER`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISAPPROVED` = computed as `CASE "ISAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISCREDITAPPROVED` = computed as `CASE "ISCREDITAPPROVED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDELIVERED` = computed as `CASE "ISDELIVERED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISINVOICED` = computed as `CASE "ISINVOICED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISTRANSFERRED` = computed as `CASE "ISTRANSFERRED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISSELECTED` = computed as `CASE "ISSELECTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISDISCOUNTPRINTED` = computed as `CASE "ISDISCOUNTPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISTAXINCLUDED` = computed as `CASE "ISTAXINCLUDED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `SENDEMAIL` = computed as `CASE "SENDEMAIL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISDROPSHIP` = computed as `CASE "ISDROPSHIP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISPAYSCHEDULEVALID` = computed as `CASE "ISPAYSCHEDULEVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `ISPRIVILEDGEDRATE` = computed as `CASE "ISPRIVILEDGEDRATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
24. (result) Pass through `C_ORDER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DOCSTATUS`, `DOCACTION`, `C_DOCTYPE_ID`, `C_DOCTYPETARGET_ID` and 61 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-289 | `ADEMPIERE__C_ORDER`.`DELIVERYRULE`: accepted_values ['A', 'F', 'L', 'M', 'O', 'R'] (from application code). | accepted_values ['A', 'F', 'L', 'M', 'O', 'R']: not run |
| BR-290 | `ADEMPIERE__C_ORDER`.`DELIVERYVIARULE`: accepted_values ['D', 'P', 'S'] (from application code). | accepted_values ['D', 'P', 'S']: not run |
| BR-291 | `ADEMPIERE__C_ORDER`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-292 | `ADEMPIERE__C_ORDER`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-293 | `ADEMPIERE__C_ORDER`.`FREIGHTCOSTRULE`: accepted_values ['C', 'F', 'I', 'L', 'U'] (from application code). | accepted_values ['C', 'F', 'I', 'L', 'U']: not run |
| BR-294 | `ADEMPIERE__C_ORDER`.`INVOICERULE`: accepted_values ['D', 'I', 'O', 'S'] (from application code). | accepted_values ['D', 'I', 'O', 'S']: not run |
| BR-295 | `ADEMPIERE__C_ORDER`.`PAYMENTRULE`: accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] (from application code). | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T']: not run |
| BR-296 | `ADEMPIERE__C_ORDER`.`PRIORITYRULE`: accepted_values ['1', '3', '5', '7', '9'] (from application code). | accepted_values ['1', '3', '5', '7', '9']: not run |
| CON-1305 | `silver_ADEMPIERE.C_ORDER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_ORDER_ID`, `C_PAYMENTTERM_ID`, `DATEACCT`, `DATEORDERED`, `DELIVERYRULE`, `DELIVERYVIARULE`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `FREIGHTCOSTRULE`, `GRANDTOTAL`, `INVOICERULE`, `ISACTIVE`, `ISAPPROVED`, `ISCREDITAPPROVED`, `ISDELIVERED`, `ISDISCOUNTPRINTED`, `ISDROPSHIP`, `ISINVOICED`, `ISPAYSCHEDULEVALID`, `ISPRINTED`, `ISPRIVILEDGEDRATE`, `ISSELECTED`, `ISSELFSERVICE`, `ISSOTRX`, `ISTAXINCLUDED`, `ISTRANSFERRED`, `M_PRICELIST_ID`, `M_WAREHOUSE_ID`, `PAYMENTRULE`, `POSTED`, `PRIORITYRULE`, `PROCESSED`, `SENDEMAIL`, `TOTALLINES`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (46 columns): not run 46 |
| CON-2149 | `silver_ADEMPIERE.C_ORDER` has one row per `C_ORDER_ID`. | unique: not run |
| CON-4240 | `ADEMPIERE__C_ORDER`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4241 | `ADEMPIERE__C_ORDER`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4242 | `ADEMPIERE__C_ORDER`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4243 | `ADEMPIERE__C_ORDER`.`BILL_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4244 | `ADEMPIERE__C_ORDER`.`BILL_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4245 | `ADEMPIERE__C_ORDER`.`BILL_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4246 | `ADEMPIERE__C_ORDER`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4247 | `ADEMPIERE__C_ORDER`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4248 | `ADEMPIERE__C_ORDER`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4249 | `ADEMPIERE__C_ORDER`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4250 | `ADEMPIERE__C_ORDER`.`C_CASHLINE_ID` references ADEMPIERE__C_CASHLINE."C_CASHLINE_ID". | relationships → ADEMPIERE__C_CASHLINE."C_CASHLINE_ID": not run |
| CON-4251 | `ADEMPIERE__C_ORDER`.`C_CASHPLANLINE_ID` references ADEMPIERE__C_CASHPLANLINE."C_CASHPLANLINE_ID". | relationships → ADEMPIERE__C_CASHPLANLINE."C_CASHPLANLINE_ID": not run |
| CON-4252 | `ADEMPIERE__C_ORDER`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-4253 | `ADEMPIERE__C_ORDER`.`C_CONVERSIONTYPE_ID` references ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID". | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID": not run |
| CON-4254 | `ADEMPIERE__C_ORDER`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4255 | `ADEMPIERE__C_ORDER`.`C_DOCTYPETARGET_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4256 | `ADEMPIERE__C_ORDER`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4257 | `ADEMPIERE__C_ORDER`.`C_OPPORTUNITY_ID` references ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID". | relationships → ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID": not run |
| CON-4258 | `ADEMPIERE__C_ORDER`.`C_ORDERSOURCE_ID` references ADEMPIERE__C_ORDERSOURCE."C_ORDERSOURCE_ID". | relationships → ADEMPIERE__C_ORDERSOURCE."C_ORDERSOURCE_ID": not run |
| CON-4259 | `ADEMPIERE__C_ORDER`.`C_PAYMENTTERM_ID` references ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID". | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID": not run |
| CON-4260 | `ADEMPIERE__C_ORDER`.`C_PAYMENT_ID` references ADEMPIERE__C_PAYMENT."C_PAYMENT_ID". | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID": not run |
| CON-4261 | `ADEMPIERE__C_ORDER`.`C_POS_ID` references ADEMPIERE__C_POS."C_POS_ID". | relationships → ADEMPIERE__C_POS."C_POS_ID": not run |
| CON-4262 | `ADEMPIERE__C_ORDER`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4263 | `ADEMPIERE__C_ORDER`.`DROPSHIP_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4264 | `ADEMPIERE__C_ORDER`.`DROPSHIP_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4265 | `ADEMPIERE__C_ORDER`.`DROPSHIP_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4266 | `ADEMPIERE__C_ORDER`.`LINK_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4267 | `ADEMPIERE__C_ORDER`.`M_FREIGHTCATEGORY_ID` references ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID". | relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID": not run |
| CON-4268 | `ADEMPIERE__C_ORDER`.`M_PRICELIST_ID` references ADEMPIERE__M_PRICELIST."M_PRICELIST_ID". | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID": not run |
| CON-4269 | `ADEMPIERE__C_ORDER`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |
| CON-4270 | `ADEMPIERE__C_ORDER`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-4271 | `ADEMPIERE__C_ORDER`.`PAY_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-4272 | `ADEMPIERE__C_ORDER`.`PAY_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-4273 | `ADEMPIERE__C_ORDER`.`QUOTATIONORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4274 | `ADEMPIERE__C_ORDER`.`REF_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-4275 | `ADEMPIERE__C_ORDER`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4276 | `ADEMPIERE__C_ORDER`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4277 | `ADEMPIERE__C_ORDER`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 85 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 8 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_ORDER` — [model page](../../target/silver/tables/adempiere__c_order.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_order-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
