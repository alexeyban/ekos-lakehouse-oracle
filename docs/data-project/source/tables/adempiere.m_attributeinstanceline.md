---
title: "ADEMPIERE.M_ATTRIBUTEINSTANCELINE"
order: 707
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2f1af3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_ATTRIBUTEINSTANCELINE

<!-- ekos:manual id="source-adempiere.m_attributeinstanceline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `LINE` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `M_ATTRIBUTEINSTANCELINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 8 | `M_ATTRIBUTEINSTANCELINE_UU` | `VARCHAR2(36 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `M_ATTRIBUTEINSTANCE_UU` | `VARCHAR2(36 CHAR)` | NOT NULL |  |  | [ADEMPIERE.M_ATTRIBUTEINSTANCE.M_ATTRIBUTEINSTANCE_UU](../../source/tables/adempiere.m_attributeinstance.md) |  |  |  |
| 10 | `M_ATTRIBUTEVALUE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_ATTRIBUTEVALUE.M_ATTRIBUTEVALUE_ID](../../source/tables/adempiere.m_attributevalue.md) |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_MATTRIBUTEINSTANCELIN |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_MATTRIBUTEINSTANCELINE |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_MATTRIBUTEINSTANCELI |
| → references | [ADEMPIERE.M_ATTRIBUTEINSTANCE](../../source/tables/adempiere.m_attributeinstance.md) | M_ATTRIBUTEINSTANCE_UU → M_ATTRIBUTEINSTANCE_UU | MATTRIBUTEINSTANCEUU_MATTRIBUT |
| → references | [ADEMPIERE.M_ATTRIBUTEVALUE](../../source/tables/adempiere.m_attributevalue.md) | M_ATTRIBUTEVALUE_ID → M_ATTRIBUTEVALUE_ID | MATTRIBUTEVALUE_MATTRIBUTEINST |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_MATTRIBUTEINSTANCELI |

```mermaid
erDiagram
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    CHAR ISACTIVE
    NUMBER LINE
    NUMBER M_ATTRIBUTEINSTANCELINE_ID PK
    VARCHAR2 M_ATTRIBUTEINSTANCELINE_UU
    VARCHAR2 M_ATTRIBUTEINSTANCE_UU FK
    NUMBER M_ATTRIBUTEVALUE_ID FK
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
  ADEMPIERE_M_ATTRIBUTEINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
    NUMBER M_ATTRIBUTE_ID PK,FK
    NUMBER M_ATTRIBUTEVALUE_ID FK
  }
  ADEMPIERE_M_ATTRIBUTEVALUE {
    NUMBER M_ATTRIBUTEVALUE_ID PK
    NUMBER M_ATTRIBUTE_ID FK
  }
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_M_ATTRIBUTEINSTANCE : "M_ATTRIBUTEINSTANCE_UU"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_M_ATTRIBUTEVALUE : "M_ATTRIBUTEVALUE_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCELINE }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_M_ATTRIBUTEINSTANCE }o--o| ADEMPIERE_M_ATTRIBUTEVALUE : "M_ATTRIBUTEVALUE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_ATTRIBUTEINSTANCELINE](../../target/silver/tables/adempiere__m_attributeinstanceline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.ISACTIVE` |  |  |
| `LINE` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.LINE` |  |  |
| `M_ATTRIBUTEINSTANCELINE_ID` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.M_ATTRIBUTEINSTANCELINE_ID` |  |  |
| `M_ATTRIBUTEINSTANCELINE_UU` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.M_ATTRIBUTEINSTANCELINE_UU` |  |  |
| `M_ATTRIBUTEINSTANCE_UU` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.M_ATTRIBUTEINSTANCE_UU` |  |  |
| `M_ATTRIBUTEVALUE_ID` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.M_ATTRIBUTEVALUE_ID` |  |  |
| `UPDATED` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_ATTRIBUTEINSTANCELINE.UPDATEDBY` |  |  |
