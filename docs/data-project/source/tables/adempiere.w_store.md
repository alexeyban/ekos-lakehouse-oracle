---
title: "ADEMPIERE.W_STORE"
order: 947
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ab0440
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.W_STORE

<!-- ekos:manual id="source-adempiere.w_store" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `W_STORE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `WSTOREEMAIL` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 13 | `WSTOREUSER` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 14 | `WSTOREUSERPW` | `VARCHAR2(20 CHAR)` | null |  |  |  |  |  |  |
| 15 | `WEBINFO` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `WEBPARAM1` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 17 | `WEBPARAM2` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 18 | `WEBPARAM3` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 19 | `WEBPARAM4` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 20 | `WEBPARAM5` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 21 | `WEBPARAM6` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 22 | `ISMENUASSETS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 23 | `ISMENUORDERS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 24 | `ISMENUINVOICES` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 25 | `ISMENUSHIPMENTS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 26 | `ISMENUPAYMENTS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 27 | `ISMENURFQS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 28 | `ISMENUREQUESTS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 29 | `ISMENUINTERESTS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 30 | `ISMENUREGISTRATIONS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 31 | `ISMENUCONTACT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 32 | `EMAILHEADER` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  | email |  |
| 33 | `EMAILFOOTER` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  | email |  |
| 34 | `SALESREP_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 35 | `M_WAREHOUSE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 36 | `M_PRICELIST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_PRICELIST.M_PRICELIST_ID](../../source/tables/adempiere.m_pricelist.md) |  |  |  |
| 37 | `WEBCONTEXT` | `VARCHAR2(20 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 38 | `WEBORDEREMAIL` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 39 | `C_PAYMENTTERM_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PAYMENTTERM.C_PAYMENTTERM_ID](../../source/tables/adempiere.c_paymentterm.md) |  |  |  |
| 40 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 41 | `URL` | `VARCHAR2(120 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 42 | `STYLESHEET` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 43 | `W_STORE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_WSTORE |
| → references | [ADEMPIERE.C_PAYMENTTERM](../../source/tables/adempiere.c_paymentterm.md) | C_PAYMENTTERM_ID → C_PAYMENTTERM_ID | CPAYMENTTERM_WSTORE |
| → references | [ADEMPIERE.M_PRICELIST](../../source/tables/adempiere.m_pricelist.md) | M_PRICELIST_ID → M_PRICELIST_ID | MPRICELIST_WSTORE |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSE_ID → M_WAREHOUSE_ID | MWAREHOUSE_WSTORE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SALESREP_ID → AD_USER_ID | SALESREP_WSTORE |
| ← referenced by | [ADEMPIERE.W_MAILMSG](../../source/tables/adempiere.w_mailmsg.md) | W_STORE_ID → W_STORE_ID | WSTORE_WMAILMSG |
| ← referenced by | [ADEMPIERE.W_STORE_TRL](../../source/tables/adempiere.w_store_trl.md) | W_STORE_ID → W_STORE_ID | WSTORE_WSTORETRL |

```mermaid
erDiagram
  ADEMPIERE_W_STORE {
    NUMBER W_STORE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 WSTOREEMAIL
    VARCHAR2 WSTOREUSER
    VARCHAR2 WSTOREUSERPW
    VARCHAR2 WEBINFO
    VARCHAR2 WEBPARAM1
    VARCHAR2 WEBPARAM2
    VARCHAR2 WEBPARAM3
    VARCHAR2 WEBPARAM4
    VARCHAR2 WEBPARAM5
    VARCHAR2 WEBPARAM6
    CHAR ISMENUASSETS
    CHAR ISMENUORDERS
    CHAR ISMENUINVOICES
    CHAR ISMENUSHIPMENTS
    CHAR ISMENUPAYMENTS
    CHAR ISMENURFQS
    CHAR ISMENUREQUESTS
    CHAR ISMENUINTERESTS
    CHAR ISMENUREGISTRATIONS
    CHAR ISMENUCONTACT
    VARCHAR2 EMAILHEADER
    VARCHAR2 EMAILFOOTER
    NUMBER SALESREP_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PRICELIST_ID FK
    VARCHAR2 WEBCONTEXT
    VARCHAR2 WEBORDEREMAIL
    NUMBER C_PAYMENTTERM_ID FK
    CHAR ISDEFAULT
    VARCHAR2 URL
    VARCHAR2 STYLESHEET
    VARCHAR2 W_STORE_UU
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_C_PAYMENTTERM {
    NUMBER C_PAYMENTTERM_ID PK
  }
  ADEMPIERE_M_PRICELIST {
    NUMBER M_PRICELIST_ID PK
    NUMBER BASEPRICELIST_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_M_WAREHOUSE {
    NUMBER M_WAREHOUSE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_RESERVELOCATOR_ID FK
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
  ADEMPIERE_W_MAILMSG {
    NUMBER W_MAILMSG_ID PK
    NUMBER W_STORE_ID FK
  }
  ADEMPIERE_W_STORE_TRL {
    NUMBER W_STORE_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_W_STORE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_W_STORE }o--o| ADEMPIERE_C_PAYMENTTERM : "C_PAYMENTTERM_ID"
  ADEMPIERE_W_STORE }o--|| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_W_STORE }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_W_STORE }o--|| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_PRICELIST }o--o| ADEMPIERE_M_PRICELIST : "BASEPRICELIST_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
  ADEMPIERE_M_WAREHOUSE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_W_MAILMSG }o--|| ADEMPIERE_W_STORE : "W_STORE_ID"
  ADEMPIERE_W_STORE_TRL }o--|| ADEMPIERE_W_STORE : "W_STORE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.W_STORE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__W_STORE](../../target/silver/tables/adempiere__w_store.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `W_STORE_ID` | `ADEMPIERE__W_STORE.W_STORE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__W_STORE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__W_STORE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__W_STORE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__W_STORE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__W_STORE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__W_STORE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__W_STORE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__W_STORE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__W_STORE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__W_STORE.HELP` |  |  |
