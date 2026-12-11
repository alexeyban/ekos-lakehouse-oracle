---
title: "ADEMPIERE.WS_WEBSERVICEFIELDINPUT"
order: 932
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ffdb79
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.WS_WEBSERVICEFIELDINPUT

<!-- ekos:manual id="source-adempiere.ws_webservicefieldinput" -->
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
| 9 | `WS_WEBSERVICEFIELDINPUT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 10 | `WS_WEBSERVICETYPE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.WS_WEBSERVICETYPE.WS_WEBSERVICETYPE_ID](../../source/tables/adempiere.ws_webservicetype.md) |  |  |  |
| 11 | `AD_REFERENCE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 12 | `COLUMNNAME` | `VARCHAR2(63 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `IDENTIFIERLOGIC` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `ISIDENTIFIER` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `ISNULLIDENTIFIER` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `WS_WEBSERVICEFIELDINPUT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `AD_REFERENCE_VALUE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_WSWEBSERVICEFIELDINPU |
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_VALUE_ID → AD_REFERENCE_ID | ADREFERENCEVALUE_WSWEBSERVICEF |
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_ID → AD_REFERENCE_ID | ADREFERENCE_WSWEBSERVICEFIELDI |
| → references | [ADEMPIERE.WS_WEBSERVICETYPE](../../source/tables/adempiere.ws_webservicetype.md) | WS_WEBSERVICETYPE_ID → WS_WEBSERVICETYPE_ID | WSWEBSERVICETYPE_WSWEBSERVICFI |

```mermaid
erDiagram
  ADEMPIERE_WS_WEBSERVICEFIELDINPUT {
    NUMBER AD_CLIENT_ID
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER WS_WEBSERVICEFIELDINPUT_ID PK
    NUMBER WS_WEBSERVICETYPE_ID FK
    NUMBER AD_REFERENCE_ID FK
    VARCHAR2 COLUMNNAME
    VARCHAR2 IDENTIFIERLOGIC
    CHAR ISIDENTIFIER
    CHAR ISNULLIDENTIFIER
    VARCHAR2 WS_WEBSERVICEFIELDINPUT_UU
    NUMBER AD_REFERENCE_VALUE_ID FK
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
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
  }
  ADEMPIERE_WS_WEBSERVICETYPE {
    NUMBER AD_TABLE_ID FK
    NUMBER WS_WEBSERVICE_ID FK
    NUMBER WS_WEBSERVICEMETHOD_ID FK
    NUMBER WS_WEBSERVICETYPE_ID PK
  }
  ADEMPIERE_WS_WEBSERVICEFIELDINPUT }o--o| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_WS_WEBSERVICEFIELDINPUT }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE_WS_WEBSERVICEFIELDINPUT }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_WS_WEBSERVICEFIELDINPUT }o--|| ADEMPIERE_WS_WEBSERVICETYPE : "WS_WEBSERVICETYPE_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_AD_COLUMN }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.WS_WEBSERVICEFIELDINPUT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__WS_WEBSERVICEFIELDINPUT](../../target/silver/tables/adempiere__ws_webservicefieldinput.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.AD_CLIENT_ID` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.AD_COLUMN_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.UPDATEDBY` |  |  |
| `WS_WEBSERVICEFIELDINPUT_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.WS_WEBSERVICEFIELDINPUT_ID` |  |  |
| `WS_WEBSERVICETYPE_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.WS_WEBSERVICETYPE_ID` |  |  |
| `AD_REFERENCE_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.AD_REFERENCE_ID` |  |  |
| `COLUMNNAME` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.COLUMNNAME` |  |  |
| `IDENTIFIERLOGIC` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.IDENTIFIERLOGIC` |  |  |
| `ISIDENTIFIER` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.ISIDENTIFIER` |  |  |
| `ISNULLIDENTIFIER` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.ISNULLIDENTIFIER` |  |  |
| `WS_WEBSERVICEFIELDINPUT_UU` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.WS_WEBSERVICEFIELDINPUT_UU` |  |  |
| `AD_REFERENCE_VALUE_ID` | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT.AD_REFERENCE_VALUE_ID` |  |  |
