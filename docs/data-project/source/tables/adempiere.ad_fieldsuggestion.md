---
title: "ADEMPIERE.AD_FIELDSUGGESTION"
order: 142
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.97e07b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_FIELDSUGGESTION

<!-- ekos:manual id="source-adempiere.ad_fieldsuggestion" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `ACCEPTSUGGESTION` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_FIELD_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_FIELD.AD_FIELD_ID](../../source/tables/adempiere.ad_field.md) |  |  |  |
| 4 | `AD_FIELDSUGGESTION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `AD_FIELDSUGGESTION_UU` | `VARCHAR2(36 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 6 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  |  | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 7 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `AD_USERCLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 9 | `AD_USER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 10 | `COMPARESUGGESTION` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 11 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `FIELDSUGGESTIONTARGET` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `ISAPPROVED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `ISUPDATEBASELANGUAGE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `NAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `REJECTSUGGESTION` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 22 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 23 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_FIELD](../../source/tables/adempiere.ad_field.md) | AD_FIELD_ID → AD_FIELD_ID | ADFIELD_ADFIELDSUGGESTION |
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADFIELDSUGGESTION |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_USERCLIENT_ID → AD_CLIENT_ID | ADUSERCLIENT_ADFIELDSUGGESTION |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | AD_USER_ID → AD_USER_ID | ADUSER_ADFIELDSUGGESTION |

```mermaid
erDiagram
  ADEMPIERE_AD_FIELDSUGGESTION {
    CHAR ACCEPTSUGGESTION
    NUMBER AD_CLIENT_ID
    NUMBER AD_FIELD_ID FK
    NUMBER AD_FIELDSUGGESTION_ID PK
    VARCHAR2 AD_FIELDSUGGESTION_UU
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_ORG_ID
    NUMBER AD_USERCLIENT_ID FK
    NUMBER AD_USER_ID FK
    CHAR COMPARESUGGESTION
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR FIELDSUGGESTIONTARGET
    VARCHAR2 HELP
    CHAR ISACTIVE
    CHAR ISAPPROVED
    CHAR ISUPDATEBASELANGUAGE
    VARCHAR2 NAME
    CHAR PROCESSED
    CHAR REJECTSUGGESTION
    DATE UPDATED
    NUMBER UPDATEDBY
  }
  ADEMPIERE_AD_FIELD {
    NUMBER AD_FIELD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_TAB_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_FIELDGROUP_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER INCLUDED_TAB_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_LABELSTYLE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_CHART_ID FK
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
  ADEMPIERE_AD_FIELDSUGGESTION }o--|| ADEMPIERE_AD_FIELD : "AD_FIELD_ID"
  ADEMPIERE_AD_FIELDSUGGESTION }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_FIELDSUGGESTION }o--|| ADEMPIERE_AD_CLIENT : "AD_USERCLIENT_ID"
  ADEMPIERE_AD_FIELDSUGGESTION }o--|| ADEMPIERE_AD_USER : "AD_USER_ID"
  ADEMPIERE_AD_FIELD }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_LANGUAGE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_CLIENT }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_FIELDSUGGESTION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_FIELDSUGGESTION](../../target/silver/tables/adempiere__ad_fieldsuggestion.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `ACCEPTSUGGESTION` | `ADEMPIERE__AD_FIELDSUGGESTION.ACCEPTSUGGESTION` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_FIELDSUGGESTION.AD_CLIENT_ID` |  |  |
| `AD_FIELD_ID` | `ADEMPIERE__AD_FIELDSUGGESTION.AD_FIELD_ID` |  |  |
| `AD_FIELDSUGGESTION_ID` | `ADEMPIERE__AD_FIELDSUGGESTION.AD_FIELDSUGGESTION_ID` |  |  |
| `AD_FIELDSUGGESTION_UU` | `ADEMPIERE__AD_FIELDSUGGESTION.AD_FIELDSUGGESTION_UU` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_FIELDSUGGESTION.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_FIELDSUGGESTION.AD_ORG_ID` |  |  |
| `AD_USERCLIENT_ID` | `ADEMPIERE__AD_FIELDSUGGESTION.AD_USERCLIENT_ID` |  |  |
| `AD_USER_ID` | `ADEMPIERE__AD_FIELDSUGGESTION.AD_USER_ID` |  |  |
| `COMPARESUGGESTION` | `ADEMPIERE__AD_FIELDSUGGESTION.COMPARESUGGESTION` |  |  |
| `CREATED` | `ADEMPIERE__AD_FIELDSUGGESTION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_FIELDSUGGESTION.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_FIELDSUGGESTION.DESCRIPTION` |  |  |
| `FIELDSUGGESTIONTARGET` | `ADEMPIERE__AD_FIELDSUGGESTION.FIELDSUGGESTIONTARGET` |  |  |
| `HELP` | `ADEMPIERE__AD_FIELDSUGGESTION.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_FIELDSUGGESTION.ISACTIVE` |  |  |
| `ISAPPROVED` | `ADEMPIERE__AD_FIELDSUGGESTION.ISAPPROVED` |  |  |
| `ISUPDATEBASELANGUAGE` | `ADEMPIERE__AD_FIELDSUGGESTION.ISUPDATEBASELANGUAGE` |  |  |
| `NAME` | `ADEMPIERE__AD_FIELDSUGGESTION.NAME` |  |  |
| `PROCESSED` | `ADEMPIERE__AD_FIELDSUGGESTION.PROCESSED` |  |  |
| `REJECTSUGGESTION` | `ADEMPIERE__AD_FIELDSUGGESTION.REJECTSUGGESTION` |  |  |
| `UPDATED` | `ADEMPIERE__AD_FIELDSUGGESTION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_FIELDSUGGESTION.UPDATEDBY` |  |  |
