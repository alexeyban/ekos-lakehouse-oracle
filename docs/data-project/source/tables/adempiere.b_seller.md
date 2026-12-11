---
title: "ADEMPIERE.B_SELLER"
order: 403
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d629f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.B_SELLER

<!-- ekos:manual id="source-adempiere.b_seller" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `VALIDTO` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `ISINTERNAL` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `B_SELLER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_BSELLER |
| ← referenced by | [ADEMPIERE.B_OFFER](../../source/tables/adempiere.b_offer.md) | AD_USER_ID → AD_USER_ID | BSELLER_BOFFER |
| ← referenced by | [ADEMPIERE.B_SELLERFUNDS](../../source/tables/adempiere.b_sellerfunds.md) | AD_USER_ID → AD_USER_ID | BSELLER_BSELLERFUNDS |

```mermaid
erDiagram
  ADEMPIERE_B_SELLER {
    NUMBER AD_USER_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    DATE VALIDTO
    CHAR ISINTERNAL
    VARCHAR2 B_SELLER_UU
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
  ADEMPIERE_B_OFFER {
    NUMBER B_OFFER_ID PK
    NUMBER B_TOPIC_ID FK
    NUMBER AD_USER_ID FK
    NUMBER B_SELLERFUNDS_ID FK
  }
  ADEMPIERE_B_SELLERFUNDS {
    NUMBER B_SELLERFUNDS_ID PK
    NUMBER AD_USER_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_PAYMENT_ID FK
  }
  ADEMPIERE_B_SELLER }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_B_OFFER }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_OFFER }o--|| ADEMPIERE_B_SELLERFUNDS : "B_SELLERFUNDS_ID"
  ADEMPIERE_B_OFFER }o--|| ADEMPIERE_B_SELLER : "AD_USER_ID"
  ADEMPIERE_B_SELLERFUNDS }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_B_SELLERFUNDS }o--|| ADEMPIERE_B_SELLER : "AD_USER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.B_SELLER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__B_SELLER](../../target/silver/tables/adempiere__b_seller.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USER_ID` | `ADEMPIERE__B_SELLER.AD_USER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__B_SELLER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__B_SELLER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__B_SELLER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__B_SELLER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__B_SELLER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__B_SELLER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__B_SELLER.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__B_SELLER.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__B_SELLER.DESCRIPTION` |  |  |
| `VALIDTO` | `ADEMPIERE__B_SELLER.VALIDTO` |  |  |
| `ISINTERNAL` | `ADEMPIERE__B_SELLER.ISINTERNAL` |  |  |
| `B_SELLER_UU` | `ADEMPIERE__B_SELLER.B_SELLER_UU` |  |  |
