---
title: "ADEMPIERE.C_ORDERTAX"
order: 558
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a31b76
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_ORDERTAX

<!-- ekos:manual id="source-adempiere.c_ordertax" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_ORDER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_ORDER.C_ORDER_ID](../../source/tables/adempiere.c_order.md) |  |  |  |
| 2 | `C_TAX_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_TAX.C_TAX_ID](../../source/tables/adempiere.c_tax.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `TAXBASEAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 11 | `TAXAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ISTAXINCLUDED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `C_ORDERTAX_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `C_TAXPROVIDER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_TAXPROVIDER.C_TAXPROVIDER_ID](../../source/tables/adempiere.c_taxprovider.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | C_ORDER_ID → C_ORDER_ID | CORDER_CORDERTAX |
| → references | [ADEMPIERE.C_TAXPROVIDER](../../source/tables/adempiere.c_taxprovider.md) | C_TAXPROVIDER_ID → C_TAXPROVIDER_ID | CTAXPROVIDER_CORDERTAX |
| → references | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | C_TAX_ID → C_TAX_ID | CTAX_CORDERTAX |

```mermaid
erDiagram
  ADEMPIERE_C_ORDERTAX {
    NUMBER C_ORDER_ID PK,FK
    NUMBER C_TAX_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER TAXBASEAMT
    NUMBER TAXAMT
    CHAR PROCESSED
    CHAR ISTAXINCLUDED
    VARCHAR2 C_ORDERTAX_UU
    NUMBER C_TAXPROVIDER_ID FK
  }
  ADEMPIERE_C_ORDER {
    NUMBER C_ORDER_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER C_DOCTYPETARGET_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_PAYMENT_ID FK
    NUMBER C_CASHLINE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER BILL_BPARTNER_ID FK
    NUMBER BILL_LOCATION_ID FK
    NUMBER BILL_USER_ID FK
    NUMBER PAY_BPARTNER_ID FK
    NUMBER PAY_LOCATION_ID FK
    NUMBER REF_ORDER_ID FK
    NUMBER C_POS_ID FK
    NUMBER LINK_ORDER_ID FK
    NUMBER M_FREIGHTCATEGORY_ID FK
    NUMBER DROPSHIP_BPARTNER_ID FK
    NUMBER DROPSHIP_LOCATION_ID FK
    NUMBER DROPSHIP_USER_ID FK
    NUMBER C_ORDERSOURCE_ID FK
    NUMBER C_CASHPLANLINE_ID FK
    NUMBER C_OPPORTUNITY_ID FK
    NUMBER QUOTATIONORDER_ID FK
  }
  ADEMPIERE_C_TAXPROVIDER {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_TAXPROVIDER_ID PK
    NUMBER C_TAXPROVIDERCFG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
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
  ADEMPIERE_C_ORDERTAX }o--|| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_ORDERTAX }o--o| ADEMPIERE_C_TAXPROVIDER : "C_TAXPROVIDER_ID"
  ADEMPIERE_C_ORDERTAX }o--|| ADEMPIERE_C_TAX : "C_TAX_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "LINK_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "QUOTATIONORDER_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAXPROVIDER : "C_TAXPROVIDER_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAX : "PARENT_TAX_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_ORDERTAX` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 8 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__C_ORDERTAX](../../target/silver/tables/adempiere__c_ordertax.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_ORDER_ID` | `ADEMPIERE__C_ORDERTAX.C_ORDER_ID` |  |  |
| `C_TAX_ID` | `ADEMPIERE__C_ORDERTAX.C_TAX_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_ORDERTAX.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_ORDERTAX.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_ORDERTAX.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_ORDERTAX.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_ORDERTAX.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_ORDERTAX.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_ORDERTAX.UPDATEDBY` |  |  |
| `TAXBASEAMT` | `ADEMPIERE__C_ORDERTAX.TAXBASEAMT` |  |  |
| `TAXAMT` | `ADEMPIERE__C_ORDERTAX.TAXAMT` |  |  |
| `PROCESSED` | `ADEMPIERE__C_ORDERTAX.PROCESSED` |  |  |
| `ISTAXINCLUDED` | `ADEMPIERE__C_ORDERTAX.ISTAXINCLUDED` |  |  |
| `C_ORDERTAX_UU` | `ADEMPIERE__C_ORDERTAX.C_ORDERTAX_UU` |  |  |
| `C_TAXPROVIDER_ID` | `ADEMPIERE__C_ORDERTAX.C_TAXPROVIDER_ID` |  |  |
