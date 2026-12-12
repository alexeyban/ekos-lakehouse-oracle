---
title: "Logical model — DD"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.c14bce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — DD

Entities of area **DD** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  DD_NETWORKDISTRIBUTION {
    timestamp validfrom "Valid from"
    text copyfrom "Copy From"
    timestamp validto "Valid to"
    identifier dd_networkdistribution_id PK "Network Distribution"
    text help "Comment/Help"
    identifier m_changenotice_id FK "Change Notice"
    flag processing "Process Now"
    text value "Search Key"
    text documentno "Document No"
    text revision "Revision"
    text dd_networkdistribution_uu "DD_NetworkDistribution_UU"
  }
  DD_NETWORKDISTRIBUTIONLINE {
    identifier dd_networkdistributionline_id PK "Network Distribution Line"
    identifier m_shipper_id FK "Shipper"
    identifier m_warehousesource_id "Source Warehouse"
    number percent "Percent"
    number transferttime "Transfer Time"
    timestamp validto "Valid to"
    number priorityno "Relative Priority"
    identifier dd_networkdistribution_id FK "Network Distribution"
    identifier m_warehouse_id FK "Warehouse"
    timestamp validfrom "Valid from"
    text dd_networkdistributionline_uu "DD_NetworkDistributionLine_UU"
  }
  DD_ORDER {
    text documentno "Document No"
    identifier ad_orgtrx_id FK "Trx Organization"
    identifier ad_user_id FK "User/Contact"
    identifier c_activity_id FK "Activity"
    identifier c_bpartner_id FK "Business Partner"
    identifier c_bpartner_location_id FK "Partner Location"
    identifier c_campaign_id FK "Campaign"
    identifier c_charge_id FK "Charge"
    identifier c_doctype_id FK "Document Type"
    identifier c_invoice_id FK "Invoice"
    identifier c_order_id FK "Order"
    identifier c_project_id FK "Project"
    amount chargeamt "Charge amount"
    text createconfirm "Create Confirm"
    text createfrom "Create lines from"
    text createpackage "Create Package"
    identifier dd_order_id PK "Distribution Order"
    timestamp dateordered "Date Ordered"
    timestamp dateprinted "Date Printed"
    timestamp datepromised "Date Promised"
    timestamp datereceived "Date Received"
    code deliveryrule "Delivery Rule"
    code deliveryviarule "Delivery Via"
    code docaction "Document Action"
    code docstatus "Document Status"
    amount freightamt "Freight Amount"
    code freightcostrule "Freight Cost Rule"
    text generateto "Generate To"
    flag isapproved "Approved"
    flag isdelivered "Delivered"
    flag isdropship "Drop Shipment"
    flag isindispute "In Dispute"
    flag isintransit "In Transit"
    flag isprinted "Printed"
    flag issotrx "Sales Transaction"
    flag isselected "Selected"
    identifier m_shipper_id FK "Shipper"
    identifier m_warehouse_id FK "Warehouse"
    number nopackages "No Packages"
    text poreference "Order Reference"
    timestamp pickdate "Pick Date"
    flag posted "Posted"
    code priorityrule "Priority"
    flag processed "Processed"
    flag processing "Process Now"
    identifier ref_order_id "Referenced Order"
    identifier salesrep_id "Sales Representative"
    flag sendemail "Send EMail"
    timestamp shipdate "Ship Date"
    text trackingno "Tracking No"
    identifier user1_id FK "User Element List 1"
    identifier user2_id "User Element List 2"
    number volume "Volume"
    number weight "Weight"
    number processedon "Processed On"
    text dd_order_uu "DD_Order_UU"
  }
  DD_ORDERLINE {
    number line "Line No"
    quantity qtyintransit "Qty In Transit"
    quantity qtyordered "Ordered Quantity"
    identifier m_product_id FK "Product"
    identifier dd_order_id FK "Distribution Order"
    identifier c_charge_id FK "Charge"
    identifier c_project_id FK "Project"
    identifier c_uom_id FK "UOM"
    quantity confirmedqty "Confirmed Quantity"
    identifier dd_orderline_id PK "Distribution Order Line"
    timestamp datedelivered "Date Delivered"
    timestamp dateordered "Date Ordered"
    timestamp datepromised "Date Promised"
    amount freightamt "Freight Amount"
    flag isdescription "Description Only"
    flag isinvoiced "Invoiced"
    amount linenetamt "Line Amount"
    identifier m_attributesetinstanceto_id "Attribute Set Instance To"
    identifier m_attributesetinstance_id FK "Attribute Set Instance"
    identifier m_locatorto_id "Locator To"
    identifier m_locator_id FK "Locator"
    quantity pickedqty "Picked Quantity"
    flag processed "Processed"
    quantity qtydelivered "Delivered Quantity"
    quantity qtyentered "Quantity"
    quantity qtyreserved "Reserved Quantity"
    quantity scrappedqty "Scrapped Quantity"
    quantity targetqty "Target Quantity"
    identifier user1_id FK "User Element List 1"
    identifier user2_id "User Element List 2"
    identifier ad_orgtrx_id FK "Trx Organization"
    identifier c_activity_id FK "Activity"
    identifier c_campaign_id FK "Campaign"
    identifier m_shipper_id FK "Shipper"
    text dd_orderline_uu "DD_OrderLine_UU"
  }
  DD_NETWORKDISTRIBUTION ||--o{ DD_NETWORKDISTRIBUTIONLINE : "Network Distribution"
  DD_ORDER ||--o{ DD_ORDERLINE : "Distribution Order"
```

**Coded columns** (their values and meanings are on the table page): [DD_ORDER.deliveryrule](../../source/data-model/dd/dd_order.md#codes), [DD_ORDER.deliveryviarule](../../source/data-model/dd/dd_order.md#codes), [DD_ORDER.docaction](../../source/data-model/dd/dd_order.md#codes), [DD_ORDER.docstatus](../../source/data-model/dd/dd_order.md#codes), [DD_ORDER.freightcostrule](../../source/data-model/dd/dd_order.md#codes), [DD_ORDER.priorityrule](../../source/data-model/dd/dd_order.md#codes).
