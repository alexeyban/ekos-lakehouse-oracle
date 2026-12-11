---
title: "ADEMPIERE.M_LOCATORTYPE"
order: 752
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9620b0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_LOCATORTYPE

<!-- ekos:manual id="source-adempiere.m_locatortype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 5 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `ISAVAILABLEFORREPLENISHMENT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `ISAVAILABLEFORRESERVATION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `ISAVAILABLEFORSHIPPING` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `M_LOCATORTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 12 | `M_LOCATORTYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_MLOCATORTYPE |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MLOCATORTYPE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_MLOCATORTYPE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_MLOCATORTYPE |
| ← referenced by | [ADEMPIERE.M_LOCATOR](../../source/tables/adempiere.m_locator.md) | M_LOCATORTYPE_ID → M_LOCATORTYPE_ID | MLOCATORTYPE_MLOCATOR |

```mermaid
erDiagram
  ADEMPIERE_M_LOCATORTYPE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    CHAR ISAVAILABLEFORREPLENISHMENT
    CHAR ISAVAILABLEFORRESERVATION
    CHAR ISAVAILABLEFORSHIPPING
    NUMBER M_LOCATORTYPE_ID PK
    VARCHAR2 M_LOCATORTYPE_UU
    VARCHAR2 NAME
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
  ADEMPIERE_M_LOCATOR {
    NUMBER M_LOCATOR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_LOCATORTYPE_ID FK
  }
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_LOCATORTYPE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_LOCATOR }o--o| ADEMPIERE_M_LOCATORTYPE : "M_LOCATORTYPE_ID"
  ADEMPIERE_M_LOCATOR }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_LOCATOR }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_LOCATORTYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_LOCATORTYPE](../../target/silver/tables/adempiere__m_locatortype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_LOCATORTYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_LOCATORTYPE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_LOCATORTYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_LOCATORTYPE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_LOCATORTYPE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_LOCATORTYPE.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_LOCATORTYPE.ISACTIVE` |  |  |
| `ISAVAILABLEFORREPLENISHMENT` | `ADEMPIERE__M_LOCATORTYPE.ISAVAILABLEFORREPLENISHMENT` |  |  |
| `ISAVAILABLEFORRESERVATION` | `ADEMPIERE__M_LOCATORTYPE.ISAVAILABLEFORRESERVATION` |  |  |
| `ISAVAILABLEFORSHIPPING` | `ADEMPIERE__M_LOCATORTYPE.ISAVAILABLEFORSHIPPING` |  |  |
| `M_LOCATORTYPE_ID` | `ADEMPIERE__M_LOCATORTYPE.M_LOCATORTYPE_ID` |  |  |
| `M_LOCATORTYPE_UU` | `ADEMPIERE__M_LOCATORTYPE.M_LOCATORTYPE_UU` |  |  |
| `NAME` | `ADEMPIERE__M_LOCATORTYPE.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__M_LOCATORTYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_LOCATORTYPE.UPDATEDBY` |  |  |
