---
title: "Source conceptual data model"
order: 5
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-CON
purpose: "Business entities of the source and how they relate, without attributes or keys."
owner: "Data Architect"
status: generated
version: 2.5de236
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Source conceptual data model

The business entities of the source and how they relate: no attributes, no keys. Built from the in-scope tables of the scope review and their declared foreign keys.

|  | count |
|---|---|
| entities | 546 |
| relationships | 1464 |
| line tables folded into their header | 42 |

## How the entities were chosen

- Tables the scope review classes as *translation*, *log*, *config*, *transient* are not entities.
- A line table (`<HEADER>LINE` or `<HEADER>_LINE`) with a foreign key to its header is part of the header's entity.
- Foreign keys between two entities are one relationship, named after the key column's business name (else the column).

Left out by class: config 210, translation 74.

Folded: `C_BANKSTATEMENTLINE` → `C_BANKSTATEMENT`, `C_CASHLINE` → `C_CASH`, `C_CASHPLANLINE` → `C_CASHPLAN`, `C_COMMISSIONLINE` → `C_COMMISSION`, `C_DEPOSITBATCHLINE` → `C_DEPOSITBATCH`, `C_DOCBASEGROUPLINE` → `C_DOCBASEGROUP`, `C_INVOICEBATCHLINE` → `C_INVOICEBATCH`, `C_INVOICELINE` → `C_INVOICE`, `C_ORDERLINE` → `C_ORDER`, `C_PAYSELECTIONLINE` → `C_PAYSELECTION`, `C_PROJECTLINE` → `C_PROJECT`, `C_RFQLINE` → `C_RFQ`, `C_RFQRESPONSELINE` → `C_RFQRESPONSE`, `C_SERVICELEVELLINE` → `C_SERVICELEVEL`, `C_TAXDECLARATIONLINE` → `C_TAXDECLARATION`, `DD_NETWORKDISTRIBUTIONLINE` → `DD_NETWORKDISTRIBUTION`, `DD_ORDERLINE` → `DD_ORDER`, `EXP_FORMATLINE` → `EXP_FORMAT`, `GL_DISTRIBUTIONLINE` → `GL_DISTRIBUTION`, `GL_JOURNALGENERATORLINE` → `GL_JOURNALGENERATOR`, `GL_JOURNALLINE` → `GL_JOURNAL`, `M_ATTRIBUTEINSTANCELINE` → `M_ATTRIBUTEINSTANCE`, `M_DEMANDLINE` → `M_DEMAND`, `M_DISCOUNTSCHEMALINE` → `M_DISCOUNTSCHEMA`, `M_DISTRIBUTIONLISTLINE` → `M_DISTRIBUTIONLIST`, `M_DISTRIBUTIONRUNLINE` → `M_DISTRIBUTIONRUN`, `M_FORECASTLINE` → `M_FORECAST`, `M_INOUTLINE` → `M_INOUT`, `M_INVENTORYLINE` → `M_INVENTORY`, `M_MOVEMENTLINE` → `M_MOVEMENT`, `M_PACKAGELINE` → `M_PACKAGE`, `M_PRODUCTIONLINE` → `M_PRODUCTION`, `M_PROMOTIONGROUPLINE` → `M_PROMOTIONGROUP`, `M_PROMOTIONLINE` → `M_PROMOTION`, `M_REQUISITIONLINE` → `M_REQUISITION`, `M_RMALINE` → `M_RMA`, `M_SHIPPINGTRANSACTIONLINE` → `M_SHIPPINGTRANSACTION`, `PP_ORDER_BOMLINE` → `PP_ORDER_BOM`, `PP_PRODUCT_BOMLINE` → `PP_PRODUCT_BOM`, `QM_SPECIFICATIONLINE` → `QM_SPECIFICATION`, `S_TIMEEXPENSELINE` → `S_TIMEEXPENSE`, `W_BASKETLINE` → `W_BASKET`.

## Functional areas

546 entities are drawn per functional area; this overview shows how many relationships run between areas.

```mermaid
flowchart LR
  area_A["A"]
  area_AD["AD"]
  area_ASP["ASP"]
  area_ASU["ASU"]
  area_B["B"]
  area_C["C"]
  area_CM["CM"]
  area_DD["DD"]
  area_EXP["EXP"]
  area_FACT["FACT"]
  area_GL["GL"]
  area_HR["HR"]
  area_IMP["IMP"]
  area_K["K"]
  area_M["M"]
  area_MFA["MFA"]
  area_OTHER["OTHER"]
  area_PA["PA"]
  area_PP["PP"]
  area_QM["QM"]
  area_R["R"]
  area_S["S"]
  area_SSO["SSO"]
  area_T["T"]
  area_U["U"]
  area_W["W"]
  area_WS["WS"]
  area_X["X"]
  area_A -->|2| area_C
  area_A -->|1| area_FACT
  area_A -->|2| area_GL
  area_A -->|2| area_M
  area_A -->|2| area_PP
  area_A -->|4| area_R
  area_C -->|45| area_A
  area_C -->|4| area_B
  area_C -->|1| area_CM
  area_C -->|11| area_DD
  area_C -->|27| area_FACT
  area_C -->|35| area_GL
  area_C -->|30| area_HR
  area_C -->|2| area_K
  area_C -->|118| area_M
  area_C -->|1| area_OTHER
  area_C -->|25| area_PA
  area_C -->|18| area_PP
  area_C -->|14| area_R
  area_C -->|16| area_S
  area_C -->|3| area_U
  area_C -->|5| area_W
  area_CM -->|2| area_K
  area_DD -->|1| area_M
  area_DD -->|2| area_PP
  area_FACT -->|1| area_C
  area_GL -->|3| area_A
  area_GL -->|4| area_C
  area_GL -->|3| area_FACT
  area_GL -->|2| area_PA
  area_M -->|16| area_A
  area_M -->|2| area_B
  area_M -->|59| area_C
  area_M -->|8| area_DD
  area_M -->|3| area_FACT
  area_M -->|2| area_GL
  area_M -->|4| area_PA
  area_M -->|28| area_PP
  area_M -->|3| area_QM
  area_M -->|12| area_R
  area_M -->|8| area_S
  area_M -->|2| area_U
  area_M -->|4| area_W
  area_PA -->|1| area_FACT
  area_PP -->|1| area_C
  area_PP -->|1| area_HR
  area_PP -->|4| area_M
  area_PP -->|1| area_QM
  area_PP -->|1| area_R
  area_R -->|2| area_K
  area_R -->|1| area_M
  area_R -->|1| area_MFA
  area_R -->|1| area_PA
  area_S -->|3| area_C
  area_S -->|2| area_M
  area_S -->|6| area_PP
```

### A

