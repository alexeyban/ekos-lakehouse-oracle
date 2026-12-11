---
title: "ADEMPIERE.PA_SLA_MEASURE"
order: 857
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.951863
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_SLA_MEASURE

<!-- ekos:manual id="source-adempiere.pa_sla_measure" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_SLA_MEASURE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `PA_SLA_GOAL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PA_SLA_GOAL.PA_SLA_GOAL_ID](../../source/tables/adempiere.pa_sla_goal.md) |  |  |  |
| 10 | `DATETRX` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 11 | `MEASUREACTUAL` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `AD_TABLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  | AD_Table_ID Definition |
| 14 | `RECORD_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 15 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 17 | `PA_SLA_MEASURE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_PASLAMEASURE |
| → references | [ADEMPIERE.PA_SLA_GOAL](../../source/tables/adempiere.pa_sla_goal.md) | PA_SLA_GOAL_ID → PA_SLA_GOAL_ID | PASLAGOAL_PASLAMEASURE |

```mermaid
erDiagram
  ADEMPIERE_PA_SLA_MEASURE {
    NUMBER PA_SLA_MEASURE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER PA_SLA_GOAL_ID FK
    DATE DATETRX
    NUMBER MEASUREACTUAL
    VARCHAR2 DESCRIPTION
    NUMBER AD_TABLE_ID FK "AD_Table_ID Definition"
    NUMBER RECORD_ID
    CHAR PROCESSED
    CHAR PROCESSING
    VARCHAR2 PA_SLA_MEASURE_UU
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
  ADEMPIERE_PA_SLA_GOAL {
    NUMBER PA_SLA_GOAL_ID PK
    NUMBER PA_SLA_CRITERIA_ID FK
    NUMBER C_BPARTNER_ID FK
  }
  ADEMPIERE_PA_SLA_MEASURE }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_PA_SLA_MEASURE }o--|| ADEMPIERE_PA_SLA_GOAL : "PA_SLA_GOAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_SLA_MEASURE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_SLA_MEASURE](../../target/silver/tables/adempiere__pa_sla_measure.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_SLA_MEASURE_ID` | `ADEMPIERE__PA_SLA_MEASURE.PA_SLA_MEASURE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_SLA_MEASURE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_SLA_MEASURE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_SLA_MEASURE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_SLA_MEASURE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_SLA_MEASURE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_SLA_MEASURE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_SLA_MEASURE.UPDATEDBY` |  |  |
| `PA_SLA_GOAL_ID` | `ADEMPIERE__PA_SLA_MEASURE.PA_SLA_GOAL_ID` |  |  |
| `DATETRX` | `ADEMPIERE__PA_SLA_MEASURE.DATETRX` |  |  |
| `MEASUREACTUAL` | `ADEMPIERE__PA_SLA_MEASURE.MEASUREACTUAL` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_SLA_MEASURE.DESCRIPTION` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__PA_SLA_MEASURE.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__PA_SLA_MEASURE.RECORD_ID` |  |  |
| `PROCESSED` | `ADEMPIERE__PA_SLA_MEASURE.PROCESSED` |  |  |
| `PROCESSING` | `ADEMPIERE__PA_SLA_MEASURE.PROCESSING` |  |  |
| `PA_SLA_MEASURE_UU` | `ADEMPIERE__PA_SLA_MEASURE.PA_SLA_MEASURE_UU` |  |  |
