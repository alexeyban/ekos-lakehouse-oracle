---
title: "ADEMPIERE.M_COST"
order: 721
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fc6463
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_COST

<!-- ekos:manual id="source-adempiere.m_cost" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `M_PRODUCT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_PRODUCT.M_PRODUCT_ID](../../source/tables/adempiere.m_product.md) |  |  |  |
| 4 | `M_COSTTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_COSTTYPE.M_COSTTYPE_ID](../../source/tables/adempiere.m_costtype.md) |  |  |  |
| 5 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 6 | `M_COSTELEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_COSTELEMENT.M_COSTELEMENT_ID](../../source/tables/adempiere.m_costelement.md) |  |  |  |
| 7 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `CURRENTCOSTPRICE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 14 | `CURRENTQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 15 | `CUMULATEDAMT` | `NUMBER` | null | yes |  |  |  |  |  |
| 16 | `CUMULATEDQTY` | `NUMBER` | null | yes |  |  |  |  |  |
| 17 | `FUTURECOSTPRICE` | `NUMBER` | null |  |  |  |  |  |  |
| 18 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 19 | `PERCENT` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 20 | `CURRENTCOSTPRICELL` | `NUMBER` | null | yes |  |  |  |  |  |
| 21 | `FUTURECOSTPRICELL` | `NUMBER` | null | yes |  |  |  |  |  |
| 22 | `ISCOSTFROZEN` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 23 | `M_COST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_MCOST |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_M_COST |
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_MCOST |
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MASI_MCOST |
| → references | [ADEMPIERE.M_COSTELEMENT](../../source/tables/adempiere.m_costelement.md) | M_COSTELEMENT_ID → M_COSTELEMENT_ID | MCOSTELEMENT_MCOST |
| → references | [ADEMPIERE.M_COSTTYPE](../../source/tables/adempiere.m_costtype.md) | M_COSTTYPE_ID → M_COSTTYPE_ID | MCOSTTYPE_MCOST |
| → references | [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md) | M_PRODUCT_ID → M_PRODUCT_ID | MPRODUCT_MCOST |

```mermaid
erDiagram
  ADEMPIERE_M_COST {
    NUMBER AD_CLIENT_ID PK,FK
    NUMBER AD_ORG_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER M_COSTTYPE_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER M_COSTELEMENT_ID PK,FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER CURRENTCOSTPRICE
    NUMBER CURRENTQTY
    NUMBER CUMULATEDAMT
    NUMBER CUMULATEDQTY
    NUMBER FUTURECOSTPRICE
    VARCHAR2 DESCRIPTION
    NUMBER PERCENT
    NUMBER CURRENTCOSTPRICELL
    NUMBER FUTURECOSTPRICELL
    CHAR ISCOSTFROZEN
    VARCHAR2 M_COST_UU
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_C_ACCTSCHEMA {
    NUMBER C_ACCTSCHEMA_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER AD_ORGONLY_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_M_COSTELEMENT {
    NUMBER M_COSTELEMENT_ID PK
  }
  ADEMPIERE_M_COSTTYPE {
    NUMBER M_COSTTYPE_ID PK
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
  ADEMPIERE_M_COST }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_M_COSTELEMENT : "M_COSTELEMENT_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_M_COSTTYPE : "M_COSTTYPE_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_M_PRODUCT : "M_PRODUCT_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--o| ADEMPIERE_AD_ORG : "AD_ORGONLY_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ACCTSCHEMA }o--o| ADEMPIERE_M_COSTTYPE : "M_COSTTYPE_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_PRODUCT }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_PRODUCT }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_COST` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_COST](../../target/silver/tables/adempiere__m_cost.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_COST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_COST.AD_ORG_ID` |  |  |
| `M_PRODUCT_ID` | `ADEMPIERE__M_COST.M_PRODUCT_ID` |  |  |
| `M_COSTTYPE_ID` | `ADEMPIERE__M_COST.M_COSTTYPE_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__M_COST.C_ACCTSCHEMA_ID` |  |  |
| `M_COSTELEMENT_ID` | `ADEMPIERE__M_COST.M_COSTELEMENT_ID` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__M_COST.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_COST.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_COST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_COST.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_COST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_COST.UPDATEDBY` |  |  |
| `CURRENTCOSTPRICE` | `ADEMPIERE__M_COST.CURRENTCOSTPRICE` |  |  |
| `CURRENTQTY` | `ADEMPIERE__M_COST.CURRENTQTY` |  |  |
| `CUMULATEDAMT` | `ADEMPIERE__M_COST.CUMULATEDAMT` |  |  |
| `CUMULATEDQTY` | `ADEMPIERE__M_COST.CUMULATEDQTY` |  |  |
| `FUTURECOSTPRICE` | `ADEMPIERE__M_COST.FUTURECOSTPRICE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_COST.DESCRIPTION` |  |  |
| `PERCENT` | `ADEMPIERE__M_COST.PERCENT` |  |  |
| `CURRENTCOSTPRICELL` | `ADEMPIERE__M_COST.CURRENTCOSTPRICELL` |  |  |
| `FUTURECOSTPRICELL` | `ADEMPIERE__M_COST.FUTURECOSTPRICELL` |  |  |
| `ISCOSTFROZEN` | `ADEMPIERE__M_COST.ISCOSTFROZEN` |  |  |
| `M_COST_UU` | `ADEMPIERE__M_COST.M_COST_UU` |  |  |
