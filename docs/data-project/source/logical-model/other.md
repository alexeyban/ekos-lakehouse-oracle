---
title: "Logical model — OTHER"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.40372c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — OTHER

Entities of area **OTHER** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  DBREPLICASYNCVERIFIER {
    timestamp lastupdate
  }
  DUAL {
    text dummy
  }
  TEST {
    identifier test_id PK "Test ID"
    text help "Comment/Help"
    number t_integer "Integer"
    number t_number "Number"
    timestamp t_date "Date"
    timestamp t_datetime "DateTime"
    identifier c_uom_id "UOM"
    quantity t_qty "Qty"
    identifier c_currency_id "Currency"
    amount t_amount "Amount"
    identifier c_location_id "Address"
    identifier account_acct FK "Account_Acct"
    identifier c_payment_id "Payment"
    identifier m_product_id "Product"
    identifier c_bpartner_id "Business Partner"
    identifier m_locator_id "Locator"
    flag processing "Process Now"
    other binarydata "Binary Data"
    flag processed "Processed"
    text characterdata "Character Data"
    text test_uu "Test_UU"
    text color "Color"
    timestamp t_timestamp "Timestamp"
    identifier ad_table_id FK "Table"
    identifier record_id "Record ID"
    text record_uu "Record UUID"
    other jsondata "JSON Data"
  }
  TESTUU {
    text help "Comment/Help"
    identifier testuu_uu PK "Test UU"
    text value "Search Key"
  }
  TESTUUDET {
    identifier alttestuu_uu FK "Alternate Test UU"
    identifier testuudet_uu PK "TestUUDet_UU"
    text testuu_uu "Test UU"
    text testuu_uus "Multi Test UU"
  }
  TESTUU |o--o{ TESTUUDET : "Alternate Test UU"
```
