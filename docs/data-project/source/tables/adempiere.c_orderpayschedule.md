---
title: "ADEMPIERE.C_ORDERPAYSCHEDULE"
order: 556
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bfe7da
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_ORDERPAYSCHEDULE

<!-- ekos:manual id="source-adempiere.c_orderpayschedule" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `C_ORDER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ORDER.C_ORDER_ID](../../source/tables/adempiere.c_order.md) |  |  |  |
| 4 | `C_ORDERPAYSCHEDULE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `C_PAYSCHEDULE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_PAYSCHEDULE.C_PAYSCHEDULE_ID](../../source/tables/adempiere.c_payschedule.md) |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `DISCOUNTAMT` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 9 | `DISCOUNTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 10 | `DUEAMT` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 11 | `DUEDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ISVALID` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `PROCESSED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 15 | `PROCESSING` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 17 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `C_ORDERPAYSCHEDULE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | C_ORDER_ID → C_ORDER_ID | CORDER_CORDERPAYSCHEDULE |
| → references | [ADEMPIERE.C_PAYSCHEDULE](../../source/tables/adempiere.c_payschedule.md) | C_PAYSCHEDULE_ID → C_PAYSCHEDULE_ID | CPAYSCHEDULE_CORDERPAYSCHEDULE |

```mermaid
erDiagram
  ADEMPIERE_C_ORDERPAYSCHEDULE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_ORDER_ID FK
    NUMBER C_ORDERPAYSCHEDULE_ID PK
    NUMBER C_PAYSCHEDULE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    NUMBER DISCOUNTAMT
    DATE DISCOUNTDATE
    NUMBER DUEAMT
    DATE DUEDATE
    CHAR ISACTIVE
    CHAR ISVALID
    CHAR PROCESSED
    CHAR PROCESSING
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 C_ORDERPAYSCHEDULE_UU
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
  ADEMPIERE_C_PAYSCHEDULE {
    NUMBER C_PAYSCHEDULE_ID PK
    NUMBER C_PAYMENTTERM_ID FK
  }
  ADEMPIERE_C_ORDERPAYSCHEDULE }o--|| ADEMPIERE_C_ORDER : "C_ORDER_ID"
  ADEMPIERE_C_ORDERPAYSCHEDULE }o--o| ADEMPIERE_C_PAYSCHEDULE : "C_PAYSCHEDULE_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "LINK_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "QUOTATIONORDER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_ORDERPAYSCHEDULE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_ORDERPAYSCHEDULE](../../target/silver/tables/adempiere__c_orderpayschedule.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_ORDERPAYSCHEDULE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_ORDERPAYSCHEDULE.AD_ORG_ID` |  |  |
| `C_ORDER_ID` | `ADEMPIERE__C_ORDERPAYSCHEDULE.C_ORDER_ID` |  |  |
| `C_ORDERPAYSCHEDULE_ID` | `ADEMPIERE__C_ORDERPAYSCHEDULE.C_ORDERPAYSCHEDULE_ID` |  |  |
| `C_PAYSCHEDULE_ID` | `ADEMPIERE__C_ORDERPAYSCHEDULE.C_PAYSCHEDULE_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_ORDERPAYSCHEDULE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_ORDERPAYSCHEDULE.CREATEDBY` |  |  |
| `DISCOUNTAMT` | `ADEMPIERE__C_ORDERPAYSCHEDULE.DISCOUNTAMT` |  |  |
| `DISCOUNTDATE` | `ADEMPIERE__C_ORDERPAYSCHEDULE.DISCOUNTDATE` |  |  |
| `DUEAMT` | `ADEMPIERE__C_ORDERPAYSCHEDULE.DUEAMT` |  |  |
| `DUEDATE` | `ADEMPIERE__C_ORDERPAYSCHEDULE.DUEDATE` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_ORDERPAYSCHEDULE.ISACTIVE` |  |  |
| `ISVALID` | `ADEMPIERE__C_ORDERPAYSCHEDULE.ISVALID` |  |  |
| `PROCESSED` | `ADEMPIERE__C_ORDERPAYSCHEDULE.PROCESSED` |  |  |
| `PROCESSING` | `ADEMPIERE__C_ORDERPAYSCHEDULE.PROCESSING` |  |  |
| `UPDATED` | `ADEMPIERE__C_ORDERPAYSCHEDULE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_ORDERPAYSCHEDULE.UPDATEDBY` |  |  |
| `C_ORDERPAYSCHEDULE_UU` | `ADEMPIERE__C_ORDERPAYSCHEDULE.C_ORDERPAYSCHEDULE_UU` |  |  |
