---
title: "ADEMPIERE.U_WEBMENU"
order: 929
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b3de04
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.U_WEBMENU

<!-- ekos:manual id="source-adempiere.u_webmenu" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `U_WEBMENU_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `MENULINK` | `VARCHAR2(510 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `MODULE` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `PARENTMENU_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.U_WEBMENU.U_WEBMENU_ID](../../source/tables/adempiere.u_webmenu.md) |  |  |  |
| 13 | `HASSUBMENU` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `DESCRIPTION` | `VARCHAR2(200 CHAR)` | null |  |  |  |  |  |  |
| 15 | `IMAGELINK` | `VARCHAR2(510 CHAR)` | null |  |  |  |  |  |  |
| 16 | `POSITION` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 17 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 18 | `CATEGORY` | `VARCHAR2(120 CHAR)` | null |  |  |  |  |  |  |
| 19 | `SEQUENCE` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 20 | `U_WEBMENU_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.U_WEBMENU](../../source/tables/adempiere.u_webmenu.md) | PARENTMENU_ID → U_WEBMENU_ID | PARENTMENU_UWEBMENU |
| ← referenced by | [ADEMPIERE.U_ROLEMENU](../../source/tables/adempiere.u_rolemenu.md) | U_WEBMENU_ID → U_WEBMENU_ID | UWEBMENU_UROLEMENU |
| ← referenced by | [ADEMPIERE.U_WEBMENU](../../source/tables/adempiere.u_webmenu.md) | PARENTMENU_ID → U_WEBMENU_ID | PARENTMENU_UWEBMENU |

```mermaid
erDiagram
  ADEMPIERE_U_WEBMENU {
    NUMBER U_WEBMENU_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 MENULINK
    VARCHAR2 MODULE
    NUMBER PARENTMENU_ID FK
    CHAR HASSUBMENU
    VARCHAR2 DESCRIPTION
    VARCHAR2 IMAGELINK
    VARCHAR2 POSITION
    VARCHAR2 HELP
    VARCHAR2 CATEGORY
    NUMBER SEQUENCE
    VARCHAR2 U_WEBMENU_UU
  }
  ADEMPIERE_U_ROLEMENU {
    NUMBER U_ROLEMENU_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER U_WEBMENU_ID FK
  }
  ADEMPIERE_U_WEBMENU }o--o| ADEMPIERE_U_WEBMENU : "PARENTMENU_ID"
  ADEMPIERE_U_ROLEMENU }o--|| ADEMPIERE_U_WEBMENU : "U_WEBMENU_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.U_WEBMENU` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__U_WEBMENU](../../target/silver/tables/adempiere__u_webmenu.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `U_WEBMENU_ID` | `ADEMPIERE__U_WEBMENU.U_WEBMENU_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__U_WEBMENU.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__U_WEBMENU.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__U_WEBMENU.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__U_WEBMENU.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__U_WEBMENU.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__U_WEBMENU.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__U_WEBMENU.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__U_WEBMENU.NAME` |  |  |
| `MENULINK` | `ADEMPIERE__U_WEBMENU.MENULINK` |  |  |
| `MODULE` | `ADEMPIERE__U_WEBMENU.MODULE` |  |  |
| `PARENTMENU_ID` | `ADEMPIERE__U_WEBMENU.PARENTMENU_ID` |  |  |
| `HASSUBMENU` | `ADEMPIERE__U_WEBMENU.HASSUBMENU` |  |  |
| `DESCRIPTION` | `ADEMPIERE__U_WEBMENU.DESCRIPTION` |  |  |
| `IMAGELINK` | `ADEMPIERE__U_WEBMENU.IMAGELINK` |  |  |
| `POSITION` | `ADEMPIERE__U_WEBMENU.POSITION` |  |  |
| `HELP` | `ADEMPIERE__U_WEBMENU.HELP` |  |  |
| `CATEGORY` | `ADEMPIERE__U_WEBMENU.CATEGORY` |  |  |
| `SEQUENCE` | `ADEMPIERE__U_WEBMENU.SEQUENCE` |  |  |
| `U_WEBMENU_UU` | `ADEMPIERE__U_WEBMENU.U_WEBMENU_UU` |  |  |
