---
title: "ADEMPIERE.C_ONLINETRXHISTORY"
order: 550
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ce7a34
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_ONLINETRXHISTORY

<!-- ekos:manual id="source-adempiere.c_onlinetrxhistory" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `ISERROR` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `RECORD_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `TEXTMSG` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `C_ONLINETRXHISTORY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 13 | `C_ONLINETRXHISTORY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_CONLINETRXHISTORY |

```mermaid
erDiagram
  ADEMPIERE_C_ONLINETRXHISTORY {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TABLE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISERROR
    NUMBER RECORD_ID
    VARCHAR2 TEXTMSG
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_ONLINETRXHISTORY_ID PK
    VARCHAR2 C_ONLINETRXHISTORY_UU
    CHAR PROCESSED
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
  ADEMPIERE_C_ONLINETRXHISTORY }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_ONLINETRXHISTORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_ONLINETRXHISTORY](../../target/silver/tables/adempiere__c_onlinetrxhistory.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_ONLINETRXHISTORY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_ONLINETRXHISTORY.AD_ORG_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__C_ONLINETRXHISTORY.AD_TABLE_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_ONLINETRXHISTORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_ONLINETRXHISTORY.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_ONLINETRXHISTORY.ISACTIVE` |  |  |
| `ISERROR` | `ADEMPIERE__C_ONLINETRXHISTORY.ISERROR` |  |  |
| `RECORD_ID` | `ADEMPIERE__C_ONLINETRXHISTORY.RECORD_ID` |  |  |
| `TEXTMSG` | `ADEMPIERE__C_ONLINETRXHISTORY.TEXTMSG` |  |  |
| `UPDATED` | `ADEMPIERE__C_ONLINETRXHISTORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_ONLINETRXHISTORY.UPDATEDBY` |  |  |
| `C_ONLINETRXHISTORY_ID` | `ADEMPIERE__C_ONLINETRXHISTORY.C_ONLINETRXHISTORY_ID` |  |  |
| `C_ONLINETRXHISTORY_UU` | `ADEMPIERE__C_ONLINETRXHISTORY.C_ONLINETRXHISTORY_UU` |  |  |
| `PROCESSED` | `ADEMPIERE__C_ONLINETRXHISTORY.PROCESSED` |  |  |
