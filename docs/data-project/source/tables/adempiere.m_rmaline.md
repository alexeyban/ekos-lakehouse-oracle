---
title: "ADEMPIERE.M_RMALINE"
order: 804
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6afc94
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_RMALINE

<!-- ekos:manual id="source-adempiere.m_rmaline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_RMALINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_RMA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_RMA.M_RMA_ID](../../source/tables/adempiere.m_rma.md) |  |  |  |
| 10 | `M_INOUTLINE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_INOUTLINE.M_INOUTLINE_ID](../../source/tables/adempiere.m_inoutline.md) |  |  |  |
| 11 | `QTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `AMT` | `NUMBER(22,2)` | null |  |  |  |  |  |  |
| 15 | `C_CHARGE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_CHARGE.C_CHARGE_ID](../../source/tables/adempiere.c_charge.md) |  |  |  |
| 16 | `LINE` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `LINENETAMT` | `NUMBER(22,2)` | null |  |  |  |  |  |  |
| 18 | `QTYDELIVERED` | `NUMBER(22,2)` | null |  |  |  |  |  |  |
| 19 | `QTYINVOICED` | `NUMBER` | null | yes |  |  |  |  |  |
| 20 | `REF_RMALINE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_RMALINE.M_RMALINE_ID](../../source/tables/adempiere.m_rmaline.md) |  |  |  |
| 21 | `M_RMALINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `C_TAX_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.C_TAX.C_TAX_ID](../../source/tables/adempiere.c_tax.md) |  |  |  |
| 23 | `M_PRODUCT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CHARGE](../../source/tables/adempiere.c_charge.md) | C_CHARGE_ID → C_CHARGE_ID | CCHARGE_MRMALINE |
| → references | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | C_TAX_ID → C_TAX_ID | CTAX_MRMALINE |
| → references | [ADEMPIERE.M_INOUTLINE](../../source/tables/adempiere.m_inoutline.md) | M_INOUTLINE_ID → M_INOUTLINE_ID | MINOUTLINE_MRMALINE |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MRMALINE |
| → references | [ADEMPIERE.M_RMA](../../source/tables/adempiere.m_rma.md) | M_RMA_ID → M_RMA_ID | MRMA_MRMALINE |
| → references | [ADEMPIERE.M_RMALINE](../../source/tables/adempiere.m_rmaline.md) | REF_RMALINE_ID → M_RMALINE_ID | REFRMALINE_MRMALINE |
| ← referenced by | [ADEMPIERE.C_INVOICELINE](../../source/tables/adempiere.c_invoiceline.md) | M_RMALINE_ID → M_RMALINE_ID | MRMALINE_CINVOICELINE |
| ← referenced by | [ADEMPIERE.M_INOUTLINE](../../source/tables/adempiere.m_inoutline.md) | M_RMALINE_ID → M_RMALINE_ID | MRMALINE_MINOUTLINE |
| ← referenced by | [ADEMPIERE.M_RMALINE](../../source/tables/adempiere.m_rmaline.md) | REF_RMALINE_ID → M_RMALINE_ID | REFRMALINE_MRMALINE |

```mermaid
erDiagram
  ADEMPIERE_M_RMALINE {
    NUMBER M_RMALINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_RMA_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER QTY
    VARCHAR2 DESCRIPTION
    CHAR PROCESSED
    NUMBER AMT
    NUMBER C_CHARGE_ID FK
    NUMBER LINE
    NUMBER LINENETAMT
    NUMBER QTYDELIVERED
    NUMBER QTYINVOICED
    NUMBER REF_RMALINE_ID FK
    VARCHAR2 M_RMALINE_UU
    NUMBER C_TAX_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_CHARGE {
    NUMBER C_CHARGE_ID PK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CHARGETYPE_ID FK
  }
  ADEMPIERE_C_TAX {
    NUMBER C_TAX_ID PK
    NUMBER PARENT_TAX_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER TO_COUNTRY_ID FK
    NUMBER TO_REGION_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER AD_RULE_ID FK
    NUMBER C_TAXPROVIDER_ID FK
    NUMBER C_COUNTRYGROUPFROM_ID FK
    NUMBER C_COUNTRYGROUPTO_ID FK
  }
  ADEMPIERE_M_INOUTLINE {
    NUMBER M_INOUTLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REF_INOUTLINE_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER M_RMALINE_ID FK
    NUMBER REVERSALLINE_ID FK
  }
  ADEMPIERE_M_PRODUCT {
    NUMBER M_PRODUCT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_UOM_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_REVENUERECOGNITION_ID FK
    NUMBER M_PRODUCT_CATEGORY_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER S_EXPENSETYPE_ID FK
    NUMBER R_MAILTEXT_ID FK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_SUBSCRIPTIONTYPE_ID FK
    NUMBER M_PARTTYPE_ID FK
  }
  ADEMPIERE_M_RMA {
    NUMBER M_RMA_ID PK
    NUMBER INOUT_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_RMATYPE_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER REF_RMA_ID FK
  }
  ADEMPIERE_C_INVOICELINE {
    NUMBER C_INVOICELINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_TAX_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER A_ASSET_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER REF_INVOICELINE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER M_RMALINE_ID FK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER C_1099BOX_ID FK
  }
  ADEMPIERE_M_RMALINE }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_M_RMALINE }o--|| ADEMPIERE_C_TAX : "C_TAX_ID"
  ADEMPIERE_M_RMALINE }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_M_RMALINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_RMALINE }o--|| ADEMPIERE_M_RMA : "M_RMA_ID"
  ADEMPIERE_M_RMALINE }o--o| ADEMPIERE_M_RMALINE : "REF_RMALINE_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAX : "PARENT_TAX_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_INOUTLINE : "REF_INOUTLINE_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_RMALINE : "M_RMALINE_ID"
  ADEMPIERE_M_INOUTLINE }o--o| ADEMPIERE_M_INOUTLINE : "REVERSALLINE_ID"
  ADEMPIERE_M_RMA }o--o| ADEMPIERE_M_RMA : "REF_RMA_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_INVOICELINE : "REF_INVOICELINE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_C_TAX : "C_TAX_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_M_INOUTLINE : "M_INOUTLINE_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_C_INVOICELINE }o--o| ADEMPIERE_M_RMALINE : "M_RMALINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_RMALINE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__M_RMALINE](../../target/silver/tables/adempiere__m_rmaline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_RMALINE_ID` | `ADEMPIERE__M_RMALINE.M_RMALINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_RMALINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_RMALINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_RMALINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_RMALINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_RMALINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_RMALINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_RMALINE.UPDATEDBY` |  |  |
