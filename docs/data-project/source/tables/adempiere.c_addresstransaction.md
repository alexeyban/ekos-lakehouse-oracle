---
title: "ADEMPIERE.C_ADDRESSTRANSACTION"
order: 454
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ce5679
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_ADDRESSTRANSACTION

<!-- ekos:manual id="source-adempiere.c_addresstransaction" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `ADDRESS1` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 4 | `ADDRESS2` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 5 | `ADDRESS3` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 6 | `ADDRESS4` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 7 | `C_ADDRESSTRANSACTION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  | postaladdress |  |
| 8 | `C_ADDRESSTRANSACTION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 9 | `C_ADDRESSVALIDATION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ADDRESSVALIDATION.C_ADDRESSVALIDATION_ID](../../source/tables/adempiere.c_addressvalidation.md) |  | postaladdress |  |
| 10 | `C_LOCATION_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_LOCATION.C_LOCATION_ID](../../source/tables/adempiere.c_location.md) |  |  |  |
| 11 | `CITY` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 14 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `ISVALID` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `POSTAL` | `VARCHAR2(10 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `REGION` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `RESULT` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 21 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 22 | `COUNTRY` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 23 | `COMMENTS` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 24 | `ADDRESS5` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  | postaladdress |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_CADDRESSTRANSACTION |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CADDRESSTRANSACTION |
| → references | [ADEMPIERE.C_ADDRESSVALIDATION](../../source/tables/adempiere.c_addressvalidation.md) | C_ADDRESSVALIDATION_ID → C_ADDRESSVALIDATION_ID | CADDRESSVALIDATION_CADDRESSTRA |
| → references | [ADEMPIERE.C_LOCATION](../../source/tables/adempiere.c_location.md) | C_LOCATION_ID → C_LOCATION_ID | CLOCATION_CADDRESSTRANSACTION |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CADDRESSTRANSACTION |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CADDRESSTRANSACTION |

```mermaid
erDiagram
  ADEMPIERE_C_ADDRESSTRANSACTION {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ADDRESS1
    VARCHAR2 ADDRESS2
    VARCHAR2 ADDRESS3
    VARCHAR2 ADDRESS4
    NUMBER C_ADDRESSTRANSACTION_ID PK
    VARCHAR2 C_ADDRESSTRANSACTION_UU
    NUMBER C_ADDRESSVALIDATION_ID FK
    NUMBER C_LOCATION_ID FK
    VARCHAR2 CITY
    DATE CREATED
    NUMBER CREATEDBY FK
    CHAR ISACTIVE
    CHAR ISVALID
    VARCHAR2 POSTAL
    CHAR PROCESSED
    VARCHAR2 REGION
    VARCHAR2 RESULT
    DATE UPDATED
    NUMBER UPDATEDBY FK
    VARCHAR2 COUNTRY
    VARCHAR2 COMMENTS
    VARCHAR2 ADDRESS5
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
  ADEMPIERE_C_ADDRESSVALIDATION {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ADDRESSVALIDATION_ID PK
    NUMBER C_ADDRESSVALIDATIONCFG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_LOCATION {
    NUMBER C_LOCATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER C_CITY_ID FK
    NUMBER C_ADDRESSVALIDATION_ID FK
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
  ADEMPIERE_C_ADDRESSTRANSACTION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ADDRESSTRANSACTION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ADDRESSTRANSACTION }o--|| ADEMPIERE_C_ADDRESSVALIDATION : "C_ADDRESSVALIDATION_ID"
  ADEMPIERE_C_ADDRESSTRANSACTION }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_C_ADDRESSTRANSACTION }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_ADDRESSTRANSACTION }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_ADDRESSVALIDATION }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_LOCATION }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_LOCATION }o--o| ADEMPIERE_C_ADDRESSVALIDATION : "C_ADDRESSVALIDATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_LOCATION : "BP_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_C_LOCATION : "C_LOCATION_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_ADDRESSTRANSACTION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_ADDRESSTRANSACTION](../../target/silver/tables/adempiere__c_addresstransaction.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_ADDRESSTRANSACTION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_ADDRESSTRANSACTION.AD_ORG_ID` |  |  |
| `ADDRESS1` | `ADEMPIERE__C_ADDRESSTRANSACTION.ADDRESS1` |  |  |
| `ADDRESS2` | `ADEMPIERE__C_ADDRESSTRANSACTION.ADDRESS2` |  |  |
| `ADDRESS3` | `ADEMPIERE__C_ADDRESSTRANSACTION.ADDRESS3` |  |  |
| `ADDRESS4` | `ADEMPIERE__C_ADDRESSTRANSACTION.ADDRESS4` |  |  |
| `C_ADDRESSTRANSACTION_ID` | `ADEMPIERE__C_ADDRESSTRANSACTION.C_ADDRESSTRANSACTION_ID` |  |  |
| `C_ADDRESSTRANSACTION_UU` | `ADEMPIERE__C_ADDRESSTRANSACTION.C_ADDRESSTRANSACTION_UU` |  |  |
| `C_ADDRESSVALIDATION_ID` | `ADEMPIERE__C_ADDRESSTRANSACTION.C_ADDRESSVALIDATION_ID` |  |  |
| `C_LOCATION_ID` | `ADEMPIERE__C_ADDRESSTRANSACTION.C_LOCATION_ID` |  |  |
| `CITY` | `ADEMPIERE__C_ADDRESSTRANSACTION.CITY` |  |  |
| `CREATED` | `ADEMPIERE__C_ADDRESSTRANSACTION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_ADDRESSTRANSACTION.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_ADDRESSTRANSACTION.ISACTIVE` |  |  |
| `ISVALID` | `ADEMPIERE__C_ADDRESSTRANSACTION.ISVALID` |  |  |
| `POSTAL` | `ADEMPIERE__C_ADDRESSTRANSACTION.POSTAL` |  |  |
| `PROCESSED` | `ADEMPIERE__C_ADDRESSTRANSACTION.PROCESSED` |  |  |
| `REGION` | `ADEMPIERE__C_ADDRESSTRANSACTION.REGION` |  |  |
| `RESULT` | `ADEMPIERE__C_ADDRESSTRANSACTION.RESULT` |  |  |
| `UPDATED` | `ADEMPIERE__C_ADDRESSTRANSACTION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_ADDRESSTRANSACTION.UPDATEDBY` |  |  |
| `COUNTRY` | `ADEMPIERE__C_ADDRESSTRANSACTION.COUNTRY` |  |  |
| `COMMENTS` | `ADEMPIERE__C_ADDRESSTRANSACTION.COMMENTS` |  |  |
| `ADDRESS5` | `ADEMPIERE__C_ADDRESSTRANSACTION.ADDRESS5` |  |  |
