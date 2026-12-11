---
title: "ADEMPIERE.AD_CTXHELPSUGGESTION"
order: 130
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0cd286
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_CTXHELPSUGGESTION

<!-- ekos:manual id="source-adempiere.ad_ctxhelpsuggestion" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CTXHELPSUGGESTION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_CTXHELP_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CTXHELP.AD_CTXHELP_ID](../../source/tables/adempiere.ad_ctxhelp.md) |  |  |  |
| 4 | `AD_CTXHELPMSG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CTXHELPMSG.AD_CTXHELPMSG_ID](../../source/tables/adempiere.ad_ctxhelpmsg.md) |  |  |  |
| 5 | `AD_CTXHELPSUGGESTION_UU` | `VARCHAR2(36 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 6 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  |  | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 7 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `AD_USERCLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 9 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 10 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `MSGTEXT` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ISAPPROVED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 17 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `ACCEPTSUGGESTION` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 19 | `REJECTSUGGESTION` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 20 | `COMPARESUGGESTION` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 21 | `ISSAVEASTENANTCUSTOMIZATION` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CTXHELPMSG](../../source/tables/adempiere.ad_ctxhelpmsg.md) | AD_CTXHELPMSG_ID → AD_CTXHELPMSG_ID | ADCTXHELPMSG_ADCTXHELPSUGGESTI |
| → references | [ADEMPIERE.AD_CTXHELP](../../source/tables/adempiere.ad_ctxhelp.md) | AD_CTXHELP_ID → AD_CTXHELP_ID | ADCTXHELP_ADCTXHELPSUGGESTION |
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADCTXHELPSUGGESTION |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_USERCLIENT_ID → AD_CLIENT_ID | ADUSERCLIENT_ADCTXHELPSUGGESTI |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADCTXHELPSUGGESTION |

```mermaid
erDiagram
  ADEMPIERE_AD_CTXHELPSUGGESTION {
    NUMBER AD_CTXHELPSUGGESTION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_CTXHELPMSG_ID FK
    VARCHAR2 AD_CTXHELPSUGGESTION_UU
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_ORG_ID
    NUMBER AD_USERCLIENT_ID FK
    NUMBER AD_USER_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 MSGTEXT
    CHAR ISACTIVE
    CHAR ISAPPROVED
    CHAR PROCESSED
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ACCEPTSUGGESTION
    CHAR REJECTSUGGESTION
    CHAR COMPARESUGGESTION
    CHAR ISSAVEASTENANTCUSTOMIZATION
  }
  ADEMPIERE_AD_CTXHELPMSG {
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_CTXHELPMSG_ID PK
  }
  ADEMPIERE_AD_CTXHELP {
    NUMBER AD_CTXHELP_ID PK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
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
  ADEMPIERE_AD_CTXHELPSUGGESTION }o--|| ADEMPIERE_AD_CTXHELPMSG : "AD_CTXHELPMSG_ID"
  ADEMPIERE_AD_CTXHELPSUGGESTION }o--|| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_CTXHELPSUGGESTION }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_CTXHELPSUGGESTION }o--|| ADEMPIERE_AD_CLIENT : "AD_USERCLIENT_ID"
  ADEMPIERE_AD_CTXHELPSUGGESTION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_CTXHELPMSG }o--|| ADEMPIERE_AD_CTXHELP : "AD_CTXHELP_ID"
  ADEMPIERE_AD_LANGUAGE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_CLIENT }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_CTXHELPSUGGESTION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_CTXHELPSUGGESTION](../../target/silver/tables/adempiere__ad_ctxhelpsuggestion.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CTXHELPSUGGESTION_ID` | `ADEMPIERE__AD_CTXHELPSUGGESTION.AD_CTXHELPSUGGESTION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_CTXHELPSUGGESTION.AD_CLIENT_ID` |  |  |
| `AD_CTXHELP_ID` | `ADEMPIERE__AD_CTXHELPSUGGESTION.AD_CTXHELP_ID` |  |  |
| `AD_CTXHELPMSG_ID` | `ADEMPIERE__AD_CTXHELPSUGGESTION.AD_CTXHELPMSG_ID` |  |  |
| `AD_CTXHELPSUGGESTION_UU` | `ADEMPIERE__AD_CTXHELPSUGGESTION.AD_CTXHELPSUGGESTION_UU` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_CTXHELPSUGGESTION.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_CTXHELPSUGGESTION.AD_ORG_ID` |  |  |
| `AD_USERCLIENT_ID` | `ADEMPIERE__AD_CTXHELPSUGGESTION.AD_USERCLIENT_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_CTXHELPSUGGESTION.AD_USER_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_CTXHELPSUGGESTION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_CTXHELPSUGGESTION.CREATEDBY` |  |  |
| `MSGTEXT` | `ADEMPIERE__AD_CTXHELPSUGGESTION.MSGTEXT` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_CTXHELPSUGGESTION.ISACTIVE` |  |  |
| `ISAPPROVED` | `ADEMPIERE__AD_CTXHELPSUGGESTION.ISAPPROVED` |  |  |
| `PROCESSED` | `ADEMPIERE__AD_CTXHELPSUGGESTION.PROCESSED` |  |  |
| `UPDATED` | `ADEMPIERE__AD_CTXHELPSUGGESTION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_CTXHELPSUGGESTION.UPDATEDBY` |  |  |
| `ACCEPTSUGGESTION` | `ADEMPIERE__AD_CTXHELPSUGGESTION.ACCEPTSUGGESTION` |  |  |
| `REJECTSUGGESTION` | `ADEMPIERE__AD_CTXHELPSUGGESTION.REJECTSUGGESTION` |  |  |
| `COMPARESUGGESTION` | `ADEMPIERE__AD_CTXHELPSUGGESTION.COMPARESUGGESTION` |  |  |
| `ISSAVEASTENANTCUSTOMIZATION` | `ADEMPIERE__AD_CTXHELPSUGGESTION.ISSAVEASTENANTCUSTOMIZATION` |  |  |