```mermaid
erDiagram
  A_ASSET ||--o{ A_ASSET_ACCT : "Asset"
  A_ASSET ||--o{ A_ASSET_ADDITION : "Asset"
  A_ASSET ||--o{ A_ASSET_CHANGE : "Asset"
  A_ASSET ||--o{ A_ASSET_DELIVERY : "Asset"
  A_ASSET ||--o{ A_ASSET_DISPOSED : "Asset"
  A_ASSET ||--o{ A_ASSET_INFO_FIN : "Asset"
  A_ASSET ||--o{ A_ASSET_INFO_LIC : "Asset"
  A_ASSET ||--o{ A_ASSET_PRODUCT : "Asset"
  A_ASSET ||--o{ A_ASSET_RETIREMENT : "Asset"
  A_ASSET ||--o{ A_ASSET_REVAL : "Asset"
  A_ASSET ||--o{ A_ASSET_SPLIT : "To Asset ID"
  A_ASSET ||--o{ A_ASSET_TRANSFER : "Asset"
  A_ASSET ||--o{ A_ASSET_USE : "Asset"
  A_ASSET ||--o{ A_DEPRECIATION_BUILD : "To Asset"
  A_ASSET ||--o{ A_DEPRECIATION_EXP : "Asset"
  A_ASSET ||--o{ A_DEPRECIATION_FORECAST : "To Asset"
  A_ASSET ||--o{ A_DEPRECIATION_WORKFILE : "Asset"
  A_ASSET ||--o{ A_REGISTRATION : "Asset"
  A_ASSET_ADDITION ||--o{ A_ASSET_CHANGE : "Asset Addition"
  A_ASSET_ADDITION ||--o{ A_DEPRECIATION_EXP : "Asset Addition"
  A_ASSET_CHANGE ||--o{ A_ASSET_CHANGE_AMT : "A_ASSET_CHANGE_ID"
  A_ASSET_CLASS ||--o{ A_ASSET : "Asset class"
  A_ASSET_CLASS ||--o{ A_ASSET_GROUP : "Asset class"
  A_ASSET_DISPOSED ||--o{ A_DEPRECIATION_EXP : "Asset Disposed"
  A_ASSET_GROUP ||--o{ A_ASSET : "Asset Group"
  A_ASSET_GROUP ||--o{ A_ASSET_GROUP_ACCT : "Asset Group"
  A_ASSET_RETIREMENT ||--o{ A_ASSET_CHANGE : "Asset Retirement"
  A_ASSET_SPREAD ||--o{ A_ASSET_ACCT : "A_ASSET_SPREAD_ID"
  A_ASSET_TYPE ||--o{ A_ASSET : "Asset Type"
  A_ASSET_TYPE ||--o{ A_ASSET_GROUP : "Asset Type"
  A_DEPRECIATION ||--o{ A_ASSET_ACCT : "Depreciation"
  A_DEPRECIATION ||--o{ A_ASSET_GROUP_ACCT : "Depreciation"
  A_DEPRECIATION_CONVENTION ||--o{ A_ASSET_ACCT : "Convention Type"
  A_DEPRECIATION_CONVENTION ||--o{ A_ASSET_GROUP_ACCT : "Convention Type"
  A_DEPRECIATION_ENTRY ||--o{ A_DEPRECIATION_EXP : "Depreciation Entry"
  A_DEPRECIATION_METHOD ||--o{ A_ASSET_ACCT : "Depreciation Method"
  A_DEPRECIATION_METHOD ||--o{ A_ASSET_GROUP_ACCT : "Depreciation Method"
  A_DEPRECIATION_TABLE_HEADER ||--o{ A_ASSET_ACCT : "A_Depreciation_Table_Header_ID"
  A_DEPRECIATION_TABLE_HEADER ||--o{ A_ASSET_CHANGE : "A_Depreciation_Table_Header_ID"
  A_DEPRECIATION_TABLE_HEADER ||--o{ A_ASSET_GROUP_ACCT : "A_Depreciation_Table_Header_ID"
  A_FUNDINGMODE ||--o{ A_DEPRECIATION_WORKFILE : "Asset Funding Mode"
  A_FUNDINGMODE ||--o{ A_FUNDINGMODE_ACCT : "Asset Funding Mode"
  A_REGISTRATION ||--o{ A_REGISTRATIONVALUE : "Registration"
  A_REGISTRATIONATTRIBUTE ||--o{ A_REGISTRATIONPRODUCT : "Registration Attribute"
  A_REGISTRATIONATTRIBUTE ||--o{ A_REGISTRATIONVALUE : "Registration Attribute"
  A_ASSET_INFO_INS {
  }
  A_ASSET_INFO_OTH {
  }
  A_ASSET_INFO_TAX {
  }
  A_ASSET_REVAL_ENTRY {
  }
  A_ASSET_REVAL_INDEX {
  }
```

1 more entit(ies) of this area are not drawn (the best connected are).

### AD

```mermaid
erDiagram
  AD_ARCHIVE_BLOB {
  }
  AD_ATTACHMENTFILE {
  }
  AD_ATTACHMENT_ENTRY {
  }
  AD_IMAGE_BLOB {
  }
  AD_PASSWORDRESETTOKEN {
  }
  AD_REQUIREDPLUGIN {
  }
  AD_TABLEATTRIBUTE {
  }
  AD_TABLEATTRIBUTESET {
  }
  AD_USERDEF_FORM {
  }
```

### ASP

```mermaid
erDiagram
  ASP_LEVEL ||--o{ ASP_CLIENTLEVEL : "ASP Level"
  ASP_LEVEL ||--o{ ASP_FORM : "ASP Level"
  ASP_LEVEL ||--o{ ASP_PROCESS : "ASP Level"
  ASP_LEVEL ||--o{ ASP_REF_LIST : "ASP Level"
  ASP_LEVEL ||--o{ ASP_TASK : "ASP Level"
  ASP_LEVEL ||--o{ ASP_WINDOW : "ASP Level"
  ASP_LEVEL ||--o{ ASP_WORKFLOW : "ASP Level"
  ASP_MODULE ||--o{ ASP_CLIENTLEVEL : "ASP Module"
  ASP_MODULE ||--o{ ASP_LEVEL : "ASP Module"
  ASP_PROCESS ||--o{ ASP_PROCESS_PARA : "ASP Process"
  ASP_TAB ||--o{ ASP_FIELD : "ASP Tab"
  ASP_WINDOW ||--o{ ASP_TAB : "ASP Window"
  ASP_CLIENTEXCEPTION {
  }
```

### ASU

```mermaid
erDiagram
  ASU_1099BOX {
  }
```

### B

```mermaid
erDiagram
  B_BUYER ||--o{ B_BID : "User/Contact"
  B_BUYER ||--o{ B_BUYERFUNDS : "User/Contact"
  B_BUYERFUNDS ||--o{ B_BID : "Buyer Funds"
  B_SELLER ||--o{ B_OFFER : "User/Contact"
  B_SELLER ||--o{ B_SELLERFUNDS : "User/Contact"
  B_SELLERFUNDS ||--o{ B_OFFER : "Seller Funds"
  B_TOPIC ||--o{ B_BID : "Topic"
  B_TOPIC ||--o{ B_BIDCOMMENT : "Topic"
  B_TOPIC ||--o{ B_OFFER : "Topic"
  B_TOPICCATEGORY ||--o{ B_TOPIC : "Topic Category"
  B_TOPICTYPE ||--o{ B_TOPIC : "Topic Type"
  B_TOPICTYPE ||--o{ B_TOPICCATEGORY : "Topic Type"
```

### C

