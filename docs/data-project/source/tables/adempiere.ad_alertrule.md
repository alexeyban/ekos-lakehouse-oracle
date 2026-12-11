---
title: "ADEMPIERE.AD_ALERTRULE"
order: 103
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.70faf0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ALERTRULE

<!-- ekos:manual id="source-adempiere.ad_alertrule" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ALERTRULE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `AD_ALERT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ALERT.AD_ALERT_ID](../../source/tables/adempiere.ad_alert.md) |  |  |  |
| 11 | `SELECTCLAUSE` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `FROMCLAUSE` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `WHERECLAUSE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `AD_TABLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 15 | `PREPROCESSING` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `POSTPROCESSING` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 17 | `ISVALID` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 18 | `ERRORMSG` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 19 | `OTHERCLAUSE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 20 | `AD_ALERTRULE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ALERT](../../source/tables/adempiere.ad_alert.md) | AD_ALERT_ID → AD_ALERT_ID | ADALTERT_ARALERTRULE |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADALTERTRULE |

```mermaid
erDiagram
  ADEMPIERE_AD_ALERTRULE {
    NUMBER AD_ALERTRULE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    NUMBER AD_ALERT_ID FK
    VARCHAR2 SELECTCLAUSE
    VARCHAR2 FROMCLAUSE
    VARCHAR2 WHERECLAUSE
    NUMBER AD_TABLE_ID FK
    VARCHAR2 PREPROCESSING
    VARCHAR2 POSTPROCESSING
    CHAR ISVALID
    VARCHAR2 ERRORMSG
    VARCHAR2 OTHERCLAUSE
    VARCHAR2 AD_ALERTRULE_UU
  }
  ADEMPIERE_AD_ALERT {
    NUMBER AD_ALERT_ID PK
    NUMBER AD_ALERTPROCESSOR_ID FK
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
  ADEMPIERE_AD_ALERTRULE }o--|| ADEMPIERE_AD_ALERT : "AD_ALERT_ID"
  ADEMPIERE_AD_ALERTRULE }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ALERTRULE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ALERTRULE](../../target/silver/tables/adempiere__ad_alertrule.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ALERTRULE_ID` | `ADEMPIERE__AD_ALERTRULE.AD_ALERTRULE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ALERTRULE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ALERTRULE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ALERTRULE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ALERTRULE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ALERTRULE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ALERTRULE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ALERTRULE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_ALERTRULE.NAME` |  |  |
| `AD_ALERT_ID` | `ADEMPIERE__AD_ALERTRULE.AD_ALERT_ID` |  |  |
| `SELECTCLAUSE` | `ADEMPIERE__AD_ALERTRULE.SELECTCLAUSE` |  |  |
| `FROMCLAUSE` | `ADEMPIERE__AD_ALERTRULE.FROMCLAUSE` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__AD_ALERTRULE.WHERECLAUSE` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_ALERTRULE.AD_TABLE_ID` |  |  |
| `PREPROCESSING` | `ADEMPIERE__AD_ALERTRULE.PREPROCESSING` |  |  |
| `POSTPROCESSING` | `ADEMPIERE__AD_ALERTRULE.POSTPROCESSING` |  |  |
| `ISVALID` | `ADEMPIERE__AD_ALERTRULE.ISVALID` |  |  |
| `ERRORMSG` | `ADEMPIERE__AD_ALERTRULE.ERRORMSG` |  |  |
| `OTHERCLAUSE` | `ADEMPIERE__AD_ALERTRULE.OTHERCLAUSE` |  |  |
| `AD_ALERTRULE_UU` | `ADEMPIERE__AD_ALERTRULE.AD_ALERTRULE_UU` |  |  |
