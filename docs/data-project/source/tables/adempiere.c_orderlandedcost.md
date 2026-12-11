---
title: "ADEMPIERE.C_ORDERLANDEDCOST"
order: 553
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4d9acb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_ORDERLANDEDCOST

<!-- ekos:manual id="source-adempiere.c_orderlandedcost" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_ORDERLANDEDCOST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `C_ORDERLANDEDCOST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `LANDEDCOSTDISTRIBUTION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `M_COSTELEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_COSTELEMENT.M_COSTELEMENT_ID](../../source/tables/adempiere.m_costelement.md) |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `C_ORDER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ORDER.C_ORDER_ID](../../source/tables/adempiere.c_order.md) |  |  |  |
| 13 | `AMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | C_ORDER_ID → C_ORDER_ID | CORDER_CORDERLANDEDCOST |
| → references | [ADEMPIERE.M_COSTELEMENT](../../source/tables/adempiere.m_costelement.md) | M_COSTELEMENT_ID → M_COSTELEMENT_ID | MCOSTELEMENT_CORDERLANDEDCOST |
| ← referenced by | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION](../../source/tables/adempiere.c_orderlandedcostallocation.md) | C_ORDERLANDEDCOST_ID → C_ORDERLANDEDCOST_ID | CORDERLANDEDCOST_CORDERLANDEDC |

```mermaid
erDiagram
  ADEMPIERE_C_ORDERLANDEDCOST {
    NUMBER C_ORDERLANDEDCOST_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    VARCHAR2 C_ORDERLANDEDCOST_UU
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR LANDEDCOSTDISTRIBUTION
    NUMBER M_COSTELEMENT_ID FK
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_ORDER_ID FK
    NUMBER AMT
    CHAR ISACTIVE
    CHAR PROCESSED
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
  ADEMPIERE_M_COSTELEMENT {
    NUMBER M_COSTELEMENT_ID PK
  }
  ADEMPIERE_C_ORDERLANDEDCOSTALLOCATION {
    NUMBER C_ORDERLANDEDCOSTALLOCATION_ID PK
    NUMBER C_ORDERLANDEDCOST_ID FK
    NUMBER C_ORDERLINE_ID FK
  }
  ADEMPIERE_C_ORDERLANDEDCOST }o--|| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_ORDERLANDEDCOST }o--|| ADEMPIERE_M_COSTELEMENT : "M_COSTELEMENT_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "LINK_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "QUOTATIONORDER_ID"
  ADEMPIERE_C_ORDERLANDEDCOSTALLOCATION }o--|| ADEMPIERE_C_ORDERLANDEDCOST : "C_ORDERLANDEDCOST_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_ORDERLANDEDCOST` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_ORDERLANDEDCOST](../../target/silver/tables/adempiere__c_orderlandedcost.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_ORDERLANDEDCOST_ID` | `ADEMPIERE__C_ORDERLANDEDCOST.C_ORDERLANDEDCOST_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_ORDERLANDEDCOST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_ORDERLANDEDCOST.AD_ORG_ID` |  |  |
| `C_ORDERLANDEDCOST_UU` | `ADEMPIERE__C_ORDERLANDEDCOST.C_ORDERLANDEDCOST_UU` |  |  |
| `CREATED` | `ADEMPIERE__C_ORDERLANDEDCOST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_ORDERLANDEDCOST.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_ORDERLANDEDCOST.DESCRIPTION` |  |  |
| `LANDEDCOSTDISTRIBUTION` | `ADEMPIERE__C_ORDERLANDEDCOST.LANDEDCOSTDISTRIBUTION` |  |  |
| `M_COSTELEMENT_ID` | `ADEMPIERE__C_ORDERLANDEDCOST.M_COSTELEMENT_ID` |  |  |
| `UPDATED` | `ADEMPIERE__C_ORDERLANDEDCOST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_ORDERLANDEDCOST.UPDATEDBY` |  |  |
| `C_ORDER_ID` | `ADEMPIERE__C_ORDERLANDEDCOST.C_ORDER_ID` |  |  |
| `AMT` | `ADEMPIERE__C_ORDERLANDEDCOST.AMT` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_ORDERLANDEDCOST.ISACTIVE` |  |  |
| `PROCESSED` | `ADEMPIERE__C_ORDERLANDEDCOST.PROCESSED` |  |  |