```mermaid
erDiagram
  C_ACCTSCHEMA ||--o{ C_ACCTSCHEMA_ELEMENT : "Accounting Schema"
  C_ACCTSCHEMA ||--o{ C_REVENUERECOGNITION_PLAN : "Accounting Schema"
  C_ACCTSCHEMA ||--o{ C_VALIDCOMBINATION : "Accounting Schema"
  C_ACTIVITY ||--o{ C_ACCTSCHEMA_ELEMENT : "Activity"
  C_ACTIVITY ||--o{ C_CASH : "Activity"
  C_ACTIVITY ||--o{ C_CASHPLAN : "Activity"
  C_ACTIVITY ||--o{ C_INVOICE : "Activity"
  C_ACTIVITY ||--o{ C_INVOICEBATCH : "Activity"
  C_ACTIVITY ||--o{ C_ORDER : "Activity"
  C_ACTIVITY ||--o{ C_PAYMENT : "Activity"
  C_ACTIVITY ||--o{ C_PAYMENTTRANSACTION : "Activity"
  C_ACTIVITY ||--o{ C_PROJECT : "Activity"
  C_ACTIVITY ||--o{ C_VALIDCOMBINATION : "Activity"
  C_BANKACCOUNT ||--o{ C_BANKSTATEMENT : "Bank Account"
  C_BANKACCOUNT ||--o{ C_BANKTRANSFER : "From Bank Account"
  C_BANKACCOUNT ||--o{ C_CASH : "Bank Account"
  C_BANKACCOUNT ||--o{ C_DEPOSITBATCH : "Bank Account"
  C_BANKACCOUNT ||--o{ C_ELEMENTVALUE : "Bank Account"
  C_BANKACCOUNT ||--o{ C_PAYMENT : "Bank Account"
  C_BANKACCOUNT ||--o{ C_PAYMENTPROCESSOR : "Bank Account"
  C_BANKACCOUNT ||--o{ C_PAYMENTTRANSACTION : "Bank Account"
  C_BANKACCOUNT ||--o{ C_POS : "Bank Account"
  C_BANKTRANSFER ||--o{ C_ALLOCATIONLINE : "Bank Transfer"
  C_BANKTRANSFER ||--o{ C_PAYMENT : "Bank Transfer"
  C_BPARTNER ||--o{ C_ACCTSCHEMA_ELEMENT : "Business Partner"
  C_BPARTNER ||--o{ C_ALLOCATIONLINE : "Business Partner"
  C_BPARTNER ||--o{ C_BANKSTATEMENT : "Business Partner"
  C_BPARTNER ||--o{ C_BANKTRANSFER : "From Business Partner"
  C_BPARTNER ||--o{ C_BPARTNER_LOCATION : "Business Partner"
  C_BPARTNER ||--o{ C_BP_BANKACCOUNT : "Business Partner"
  C_BPARTNER ||--o{ C_CASHPLAN : "Business Partner"
  C_BPARTNER ||--o{ C_CHARGE : "Business Partner"
  C_BPARTNER ||--o{ C_COMMISSION : "Business Partner"
  C_BPARTNER ||--o{ C_DUNNINGRUNENTRY : "Business Partner"
  C_BPARTNER ||--o{ C_INVOICE : "Business Partner"
  C_BPARTNER ||--o{ C_INVOICEBATCH : "Business Partner"
  C_BPARTNER ||--o{ C_OPPORTUNITY : "Business Partner"
  C_BPARTNER ||--o{ C_ORDER : "Business Partner"
  C_BPARTNER ||--o{ C_PAYMENT : "Business Partner"
  C_BPARTNER ||--o{ C_PAYMENTTRANSACTION : "Business Partner"
  C_BPARTNER ||--o{ C_POS : "Template B.Partner"
  C_BPARTNER ||--o{ C_PROJECT : "Business Partner"
  C_BPARTNER ||--o{ C_RFQ : "Business Partner"
  C_BPARTNER ||--o{ C_TAXDEFINITION : "Business Partner"
  C_BPARTNER ||--o{ C_VALIDCOMBINATION : "Business Partner"
  C_BPARTNER_LOCATION ||--o{ C_DUNNINGRUNENTRY : "Partner Location"
  C_BPARTNER_LOCATION ||--o{ C_INVOICE : "Partner Location"
  C_BPARTNER_LOCATION ||--o{ C_INVOICEBATCH : "Partner Location"
  C_BPARTNER_LOCATION ||--o{ C_ORDER : "Partner Location"
  C_BPARTNER_LOCATION ||--o{ C_PROJECT : "Partner Location"
  C_BPARTNER_LOCATION ||--o{ C_RFQ : "Partner Location"
  C_BP_BANKACCOUNT ||--o{ C_PAYMENT : "Partner Bank Account"
  C_BP_BANKACCOUNT ||--o{ C_PAYMENTTRANSACTION : "Partner Bank Account"
  C_CAMPAIGN ||--o{ C_ACCTSCHEMA_ELEMENT : "Campaign"
  C_CAMPAIGN ||--o{ C_CASH : "Campaign"
  C_CAMPAIGN ||--o{ C_CASHPLAN : "Campaign"
  C_CAMPAIGN ||--o{ C_INVOICE : "Campaign"
  C_CAMPAIGN ||--o{ C_OPPORTUNITY : "Campaign"
  C_CAMPAIGN ||--o{ C_ORDER : "Campaign"
  C_CAMPAIGN ||--o{ C_PAYMENT : "Campaign"
  C_CAMPAIGN ||--o{ C_PAYMENTTRANSACTION : "Campaign"
  C_CAMPAIGN ||--o{ C_PROJECT : "Campaign"
  C_CAMPAIGN ||--o{ C_VALIDCOMBINATION : "Campaign"
  C_CASH ||--o{ C_ALLOCATIONLINE : "Cash Journal Line"
  C_CASH ||--o{ C_INVOICE : "Cash Journal Line"
  C_CASH ||--o{ C_ORDER : "Cash Journal Line"
  C_CASHBOOK ||--o{ C_CASH : "Cash Book"
  C_CASHBOOK ||--o{ C_PAYMENT : "Cash Book"
  C_CASHBOOK ||--o{ C_PAYMENTTRANSACTION : "Cash Book"
  C_CASHBOOK ||--o{ C_POS : "Cash Book"
  C_CASHPLAN ||--o{ C_INVOICE : "Cash Plan Line"
  C_CASHPLAN ||--o{ C_ORDER : "Cash Plan Line"
  C_CHARGE ||--o{ C_ALLOCATIONLINE : "Charge"
  C_CHARGE ||--o{ C_BANKSTATEMENT : "Charge"
  C_CHARGE ||--o{ C_BANKTRANSFER : "From Charge"
  C_CHARGE ||--o{ C_CASH : "Charge"
  C_CHARGE ||--o{ C_CASHPLAN : "Charge"
  C_CHARGE ||--o{ C_COMMISSION : "Charge"
  C_CHARGE ||--o{ C_INVOICE : "Charge"
  C_CHARGE ||--o{ C_INVOICEBATCH : "Charge"
  C_CHARGE ||--o{ C_ORDER : "Charge"
  C_CHARGE ||--o{ C_PAYMENT : "Charge"
  C_CHARGE ||--o{ C_PAYMENTTRANSACTION : "Charge"
  C_CONVERSIONTYPE ||--o{ C_BANKTRANSFER : "Currency Type"
  C_CONVERSIONTYPE ||--o{ C_INVOICE : "Currency Type"
  C_CONVERSIONTYPE ||--o{ C_INVOICEBATCH : "Currency Type"
  C_CONVERSIONTYPE ||--o{ C_ORDER : "Currency Type"
  C_CONVERSIONTYPE ||--o{ C_PAYMENT : "Currency Type"
  C_CONVERSIONTYPE ||--o{ C_PAYMENTTRANSACTION : "Currency Type"
  C_COUNTRY ||--o{ C_LOCATION : "Country"
  C_COUNTRY ||--o{ C_TAX : "Country"
  C_CURRENCY ||--o{ C_ACCTSCHEMA : "Currency"
  C_CURRENCY ||--o{ C_BANKACCOUNT : "Currency"
  C_CURRENCY ||--o{ C_BANKSTATEMENT : "Currency"
  C_CURRENCY ||--o{ C_BANKTRANSFER : "From Bank Currency"
  C_CURRENCY ||--o{ C_CASH : "Currency"
  C_CURRENCY ||--o{ C_CASHBOOK : "Currency"
  C_CURRENCY ||--o{ C_COMMISSION : "Currency"
  C_CURRENCY ||--o{ C_COUNTRY : "Currency"
  C_CURRENCY ||--o{ C_DEPOSITBATCH : "Currency"
  C_CURRENCY ||--o{ C_DUNNINGRUNENTRY : "Currency"
  C_CURRENCY ||--o{ C_ELEMENTVALUE : "Currency"
  C_CURRENCY ||--o{ C_INVOICE : "Currency"
  C_CURRENCY ||--o{ C_INVOICEBATCH : "Currency"
  C_CURRENCY ||--o{ C_OPPORTUNITY : "Currency"
  C_CURRENCY ||--o{ C_ORDER : "Currency"
  C_CURRENCY ||--o{ C_PAYMENT : "Currency"
  C_CURRENCY ||--o{ C_PAYMENTPROCESSOR : "Currency"
  C_CURRENCY ||--o{ C_PAYMENTTRANSACTION : "Currency"
  C_CURRENCY ||--o{ C_PROJECT : "Currency"
  C_CURRENCY ||--o{ C_REVENUERECOGNITION_PLAN : "Currency"
  C_CURRENCY ||--o{ C_RFQ : "Currency"
  C_DEPOSITBATCH ||--o{ C_BANKSTATEMENT : "Deposit Batch"
  C_DEPOSITBATCH ||--o{ C_PAYMENT : "Deposit Batch"
  C_DOCTYPE ||--o{ C_BANKSTATEMENT : "Document Type"
  C_DOCTYPE ||--o{ C_DEPOSITBATCH : "Document Type"
  C_DOCTYPE ||--o{ C_INVOICE : "Document Type"
  C_DOCTYPE ||--o{ C_INVOICEBATCH : "Document Type"
  C_DOCTYPE ||--o{ C_ORDER : "Document Type"
  C_DOCTYPE ||--o{ C_PAYMENT : "Document Type"
  C_DOCTYPE ||--o{ C_POS : "Document Type"
  C_ELEMENTVALUE ||--o{ C_ACCTSCHEMA_ELEMENT : "Account Element"
  C_ELEMENTVALUE ||--o{ C_CASH : "User Element List 1"
  C_ELEMENTVALUE ||--o{ C_CASHPLAN : "User Element List 1"
  C_ELEMENTVALUE ||--o{ C_INVOICE : "User Element List 1"
  C_ELEMENTVALUE ||--o{ C_INVOICEBATCH : "User Element List 1"
  C_ELEMENTVALUE ||--o{ C_ORDER : "User Element List 1, User Element List 2"
  C_ELEMENTVALUE ||--o{ C_PAYMENT : "User Element List 1"
  C_ELEMENTVALUE ||--o{ C_PAYMENTTRANSACTION : "User Element List 1"
  C_ELEMENTVALUE ||--o{ C_VALIDCOMBINATION : "Account"
  C_INVOICE ||--o{ C_ALLOCATIONLINE : "Invoice"
  C_INVOICE ||--o{ C_BANKSTATEMENT : "Invoice"
  C_INVOICE ||--o{ C_CASH : "Invoice"
  C_INVOICE ||--o{ C_INVOICEBATCH : "Invoice, Invoice Line"
  C_INVOICE ||--o{ C_PAYMENT : "Invoice"
  C_INVOICE ||--o{ C_PAYMENTTRANSACTION : "Invoice"
  C_INVOICE ||--o{ C_REVENUERECOGNITION_PLAN : "Invoice Line"
  C_LOCATION ||--o{ C_ACCTSCHEMA_ELEMENT : "Address"
  C_LOCATION ||--o{ C_BPARTNER_LOCATION : "Address"
  C_LOCATION ||--o{ C_VALIDCOMBINATION : "Location From"
  C_OPPORTUNITY ||--o{ C_ORDER : "Sales Opportunity"
  C_ORDER ||--o{ C_ALLOCATIONLINE : "Order"
  C_ORDER ||--o{ C_INVOICE : "Order, Sales Order Line"
  C_ORDER ||--o{ C_OPPORTUNITY : "Order"
  C_ORDER ||--o{ C_PAYMENT : "Order"
  C_ORDER ||--o{ C_PAYMENTTRANSACTION : "Order"
  C_ORDER ||--o{ C_PROJECT : "Order"
  C_ORDER ||--o{ C_PROJECTPHASE : "Order"
  C_ORDER ||--o{ C_RFQ : "Order"
  C_PAYMENT ||--o{ C_ALLOCATIONLINE : "Payment"
  C_PAYMENT ||--o{ C_BANKSTATEMENT : "Payment"
  C_PAYMENT ||--o{ C_CASH : "Payment"
  C_PAYMENT ||--o{ C_DEPOSITBATCH : "Payment"
  C_PAYMENT ||--o{ C_INVOICE : "Payment"
  C_PAYMENT ||--o{ C_ORDER : "Payment"
  C_PAYMENT ||--o{ C_PAYMENTTRANSACTION : "Payment"
  C_PAYMENTPROCESSOR ||--o{ C_BP_BANKACCOUNT : "Payment Processor"
  C_PAYMENTPROCESSOR ||--o{ C_PAYMENT : "Payment Processor"
  C_PAYMENTPROCESSOR ||--o{ C_PAYMENTTRANSACTION : "Payment Processor"
  C_PAYMENTTERM ||--o{ C_BPARTNER : "Payment Term"
  C_PAYMENTTERM ||--o{ C_INVOICE : "Payment Term"
  C_PAYMENTTERM ||--o{ C_ORDER : "Payment Term"
  C_PAYMENTTERM ||--o{ C_PROJECT : "Payment Term"
  C_POS ||--o{ C_ORDER : "POS Terminal"
  C_PROJECT ||--o{ C_ACCTSCHEMA_ELEMENT : "Project"
  C_PROJECT ||--o{ C_CASH : "Project"
  C_PROJECT ||--o{ C_CASHPLAN : "Project"
  C_PROJECT ||--o{ C_INVOICE : "Project"
  C_PROJECT ||--o{ C_INVOICEBATCH : "Project"
  C_PROJECT ||--o{ C_ORDER : "Project"
  C_PROJECT ||--o{ C_PAYMENT : "Project"
  C_PROJECT ||--o{ C_PAYMENTTRANSACTION : "Project"
  C_PROJECT ||--o{ C_PROJECTPHASE : "Project"
  C_PROJECT ||--o{ C_VALIDCOMBINATION : "Project"
  C_PROJECTPHASE ||--o{ C_CASHPLAN : "Project Phase"
  C_PROJECTPHASE ||--o{ C_INVOICE : "Project Phase"
  C_PROJECTPHASE ||--o{ C_ORDER : "Project Phase"
  C_PROJECTPHASE ||--o{ C_PROJECT : "Project Phase"
  C_TAX ||--o{ C_INVOICE : "Tax"
  C_TAX ||--o{ C_INVOICEBATCH : "Tax"
  C_TAX ||--o{ C_ORDER : "Tax"
  C_TAX ||--o{ C_TAXDEFINITION : "Tax"
  C_VALIDCOMBINATION ||--o{ C_REVENUERECOGNITION_PLAN : "Product Revenue"
```

