---
title: "Logical model — S"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.aeb98b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — S

Entities of area **S** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  S_EXPENSETYPE {
    identifier s_expensetype_id PK "Expense Type"
    text value "Search Key"
    flag isinvoiced "Invoiced"
    identifier c_uom_id FK "UOM"
    identifier m_product_category_id FK "Product Category"
    identifier c_taxcategory_id FK "Tax Category"
    text s_expensetype_uu "S_ExpenseType_UU"
  }
  S_RESOURCE {
    identifier s_resource_id PK "Resource"
    text value "Search Key"
    identifier s_resourcetype_id FK "Resource Type"
    identifier m_warehouse_id FK "Warehouse"
    flag isavailable "Available"
    identifier ad_user_id FK "User/Contact"
    quantity chargeableqty "Chargeable Quantity"
    number percentutilization "% Utilization"
    number dailycapacity "Daily Capacity"
    flag ismanufacturingresource "Manufacturing Resource"
    number waitingtime "Waiting Time"
    code manufacturingresourcetype "Manufacturing Resource Type"
    number queuingtime "Queuing Time"
    number planninghorizon "Planning Horizon"
    text s_resource_uu "S_Resource_UU"
  }
  S_RESOURCEASSIGNMENT {
    identifier s_resourceassignment_id PK "Resource Assignment"
    identifier s_resource_id FK "Resource"
    timestamp assigndatefrom "Assign From"
    timestamp assigndateto "Assign To"
    quantity qty "Quantity"
    flag isconfirmed "Confirmed"
    text s_resourceassignment_uu "S_ResourceAssignment_UU"
  }
  S_RESOURCETYPE {
    identifier s_resourcetype_id PK "Resource Type"
    text value "Search Key"
    flag issingleassignment "Single Assignment only"
    identifier c_uom_id FK "UOM"
    flag allowuomfractions "Allow UoM Fractions"
    timestamp timeslotstart "Slot Start"
    timestamp timeslotend "Slot End"
    flag istimeslot "Time Slot"
    flag isdateslot "Day Slot"
    flag onsunday "Sunday"
    flag onmonday "Monday"
    flag ontuesday "Tuesday"
    flag onwednesday "Wednesday"
    flag onthursday "Thursday"
    flag onfriday "Friday"
    flag onsaturday "Saturday"
    identifier m_product_category_id FK "Product Category"
    identifier c_taxcategory_id FK "Tax Category"
    quantity chargeableqty "Chargeable Quantity"
    text s_resourcetype_uu "S_ResourceType_UU"
  }
  S_RESOURCEUNAVAILABLE {
    identifier s_resourceunavailable_id PK "Resource Unavailability"
    identifier s_resource_id FK "Resource"
    timestamp datefrom "Date From"
    timestamp dateto "Date To"
    text s_resourceunavailable_uu "S_ResourceUnAvailable_UU"
  }
  S_TIMEEXPENSE {
    identifier s_timeexpense_id PK "Expense Report"
    text documentno "Document No"
    identifier c_bpartner_id FK "Business Partner"
    timestamp datereport "Report Date"
    flag processing "Process Now"
    flag processed "Processed"
    identifier m_pricelist_id FK "Price List"
    identifier m_warehouse_id FK "Warehouse"
    flag isapproved "Approved"
    code docstatus "Document Status"
    code docaction "Document Action"
    amount approvalamt "Approval Amount"
    text s_timeexpense_uu "S_TimeExpense_UU"
  }
  S_TIMEEXPENSELINE {
    identifier s_timeexpenseline_id PK "Expense Line"
    identifier s_timeexpense_id FK "Expense Report"
    number line "Line No"
    flag istimereport "Time Report"
    timestamp dateexpense "Expense Date"
    identifier m_product_id FK "Product"
    quantity qty "Quantity"
    amount expenseamt "Expense Amount"
    identifier c_currency_id FK "Currency"
    amount convertedamt "Converted Amount"
    identifier s_resourceassignment_id FK "Resource Assignment"
    text note "Note"
    flag isinvoiced "Invoiced"
    identifier c_bpartner_id FK "Business Partner"
    identifier c_project_id FK "Project"
    identifier c_activity_id FK "Activity"
    identifier c_campaign_id FK "Campaign"
    identifier c_invoiceline_id FK "Invoice Line"
    amount invoiceprice "Invoice Price"
    identifier c_uom_id FK "UOM"
    identifier c_orderline_id FK "Sales Order Line"
    identifier c_projectphase_id FK "Project Phase"
    identifier c_projecttask_id FK "Project Task"
    identifier s_timetype_id FK "Time Type"
    flag processed "Processed"
    quantity qtyinvoiced "Quantity Invoiced"
    quantity qtyreimbursed "Quantity Reimbursed"
    amount priceinvoiced "Price Invoiced"
    amount pricereimbursed "Price Reimbursed"
    text s_timeexpenseline_uu "S_TimeExpenseLine_UU"
    amount linenetamt "Line Amount"
  }
  S_TIMETYPE {
    identifier s_timetype_id PK "Time Type"
    text help "Comment/Help"
    text s_timetype_uu "S_TimeType_UU"
  }
  S_TRAINING {
    identifier s_training_id PK "Training"
    text help "Comment/Help"
    text documentnote "Document Note"
    text imageurl "Image URL"
    text descriptionurl "Description URL"
    identifier m_product_category_id FK "Product Category"
    identifier c_taxcategory_id FK "Tax Category"
    identifier c_uom_id FK "UOM"
    flag processing "Process Now"
    text s_training_uu "S_Training_UU"
  }
  S_TRAINING_CLASS {
    identifier s_training_class_id PK "Training Class"
    identifier s_training_id FK "Training"
    identifier m_product_id FK "Product"
    timestamp startdate "Start Date"
    timestamp enddate "End Date"
    text s_training_class_uu "S_Training_Class_UU"
  }
  S_RESOURCETYPE ||--o{ S_RESOURCE : "Resource Type"
  S_RESOURCE ||--o{ S_RESOURCEASSIGNMENT : "Resource"
  S_RESOURCE ||--o{ S_RESOURCEUNAVAILABLE : "Resource"
  S_RESOURCEASSIGNMENT |o--o{ S_TIMEEXPENSELINE : "Resource Assignment"
  S_TIMEEXPENSE ||--o{ S_TIMEEXPENSELINE : "Expense Report"
  S_TIMETYPE |o--o{ S_TIMEEXPENSELINE : "Time Type"
  S_TRAINING ||--o{ S_TRAINING_CLASS : "Training"
```

**Coded columns** (their values and meanings are on the table page): [S_RESOURCE.manufacturingresourcetype](../../source/data-model/s/s_resource.md#codes), [S_TIMEEXPENSE.docstatus](../../source/data-model/s/s_timeexpense.md#codes), [S_TIMEEXPENSE.docaction](../../source/data-model/s/s_timeexpense.md#codes).
