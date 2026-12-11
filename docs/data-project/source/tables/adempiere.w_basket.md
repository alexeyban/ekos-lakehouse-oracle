---
title: "ADEMPIERE.W_BASKET"
order: 939
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fec43e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.W_BASKET

<!-- ekos:manual id="source-adempiere.w_basket" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `W_BASKET_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `SESSION_ID` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `EMAIL` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | email |  |
| 11 | `C_BPARTNER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 12 | `M_PRICELIST_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_PRICELIST.M_PRICELIST_ID](../../source/tables/adempiere.m_pricelist.md) |  |  |  |
| 13 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 14 | `W_BASKET_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_WBASKET |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_WBASKET |
| → references | [ADEMPIERE.M_PRICELIST](../../source/tables/adempiere.m_pricelist.md) | M_PRICELIST_ID → M_PRICELIST_ID | MPRICELIST_WBASKET |
| ← referenced by | [ADEMPIERE.W_BASKETLINE](../../source/tables/adempiere.w_basketline.md) | W_BASKET_ID → W_BASKET_ID | WBASKET_WBASKETLINE |

```mermaid
erDiagram
  ADEMPIERE_W_BASKET {
    NUMBER W_BASKET_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 SESSION_ID
    VARCHAR2 EMAIL
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER AD_USER_ID FK
    VARCHAR2 W_BASKET_UU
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
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_M_PRICELIST {
    NUMBER M_PRICELIST_ID PK
    NUMBER BASEPRICELIST_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_W_BASKETLINE {
    NUMBER W_BASKETLINE_ID PK
    NUMBER W_BASKET_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_W_BASKET }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_W_BASKET }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_W_BASKET }o--o| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_M_PRICELIST : "PO_PRICELIST_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_M_PRICELIST : "M_PRICELIST_ID"
  ADEMPIERE_M_PRICELIST }o--o| ADEMPIERE_M_PRICELIST : "BASEPRICELIST_ID"
  ADEMPIERE_W_BASKETLINE }o--|| ADEMPIERE_W_BASKET : "W_BASKET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.W_BASKET` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__W_BASKET](../../target/silver/tables/adempiere__w_basket.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `W_BASKET_ID` | `ADEMPIERE__W_BASKET.W_BASKET_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__W_BASKET.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__W_BASKET.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__W_BASKET.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__W_BASKET.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__W_BASKET.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__W_BASKET.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__W_BASKET.UPDATEDBY` |  |  |
| `SESSION_ID` | `ADEMPIERE__W_BASKET.SESSION_ID` |  |  |
| `EMAIL` | `ADEMPIERE__W_BASKET.EMAIL` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__W_BASKET.C_BPARTNER_ID` |  |  |
| `M_PRICELIST_ID` | `ADEMPIERE__W_BASKET.M_PRICELIST_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__W_BASKET.AD_USER_ID` |  |  |
| `W_BASKET_UU` | `ADEMPIERE__W_BASKET.W_BASKET_UU` |  |  |