125 more entit(ies) of this area are not drawn (the best connected are).

### CM

```mermaid
erDiagram
  CM_ACCESSPROFILE ||--o{ CM_ACCESSCONTAINER : "CM_ACCESSPROFILE_ID"
  CM_ACCESSPROFILE ||--o{ CM_ACCESSLISTBPGROUP : "CM_ACCESSPROFILE_ID"
  CM_ACCESSPROFILE ||--o{ CM_ACCESSLISTROLE : "CM_ACCESSPROFILE_ID"
  CM_ACCESSPROFILE ||--o{ CM_ACCESSMEDIA : "CM_ACCESSPROFILE_ID"
  CM_ACCESSPROFILE ||--o{ CM_ACCESSNEWSCHANNEL : "CM_ACCESSPROFILE_ID"
  CM_ACCESSPROFILE ||--o{ CM_ACCESSSTAGE : "CM_ACCESSPROFILE_ID"
  CM_AD_CAT ||--o{ CM_AD : "CM_AD_CAT_ID"
  CM_AD_CAT ||--o{ CM_TEMPLATE_AD_CAT : "CM_AD_CAT_ID"
  CM_CHAT ||--o{ CM_CHATENTRY : "Chat"
  CM_CHAT ||--o{ CM_CHATUPDATE : "Chat"
  CM_CHATTYPE ||--o{ CM_CHAT : "Chat Type"
  CM_CHATTYPE ||--o{ CM_CHATTYPEUPDATE : "Chat Type"
  CM_CONTAINER ||--o{ CM_ACCESSCONTAINER : "CM_CONTAINER_ID"
  CM_CONTAINER ||--o{ CM_CONTAINERTTABLE : "CM_CONTAINER_ID"
  CM_CONTAINER ||--o{ CM_CONTAINER_ELEMENT : "CM_CONTAINER_ID"
  CM_CONTAINER ||--o{ CM_CONTAINER_URL : "CM_CONTAINER_ID"
  CM_CONTAINER ||--o{ CM_WEBPROJECT_DOMAIN : "CM_CONTAINER_ID"
  CM_CSTAGE ||--o{ CM_ACCESSSTAGE : "CM_CSTAGE_ID"
  CM_CSTAGE ||--o{ CM_CSTAGETTABLE : "CM_CSTAGE_ID"
  CM_CSTAGE ||--o{ CM_CSTAGE_ELEMENT : "CM_CSTAGE_ID"
  CM_MEDIA ||--o{ CM_ACCESSMEDIA : "CM_MEDIA_ID"
  CM_MEDIA ||--o{ CM_AD : "CM_MEDIA_ID"
  CM_MEDIA ||--o{ CM_MEDIADEPLOY : "CM_MEDIA_ID"
  CM_MEDIA_SERVER ||--o{ CM_MEDIADEPLOY : "CM_MEDIA_SERVER_ID"
  CM_NEWSCHANNEL ||--o{ CM_ACCESSNEWSCHANNEL : "CM_NEWSCHANNEL_ID"
  CM_NEWSCHANNEL ||--o{ CM_NEWSITEM : "CM_NEWSCHANNEL_ID"
  CM_TEMPLATE ||--o{ CM_CONTAINER : "CM_TEMPLATE_ID"
  CM_TEMPLATE ||--o{ CM_CSTAGE : "CM_TEMPLATE_ID"
  CM_TEMPLATE ||--o{ CM_TEMPLATETABLE : "CM_TEMPLATE_ID"
  CM_TEMPLATE ||--o{ CM_TEMPLATE_AD_CAT : "CM_TEMPLATE_ID"
  CM_TEMPLATETABLE ||--o{ CM_CONTAINERTTABLE : "CM_TEMPLATETABLE_ID"
  CM_TEMPLATETABLE ||--o{ CM_CSTAGETTABLE : "CM_TEMPLATETABLE_ID"
  CM_WEBPROJECT ||--o{ CM_AD_CAT : "CM_WEBPROJECT_ID"
  CM_WEBPROJECT ||--o{ CM_BROADCASTSERVER : "CM_WEBPROJECT_ID"
  CM_WEBPROJECT ||--o{ CM_CONTAINER : "CM_WEBPROJECT_ID"
  CM_WEBPROJECT ||--o{ CM_CSTAGE : "CM_WEBPROJECT_ID"
  CM_WEBPROJECT ||--o{ CM_MEDIA : "CM_WEBPROJECT_ID"
  CM_WEBPROJECT ||--o{ CM_MEDIA_SERVER : "CM_WEBPROJECT_ID"
  CM_WEBPROJECT ||--o{ CM_NEWSCHANNEL : "CM_WEBPROJECT_ID"
  CM_WEBPROJECT ||--o{ CM_TEMPLATE : "CM_WEBPROJECT_ID"
  CM_WEBPROJECT ||--o{ CM_WEBPROJECT_DOMAIN : "CM_WEBPROJECT_ID"
  CM_WIKITOKEN {
  }
```

