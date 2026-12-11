---
title: "TR-720 ADEMPIERE__M_SHIPPINGTRANSACTION"
order: 1119
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.185257
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-720 ADEMPIERE__M_SHIPPINGTRANSACTION

|  |  |
|---|---|
| ID | TR-720 |
| Input | `bronze_idem_ADEMPIERE.M_SHIPPINGTRANSACTION` (from [ADEMPIERE.M_SHIPPINGTRANSACTION](../../source/tables/adempiere.m_shippingtransaction.md)) |
| Output | `silver_ADEMPIERE.M_SHIPPINGTRANSACTION` — [model page](../../target/silver/tables/adempiere__m_shippingtransaction.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_SHIPPINGTRANSACTION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_SHIPPINGTRANSACTION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_SHIPPINGTRANSACTION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `CASHONDELIVERY` = computed as `CASE "CASHONDELIVERY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `DELIVERYCONFIRMATION` = computed as `CASE "DELIVERYCONFIRMATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISACCESSIBLE` = computed as `CASE "ISACCESSIBLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISADDEDHANDLING` = computed as `CASE "ISADDEDHANDLING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISCARGOAIRCRAFTONLY` = computed as `CASE "ISCARGOAIRCRAFTONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISDRYICE` = computed as `CASE "ISDRYICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISDUTIABLE` = computed as `CASE "ISDUTIABLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISFUTUREDAYSHIPMENT` = computed as `CASE "ISFUTUREDAYSHIPMENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISHAZMAT` = computed as `CASE "ISHAZMAT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISHOLDATLOCATION` = computed as `CASE "ISHOLDATLOCATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISIGNOREZIPNOTFOUND` = computed as `CASE "ISIGNOREZIPNOTFOUND" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISIGNOREZIPSTATENOTMATCH` = computed as `CASE "ISIGNOREZIPSTATENOTMATCH" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `ISRESIDENTIAL` = computed as `CASE "ISRESIDENTIAL" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) `ISSATURDAYDELIVERY` = computed as `CASE "ISSATURDAYDELIVERY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
24. (result) `ISSATURDAYPICKUP` = computed as `CASE "ISSATURDAYPICKUP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
25. (result) `ISVERBALCONFIRMATION` = computed as `CASE "ISVERBALCONFIRMATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
26. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
27. (result) `ISALTERNATERETURNADDRESS` = computed as `CASE "ISALTERNATERETURNADDRESS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
28. (result) `ISPRIVILEDGEDRATE` = computed as `CASE "ISPRIVILEDGEDRATE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
29. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
30. (result) Pass through `ACTION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `BOXCOUNT`, `C_BP_SHIPPINGACCT_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_ORDER_ID`, `C_UOM_LENGTH_ID`, `C_UOM_WEIGHT_ID`, `CREATED`, `CREATEDBY` and 57 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-436 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`ACTION`: accepted_values ['PS', 'RI', 'VS'] (from application code). | accepted_values ['PS', 'RI', 'VS']: not run |
| BR-437 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`DELIVERYCONFIRMATIONTYPE`: accepted_values ['ADULT', 'DIRECT', 'INDIRECT', 'SERVICE_DEFAULT'] (from application code). | accepted_values ['ADULT', 'DIRECT', 'INDIRECT', 'SERVICE_DEFAULT']: not run |
| BR-438 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`DOTHAZARDCLASSORDIVISION`: accepted_values ['1', '2', '2.1', '2.2', '3', '4', '4.1', '4.2', '4.3', '5', '5.1', '5.2', '6', '6.1', '6.2', '7', '8', '9'] (from application code). | accepted_values ['1', '2', '2.1', '2.2', '3', '4', '4.1', '4.2', '4.3', '5', '5.1', '5.2', '6', '6.1', '6.2', '7', '8', '9']: not run |
| BR-439 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`FOB`: accepted_values ['A_DFOBO', 'B_EXW', 'CFR', 'CIF', 'CIP', 'CPT', 'DAF', 'DDP', 'DDU', 'DEQ', 'DES', 'DFOBD', 'EXW', 'FAS', 'FCA', 'FOB'] (from application code). | accepted_values ['A_DFOBO', 'B_EXW', 'CFR', 'CIF', 'CIP', 'CPT', 'DAF', 'DDP', 'DDU', 'DEQ', 'DES', 'DFOBD', 'EXW', 'FAS', 'FCA', 'FOB']: not run |
| BR-440 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`FREIGHTCHARGES`: accepted_values ['A_Col', 'B_3P', 'C_Con', 'D_PP', 'E_PPB'] (from application code). | accepted_values ['A_Col', 'B_3P', 'C_Con', 'D_PP', 'E_PPB']: not run |
| BR-441 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`HOMEDELIVERYPREMIUMTYPE`: accepted_values ['APPOINTMENT', 'DATE_CERTAIN', 'EVENING'] (from application code). | accepted_values ['APPOINTMENT', 'DATE_CERTAIN', 'EVENING']: not run |
| BR-442 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`INSURANCE`: accepted_values ['1', '2'] (from application code). | accepted_values ['1', '2']: not run |
| BR-443 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`NOTIFICATIONTYPE`: accepted_values ['RE', 'RS', 'SE'] (from application code). | accepted_values ['RE', 'RS', 'SE']: not run |
| BR-444 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`PAYMENTRULE`: accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T'] (from application code). | accepted_values ['B', 'D', 'K', 'M', 'P', 'S', 'T']: not run |
| CON-1570 | `silver_ADEMPIERE.M_SHIPPINGTRANSACTION`: `ACTION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CASHONDELIVERY`, `CREATED`, `CREATEDBY`, `DELIVERYCONFIRMATION`, `ISACCESSIBLE`, `ISACTIVE`, `ISADDEDHANDLING`, `ISALTERNATERETURNADDRESS`, `ISCARGOAIRCRAFTONLY`, `ISDRYICE`, `ISDUTIABLE`, `ISFUTUREDAYSHIPMENT`, `ISHAZMAT`, `ISHOLDATLOCATION`, `ISIGNOREZIPNOTFOUND`, `ISIGNOREZIPSTATENOTMATCH`, `ISPRIVILEDGEDRATE`, `ISRESIDENTIAL`, `ISSATURDAYDELIVERY`, `ISSATURDAYPICKUP`, `ISVERBALCONFIRMATION`, `M_SHIPPER_ID`, `M_SHIPPINGTRANSACTION_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (29 columns): not run 29 |
| CON-2413 | `silver_ADEMPIERE.M_SHIPPINGTRANSACTION` has one row per `M_SHIPPINGTRANSACTION_ID`. | unique: not run |
| CON-5402 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5403 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`BILL_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-5404 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5405 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-5406 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`C_BP_SHIPPINGACCT_ID` references ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID". | relationships → ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID": not run |
| CON-5407 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-5408 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-5409 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`C_ORDER_ID` references ADEMPIERE__C_ORDER."C_ORDER_ID". | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID": not run |
| CON-5410 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`C_UOM_LENGTH_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5411 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`C_UOM_WEIGHT_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5412 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`HOLDADDRESS_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-5413 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`M_INOUT_ID` references ADEMPIERE__M_INOUT."M_INOUT_ID". | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID": not run |
| CON-5414 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`M_PACKAGE_ID` references ADEMPIERE__M_PACKAGE."M_PACKAGE_ID". | relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID": not run |
| CON-5415 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`M_SHIPPERLABELS_ID` references ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID". | relationships → ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID": not run |
| CON-5416 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`M_SHIPPERPACKAGING_ID` references ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID". | relationships → ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID": not run |
| CON-5417 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`M_SHIPPERPICKUPTYPES_ID` references ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID". | relationships → ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID": not run |
| CON-5418 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`M_SHIPPER_ID` references ADEMPIERE__M_SHIPPER."M_SHIPPER_ID". | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID": not run |
| CON-5419 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`M_SHIPPINGPROCESSOR_ID` references ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID". | relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID": not run |
| CON-5420 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`M_WAREHOUSE_ID` references ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID". | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID": not run |
| CON-5421 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`RETURNBPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-5422 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`RETURNLOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-5423 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`RETURNUSER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5424 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_SHIPPINGTRANSACTION_ID; rows deleted in the source (tombstones).
- 53 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 9 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_SHIPPINGTRANSACTION` — [model page](../../target/silver/tables/adempiere__m_shippingtransaction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_shippingtransaction-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
