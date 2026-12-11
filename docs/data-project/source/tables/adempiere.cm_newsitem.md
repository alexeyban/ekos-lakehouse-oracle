---
title: "ADEMPIERE.CM_NEWSITEM"
order: 438
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.078301
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_NEWSITEM

<!-- ekos:manual id="source-adempiere.cm_newsitem" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_NEWSITEM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `CM_NEWSCHANNEL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_NEWSCHANNEL.CM_NEWSCHANNEL_ID](../../source/tables/adempiere.cm_newschannel.md) |  |  |  |
| 10 | `TITLE` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `AUTHOR` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `LINKURL` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 14 | `PUBDATE` | `DATE` | null |  |  |  |  |  |  |
| 15 | `CONTENTHTML` | `CLOB` | null |  |  |  |  |  |  |
| 16 | `CM_NEWSITEM_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_NEWSCHANNEL](../../source/tables/adempiere.cm_newschannel.md) | CM_NEWSCHANNEL_ID → CM_NEWSCHANNEL_ID | CMNEWSCHANNEL_CMNEWSITEM |

```mermaid
erDiagram
  ADEMPIERE_CM_NEWSITEM {
    NUMBER CM_NEWSITEM_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER CM_NEWSCHANNEL_ID FK
    VARCHAR2 TITLE
    VARCHAR2 DESCRIPTION
    VARCHAR2 AUTHOR
    VARCHAR2 LINKURL
    DATE PUBDATE
    CLOB CONTENTHTML
    VARCHAR2 CM_NEWSITEM_UU
  }
  ADEMPIERE_CM_NEWSCHANNEL {
    NUMBER CM_NEWSCHANNEL_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER CM_WEBPROJECT_ID FK
  }
  ADEMPIERE_CM_NEWSITEM }o--|| ADEMPIERE_CM_NEWSCHANNEL : "CM_NEWSCHANNEL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_NEWSITEM` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_NEWSITEM](../../target/silver/tables/adempiere__cm_newsitem.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_NEWSITEM_ID` | `ADEMPIERE__CM_NEWSITEM.CM_NEWSITEM_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_NEWSITEM.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_NEWSITEM.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_NEWSITEM.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_NEWSITEM.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_NEWSITEM.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_NEWSITEM.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_NEWSITEM.UPDATEDBY` |  |  |
| `CM_NEWSCHANNEL_ID` | `ADEMPIERE__CM_NEWSITEM.CM_NEWSCHANNEL_ID` |  |  |
| `TITLE` | `ADEMPIERE__CM_NEWSITEM.TITLE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_NEWSITEM.DESCRIPTION` |  |  |
| `AUTHOR` | `ADEMPIERE__CM_NEWSITEM.AUTHOR` |  |  |
| `LINKURL` | `ADEMPIERE__CM_NEWSITEM.LINKURL` |  |  |
| `PUBDATE` | `ADEMPIERE__CM_NEWSITEM.PUBDATE` |  |  |
| `CONTENTHTML` | `ADEMPIERE__CM_NEWSITEM.CONTENTHTML` |  |  |
| `CM_NEWSITEM_UU` | `ADEMPIERE__CM_NEWSITEM.CM_NEWSITEM_UU` |  |  |
