---
title: "ADEMPIERE.PA_SLA_CRITERIA"
order: 855
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f62ee1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_SLA_CRITERIA

<!-- ekos:manual id="source-adempiere.pa_sla_criteria" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_SLA_CRITERIA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `ISMANUAL` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `CLASSNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  | nationalid |  |
| 14 | `PA_SLA_CRITERIA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.PA_SLA_GOAL](../../source/tables/adempiere.pa_sla_goal.md) | PA_SLA_CRITERIA_ID → PA_SLA_CRITERIA_ID | PASLACRITERIA_PASLAGOAL |

```mermaid
erDiagram
  ADEMPIERE_PA_SLA_CRITERIA {
    NUMBER PA_SLA_CRITERIA_ID PK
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
    CHAR ISMANUAL
    VARCHAR2 CLASSNAME
    VARCHAR2 PA_SLA_CRITERIA_UU
  }
  ADEMPIERE_PA_SLA_GOAL {
    NUMBER PA_SLA_GOAL_ID PK
    NUMBER PA_SLA_CRITERIA_ID FK
    NUMBER C_BPARTNER_ID FK
  }
  ADEMPIERE_PA_SLA_GOAL }o--|| ADEMPIERE_PA_SLA_CRITERIA : "PA_SLA_CRITERIA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_SLA_CRITERIA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_SLA_CRITERIA](../../target/silver/tables/adempiere__pa_sla_criteria.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_SLA_CRITERIA_ID` | `ADEMPIERE__PA_SLA_CRITERIA.PA_SLA_CRITERIA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_SLA_CRITERIA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_SLA_CRITERIA.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_SLA_CRITERIA.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_SLA_CRITERIA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_SLA_CRITERIA.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_SLA_CRITERIA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_SLA_CRITERIA.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_SLA_CRITERIA.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_SLA_CRITERIA.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__PA_SLA_CRITERIA.HELP` |  |  |
| `ISMANUAL` | `ADEMPIERE__PA_SLA_CRITERIA.ISMANUAL` |  |  |
| `CLASSNAME` | `ADEMPIERE__PA_SLA_CRITERIA.CLASSNAME` |  |  |
| `PA_SLA_CRITERIA_UU` | `ADEMPIERE__PA_SLA_CRITERIA.PA_SLA_CRITERIA_UU` |  |  |
