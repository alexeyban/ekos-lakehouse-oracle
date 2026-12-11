---
title: "ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION"
order: 554
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.76feee
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION

<!-- ekos:manual id="source-adempiere.c_orderlandedcostallocation" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_ORDERLANDEDCOSTALLOCATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AMT` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 5 | `BASE` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 6 | `C_ORDERLANDEDCOSTALLOCATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `QTY` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `C_ORDERLANDEDCOST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ORDERLANDEDCOST.C_ORDERLANDEDCOST_ID](../../source/tables/adempiere.c_orderlandedcost.md) |  |  |  |
| 13 | `C_ORDERLINE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ORDERLINE.C_ORDERLINE_ID](../../source/tables/adempiere.c_orderline.md) |  |  |  |
| 14 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ORDERLANDEDCOST](../../source/tables/adempiere.c_orderlandedcost.md) | C_ORDERLANDEDCOST_ID → C_ORDERLANDEDCOST_ID | CORDERLANDEDCOST_CORDERLANDEDC |
| → references | [ADEMPIERE.C_ORDERLINE](../../source/tables/adempiere.c_orderline.md) | C_ORDERLINE_ID → C_ORDERLINE_ID | CORDERLINE_CORDERLANDEDCOSTALL |

```mermaid
erDiagram
  ADEMPIERE_C_ORDERLANDEDCOSTALLOCATION {
    NUMBER C_ORDERLANDEDCOSTALLOCATION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AMT
    NUMBER BASE
    VARCHAR2 C_ORDERLANDEDCOSTALLOCATION_UU
    DATE CREATED
    NUMBER CREATEDBY
    NUMBER QTY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_ORDERLANDEDCOST_ID FK
    NUMBER C_ORDERLINE_ID FK
    CHAR ISACTIVE
    CHAR PROCESSED
  }
  ADEMPIERE_C_ORDERLANDEDCOST {
    NUMBER C_ORDERLANDEDCOST_ID PK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER C_ORDER_ID FK
  }
  ADEMPIERE_C_ORDERLINE {
    NUMBER C_ORDERLINE_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER C_TAX_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER REF_ORDERLINE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER LINK_ORDERLINE_ID FK
    NUMBER PP_COST_COLLECTOR_ID FK
    NUMBER M_PROMOTION_ID FK
  }
  ADEMPIERE_C_ORDERLANDEDCOSTALLOCATION }o--|| ADEMPIERE_C_ORDERLANDEDCOST : "C_ORDERLANDEDCOST_ID"
  ADEMPIERE_C_ORDERLANDEDCOSTALLOCATION }o--|| ADEMPIERE_C_ORDERLINE : "C_ORDERLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "REF_ORDERLINE_ID"
  ADEMPIERE_C_ORDERLINE }o--o| ADEMPIERE_C_ORDERLINE : "LINK_ORDERLINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION](../../target/silver/tables/adempiere__c_orderlandedcostallocation.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_ORDERLANDEDCOSTALLOCATION_ID` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.C_ORDERLANDEDCOSTALLOCATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.AD_ORG_ID` |  |  |
| `AMT` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.AMT` |  |  |
| `BASE` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.BASE` |  |  |
| `C_ORDERLANDEDCOSTALLOCATION_UU` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.C_ORDERLANDEDCOSTALLOCATION_UU` |  |  |
| `CREATED` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.CREATEDBY` |  |  |
| `QTY` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.QTY` |  |  |
| `UPDATED` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.UPDATEDBY` |  |  |
| `C_ORDERLANDEDCOST_ID` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.C_ORDERLANDEDCOST_ID` |  |  |
| `C_ORDERLINE_ID` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.C_ORDERLINE_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.ISACTIVE` |  |  |
| `PROCESSED` | `ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.PROCESSED` |  |  |