### DD

```mermaid
erDiagram
  DD_NETWORKDISTRIBUTION {
  }
  DD_ORDER {
  }
```

### EXP

```mermaid
erDiagram
  EXP_PROCESSOR ||--o{ EXP_PROCESSORPARAMETER : "Export Processor"
  EXP_PROCESSOR_TYPE ||--o{ EXP_PROCESSOR : "Export Processor Type"
  EXP_FORMAT {
  }
```

### FACT

```mermaid
erDiagram
  FACT_ACCT ||--o{ FACT_RECONCILIATION : "Accounting Fact"
  FACT_ACCT_SUMMARY {
  }
```

### GL

```mermaid
erDiagram
  GL_BUDGET ||--o{ GL_BUDGETCONTROL : "Budget"
  GL_BUDGET ||--o{ GL_JOURNAL : "Budget"
  GL_CATEGORY ||--o{ GL_JOURNAL : "GL Category"
  GL_CATEGORY ||--o{ GL_JOURNALBATCH : "GL Category"
  GL_CATEGORY ||--o{ GL_JOURNALGENERATOR : "GL Category"
  GL_CATEGORY ||--o{ GL_JOURNALGENERATORSOURCE : "GL Category"
  GL_FUND ||--o{ GL_FUNDRESTRICTION : "GL Fund"
  GL_JOURNALBATCH ||--o{ GL_JOURNAL : "Journal Batch"
  GL_JOURNALGENERATOR ||--o{ GL_JOURNALGENERATORSOURCE : "Generator Line"
  GL_DISTRIBUTION {
  }
```

### HR

```mermaid
erDiagram
  HR_CONCEPT ||--o{ HR_ATTRIBUTE : "Payroll Concept"
  HR_CONCEPT ||--o{ HR_CONCEPT_ACCT : "Payroll Concept"
  HR_CONCEPT ||--o{ HR_MOVEMENT : "Payroll Concept"
  HR_CONCEPT ||--o{ HR_PAYROLLCONCEPT : "Payroll Concept"
  HR_CONCEPT_CATEGORY ||--o{ HR_CONCEPT : "Payroll Concept Category"
  HR_CONCEPT_CATEGORY ||--o{ HR_MOVEMENT : "Payroll Concept Category"
  HR_CONTRACT ||--o{ HR_PAYROLL : "Payroll Contract"
  HR_DEPARTMENT ||--o{ HR_ATTRIBUTE : "Payroll Department"
  HR_DEPARTMENT ||--o{ HR_CONCEPT : "Payroll Department"
  HR_DEPARTMENT ||--o{ HR_EMPLOYEE : "Payroll Department"
  HR_DEPARTMENT ||--o{ HR_JOB : "Payroll Department"
  HR_DEPARTMENT ||--o{ HR_LIST : "Payroll Department"
  HR_DEPARTMENT ||--o{ HR_MOVEMENT : "Payroll Department"
  HR_DEPARTMENT ||--o{ HR_PROCESS : "Payroll Department"
  HR_EMPLOYEE ||--o{ HR_ATTRIBUTE : "Payroll Employee"
  HR_EMPLOYEE ||--o{ HR_LIST : "Payroll Employee"
  HR_EMPLOYEE ||--o{ HR_PROCESS : "Payroll Employee"
  HR_JOB ||--o{ HR_ATTRIBUTE : "Payroll Job"
  HR_JOB ||--o{ HR_CONCEPT : "Payroll Job"
  HR_JOB ||--o{ HR_EMPLOYEE : "Payroll Job"
  HR_JOB ||--o{ HR_MOVEMENT : "Payroll Job"
  HR_JOB ||--o{ HR_PROCESS : "Payroll Job"
  HR_LIST ||--o{ HR_LISTVERSION : "Payroll List"
  HR_LISTTYPE ||--o{ HR_LIST : "Payroll List Type"
  HR_LISTVERSION ||--o{ HR_LISTLINE : "Payroll List Version"
  HR_PAYROLL ||--o{ HR_ATTRIBUTE : "Payroll"
  HR_PAYROLL ||--o{ HR_CONCEPT : "Payroll"
  HR_PAYROLL ||--o{ HR_EMPLOYEE : "Payroll"
  HR_PAYROLL ||--o{ HR_LIST : "Payroll"
  HR_PAYROLL ||--o{ HR_PAYROLLCONCEPT : "Payroll"
  HR_PAYROLL ||--o{ HR_PERIOD : "Payroll"
  HR_PAYROLL ||--o{ HR_PROCESS : "Payroll"
  HR_PAYROLL ||--o{ HR_YEAR : "Payroll"
  HR_PERIOD ||--o{ HR_PROCESS : "Payroll Period"
  HR_PROCESS ||--o{ HR_MOVEMENT : "Payroll Process"
  HR_YEAR ||--o{ HR_PERIOD : "Payroll Year"
```

