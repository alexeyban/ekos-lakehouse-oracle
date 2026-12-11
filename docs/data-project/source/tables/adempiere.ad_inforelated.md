---
title: "ADEMPIERE.AD_INFORELATED"
order: 158
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.633c00
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_INFORELATED

<!-- ekos:manual id="source-adempiere.ad_inforelated" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_INFORELATED_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `AD_INFOWINDOW_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_INFOWINDOW.AD_INFOWINDOW_ID](../../source/tables/adempiere.ad_infowindow.md) |  |  |  |
| 13 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `RELATEDINFO_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_INFOWINDOW.AD_INFOWINDOW_ID](../../source/tables/adempiere.ad_infowindow.md) |  |  |  |
| 15 | `RELATEDCOLUMN_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.AD_INFOCOLUMN.AD_INFOCOLUMN_ID](../../source/tables/adempiere.ad_infocolumn.md) |  |  |  |
| 16 | `AD_INFORELATED_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `PARENTRELATEDCOLUMN_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_INFOCOLUMN.AD_INFOCOLUMN_ID](../../source/tables/adempiere.ad_infocolumn.md) |  |  |  |
| 18 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 19 | `DISPLAYLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_ADINFORELATED |
| → references | [ADEMPIERE.AD_INFOWINDOW](../../source/tables/adempiere.ad_infowindow.md) | AD_INFOWINDOW_ID → AD_INFOWINDOW_ID | ADINFOWINDOW_ADINFORELATED |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_ADINFORELATED |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_ADINFORELATED |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYTYPE_ADINFORELATED |
| → references | [ADEMPIERE.AD_INFOCOLUMN](../../source/tables/adempiere.ad_infocolumn.md) | PARENTRELATEDCOLUMN_ID → AD_INFOCOLUMN_ID | PARENTRELATEDCOLUMN_ADINFORELA |
| → references | [ADEMPIERE.AD_INFOCOLUMN](../../source/tables/adempiere.ad_infocolumn.md) | RELATEDCOLUMN_ID → AD_INFOCOLUMN_ID | RELATEDCOLUMN_ADINFORELATED |
| → references | [ADEMPIERE.AD_INFOWINDOW](../../source/tables/adempiere.ad_infowindow.md) | RELATEDINFO_ID → AD_INFOWINDOW_ID | RELATEDINFO_ADINFORELATED |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_ADINFORELATED |
| ← referenced by | [ADEMPIERE.AD_USERDEF_INFO_RELATED](../../source/tables/adempiere.ad_userdef_info_related.md) | AD_INFORELATED_ID → AD_INFORELATED_ID | ADINFORELATED_ADUSERDEFINFOREL |

```mermaid
erDiagram
  ADEMPIERE_AD_INFORELATED {
    NUMBER AD_INFORELATED_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY FK
    DATE UPDATED
    NUMBER UPDATEDBY FK
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER SEQNO
    NUMBER RELATEDINFO_ID FK
    NUMBER RELATEDCOLUMN_ID FK
    VARCHAR2 AD_INFORELATED_UU
    NUMBER PARENTRELATEDCOLUMN_ID FK
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 DISPLAYLOGIC
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_INFOWINDOW {
    NUMBER AD_INFOWINDOW_ID PK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER PO_WINDOW_ID FK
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
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_INFOCOLUMN {
    NUMBER AD_INFOCOLUMN_ID PK
    NUMBER AD_INFOWINDOW_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
  }
  ADEMPIERE_AD_USERDEF_INFO_RELATED {
    NUMBER AD_USERDEF_INFO_RELATED_ID PK
    NUMBER AD_USERDEF_INFO_ID FK
    NUMBER AD_INFORELATED_ID FK
  }
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_INFOWINDOW : "AD_INFOWINDOW_ID"
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_INFORELATED }o--o| ADEMPIERE_AD_INFOCOLUMN : "PARENTRELATEDCOLUMN_ID"
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_INFOCOLUMN : "RELATEDCOLUMN_ID"
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_INFOWINDOW : "RELATEDINFO_ID"
  ADEMPIERE_AD_INFORELATED }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_INFOWINDOW }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_AD_INFOCOLUMN }o--|| ADEMPIERE_AD_INFOWINDOW : "AD_INFOWINDOW_ID"
  ADEMPIERE_AD_INFOCOLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_USERDEF_INFO_RELATED }o--|| ADEMPIERE_AD_INFORELATED : "AD_INFORELATED_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_INFORELATED` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_INFORELATED](../../target/silver/tables/adempiere__ad_inforelated.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_INFORELATED_ID` | `ADEMPIERE__AD_INFORELATED.AD_INFORELATED_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_INFORELATED.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_INFORELATED.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_INFORELATED.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_INFORELATED.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_INFORELATED.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_INFORELATED.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_INFORELATED.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_INFORELATED.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_INFORELATED.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_INFORELATED.HELP` |  |  |
| `AD_INFOWINDOW_ID` | `ADEMPIERE__AD_INFORELATED.AD_INFOWINDOW_ID` |  |  |
| `SEQNO` | `ADEMPIERE__AD_INFORELATED.SEQNO` |  |  |
| `RELATEDINFO_ID` | `ADEMPIERE__AD_INFORELATED.RELATEDINFO_ID` |  |  |
| `RELATEDCOLUMN_ID` | `ADEMPIERE__AD_INFORELATED.RELATEDCOLUMN_ID` |  |  |
| `AD_INFORELATED_UU` | `ADEMPIERE__AD_INFORELATED.AD_INFORELATED_UU` |  |  |
| `PARENTRELATEDCOLUMN_ID` | `ADEMPIERE__AD_INFORELATED.PARENTRELATEDCOLUMN_ID` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_INFORELATED.ENTITYTYPE` |  |  |
| `DISPLAYLOGIC` | `ADEMPIERE__AD_INFORELATED.DISPLAYLOGIC` |  |  |
