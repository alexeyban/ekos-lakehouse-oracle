---
title: "ADEMPIERE.AD_USERDEF_INFO_RELATED"
order: 300
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.20be07
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_USERDEF_INFO_RELATED

<!-- ekos:manual id="source-adempiere.ad_userdef_info_related" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_USERDEF_INFO_RELATED_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_USERDEF_INFO_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USERDEF_INFO.AD_USERDEF_INFO_ID](../../source/tables/adempiere.ad_userdef_info.md) |  |  |  |
| 10 | `AD_INFORELATED_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_INFORELATED.AD_INFORELATED_ID](../../source/tables/adempiere.ad_inforelated.md) |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `AD_USERDEF_INFO_RELATED_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `DISPLAYLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_INFORELATED](../../source/tables/adempiere.ad_inforelated.md) | AD_INFORELATED_ID → AD_INFORELATED_ID | ADINFORELATED_ADUSERDEFINFOREL |
| → references | [ADEMPIERE.AD_USERDEF_INFO](../../source/tables/adempiere.ad_userdef_info.md) | AD_USERDEF_INFO_ID → AD_USERDEF_INFO_ID | ADUSERDEFINFO_ADUSERDEFINFOREL |

```mermaid
erDiagram
  ADEMPIERE_AD_USERDEF_INFO_RELATED {
    NUMBER AD_USERDEF_INFO_RELATED_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_USERDEF_INFO_ID FK
    NUMBER AD_INFORELATED_ID FK
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 AD_USERDEF_INFO_RELATED_UU
    VARCHAR2 DISPLAYLOGIC
    NUMBER SEQNO
  }
  ADEMPIERE_AD_INFORELATED {
    NUMBER AD_INFORELATED_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER RELATEDINFO_ID FK
    NUMBER RELATEDCOLUMN_ID FK
    NUMBER PARENTRELATEDCOLUMN_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_USERDEF_INFO {
    NUMBER AD_USERDEF_INFO_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_USERDEF_INFO_RELATED }o--|| ADEMPIERE_AD_INFORELATED : "AD_INFORELATED_ID"
  ADEMPIERE_AD_USERDEF_INFO_RELATED }o--|| ADEMPIERE_AD_USERDEF_INFO : "AD_USERDEF_INFO_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_USERDEF_INFO_RELATED` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_USERDEF_INFO_RELATED](../../target/silver/tables/adempiere__ad_userdef_info_related.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_USERDEF_INFO_RELATED_ID` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.AD_USERDEF_INFO_RELATED_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.UPDATEDBY` |  |  |
| `AD_USERDEF_INFO_ID` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.AD_USERDEF_INFO_ID` |  |  |
| `AD_INFORELATED_ID` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.AD_INFORELATED_ID` |  |  |
| `NAME` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.HELP` |  |  |
| `AD_USERDEF_INFO_RELATED_UU` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.AD_USERDEF_INFO_RELATED_UU` |  |  |
| `DISPLAYLOGIC` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.DISPLAYLOGIC` |  |  |
| `SEQNO` | `ADEMPIERE__AD_USERDEF_INFO_RELATED.SEQNO` |  |  |