| `M_RMA_ID` | `ADEMPIERE__M_RMALINE.M_RMA_ID` |  |  |
| `M_INOUTLINE_ID` | `ADEMPIERE__M_RMALINE.M_INOUTLINE_ID` |  |  |
| `QTY` | `ADEMPIERE__M_RMALINE.QTY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_RMALINE.DESCRIPTION` |  |  |
| `PROCESSED` | `ADEMPIERE__M_RMALINE.PROCESSED` |  |  |
| `AMT` | `ADEMPIERE__M_RMALINE.AMT` |  |  |
| `C_CHARGE_ID` | `ADEMPIERE__M_RMALINE.C_CHARGE_ID` |  |  |
| `LINE` | `ADEMPIERE__M_RMALINE.LINE` |  |  |
| `LINENETAMT` | `ADEMPIERE__M_RMALINE.LINENETAMT` |  |  |
| `QTYDELIVERED` | `ADEMPIERE__M_RMALINE.QTYDELIVERED` |  |  |
| `QTYINVOICED` | `ADEMPIERE__M_RMALINE.QTYINVOICED` |  |  |
| `REF_RMALINE_ID` | `ADEMPIERE__M_RMALINE.REF_RMALINE_ID` |  |  |
| `M_RMALINE_UU` | `ADEMPIERE__M_RMALINE.M_RMALINE_UU` |  |  |
| `C_TAX_ID` | `ADEMPIERE__M_RMALINE.C_TAX_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_RMALINE.M_PRODUCT_ID` |  |  |
