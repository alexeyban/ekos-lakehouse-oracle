---
title: "TR-665 ADEMPIERE__M_PACKAGE"
order: 1064
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.c1b8f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-665 ADEMPIERE__M_PACKAGE

How `silver_ADEMPIERE.M_PACKAGE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-665 |
| Input | `bronze_idem_ADEMPIERE.M_PACKAGE` (from [ADEMPIERE.M_PACKAGE](../../source/data-model/m/m_package.md)) |
| Output | `silver_ADEMPIERE.M_PACKAGE` — [model page](../../target/silver/tables/adempiere__m_package.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PACKAGE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PACKAGE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PACKAGE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 18 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `CASHONDELIVERY`, `DELIVERYCONFIRMATION`, `ISACCESSIBLE`, `ISCARGOAIRCRAFTONLY`, `ISDRYICE`, `ISDUTIABLE`, `ISFUTUREDAYSHIPMENT`, `ISHAZMAT`, `ISHOLDATLOCATION`, `ISIGNOREZIPNOTFOUND`, `ISIGNOREZIPSTATENOTMATCH`, `ISRESIDENTIAL`, `PROCESSED`, `ISSATURDAYDELIVERY`, `ISSATURDAYPICKUP`, `ISVERBALCONFIRMATION`, `ISADDEDHANDLING`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_PACKAGE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `M_INOUT_ID`, `DESCRIPTION`, `M_SHIPPER_ID`, `TRACKINGINFO` and 42 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2056 | `silver_ADEMPIERE.M_PACKAGE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CASHONDELIVERY`, `CREATED`, `CREATEDBY`, `DELIVERYCONFIRMATION`, `DOCUMENTNO`, `ISACCESSIBLE`, `ISACTIVE`, `ISADDEDHANDLING`, `ISCARGOAIRCRAFTONLY`, `ISDRYICE`, `ISDUTIABLE`, `ISFUTUREDAYSHIPMENT`, `ISHAZMAT`, `ISHOLDATLOCATION`, `ISIGNOREZIPNOTFOUND`, `ISIGNOREZIPSTATENOTMATCH`, `ISRESIDENTIAL`, `ISSATURDAYDELIVERY`, `ISSATURDAYPICKUP`, `ISVERBALCONFIRMATION`, `M_INOUT_ID`, `M_PACKAGE_ID`, `M_SHIPPER_ID`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (28 columns): not run 28 |
| CON-2899 | `silver_ADEMPIERE.M_PACKAGE` has one row per `M_PACKAGE_ID`. | unique: not run |
| CON-416 | `ADEMPIERE__M_PACKAGE`.`DELIVERYCONFIRMATIONTYPE`: accepted values `ADULT` Adult, `DIRECT` Direct, `INDIRECT` Indirect, `SERVICE_DEFAULT` Service Default (from application code). | accepted values `ADULT` Adult, `DIRECT` Direct, `INDIRECT` Indirect, `SERVICE_DEFAULT` Service Default: not run |
| CON-417 | `ADEMPIERE__M_PACKAGE`.`DOTHAZARDCLASSORDIVISION`: accepted values `1` Class 1 - Explosives, `2` Class 2 - Gases, `2.1` 2.1 - Flammable Gas, `2.2` 2.2 - Nonflammable Gas, `3` Class 3 - Flammable Liquids, `4` Class 4, `4.1` 4.1 - Flammable Solids, `4.2` 4.2 - Spontaneous Combustibles, `4.3` 4.3 - Dangerous When Wet, `5` Class 5 - Oxidizing Substances and Organic Peroxides, `5.1` 5.1 - Oxidizers, `5.2` 5.2 - Organic Peroxides, `6` Class 6 - Toxic (Poisonous) and Infectious Substances, `6.1` 6.1 - Toxic Substances, `6.2` 6.2 - Infectious Substances, `7` Class 7 - Radioactive Material, `8` Class 8 - Corrosives, `9` Class 9 - Miscellaneous Dangerous Goods (from application code). | accepted values `1` Class 1 - Explosives, `2` Class 2 - Gases, `2.1` 2.1 - Flammable Gas, `2.2` 2.2 - Nonflammable Gas, `3` Class 3 - Flammable Liquids, `4` Class 4, `4.1` 4.1 - Flammable Solids, `4.2` 4.2 - Spontaneous Combustibles, `4.3` 4.3 - Dangerous When Wet, `5` Class 5 - Oxidizing Substances and Organic Peroxides, `5.1` 5.1 - Oxidizers, `5.2` 5.2 - Organic Peroxides, `6` Class 6 - Toxic (Poisonous) and Infectious Substances, `6.1` 6.1 - Toxic Substances, `6.2` 6.2 - Infectious Substances, `7` Class 7 - Radioactive Material, `8` Class 8 - Corrosives, `9` Class 9 - Miscellaneous Dangerous Goods: not run |
| CON-418 | `ADEMPIERE__M_PACKAGE`.`HOMEDELIVERYPREMIUMTYPE`: accepted values `APPOINTMENT` Appointment, `DATE_CERTAIN` Date Certain, `EVENING` Evening (from application code). | accepted values `APPOINTMENT` Appointment, `DATE_CERTAIN` Date Certain, `EVENING` Evening: not run |
| CON-419 | `ADEMPIERE__M_PACKAGE`.`NOTIFICATIONTYPE`: accepted values `RE` Recipient, `RS` Recipient / Sender, `SE` Sender (from application code). | accepted values `RE` Recipient, `RS` Recipient / Sender, `SE` Sender: not run |
| CON-420 | `ADEMPIERE__M_PACKAGE`.`PAYMENTRULE`: accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit (from application code). | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit: not run |

- **11 foreign key rules** of one kind, like `ADEMPIERE__M_PACKAGE`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" on `C_BPARTNER_LOCATION_ID`, `C_BP_SHIPPINGACCT_ID`, `C_CURRENCY_ID`, `C_UOM_LENGTH_ID`, `C_UOM_WEIGHT_ID`, `HOLDADDRESS_ID`, `M_INOUT_ID`, `M_SHIPPERLABELS_ID`, `M_SHIPPERPACKAGING_ID`, `M_SHIPPERPICKUPTYPES_ID`, `M_SHIPPER_ID` (CON-5714 to CON-5724; tests: not run 11).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PACKAGE_ID; rows deleted in the source (tombstones).
- 40 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_PACKAGE` — [model page](../../target/silver/tables/adempiere__m_package.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_package-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
