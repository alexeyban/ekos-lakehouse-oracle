---
title: "ADEMPIERE.U_ROLEMENU"
order: 928
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3ab4ab
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.U_ROLEMENU

<!-- ekos:manual id="source-adempiere.u_rolemenu" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `U_ROLEMENU_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `INTEGER` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `INTEGER` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 10 | `U_WEBMENU_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.U_WEBMENU.U_WEBMENU_ID](../../source/tables/adempiere.u_webmenu.md) |  |  |  |
| 11 | `U_ROLEMENU_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_UROLEMENU |
| → references | [ADEMPIERE.U_WEBMENU](../../source/tables/adempiere.u_webmenu.md) | U_WEBMENU_ID → U_WEBMENU_ID | UWEBMENU_UROLEMENU |

```mermaid
erDiagram
  ADEMPIERE_U_ROLEMENU {
    NUMBER U_ROLEMENU_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    INTEGER CREATEDBY
    DATE UPDATED
    INTEGER UPDATEDBY
    NUMBER AD_ROLE_ID FK
    NUMBER U_WEBMENU_ID FK
    VARCHAR2 U_ROLEMENU_UU
  }
  ADEMPIERE_AD_ROLE {
    NUMBER AD_ROLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TREE_ORG_ID FK
  }
  ADEMPIERE_U_WEBMENU {
    NUMBER U_WEBMENU_ID PK
    NUMBER PARENTMENU_ID FK
  }
  ADEMPIERE_U_ROLEMENU }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_U_ROLEMENU }o--|| ADEMPIERE_U_WEBMENU : "U_WEBMENU_ID"
  ADEMPIERE_U_WEBMENU }o--o| ADEMPIERE_U_WEBMENU : "PARENTMENU_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.U_ROLEMENU` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__U_ROLEMENU](../../target/silver/tables/adempiere__u_rolemenu.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `U_ROLEMENU_ID` | `ADEMPIERE__U_ROLEMENU.U_ROLEMENU_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__U_ROLEMENU.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__U_ROLEMENU.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__U_ROLEMENU.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__U_ROLEMENU.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__U_ROLEMENU.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__U_ROLEMENU.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__U_ROLEMENU.UPDATEDBY` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__U_ROLEMENU.AD_ROLE_ID` |  |  |
| `U_WEBMENU_ID` | `ADEMPIERE__U_ROLEMENU.U_WEBMENU_ID` |  |  |
| `U_ROLEMENU_UU` | `ADEMPIERE__U_ROLEMENU.U_ROLEMENU_UU` |  |  |
