---
title: "ADEMPIERE.C_ORDERSOURCE"
order: 557
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3d677f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_ORDERSOURCE

<!-- ekos:manual id="source-adempiere.c_ordersource" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_ORDERSOURCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 9 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `C_ORDERSOURCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_CORDERSOURCE |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CORDERSOURCE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | ADUSER1_CORDERSOURCE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | ADUSER2_CORDERSOURCE |
| ← referenced by | [ADEMPIERE.C_ORDER](../../source/tables/adempiere.c_order.md) | C_ORDERSOURCE_ID → C_ORDERSOURCE_ID | C_ORDER__C_ORDERS_C_ORDERSOU |

```mermaid
erDiagram
  ADEMPIERE_C_ORDERSOURCE {
    NUMBER C_ORDERSOURCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY FK
    DATE UPDATED
    NUMBER UPDATEDBY FK
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 C_ORDERSOURCE_UU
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
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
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
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_ORDERSOURCE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_C_ORDER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "BILL_USER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "REF_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDERSOURCE : "C_ORDERSOURCE_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_AD_USER : "DROPSHIP_USER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "LINK_ORDER_ID"
  ADEMPIERE_C_ORDER }o--o| ADEMPIERE_C_ORDER : "QUOTATIONORDER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_ORDERSOURCE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_ORDERSOURCE](../../target/silver/tables/adempiere__c_ordersource.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_ORDERSOURCE_ID` | `ADEMPIERE__C_ORDERSOURCE.C_ORDERSOURCE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_ORDERSOURCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_ORDERSOURCE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_ORDERSOURCE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_ORDERSOURCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_ORDERSOURCE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_ORDERSOURCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_ORDERSOURCE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__C_ORDERSOURCE.VALUE` |  |  |
| `NAME` | `ADEMPIERE__C_ORDERSOURCE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_ORDERSOURCE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_ORDERSOURCE.HELP` |  |  |
| `C_ORDERSOURCE_UU` | `ADEMPIERE__C_ORDERSOURCE.C_ORDERSOURCE_UU` |  |  |
