---
title: "ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT"
order: 933
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5216a8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT

<!-- ekos:manual id="source-adempiere.ws_webservicefieldoutput" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_COLUMN_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 9 | `WS_WEBSERVICEFIELDOUTPUT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 10 | `WS_WEBSERVICETYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.WS_WEBSERVICETYPE.WS_WEBSERVICETYPE_ID](../../source/tables/adempiere.ws_webservicetype.md) |  |  |  |
| 11 | `WS_WEBSERVICEFIELDOUTPUT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_WSWEBSERVICEFIELDOUTP |
| → references | [ADEMPIERE.WS_WEBSERVICETYPE](../../source/tables/adempiere.ws_webservicetype.md) | WS_WEBSERVICETYPE_ID → WS_WEBSERVICETYPE_ID | WSWEBSERVICETYPE_WSWEBSERVICFO |

```mermaid
erDiagram
  ADEMPIERE_WS_WEBSERVICEFIELDOUTPUT {
    NUMBER AD_CLIENT_ID
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER WS_WEBSERVICEFIELDOUTPUT_ID PK
    NUMBER WS_WEBSERVICETYPE_ID FK
    VARCHAR2 WS_WEBSERVICEFIELDOUTPUT_UU
  }
  ADEMPIERE_AD_COLUMN {
    NUMBER AD_COLUMN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER FKCONSTRAINTMSG_ID FK
  }
  ADEMPIERE_WS_WEBSERVICETYPE {
    NUMBER AD_TABLE_ID FK
    NUMBER WS_WEBSERVICE_ID FK
    NUMBER WS_WEBSERVICEMETHOD_ID FK
    NUMBER WS_WEBSERVICETYPE_ID PK
  }
  ADEMPIERE_WS_WEBSERVICEFIELDOUTPUT }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_WS_WEBSERVICEFIELDOUTPUT }o--|| ADEMPIERE_WS_WEBSERVICETYPE : "WS_WEBSERVICETYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT](../../target/silver/tables/adempiere__ws_webservicefieldoutput.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT.AD_CLIENT_ID` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT.AD_COLUMN_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT.UPDATEDBY` |  |  |
| `WS_WEBSERVICEFIELDOUTPUT_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT.WS_WEBSERVICEFIELDOUTPUT_ID` |  |  |
| `WS_WEBSERVICETYPE_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT.WS_WEBSERVICETYPE_ID` |  |  |
| `WS_WEBSERVICEFIELDOUTPUT_UU` | `ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT.WS_WEBSERVICEFIELDOUTPUT_UU` |  |  |