### IMP

```mermaid
erDiagram
  IMP_PROCESSOR ||--o{ IMP_PROCESSORPARAMETER : "Import Processor"
  IMP_PROCESSOR_TYPE ||--o{ IMP_PROCESSOR : "Import Processor Type"
```

### K

```mermaid
erDiagram
  K_CATEGORY ||--o{ K_CATEGORYVALUE : "K_CATEGORY_ID"
  K_CATEGORY ||--o{ K_ENTRYCATEGORY : "K_CATEGORY_ID"
  K_CATEGORYVALUE ||--o{ K_ENTRYCATEGORY : "K_CATEGORYVALUE_ID"
  K_ENTRY ||--o{ K_COMMENT : "K_ENTRY_ID"
  K_ENTRY ||--o{ K_ENTRYCATEGORY : "K_ENTRY_ID"
  K_ENTRY ||--o{ K_ENTRYRELATED : "K_ENTRY_ID"
  K_SOURCE ||--o{ K_ENTRY : "K_SOURCE_ID"
  K_TOPIC ||--o{ K_ENTRY : "K_TOPIC_ID"
  K_TYPE ||--o{ K_TOPIC : "K_TYPE_ID"
  K_INDEX {
  }
  K_INDEXSTOP {
  }
  K_SYNONYM {
  }
```

### M

```mermaid
erDiagram
  M_ATTRIBUTE ||--o{ M_ATTRIBUTEINSTANCE : "Attribute"
  M_ATTRIBUTESET ||--o{ M_ATTRIBUTESETINSTANCE : "Attribute Set"
  M_ATTRIBUTESET ||--o{ M_PRODUCT : "Attribute Set"
  M_ATTRIBUTESETINSTANCE ||--o{ M_ATTRIBUTEINSTANCE : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_BOMPRODUCT : "M_ATTRIBUTESETINSTANCE_ID"
  M_ATTRIBUTESETINSTANCE ||--o{ M_COST : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_COSTDETAIL : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_COSTHISTORY : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_COSTQUEUE : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_INOUT : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_INVENTORY : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_MATCHINV : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_MOVEMENT : "Attribute Set Instance To"
  M_ATTRIBUTESETINSTANCE ||--o{ M_PRODUCT : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_PRODUCTION : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_REQUISITION : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_TRANSACTION : "Attribute Set Instance"
  M_ATTRIBUTESETINSTANCE ||--o{ M_TRANSACTIONALLOCATION : "Attribute Set Instance"
  M_BOM ||--o{ M_BOMPRODUCT : "M_BOM_ID"
  M_CHANGENOTICE ||--o{ M_BOM : "M_CHANGENOTICE_ID"
  M_CHANGENOTICE ||--o{ M_BOMPRODUCT : "M_CHANGENOTICE_ID"
  M_COSTDETAIL ||--o{ M_COSTHISTORY : "Cost Detail"
  M_COSTELEMENT ||--o{ M_COST : "Cost Element"
  M_COSTELEMENT ||--o{ M_COSTDETAIL : "Cost Element"
  M_COSTELEMENT ||--o{ M_COSTHISTORY : "Cost Element"
  M_COSTELEMENT ||--o{ M_COSTQUEUE : "Cost Element"
  M_COSTTYPE ||--o{ M_COST : "Cost Type"
  M_COSTTYPE ||--o{ M_COSTHISTORY : "Cost Type"
  M_COSTTYPE ||--o{ M_COSTQUEUE : "Cost Type"
  M_DISCOUNTSCHEMA ||--o{ M_PRICELIST_VERSION : "Discount Schema"
  M_FORECAST ||--o{ M_DEMANDDETAIL : "Forecast Line"
  M_INOUT ||--o{ M_COSTDETAIL : "Shipment/Receipt Line"
  M_INOUT ||--o{ M_MATCHINV : "Shipment/Receipt Line"
  M_INOUT ||--o{ M_PACKAGE : "Shipment/Receipt, Shipment/Receipt Line"
  M_INOUT ||--o{ M_PRODUCTION : "Shipment/Receipt Line"
  M_INOUT ||--o{ M_RMA : "Shipment/Receipt, Shipment/Receipt Line"
  M_INOUT ||--o{ M_SHIPPINGTRANSACTION : "Shipment/Receipt"
  M_INOUT ||--o{ M_TRANSACTION : "Shipment/Receipt Line"
  M_INOUT ||--o{ M_TRANSACTIONALLOCATION : "Shipment/Receipt Line"
  M_INVENTORY ||--o{ M_COSTDETAIL : "Phys.Inventory Line"
  M_INVENTORY ||--o{ M_TRANSACTION : "Phys.Inventory Line"
  M_INVENTORY ||--o{ M_TRANSACTIONALLOCATION : "Phys.Inventory Line"
  M_LOCATOR ||--o{ M_INOUT : "Locator"
  M_LOCATOR ||--o{ M_INVENTORY : "Locator"
  M_LOCATOR ||--o{ M_MOVEMENT : "Locator To"
  M_LOCATOR ||--o{ M_PRODUCT : "Locator"
  M_LOCATOR ||--o{ M_PRODUCTION : "Locator"
  M_LOCATOR ||--o{ M_PRODUCTIONPLAN : "Locator"
  M_LOCATOR ||--o{ M_TRANSACTION : "Locator"
  M_LOCATOR ||--o{ M_WAREHOUSE : "Reservation Locator"
  M_MATCHINV ||--o{ M_COSTDETAIL : "Match Invoice"
  M_MOVEMENT ||--o{ M_COSTDETAIL : "Move Line"
  M_MOVEMENT ||--o{ M_TRANSACTION : "Move Line"
  M_PACKAGE ||--o{ M_SHIPPINGTRANSACTION : "Package"
  M_PRICELIST ||--o{ M_FORECAST : "Price List"
  M_PRICELIST ||--o{ M_PRICELIST_VERSION : "Price List"
  M_PRICELIST ||--o{ M_REQUISITION : "Price List"
  M_PRODUCT ||--o{ M_BOM : "M_PRODUCT_ID"
  M_PRODUCT ||--o{ M_BOMPRODUCT : "M_PRODUCTBOM_ID"
  M_PRODUCT ||--o{ M_COST : "Product"
  M_PRODUCT ||--o{ M_COSTDETAIL : "Product"
  M_PRODUCT ||--o{ M_COSTHISTORY : "Product"
  M_PRODUCT ||--o{ M_COSTQUEUE : "Product"
  M_PRODUCT ||--o{ M_DISCOUNTSCHEMA : "Product"
  M_PRODUCT ||--o{ M_FORECAST : "Product"
  M_PRODUCT ||--o{ M_INOUT : "Product"
  M_PRODUCT ||--o{ M_INVENTORY : "Product"
  M_PRODUCT ||--o{ M_MATCHINV : "Product"
  M_PRODUCT ||--o{ M_MOVEMENT : "Product"
  M_PRODUCT ||--o{ M_PACKAGE : "Product"
  M_PRODUCT ||--o{ M_PRODUCTION : "Product"
  M_PRODUCT ||--o{ M_PRODUCTIONPLAN : "Product"
  M_PRODUCT ||--o{ M_REQUISITION : "Product"
  M_PRODUCT ||--o{ M_RMA : "Product"
  M_PRODUCT ||--o{ M_TRANSACTION : "Product"
  M_PRODUCT ||--o{ M_TRANSACTIONALLOCATION : "Product"
  M_PRODUCTION ||--o{ M_COSTDETAIL : "Production Line"
  M_PRODUCTION ||--o{ M_PRODUCTIONPLAN : "Production"
  M_PRODUCTION ||--o{ M_TRANSACTION : "Production Line"
  M_PRODUCTION ||--o{ M_TRANSACTIONALLOCATION : "Production Line"
  M_PRODUCTIONPLAN ||--o{ M_PRODUCTION : "Production Plan"
  M_PRODUCT_CATEGORY ||--o{ M_DISCOUNTSCHEMA : "Product Category"
  M_PRODUCT_CATEGORY ||--o{ M_PRODUCT : "Product Category"
  M_REQUISITION ||--o{ M_DEMANDDETAIL : "Requisition Line"
  M_RMA ||--o{ M_INOUT : "RMA, RMA Line"
  M_SHIPPER ||--o{ M_INOUT : "Shipper"
  M_SHIPPER ||--o{ M_MOVEMENT : "Shipper"
  M_SHIPPER ||--o{ M_PACKAGE : "Shipper"
  M_SHIPPER ||--o{ M_SHIPPERLABELS : "Shipper"
  M_SHIPPER ||--o{ M_SHIPPERPACKAGING : "Shipper"
  M_SHIPPER ||--o{ M_SHIPPERPICKUPTYPES : "Shipper"
  M_SHIPPER ||--o{ M_SHIPPINGTRANSACTION : "Shipper"
  M_SHIPPERCFG ||--o{ M_SHIPPER : "Shipper Configuration"
  M_SHIPPERLABELS ||--o{ M_PACKAGE : "Shipper Labels"
  M_SHIPPERLABELS ||--o{ M_SHIPPINGTRANSACTION : "Shipper Labels"
  M_SHIPPERPACKAGING ||--o{ M_PACKAGE : "Shipper Packaging"
  M_SHIPPERPACKAGING ||--o{ M_SHIPPINGTRANSACTION : "Shipper Packaging"
  M_SHIPPERPICKUPTYPES ||--o{ M_PACKAGE : "Shipper Pickup Types"
  M_SHIPPERPICKUPTYPES ||--o{ M_SHIPPINGTRANSACTION : "Shipper Pickup Types"
  M_TRANSACTION ||--o{ M_TRANSACTIONALLOCATION : "Out Transaction"
  M_WAREHOUSE ||--o{ M_FORECAST : "Warehouse"
  M_WAREHOUSE ||--o{ M_INOUT : "Warehouse"
  M_WAREHOUSE ||--o{ M_INVENTORY : "Warehouse"
  M_WAREHOUSE ||--o{ M_LOCATOR : "Warehouse"
  M_WAREHOUSE ||--o{ M_MOVEMENT : "Warehouse"
  M_WAREHOUSE ||--o{ M_REQUISITION : "Warehouse"
  M_WAREHOUSE ||--o{ M_SHIPPINGTRANSACTION : "Warehouse"
  M_PROMOTION {
  }
```

