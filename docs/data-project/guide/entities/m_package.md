---
title: "Package (m_package)"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.bc751f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Package (m_package)

Package (`m_package`) is a core entity of this data: this page says what one row is, how it changes, which fields matter and where it goes in the lakehouse.

## What it is

<!-- ekos:narrated key="guide/entities/m_package.md#what-it-is" facts="a94f0ca479148c01" status="template" -->
One row is one package, identified by `m_package_id`.
<!-- /ekos:narrated -->

## Key fields

The fields a reader needs first, 14 of 72 columns; every column is on the [reference page](../../source/data-model/m/m_package.md).

| group | field | column | meaning |
|---|---|---|---|
| identity | Package | `m_package_id` | Shipment Package |
| identity | Document No | `documentno` | Document sequence number of the document |
| refers to | Shipment/Receipt | `m_inout_id` | → Shipment/Receipt |
| refers to | Shipper | `m_shipper_id` | → Shipper |
| refers to | Partner Location | `c_bpartner_location_id` | → Partner Location |
| refers to | Currency | `c_currency_id` | → Currency |
| money | Insured Amount | `insuredamount` | Insured Amount |
| money | Price | `price` | Price |
| money | Unit Price | `priceactual` | Actual Price |
| dates | Date Received | `datereceived` | Date a product was received |
| dates | Ship Date | `shipdate` | Shipment Date/Time |
| dates | Date | `homedeliverypremiumdate` | Date |
| dates | Latest Pickup Time | `latestpickuptime` | Latest Pickup Time |
| codes | Dot Hazard Class or Division | `dothazardclassordivision` | `1` Class 1 - Explosives, `2` Class 2 - Gases, `2.1` 2.1 - Flammable Gas, `2.2` 2.2 - Nonflammable Gas, and 14 more |

17 yes/no flags (`Y`/`N`, booleans in silver): COD (`cashondelivery`), Delivery Confirmation (`deliveryconfirmation`), Accessible (`isaccessible`), Cargo Aircraft Only (`iscargoaircraftonly`), Dry Ice (`isdryice`), Dutiable (`isdutiable`) and 11 more.

## Relationships

Each package belongs to one [Shipment/Receipt](../../guide/entities/m_inout.md) (`m_inout_id`). Each package belongs to one shipper (`m_shipper_id`). Each package refers to a partner location in 2 roles (`c_bpartner_location_id`, `holdaddress_id`). A package may refer to a business partner shipping account (`c_bp_shippingacct_id`). A package may refer to a currency (`c_currency_id`). It refers to 4 more tables. A package has many lines (`M_PACKAGELINE`). 2 table(s) point to it, among them package MPS, shipping transaction.

## In the lakehouse

Loaded into bronze as `iceberg.bronze_idem_ADEMPIERE.M_PACKAGE` (incremental load), conformed in silver as [ADEMPIERE__M_PACKAGE](../../target/silver/tables/adempiere__m_package.md) ([how it is built](../../target/transformations/TR-665-adempiere__m_package.md)). No gold mart reads it yet.

## Watch out

Columns that may hold personal data: `homedeliverypremiumphone` may hold personal data (phone); `holdaddress_id` may hold personal data (postal address). Masking is decided per column in the lakehouse settings.

<details><summary>For engineers</summary>

Physical name `m_package`; 72 column(s), 9 declared reference(s); application model `org.compiere.model.X_M_Package`. Every column, key, code and check: the [reference page](../../source/data-model/m/m_package.md). The machine-readable copy is the twin's dataset for this table under `_model/datasets/`.

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="guide.entity.m_package.notes" -->
<!-- Who owns this data, and the quirks a newcomer should know. -->
<!-- /ekos:manual -->
