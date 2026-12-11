---
title: "ADEMPIERE.C_ADDRESSVALIDATIONCFG"
order: 456
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.69e8c1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_ADDRESSVALIDATIONCFG

<!-- ekos:manual id="source-adempiere.c_addressvalidationcfg" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `ADDRESSVALIDATIONCLASS` | `VARCHAR2(100 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 4 | `C_ADDRESSVALIDATIONCFG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  | postaladdress |  |
| 5 | `C_ADDRESSVALIDATIONCFG_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `HOSTADDRESS` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  | postaladdress |  |
| 10 | `HOSTPORT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `PROXYADDRESS` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 14 | `PROXYLOGON` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `PROXYPASSWORD` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  | credential |  |
| 16 | `PROXYPORT` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 17 | `SERVICEPATH` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 19 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_CADDRESSVALIDATIONCFG |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CADDRESSVALIDATIONCFG |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CADDRESSVALIDATIONCF |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CADDRESSVALIDATIONCF |
| ← referenced by | [ADEMPIERE.C_ADDRESSVALIDATION](../../source/tables/adempiere.c_addressvalidation.md) | C_ADDRESSVALIDATIONCFG_ID → C_ADDRESSVALIDATIONCFG_ID | CADDRESSVALIDATIONCFG_CADDRESS |

```mermaid
erDiagram
  ADEMPIERE_C_ADDRESSVALIDATIONCFG {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ADDRESSVALIDATIONCLASS
    NUMBER C_ADDRESSVALIDATIONCFG_ID PK
    VARCHAR2 C_ADDRESSVALIDATIONCFG_UU
    DATE CREATED
    NUMBER CREATEDBY FK
    VARCHAR2 DESCRIPTION
    VARCHAR2 HOSTADDRESS
    NUMBER HOSTPORT
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 PROXYADDRESS
    VARCHAR2 PROXYLOGON
    VARCHAR2 PROXYPASSWORD
    NUMBER PROXYPORT
    VARCHAR2 SERVICEPATH
    DATE UPDATED
    NUMBER UPDATEDBY FK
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
  ADEMPIERE_C_ADDRESSVALIDATION {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ADDRESSVALIDATION_ID PK
    NUMBER C_ADDRESSVALIDATIONCFG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_ADDRESSVALIDATIONCFG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ADDRESSVALIDATIONCFG }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ADDRESSVALIDATIONCFG }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_ADDRESSVALIDATIONCFG }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_C_ADDRESSVALIDATIONCFG : "C_ADDRESSVALIDATIONCFG_ID"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_ADDRESSVALIDATIONCFG` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_ADDRESSVALIDATIONCFG](../../target/silver/tables/adempiere__c_addressvalidationcfg.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.AD_ORG_ID` |  |  |
| `ADDRESSVALIDATIONCLASS` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.ADDRESSVALIDATIONCLASS` |  |  |
| `C_ADDRESSVALIDATIONCFG_ID` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.C_ADDRESSVALIDATIONCFG_ID` |  |  |
| `C_ADDRESSVALIDATIONCFG_UU` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.C_ADDRESSVALIDATIONCFG_UU` |  |  |
| `CREATED` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.DESCRIPTION` |  |  |
| `HOSTADDRESS` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.HOSTADDRESS` |  |  |
| `HOSTPORT` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.HOSTPORT` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.NAME` |  |  |
| `PROXYADDRESS` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.PROXYADDRESS` |  |  |
| `PROXYLOGON` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.PROXYLOGON` |  |  |
| `PROXYPASSWORD` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.PROXYPASSWORD` |  |  |
| `PROXYPORT` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.PROXYPORT` |  |  |
| `SERVICEPATH` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.SERVICEPATH` |  |  |
| `UPDATED` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_ADDRESSVALIDATIONCFG.UPDATEDBY` |  |  |
