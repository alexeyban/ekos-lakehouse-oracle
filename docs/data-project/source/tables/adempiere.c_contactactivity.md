---
title: "ADEMPIERE.C_CONTACTACTIVITY"
order: 503
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8d27a3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CONTACTACTIVITY

<!-- ekos:manual id="source-adempiere.c_contactactivity" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_CONTACTACTIVITY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `STARTDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 11 | `ENDDATE` | `DATE` | null | yes |  |  |  |  |  |
| 12 | `COMMENTS` | `CLOB` | null | yes |  |  |  |  |  |
| 13 | `SALESREP_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 14 | `AD_USER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 15 | `CONTACTACTIVITYTYPE` | `VARCHAR2(10 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 16 | `ISCOMPLETE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `C_OPPORTUNITY_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_OPPORTUNITY.C_OPPORTUNITY_ID](../../source/tables/adempiere.c_opportunity.md) |  |  |  |
| 18 | `C_CONTACTACTIVITY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_CCONTACTACTIVITY |
| → references | [ADEMPIERE.C_OPPORTUNITY](../../source/tables/adempiere.c_opportunity.md) | C_OPPORTUNITY_ID → C_OPPORTUNITY_ID | COPPORTUNITY_CCONTACTACTIVITY |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | SALESREP_ID → AD_USER_ID | SALESREP_CCONTACTACTIVITY |

```mermaid
erDiagram
  ADEMPIERE_C_CONTACTACTIVITY {
    NUMBER C_CONTACTACTIVITY_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE STARTDATE
    DATE ENDDATE
    CLOB COMMENTS
    NUMBER SALESREP_ID FK
    NUMBER AD_USER_ID FK
    VARCHAR2 CONTACTACTIVITYTYPE
    CHAR ISCOMPLETE
    NUMBER C_OPPORTUNITY_ID FK
    VARCHAR2 C_CONTACTACTIVITY_UU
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
  ADEMPIERE_C_OPPORTUNITY {
    NUMBER C_OPPORTUNITY_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_SALESSTAGE_ID FK
    NUMBER C_ORDER_ID FK
  }
  ADEMPIERE_C_CONTACTACTIVITY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_CONTACTACTIVITY }o--o| ADEMPIERE_C_OPPORTUNITY : "C_OPPORTUNITY_ID"
  ADEMPIERE_C_CONTACTACTIVITY }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_OPPORTUNITY }o--o| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_C_OPPORTUNITY }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CONTACTACTIVITY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_CONTACTACTIVITY](../../target/silver/tables/adempiere__c_contactactivity.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_CONTACTACTIVITY_ID` | `ADEMPIERE__C_CONTACTACTIVITY.C_CONTACTACTIVITY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_CONTACTACTIVITY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CONTACTACTIVITY.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_CONTACTACTIVITY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CONTACTACTIVITY.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_CONTACTACTIVITY.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CONTACTACTIVITY.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__C_CONTACTACTIVITY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CONTACTACTIVITY.UPDATEDBY` |  |  |
| `STARTDATE` | `ADEMPIERE__C_CONTACTACTIVITY.STARTDATE` |  |  |
| `ENDDATE` | `ADEMPIERE__C_CONTACTACTIVITY.ENDDATE` |  |  |
| `COMMENTS` | `ADEMPIERE__C_CONTACTACTIVITY.COMMENTS` |  |  |
| `SALESREP_ID` | `ADEMPIERE__C_CONTACTACTIVITY.SALESREP_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__C_CONTACTACTIVITY.AD_USER_ID` |  |  |
| `CONTACTACTIVITYTYPE` | `ADEMPIERE__C_CONTACTACTIVITY.CONTACTACTIVITYTYPE` |  |  |
| `ISCOMPLETE` | `ADEMPIERE__C_CONTACTACTIVITY.ISCOMPLETE` |  |  |
| `C_OPPORTUNITY_ID` | `ADEMPIERE__C_CONTACTACTIVITY.C_OPPORTUNITY_ID` |  |  |
| `C_CONTACTACTIVITY_UU` | `ADEMPIERE__C_CONTACTACTIVITY.C_CONTACTACTIVITY_UU` |  |  |
