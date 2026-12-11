---
title: "ADEMPIERE.W_ADVERTISEMENT"
order: 938
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bd1ea9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.W_ADVERTISEMENT

<!-- ekos:manual id="source-adempiere.w_advertisement" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `W_ADVERTISEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISSELFSERVICE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 14 | `AD_USER_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 15 | `W_CLICKCOUNT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.W_CLICKCOUNT.W_CLICKCOUNT_ID](../../source/tables/adempiere.w_clickcount.md) |  |  |  |
| 16 | `W_COUNTERCOUNT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.W_COUNTERCOUNT.W_COUNTERCOUNT_ID](../../source/tables/adempiere.w_countercount.md) |  |  |  |
| 17 | `VALIDFROM` | `DATE` | null |  |  |  |  |  |  |
| 18 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 19 | `IMAGEURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 20 | `ADTEXT` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 21 | `WEBPARAM1` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 22 | `WEBPARAM2` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 23 | `WEBPARAM3` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 24 | `WEBPARAM4` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 25 | `PUBLISHSTATUS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 26 | `VERSION` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 27 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 28 | `W_ADVERTISEMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_WADVERTISEMENT |
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_WADVERTISEMENT |
| → references | [ADEMPIERE.W_CLICKCOUNT](../../source/tables/adempiere.w_clickcount.md) | W_CLICKCOUNT_ID → W_CLICKCOUNT_ID | WCLICKCOUNT_WADVERTISEMENT |
| → references | [ADEMPIERE.W_COUNTERCOUNT](../../source/tables/adempiere.w_countercount.md) | W_COUNTERCOUNT_ID → W_COUNTERCOUNT_ID | WCOUNTERCOUNT_WADVERTISEMENT |

```mermaid
erDiagram
  ADEMPIERE_W_ADVERTISEMENT {
    NUMBER W_ADVERTISEMENT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISSELFSERVICE
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER W_CLICKCOUNT_ID FK
    NUMBER W_COUNTERCOUNT_ID FK
    DATE VALIDFROM
    DATE VALIDTO
    VARCHAR2 IMAGEURL
    VARCHAR2 ADTEXT
    VARCHAR2 WEBPARAM1
    VARCHAR2 WEBPARAM2
    VARCHAR2 WEBPARAM3
    VARCHAR2 WEBPARAM4
    CHAR PUBLISHSTATUS
    NUMBER VERSION
    CHAR PROCESSING
    VARCHAR2 W_ADVERTISEMENT_UU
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
  ADEMPIERE_W_CLICKCOUNT {
    NUMBER W_CLICKCOUNT_ID PK
    NUMBER C_BPARTNER_ID FK
  }
  ADEMPIERE_W_COUNTERCOUNT {
    NUMBER W_COUNTERCOUNT_ID PK
    NUMBER C_BPARTNER_ID FK
  }
  ADEMPIERE_W_ADVERTISEMENT }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--o| ADEMPIERE_W_CLICKCOUNT : "W_CLICKCOUNT_ID"
  ADEMPIERE_W_ADVERTISEMENT }o--o| ADEMPIERE_W_COUNTERCOUNT : "W_COUNTERCOUNT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_W_CLICKCOUNT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_W_COUNTERCOUNT }o--o| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.W_ADVERTISEMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__W_ADVERTISEMENT](../../target/silver/tables/adempiere__w_advertisement.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `W_ADVERTISEMENT_ID` | `ADEMPIERE__W_ADVERTISEMENT.W_ADVERTISEMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__W_ADVERTISEMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__W_ADVERTISEMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__W_ADVERTISEMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__W_ADVERTISEMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__W_ADVERTISEMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__W_ADVERTISEMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__W_ADVERTISEMENT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__W_ADVERTISEMENT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__W_ADVERTISEMENT.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__W_ADVERTISEMENT.HELP` |  |  |
| `ISSELFSERVICE` | `ADEMPIERE__W_ADVERTISEMENT.ISSELFSERVICE` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__W_ADVERTISEMENT.C_BPARTNER_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__W_ADVERTISEMENT.AD_USER_ID` |  |  |
| `W_CLICKCOUNT_ID` | `ADEMPIERE__W_ADVERTISEMENT.W_CLICKCOUNT_ID` |  |  |
| `W_COUNTERCOUNT_ID` | `ADEMPIERE__W_ADVERTISEMENT.W_COUNTERCOUNT_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__W_ADVERTISEMENT.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__W_ADVERTISEMENT.VALIDTO` |  |  |
| `IMAGEURL` | `ADEMPIERE__W_ADVERTISEMENT.IMAGEURL` |  |  |
| `ADTEXT` | `ADEMPIERE__W_ADVERTISEMENT.ADTEXT` |  |  |
| `WEBPARAM1` | `ADEMPIERE__W_ADVERTISEMENT.WEBPARAM1` |  |  |
| `WEBPARAM2` | `ADEMPIERE__W_ADVERTISEMENT.WEBPARAM2` |  |  |
| `WEBPARAM3` | `ADEMPIERE__W_ADVERTISEMENT.WEBPARAM3` |  |  |
| `WEBPARAM4` | `ADEMPIERE__W_ADVERTISEMENT.WEBPARAM4` |  |  |
| `PUBLISHSTATUS` | `ADEMPIERE__W_ADVERTISEMENT.PUBLISHSTATUS` |  |  |
| `VERSION` | `ADEMPIERE__W_ADVERTISEMENT.VERSION` |  |  |
| `PROCESSING` | `ADEMPIERE__W_ADVERTISEMENT.PROCESSING` |  |  |
| `W_ADVERTISEMENT_UU` | `ADEMPIERE__W_ADVERTISEMENT.W_ADVERTISEMENT_UU` |  |  |