63 more entit(ies) of this area are not drawn (the best connected are).

### MFA

```mermaid
erDiagram
  MFA_METHOD ||--o{ MFA_REGISTRATION : "MFA Method"
  MFA_METHOD ||--o{ MFA_RULE : "MFA Method"
  MFA_REGISTEREDDEVICE {
  }
```

### OTHER

```mermaid
erDiagram
  TESTUU ||--o{ TESTUUDET : "Alternate Test UU"
  DBREPLICASYNCVERIFIER {
  }
  DUAL {
  }
  TEST {
  }
```

### PA

```mermaid
erDiagram
  PA_BENCHMARK ||--o{ PA_BENCHMARKDATA : "Benchmark"
  PA_BENCHMARK ||--o{ PA_MEASURE : "Benchmark"
  PA_COLORSCHEMA ||--o{ PA_GOAL : "Color Schema"
  PA_DASHBOARDCONTENT ||--o{ PA_DASHBOARDCONTENT_ACCESS : "Dashboard Content"
  PA_DASHBOARDCONTENT ||--o{ PA_DASHBOARDPREFERENCE : "Dashboard Content"
  PA_DOCUMENTSTATUS ||--o{ PA_DOCUMENTSTATUSACCESS : "Document Status"
  PA_GOAL ||--o{ PA_DASHBOARDCONTENT : "Goal"
  PA_GOAL ||--o{ PA_GOALRESTRICTION : "Goal"
  PA_HIERARCHY ||--o{ PA_MEASURE : "Reporting Hierarchy"
  PA_MEASURE ||--o{ PA_ACHIEVEMENT : "Measure"
  PA_MEASURE ||--o{ PA_GOAL : "Measure"
  PA_MEASURECALC ||--o{ PA_MEASURE : "Measure Calculation"
  PA_MEASURECALC ||--o{ PA_RATIOELEMENT : "Measure Calculation"
  PA_RATIO ||--o{ PA_MEASURE : "Ratio"
  PA_RATIO ||--o{ PA_RATIOELEMENT : "Ratio"
  PA_REPORTCOLUMNSET ||--o{ PA_REPORT : "Report Column Set"
  PA_REPORTCOLUMNSET ||--o{ PA_REPORTCOLUMN : "Report Column Set"
  PA_REPORTCUBE ||--o{ PA_REPORT : "Report Cube"
  PA_REPORTLINE ||--o{ PA_REPORTSOURCE : "Report Line"
  PA_REPORTLINESET ||--o{ PA_REPORT : "Report Line Set"
  PA_REPORTLINESET ||--o{ PA_REPORTLINE : "Report Line Set"
  PA_SLA_CRITERIA ||--o{ PA_SLA_GOAL : "SLA Criteria"
  PA_SLA_GOAL ||--o{ PA_SLA_MEASURE : "SLA Goal"
```

### PP

