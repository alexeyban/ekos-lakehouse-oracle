---
title: "ADEMPIERE.WS_WEBSERVICE"
order: 931
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ec3479
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.WS_WEBSERVICE

<!-- ekos:manual id="source-adempiere.ws_webservice" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 6 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `WS_WEBSERVICE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 13 | `WS_WEBSERVICE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.WS_WEBSERVICEMETHOD](../../source/tables/adempiere.ws_webservicemethod.md) | WS_WEBSERVICE_ID → WS_WEBSERVICE_ID | WSWEBSERVICE_WSWEBSERVICEMETHO |
| ← referenced by | [ADEMPIERE.WS_WEBSERVICETYPE](../../source/tables/adempiere.ws_webservicetype.md) | WS_WEBSERVICE_ID → WS_WEBSERVICE_ID | WSWEBSERVICE_WSWEBSERVICETYPE |

```mermaid
erDiagram
  ADEMPIERE_WS_WEBSERVICE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    NUMBER WS_WEBSERVICE_ID PK
    VARCHAR2 WS_WEBSERVICE_UU
  }
  ADEMPIERE_WS_WEBSERVICEMETHOD {
    NUMBER WS_WEBSERVICE_ID FK
    NUMBER WS_WEBSERVICEMETHOD_ID PK
  }
  ADEMPIERE_WS_WEBSERVICETYPE {
    NUMBER AD_TABLE_ID FK
    NUMBER WS_WEBSERVICE_ID FK
    NUMBER WS_WEBSERVICEMETHOD_ID FK
    NUMBER WS_WEBSERVICETYPE_ID PK
  }
  ADEMPIERE_WS_WEBSERVICEMETHOD }o--o| ADEMPIERE_WS_WEBSERVICE : "WS_WEBSERVICE_ID"
  ADEMPIERE_WS_WEBSERVICETYPE }o--|| ADEMPIERE_WS_WEBSERVICEMETHOD : "WS_WEBSERVICEMETHOD_ID"
  ADEMPIERE_WS_WEBSERVICETYPE }o--|| ADEMPIERE_WS_WEBSERVICE : "WS_WEBSERVICE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.WS_WEBSERVICE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__WS_WEBSERVICE](../../target/silver/tables/adempiere__ws_webservice.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__WS_WEBSERVICE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__WS_WEBSERVICE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__WS_WEBSERVICE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__WS_WEBSERVICE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__WS_WEBSERVICE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__WS_WEBSERVICE.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__WS_WEBSERVICE.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__WS_WEBSERVICE.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__WS_WEBSERVICE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__WS_WEBSERVICE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__WS_WEBSERVICE.VALUE` |  |  |
| `WS_WEBSERVICE_ID` | `ADEMPIERE__WS_WEBSERVICE.WS_WEBSERVICE_ID` |  |  |
| `WS_WEBSERVICE_UU` | `ADEMPIERE__WS_WEBSERVICE.WS_WEBSERVICE_UU` |  |  |
