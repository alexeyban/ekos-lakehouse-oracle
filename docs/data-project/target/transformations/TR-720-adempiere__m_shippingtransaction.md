---
title: "TR-720 ADEMPIERE__M_SHIPPINGTRANSACTION"
order: 1119
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2d48e6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-720 ADEMPIERE__M_SHIPPINGTRANSACTION

How `silver_ADEMPIERE.M_SHIPPINGTRANSACTION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-720 |
| Input | `bronze_idem_ADEMPIERE.M_SHIPPINGTRANSACTION` (from [ADEMPIERE.M_SHIPPINGTRANSACTION](../../source/data-model/m/m_shippingtransaction.md)) |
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
9. 20 Y/N flags become booleans (`Y` true, `N` false): `CASHONDELIVERY`, `DELIVERYCONFIRMATION`, `ISACCESSIBLE`, `ISACTIVE`, `ISADDEDHANDLING`, `ISCARGOAIRCRAFTONLY`, `ISDRYICE`, `ISDUTIABLE`, `ISFUTUREDAYSHIPMENT`, `ISHAZMAT`, `ISHOLDATLOCATION`, `ISIGNOREZIPNOTFOUND`, `ISIGNOREZIPSTATENOTMATCH`, `ISRESIDENTIAL`, `ISSATURDAYDELIVERY`, `ISSATURDAYPICKUP`, `ISVERBALCONFIRMATION`, `PROCESSED`, `ISALTERNATERETURNADDRESS`, `ISPRIVILEDGEDRATE`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `ACTION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `BOXCOUNT`, `C_BP_SHIPPINGACCT_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_ORDER_ID`, `C_UOM_LENGTH_ID`, `C_UOM_WEIGHT_ID`, `CREATED`, `CREATEDBY` and 57 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2111 | `silver_ADEMPIERE.M_SHIPPINGTRANSACTION`: `ACTION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CASHONDELIVERY`, `CREATED`, `CREATEDBY`, `DELIVERYCONFIRMATION`, `ISACCESSIBLE`, `ISACTIVE`, `ISADDEDHANDLING`, `ISALTERNATERETURNADDRESS`, `ISCARGOAIRCRAFTONLY`, `ISDRYICE`, `ISDUTIABLE`, `ISFUTUREDAYSHIPMENT`, `ISHAZMAT`, `ISHOLDATLOCATION`, `ISIGNOREZIPNOTFOUND`, `ISIGNOREZIPSTATENOTMATCH`, `ISPRIVILEDGEDRATE`, `ISRESIDENTIAL`, `ISSATURDAYDELIVERY`, `ISSATURDAYPICKUP`, `ISVERBALCONFIRMATION`, `M_SHIPPER_ID`, `M_SHIPPINGTRANSACTION_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (29 columns): not run 29 |
| CON-2954 | `silver_ADEMPIERE.M_SHIPPINGTRANSACTION` has one row per `M_SHIPPINGTRANSACTION_ID`. | unique: not run |
| CON-436 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`ACTION`: accepted values `PS` Process Shipment, `RI` Rate Inquiry, `VS` Void Shipment (from application code). | accepted values `PS` Process Shipment, `RI` Rate Inquiry, `VS` Void Shipment: not run |
| CON-437 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`DELIVERYCONFIRMATIONTYPE`: accepted values `ADULT` Adult, `DIRECT` Direct, `INDIRECT` Indirect, `SERVICE_DEFAULT` Service Default (from application code). | accepted values `ADULT` Adult, `DIRECT` Direct, `INDIRECT` Indirect, `SERVICE_DEFAULT` Service Default: not run |
| CON-438 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`DOTHAZARDCLASSORDIVISION`: accepted values `1` Class 1 - Explosives, `2` Class 2 - Gases, `2.1` 2.1 - Flammable Gas, `2.2` 2.2 - Nonflammable Gas, `3` Class 3 - Flammable Liquids, `4` Class 4, `4.1` 4.1 - Flammable Solids, `4.2` 4.2 - Spontaneous Combustibles, `4.3` 4.3 - Dangerous When Wet, `5` Class 5 - Oxidizing Substances and Organic Peroxides, `5.1` 5.1 - Oxidizers, `5.2` 5.2 - Organic Peroxides, `6` Class 6 - Toxic (Poisonous) and Infectious Substances, `6.1` 6.1 - Toxic Substances, `6.2` 6.2 - Infectious Substances, `7` Class 7 - Radioactive Material, `8` Class 8 - Corrosives, `9` Class 9 - Miscellaneous Dangerous Goods (from application code). | accepted values `1` Class 1 - Explosives, `2` Class 2 - Gases, `2.1` 2.1 - Flammable Gas, `2.2` 2.2 - Nonflammable Gas, `3` Class 3 - Flammable Liquids, `4` Class 4, `4.1` 4.1 - Flammable Solids, `4.2` 4.2 - Spontaneous Combustibles, `4.3` 4.3 - Dangerous When Wet, `5` Class 5 - Oxidizing Substances and Organic Peroxides, `5.1` 5.1 - Oxidizers, `5.2` 5.2 - Organic Peroxides, `6` Class 6 - Toxic (Poisonous) and Infectious Substances, `6.1` 6.1 - Toxic Substances, `6.2` 6.2 - Infectious Substances, `7` Class 7 - Radioactive Material, `8` Class 8 - Corrosives, `9` Class 9 - Miscellaneous Dangerous Goods: not run |
| CON-439 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`FOB`: accepted values `A_DFOBO` FOB Origin, `B_EXW` Ex Works, `CFR` CFR - Cost and Freight, `CIF` CIF - Cost, Insurance, and Freight (FedEx), `CIP` CIP - Carriage and Insurance Paid To (FedEx), `CPT` CPT - Carriage Paid To, `DAF` DAF - Delivered at Frontier, `DDP` DDP - Delivered Duty Paid (FedEx), `DDU` DDU - Delivered Duty Unpaid (FedEx), `DEQ` DEQ - Delivered Ex Quay, `DES` DES - Delivered Ex Ship, `DFOBD` Domestic FOB Destination, `EXW` EXW - Ex Works (FedEx), `FAS` FAS - Free Alongside Ship, `FCA` FCA - Free Carrier (FedEx), `FOB` FOB - Free on Board (FedEx) (from application code). | accepted values `A_DFOBO` FOB Origin, `B_EXW` Ex Works, `CFR` CFR - Cost and Freight, `CIF` CIF - Cost, Insurance, and Freight (FedEx), `CIP` CIP - Carriage and Insurance Paid To (FedEx), `CPT` CPT - Carriage Paid To, `DAF` DAF - Delivered at Frontier, `DDP` DDP - Delivered Duty Paid (FedEx), `DDU` DDU - Delivered Duty Unpaid (FedEx), `DEQ` DEQ - Delivered Ex Quay, `DES` DES - Delivered Ex Ship, `DFOBD` Domestic FOB Destination, `EXW` EXW - Ex Works (FedEx), `FAS` FAS - Free Alongside Ship, `FCA` FCA - Free Carrier (FedEx), `FOB` FOB - Free on Board (FedEx): not run |
| CON-440 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`FREIGHTCHARGES`: accepted values `A_Col` Collect, `B_3P` 3rd Party, `C_Con` Consignee, `D_PP` Prepaid, `E_PPB` Prepaid and Bill (from application code). | accepted values `A_Col` Collect, `B_3P` 3rd Party, `C_Con` Consignee, `D_PP` Prepaid, `E_PPB` Prepaid and Bill: not run |
| CON-441 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`HOMEDELIVERYPREMIUMTYPE`: accepted values `APPOINTMENT` Appointment, `DATE_CERTAIN` Date Certain, `EVENING` Evening (from application code). | accepted values `APPOINTMENT` Appointment, `DATE_CERTAIN` Date Certain, `EVENING` Evening: not run |
| CON-442 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`INSURANCE`: accepted values `1` Insure, `2` Do Not Insure (from application code). | accepted values `1` Insure, `2` Do Not Insure: not run |
| CON-443 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`NOTIFICATIONTYPE`: accepted values `RE` Recipient, `RS` Recipient / Sender, `SE` Sender (from application code). | accepted values `RE` Recipient, `RS` Recipient / Sender, `SE` Sender: not run |
| CON-444 | `ADEMPIERE__M_SHIPPINGTRANSACTION`.`PAYMENTRULE`: accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit (from application code). | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit: not run |

- **23 foreign key rules** of one kind, like `ADEMPIERE__M_SHIPPINGTRANSACTION`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID" on `AD_USER_ID`, `BILL_LOCATION_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_BP_SHIPPINGACCT_ID`, `C_CURRENCY_ID`, `C_INVOICE_ID`, `C_ORDER_ID`, `C_UOM_LENGTH_ID`, `C_UOM_WEIGHT_ID`, `HOLDADDRESS_ID`, `M_INOUT_ID`, `M_PACKAGE_ID`, `M_SHIPPERLABELS_ID`, `M_SHIPPERPACKAGING_ID`, `M_SHIPPERPICKUPTYPES_ID`, `M_SHIPPER_ID`, `M_SHIPPINGPROCESSOR_ID`, `M_WAREHOUSE_ID`, `RETURNBPARTNER_ID`, `RETURNLOCATION_ID`, `RETURNUSER_ID`, `SALESREP_ID` (CON-5943 to CON-5965; tests: not run 23).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_SHIPPINGTRANSACTION_ID; rows deleted in the source (tombstones).
- 53 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 9 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_SHIPPINGTRANSACTION` — [model page](../../target/silver/tables/adempiere__m_shippingtransaction.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_shippingtransaction-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