```mermaid
erDiagram
  PP_COST_COLLECTOR ||--o{ PP_COST_COLLECTORMA : "Manufacturing Cost Collector"
  PP_ORDER ||--o{ PP_COST_COLLECTOR : "Manufacturing Order"
  PP_ORDER ||--o{ PP_MRP : "Manufacturing Order"
  PP_ORDER ||--o{ PP_ORDER_BOM : "Manufacturing Order"
  PP_ORDER ||--o{ PP_ORDER_COST : "Manufacturing Order"
  PP_ORDER ||--o{ PP_ORDER_NODE : "Manufacturing Order"
  PP_ORDER ||--o{ PP_ORDER_NODENEXT : "Manufacturing Order"
  PP_ORDER ||--o{ PP_ORDER_NODE_ASSET : "Manufacturing Order"
  PP_ORDER ||--o{ PP_ORDER_NODE_PRODUCT : "Manufacturing Order"
  PP_ORDER ||--o{ PP_ORDER_WORKFLOW : "Manufacturing Order"
  PP_ORDER_BOM ||--o{ PP_COST_COLLECTOR : "Manufacturing Order BOM Line"
  PP_ORDER_BOM ||--o{ PP_MRP : "Manufacturing Order BOM Line"
  PP_ORDER_NODE ||--o{ PP_COST_COLLECTOR : "Manufacturing Order Activity"
  PP_ORDER_NODE ||--o{ PP_ORDER_NODENEXT : "Manufacturing Order Activity Next"
  PP_ORDER_NODE ||--o{ PP_ORDER_NODE_ASSET : "Manufacturing Order Activity"
  PP_ORDER_NODE ||--o{ PP_ORDER_NODE_PRODUCT : "Manufacturing Order Activity"
  PP_ORDER_NODE ||--o{ PP_ORDER_WORKFLOW : "Manufacturing Order Activity"
  PP_ORDER_WORKFLOW ||--o{ PP_COST_COLLECTOR : "Manufacturing Order Workflow"
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_NODE : "Manufacturing Order Workflow"
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_NODE_ASSET : "Manufacturing Order Workflow"
  PP_ORDER_WORKFLOW ||--o{ PP_ORDER_NODE_PRODUCT : "Manufacturing Order Workflow"
  PP_PRODUCT_BOM ||--o{ PP_ORDER : "BOM &amp; Formula"
  PP_PRODUCT_BOM ||--o{ PP_PRODUCT_PLANNING : "BOM &amp; Formula"
  PP_ORDER_BOMLINEMA {
  }
  PP_WF_NODE_ASSET {
  }
  PP_WF_NODE_PRODUCT {
  }
```

### QM

```mermaid
erDiagram
  QM_SPECIFICATION {
  }
```

### R

```mermaid
erDiagram
  R_CATEGORY ||--o{ R_CATEGORYUPDATES : "Category"
  R_CATEGORY ||--o{ R_REQUEST : "Category"
  R_CATEGORY ||--o{ R_REQUESTACTION : "Category"
  R_GROUP ||--o{ R_GROUPUPDATES : "Group"
  R_GROUP ||--o{ R_REQUEST : "Group"
  R_GROUP ||--o{ R_REQUESTACTION : "Group"
  R_INTERESTAREA ||--o{ R_CONTACTINTEREST : "Interest Area"
  R_ISSUEPROJECT ||--o{ R_ISSUESOURCE : "R_ISSUEPROJECT_ID"
  R_ISSUERECOMMENDATION ||--o{ R_ISSUEKNOWN : "Issue Recommendation"
  R_ISSUESTATUS ||--o{ R_ISSUEKNOWN : "Issue Status"
  R_ISSUESYSTEM ||--o{ R_ISSUESOURCE : "R_ISSUESYSTEM_ID"
  R_ISSUEUSER ||--o{ R_ISSUESOURCE : "R_ISSUEUSER_ID"
  R_MAILTEXT ||--o{ R_REQUEST : "Mail Template"
  R_REQUEST ||--o{ R_ISSUEKNOWN : "Request"
  R_REQUEST ||--o{ R_REQUESTACTION : "Request"
  R_REQUEST ||--o{ R_REQUESTUPDATE : "Request"
  R_REQUEST ||--o{ R_REQUESTUPDATES : "Request"
  R_REQUESTPROCESSOR ||--o{ R_REQUESTPROCESSOR_ROUTE : "Request Processor"
  R_REQUESTTYPE ||--o{ R_REQUEST : "Request Type"
  R_REQUESTTYPE ||--o{ R_REQUESTACTION : "Request Type"
  R_REQUESTTYPE ||--o{ R_REQUESTPROCESSOR : "Request Type"
  R_REQUESTTYPE ||--o{ R_REQUESTPROCESSOR_ROUTE : "Request Type"
  R_REQUESTTYPE ||--o{ R_REQUESTTYPEUPDATES : "Request Type"
  R_RESOLUTION ||--o{ R_REQUEST : "Resolution"
  R_RESOLUTION ||--o{ R_REQUESTACTION : "Resolution"
  R_STANDARDRESPONSE ||--o{ R_REQUEST : "Standard Response"
  R_STATUS ||--o{ R_REQUEST : "Status"
  R_STATUS ||--o{ R_REQUESTACTION : "Status"
  R_STATUSCATEGORY ||--o{ R_REQUESTTYPE : "Status Category"
  R_STATUSCATEGORY ||--o{ R_STATUS : "Status Category"
```

### S

```mermaid
erDiagram
  S_RESOURCE ||--o{ S_RESOURCEASSIGNMENT : "Resource"
  S_RESOURCE ||--o{ S_RESOURCEUNAVAILABLE : "Resource"
  S_RESOURCEASSIGNMENT ||--o{ S_TIMEEXPENSE : "Resource Assignment"
  S_RESOURCETYPE ||--o{ S_RESOURCE : "Resource Type"
  S_TIMETYPE ||--o{ S_TIMEEXPENSE : "Time Type"
  S_TRAINING ||--o{ S_TRAINING_CLASS : "Training"
  S_EXPENSETYPE {
  }
```

### SSO

```mermaid
erDiagram
  SSO_PRINCIPALCONFIG {
  }
  SSO_PRINCIPLECONFIG {
  }
```

### T

```mermaid
erDiagram
  T_FACT_ACCT_HISTORY {
  }
```

### U

```mermaid
erDiagram
  U_WEBMENU ||--o{ U_ROLEMENU : "Web Menu"
  U_BLACKLISTCHEQUE {
  }
  U_POSTERMINAL {
  }
  U_WEB_PROPERTIES {
  }
```

### W

```mermaid
erDiagram
  W_CLICKCOUNT ||--o{ W_ADVERTISEMENT : "W_CLICKCOUNT_ID"
  W_CLICKCOUNT ||--o{ W_CLICK : "W_CLICKCOUNT_ID"
  W_COUNTERCOUNT ||--o{ W_ADVERTISEMENT : "W_COUNTERCOUNT_ID"
  W_COUNTERCOUNT ||--o{ W_COUNTER : "W_COUNTERCOUNT_ID"
  W_STORE ||--o{ W_MAILMSG : "W_STORE_ID"
  W_BASKET {
  }
```

### WS

```mermaid
erDiagram
  WS_WEBSERVICE ||--o{ WS_WEBSERVICEMETHOD : "Web Service"
  WS_WEBSERVICE ||--o{ WS_WEBSERVICETYPE : "Web Service"
  WS_WEBSERVICEMETHOD ||--o{ WS_WEBSERVICETYPE : "Web Service Method"
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICEFIELDINPUT : "Web Service Type"
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICEFIELDOUTPUT : "Web Service Type"
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICETYPEACCESS : "Web Service Type"
  WS_WEBSERVICETYPE ||--o{ WS_WEBSERVICE_PARA : "Web Service Type"
```

### X

```mermaid
erDiagram
  X_COMMODITYSHIPMENT {
  }
  X_DEPOSITBATCH {
  }
  X_DEPOSITBATCHLINE {
  }
  X_ONLINETRXHISTORY {
  }
  X_SHIPPER {
  }
  X_SHIPPERLABELS {
  }
  X_SHIPPERPACKAGING {
  }
  X_SHIPPERPICKUPTYPES {
  }
  X_SHIPPINGPROCESSOR {
  }
```
