---
title: "ADEMPIERE.C_SALESSTAGE"
order: 608
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3801d3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_SALESSTAGE

<!-- ekos:manual id="source-adempiere.c_salesstage" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_SALESSTAGE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `PROBABILITY` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 12 | `VALUE` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `ISCLOSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ISWON` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `C_SALESSTAGE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_OPPORTUNITY](../../source/tables/adempiere.c_opportunity.md) | C_SALESSTAGE_ID → C_SALESSTAGE_ID | CSALESSTAGE_COPPORTUNITY |
| ← referenced by | [ADEMPIERE.C_SALESSTAGE_TRL](../../source/tables/adempiere.c_salesstage_trl.md) | C_SALESSTAGE_ID → C_SALESSTAGE_ID | CSALESSTAGE_CSALESSTAGETRL |

```mermaid
erDiagram
  ADEMPIERE_C_SALESSTAGE {
    NUMBER C_SALESSTAGE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    NUMBER PROBABILITY
    VARCHAR2 VALUE
    CHAR ISCLOSED
    CHAR ISWON
    VARCHAR2 C_SALESSTAGE_UU
  }
  ADEMPIERE_C_OPPORTUNITY {
    NUMBER C_OPPORTUNITY_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_SALESSTAGE_ID FK
    NUMBER C_ORDER_ID FK
  }
  ADEMPIERE_C_SALESSTAGE_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    NUMBER C_SALESSTAGE_ID PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_OPPORTUNITY }o--|| ADEMPIERE_C_SALESSTAGE : "C_SALESSTAGE_ID"
  ADEMPIERE_C_SALESSTAGE_TRL }o--|| ADEMPIERE_C_SALESSTAGE : "C_SALESSTAGE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_SALESSTAGE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_SALESSTAGE](../../target/silver/tables/adempiere__c_salesstage.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_SALESSTAGE_ID` | `ADEMPIERE__C_SALESSTAGE.C_SALESSTAGE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_SALESSTAGE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_SALESSTAGE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_SALESSTAGE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_SALESSTAGE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_SALESSTAGE.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_SALESSTAGE.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__C_SALESSTAGE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_SALESSTAGE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_SALESSTAGE.NAME` |  |  |
| `PROBABILITY` | `ADEMPIERE__C_SALESSTAGE.PROBABILITY` |  |  |
| `VALUE` | `ADEMPIERE__C_SALESSTAGE.VALUE` |  |  |
| `ISCLOSED` | `ADEMPIERE__C_SALESSTAGE.ISCLOSED` |  |  |
| `ISWON` | `ADEMPIERE__C_SALESSTAGE.ISWON` |  |  |
| `C_SALESSTAGE_UU` | `ADEMPIERE__C_SALESSTAGE.C_SALESSTAGE_UU` |  |  |
