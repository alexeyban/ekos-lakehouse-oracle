---
title: "ADEMPIERE.S_TIMETYPE"
order: 918
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0e5e37
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.S_TIMETYPE

<!-- ekos:manual id="source-adempiere.s_timetype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `S_TIMETYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `S_TIMETYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.S_TIMEEXPENSELINE](../../source/tables/adempiere.s_timeexpenseline.md) | S_TIMETYPE_ID → S_TIMETYPE_ID | STIMETYPE_STIMEEXPENSELINE |

```mermaid
erDiagram
  ADEMPIERE_S_TIMETYPE {
    NUMBER S_TIMETYPE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 S_TIMETYPE_UU
  }
  ADEMPIERE_S_TIMEEXPENSELINE {
    NUMBER S_TIMEEXPENSELINE_ID PK
    NUMBER S_TIMEEXPENSE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER S_RESOURCEASSIGNMENT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_INVOICELINE_ID FK
    NUMBER C_UOM_ID FK
    NUMBER C_ORDERLINE_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER S_TIMETYPE_ID FK
  }
  ADEMPIERE_S_TIMEEXPENSELINE }o--o| ADEMPIERE_S_TIMETYPE : "S_TIMETYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.S_TIMETYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__S_TIMETYPE](../../target/silver/tables/adempiere__s_timetype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `S_TIMETYPE_ID` | `ADEMPIERE__S_TIMETYPE.S_TIMETYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__S_TIMETYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__S_TIMETYPE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__S_TIMETYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__S_TIMETYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__S_TIMETYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__S_TIMETYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__S_TIMETYPE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__S_TIMETYPE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__S_TIMETYPE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__S_TIMETYPE.HELP` |  |  |
| `S_TIMETYPE_UU` | `ADEMPIERE__S_TIMETYPE.S_TIMETYPE_UU` |  |  |