| `WSTOREEMAIL` | `ADEMPIERE__W_STORE.WSTOREEMAIL` |  |  |
| `WSTOREUSER` | `ADEMPIERE__W_STORE.WSTOREUSER` |  |  |
| `WSTOREUSERPW` | `ADEMPIERE__W_STORE.WSTOREUSERPW` |  |  |
| `WEBINFO` | `ADEMPIERE__W_STORE.WEBINFO` |  |  |
| `WEBPARAM1` | `ADEMPIERE__W_STORE.WEBPARAM1` |  |  |
| `WEBPARAM2` | `ADEMPIERE__W_STORE.WEBPARAM2` |  |  |
| `WEBPARAM3` | `ADEMPIERE__W_STORE.WEBPARAM3` |  |  |
| `WEBPARAM4` | `ADEMPIERE__W_STORE.WEBPARAM4` |  |  |
| `WEBPARAM5` | `ADEMPIERE__W_STORE.WEBPARAM5` |  |  |
| `WEBPARAM6` | `ADEMPIERE__W_STORE.WEBPARAM6` |  |  |
| `ISMENUASSETS` | `ADEMPIERE__W_STORE.ISMENUASSETS` |  |  |
| `ISMENUORDERS` | `ADEMPIERE__W_STORE.ISMENUORDERS` |  |  |
| `ISMENUINVOICES` | `ADEMPIERE__W_STORE.ISMENUINVOICES` |  |  |
| `ISMENUSHIPMENTS` | `ADEMPIERE__W_STORE.ISMENUSHIPMENTS` |  |  |
| `ISMENUPAYMENTS` | `ADEMPIERE__W_STORE.ISMENUPAYMENTS` |  |  |
| `ISMENURFQS` | `ADEMPIERE__W_STORE.ISMENURFQS` |  |  |
| `ISMENUREQUESTS` | `ADEMPIERE__W_STORE.ISMENUREQUESTS` |  |  |
| `ISMENUINTERESTS` | `ADEMPIERE__W_STORE.ISMENUINTERESTS` |  |  |
| `ISMENUREGISTRATIONS` | `ADEMPIERE__W_STORE.ISMENUREGISTRATIONS` |  |  |
| `ISMENUCONTACT` | `ADEMPIERE__W_STORE.ISMENUCONTACT` |  |  |
| `EMAILHEADER` | `ADEMPIERE__W_STORE.EMAILHEADER` |  |  |
| `EMAILFOOTER` | `ADEMPIERE__W_STORE.EMAILFOOTER` |  |  |
| `SALESREP_ID` | `ADEMPIERE__W_STORE.SALESREP_ID` |  |  |
| `M_WAREHOUSE_ID` | `ADEMPIERE__W_STORE.M_WAREHOUSE_ID` |  |  |
| `M_PRICELIST_ID` | `ADEMPIERE__W_STORE.M_PRICELIST_ID` |  |  |
| `WEBCONTEXT` | `ADEMPIERE__W_STORE.WEBCONTEXT` |  |  |
| `WEBORDEREMAIL` | `ADEMPIERE__W_STORE.WEBORDEREMAIL` |  |  |
| `C_PAYMENTTERM_ID` | `ADEMPIERE__W_STORE.C_PAYMENTTERM_ID` |  |  |
| `ISDEFAULT` | `ADEMPIERE__W_STORE.ISDEFAULT` |  |  |
| `URL` | `ADEMPIERE__W_STORE.URL` |  |  |
| `STYLESHEET` | `ADEMPIERE__W_STORE.STYLESHEET` |  |  |
| `W_STORE_UU` | `ADEMPIERE__W_STORE.W_STORE_UU` |  |  |
