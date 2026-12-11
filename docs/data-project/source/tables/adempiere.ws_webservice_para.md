---
title: "ADEMPIERE.WS_WEBSERVICE_PARA"
order: 937
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.885032
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.WS_WEBSERVICE_PARA

<!-- ekos:manual id="source-adempiere.ws_webservice_para" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CONSTANTVALUE` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `PARAMETERNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 8 | `PARAMETERTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 11 | `WS_WEBSERVICE_PARA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 12 | `WS_WEBSERVICETYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.WS_WEBSERVICETYPE.WS_WEBSERVICETYPE_ID](../../source/tables/adempiere.ws_webservicetype.md) |  |  |  |
| 13 | `WS_WEBSERVICE_PARA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.WS_WEBSERVICETYPE](../../source/tables/adempiere.ws_webservicetype.md) | WS_WEBSERVICETYPE_ID → WS_WEBSERVICETYPE_ID | WSWEBSERVICETYPE_WSWEBSERVICEP |

```mermaid
erDiagram
  ADEMPIERE_WS_WEBSERVICE_PARA {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    VARCHAR2 CONSTANTVALUE
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    VARCHAR2 PARAMETERNAME
    CHAR PARAMETERTYPE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER WS_WEBSERVICE_PARA_ID PK
    NUMBER WS_WEBSERVICETYPE_ID FK
    VARCHAR2 WS_WEBSERVICE_PARA_UU
  }
  ADEMPIERE_WS_WEBSERVICETYPE {
    NUMBER AD_TABLE_ID FK
    NUMBER WS_WEBSERVICE_ID FK
    NUMBER WS_WEBSERVICEMETHOD_ID FK
    NUMBER WS_WEBSERVICETYPE_ID PK
  }
  ADEMPIERE_WS_WEBSERVICE_PARA }o--|| ADEMPIERE_WS_WEBSERVICETYPE : "WS_WEBSERVICETYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.WS_WEBSERVICE_PARA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__WS_WEBSERVICE_PARA](../../target/silver/tables/adempiere__ws_webservice_para.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__WS_WEBSERVICE_PARA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__WS_WEBSERVICE_PARA.AD_ORG_ID` |  |  |
| `CONSTANTVALUE` | `ADEMPIERE__WS_WEBSERVICE_PARA.CONSTANTVALUE` |  |  |
| `CREATED` | `ADEMPIERE__WS_WEBSERVICE_PARA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__WS_WEBSERVICE_PARA.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__WS_WEBSERVICE_PARA.ISACTIVE` |  |  |
| `PARAMETERNAME` | `ADEMPIERE__WS_WEBSERVICE_PARA.PARAMETERNAME` |  |  |
| `PARAMETERTYPE` | `ADEMPIERE__WS_WEBSERVICE_PARA.PARAMETERTYPE` |  |  |
| `UPDATED` | `ADEMPIERE__WS_WEBSERVICE_PARA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__WS_WEBSERVICE_PARA.UPDATEDBY` |  |  |
| `WS_WEBSERVICE_PARA_ID` | `ADEMPIERE__WS_WEBSERVICE_PARA.WS_WEBSERVICE_PARA_ID` |  |  |
| `WS_WEBSERVICETYPE_ID` | `ADEMPIERE__WS_WEBSERVICE_PARA.WS_WEBSERVICETYPE_ID` |  |  |
| `WS_WEBSERVICE_PARA_UU` | `ADEMPIERE__WS_WEBSERVICE_PARA.WS_WEBSERVICE_PARA_UU` |  |  |
