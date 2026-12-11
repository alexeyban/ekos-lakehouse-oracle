---
title: "ADEMPIERE.WS_WEBSERVICETYPEACCESS"
order: 936
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a425cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.WS_WEBSERVICETYPEACCESS

<!-- ekos:manual id="source-adempiere.ws_webservicetypeaccess" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `ISREADWRITE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `WS_WEBSERVICETYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.WS_WEBSERVICETYPE.WS_WEBSERVICETYPE_ID](../../source/tables/adempiere.ws_webservicetype.md) |  |  |  |
| 11 | `WS_WEBSERVICETYPEACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_WSWEBSERVICETYPEACCESS |
| → references | [ADEMPIERE.WS_WEBSERVICETYPE](../../source/tables/adempiere.ws_webservicetype.md) | WS_WEBSERVICETYPE_ID → WS_WEBSERVICETYPE_ID | WSWEBSERVICETYPE_WSWEBSERVICET |

```mermaid
erDiagram
  ADEMPIERE_WS_WEBSERVICETYPEACCESS {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_ROLE_ID PK,FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISREADWRITE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER WS_WEBSERVICETYPE_ID PK,FK
    VARCHAR2 WS_WEBSERVICETYPEACCESS_UU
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
  ADEMPIERE_WS_WEBSERVICETYPE {
    NUMBER AD_TABLE_ID FK
    NUMBER WS_WEBSERVICE_ID FK
    NUMBER WS_WEBSERVICEMETHOD_ID FK
    NUMBER WS_WEBSERVICETYPE_ID PK
  }
  ADEMPIERE_WS_WEBSERVICETYPEACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_WS_WEBSERVICETYPEACCESS }o--|| ADEMPIERE_WS_WEBSERVICETYPE : "WS_WEBSERVICETYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.WS_WEBSERVICETYPEACCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__WS_WEBSERVICETYPEACCESS](../../target/silver/tables/adempiere__ws_webservicetypeaccess.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__WS_WEBSERVICETYPEACCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__WS_WEBSERVICETYPEACCESS.AD_ORG_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__WS_WEBSERVICETYPEACCESS.AD_ROLE_ID` |  |  |
| `CREATED` | `ADEMPIERE__WS_WEBSERVICETYPEACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__WS_WEBSERVICETYPEACCESS.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__WS_WEBSERVICETYPEACCESS.ISACTIVE` |  |  |
| `ISREADWRITE` | `ADEMPIERE__WS_WEBSERVICETYPEACCESS.ISREADWRITE` |  |  |
| `UPDATED` | `ADEMPIERE__WS_WEBSERVICETYPEACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__WS_WEBSERVICETYPEACCESS.UPDATEDBY` |  |  |
| `WS_WEBSERVICETYPE_ID` | `ADEMPIERE__WS_WEBSERVICETYPEACCESS.WS_WEBSERVICETYPE_ID` |  |  |
| `WS_WEBSERVICETYPEACCESS_UU` | `ADEMPIERE__WS_WEBSERVICETYPEACCESS.WS_WEBSERVICETYPEACCESS_UU` |  |  |
