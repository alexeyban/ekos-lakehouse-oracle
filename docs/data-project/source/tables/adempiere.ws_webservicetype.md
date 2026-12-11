---
title: "ADEMPIERE.WS_WEBSERVICETYPE"
order: 935
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e5ca6f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.WS_WEBSERVICETYPE

<!-- ekos:manual id="source-adempiere.ws_webservicetype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_TABLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 7 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `WS_WEBSERVICE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.WS_WEBSERVICE.WS_WEBSERVICE_ID](../../source/tables/adempiere.ws_webservice.md) |  |  |  |
| 14 | `WS_WEBSERVICEMETHOD_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.WS_WEBSERVICEMETHOD.WS_WEBSERVICEMETHOD_ID](../../source/tables/adempiere.ws_webservicemethod.md) |  |  |  |
| 15 | `WS_WEBSERVICETYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 16 | `WS_WEBSERVICETYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `INSERTPARAMETERS` | `CHAR(1)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_WSWEBSERVICETYPE |
| → references | [ADEMPIERE.WS_WEBSERVICEMETHOD](../../source/tables/adempiere.ws_webservicemethod.md) | WS_WEBSERVICEMETHOD_ID → WS_WEBSERVICEMETHOD_ID | WSWEBSERVICEMETHOD_WSWEBSERVIC |
| → references | [ADEMPIERE.WS_WEBSERVICE](../../source/tables/adempiere.ws_webservice.md) | WS_WEBSERVICE_ID → WS_WEBSERVICE_ID | WSWEBSERVICE_WSWEBSERVICETYPE |
| ← referenced by | [ADEMPIERE.WS_WEBSERVICEFIELDINPUT](../../source/tables/adempiere.ws_webservicefieldinput.md) | WS_WEBSERVICETYPE_ID → WS_WEBSERVICETYPE_ID | WSWEBSERVICETYPE_WSWEBSERVICFI |
| ← referenced by | [ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT](../../source/tables/adempiere.ws_webservicefieldoutput.md) | WS_WEBSERVICETYPE_ID → WS_WEBSERVICETYPE_ID | WSWEBSERVICETYPE_WSWEBSERVICFO |
| ← referenced by | [ADEMPIERE.WS_WEBSERVICETYPEACCESS](../../source/tables/adempiere.ws_webservicetypeaccess.md) | WS_WEBSERVICETYPE_ID → WS_WEBSERVICETYPE_ID | WSWEBSERVICETYPE_WSWEBSERVICET |
| ← referenced by | [ADEMPIERE.WS_WEBSERVICE_PARA](../../source/tables/adempiere.ws_webservice_para.md) | WS_WEBSERVICETYPE_ID → WS_WEBSERVICETYPE_ID | WSWEBSERVICETYPE_WSWEBSERVICEP |

```mermaid
erDiagram
  ADEMPIERE_WS_WEBSERVICETYPE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TABLE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    NUMBER WS_WEBSERVICE_ID FK
    NUMBER WS_WEBSERVICEMETHOD_ID FK
    NUMBER WS_WEBSERVICETYPE_ID PK
    VARCHAR2 WS_WEBSERVICETYPE_UU
    CHAR INSERTPARAMETERS
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_WS_WEBSERVICEMETHOD {
    NUMBER WS_WEBSERVICE_ID FK
    NUMBER WS_WEBSERVICEMETHOD_ID PK
  }
  ADEMPIERE_WS_WEBSERVICE {
    NUMBER WS_WEBSERVICE_ID PK
  }
  ADEMPIERE_WS_WEBSERVICEFIELDINPUT {
    NUMBER AD_COLUMN_ID FK
    NUMBER WS_WEBSERVICEFIELDINPUT_ID PK
    NUMBER WS_WEBSERVICETYPE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
  }
  ADEMPIERE_WS_WEBSERVICEFIELDOUTPUT {
    NUMBER AD_COLUMN_ID FK
    NUMBER WS_WEBSERVICEFIELDOUTPUT_ID PK
    NUMBER WS_WEBSERVICETYPE_ID FK
  }
  ADEMPIERE_WS_WEBSERVICETYPEACCESS {
    NUMBER AD_ROLE_ID PK,FK
    NUMBER WS_WEBSERVICETYPE_ID PK,FK
  }
  ADEMPIERE_WS_WEBSERVICE_PARA {
    NUMBER WS_WEBSERVICE_PARA_ID PK
    NUMBER WS_WEBSERVICETYPE_ID FK
  }
  ADEMPIERE_WS_WEBSERVICETYPE }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_WS_WEBSERVICETYPE }o--|| ADEMPIERE_WS_WEBSERVICEMETHOD : "WS_WEBSERVICEMETHOD_ID"
  ADEMPIERE_WS_WEBSERVICETYPE }o--|| ADEMPIERE_WS_WEBSERVICE : "WS_WEBSERVICE_ID"
  ADEMPIERE_WS_WEBSERVICEMETHOD }o--o| ADEMPIERE_WS_WEBSERVICE : "WS_WEBSERVICE_ID"
  ADEMPIERE_WS_WEBSERVICEFIELDINPUT }o--|| ADEMPIERE_WS_WEBSERVICETYPE : "WS_WEBSERVICETYPE_ID"
  ADEMPIERE_WS_WEBSERVICEFIELDOUTPUT }o--|| ADEMPIERE_WS_WEBSERVICETYPE : "WS_WEBSERVICETYPE_ID"
  ADEMPIERE_WS_WEBSERVICETYPEACCESS }o--|| ADEMPIERE_WS_WEBSERVICETYPE : "WS_WEBSERVICETYPE_ID"
  ADEMPIERE_WS_WEBSERVICE_PARA }o--|| ADEMPIERE_WS_WEBSERVICETYPE : "WS_WEBSERVICETYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.WS_WEBSERVICETYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__WS_WEBSERVICETYPE](../../target/silver/tables/adempiere__ws_webservicetype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__WS_WEBSERVICETYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__WS_WEBSERVICETYPE.AD_ORG_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__WS_WEBSERVICETYPE.AD_TABLE_ID` |  |  |
| `CREATED` | `ADEMPIERE__WS_WEBSERVICETYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__WS_WEBSERVICETYPE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__WS_WEBSERVICETYPE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__WS_WEBSERVICETYPE.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__WS_WEBSERVICETYPE.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__WS_WEBSERVICETYPE.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__WS_WEBSERVICETYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__WS_WEBSERVICETYPE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__WS_WEBSERVICETYPE.VALUE` |  |  |
| `WS_WEBSERVICE_ID` | `ADEMPIERE__WS_WEBSERVICETYPE.WS_WEBSERVICE_ID` |  |  |
| `WS_WEBSERVICEMETHOD_ID` | `ADEMPIERE__WS_WEBSERVICETYPE.WS_WEBSERVICEMETHOD_ID` |  |  |
| `WS_WEBSERVICETYPE_ID` | `ADEMPIERE__WS_WEBSERVICETYPE.WS_WEBSERVICETYPE_ID` |  |  |
| `WS_WEBSERVICETYPE_UU` | `ADEMPIERE__WS_WEBSERVICETYPE.WS_WEBSERVICETYPE_UU` |  |  |
| `INSERTPARAMETERS` | `ADEMPIERE__WS_WEBSERVICETYPE.INSERTPARAMETERS` |  |  |
