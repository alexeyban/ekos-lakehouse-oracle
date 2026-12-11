---
title: "ADEMPIERE.PA_ACHIEVEMENT"
order: 828
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2d06e1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_ACHIEVEMENT

<!-- ekos:manual id="source-adempiere.pa_achievement" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_ACHIEVEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `NOTE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `PA_MEASURE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PA_MEASURE.PA_MEASURE_ID](../../source/tables/adempiere.pa_measure.md) |  |  |  |
| 14 | `MANUALACTUAL` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 15 | `ISACHIEVED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 16 | `DATEDOC` | `DATE` | null |  |  |  |  |  |  |
| 17 | `PA_ACHIEVEMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.PA_MEASURE](../../source/tables/adempiere.pa_measure.md) | PA_MEASURE_ID → PA_MEASURE_ID | PAMEASURE_PAACHIEVEMENT |

```mermaid
erDiagram
  ADEMPIERE_PA_ACHIEVEMENT {
    NUMBER PA_ACHIEVEMENT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 NOTE
    NUMBER SEQNO
    NUMBER PA_MEASURE_ID FK
    NUMBER MANUALACTUAL
    CHAR ISACHIEVED
    DATE DATEDOC
    VARCHAR2 PA_ACHIEVEMENT_UU
  }
  ADEMPIERE_PA_MEASURE {
    NUMBER PA_MEASURE_ID PK
    NUMBER PA_MEASURECALC_ID FK
    NUMBER PA_BENCHMARK_ID FK
    NUMBER PA_RATIO_ID FK
    NUMBER PA_HIERARCHY_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER C_PROJECTTYPE_ID FK
  }
  ADEMPIERE_PA_ACHIEVEMENT }o--|| ADEMPIERE_PA_MEASURE : "PA_MEASURE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_ACHIEVEMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_ACHIEVEMENT](../../target/silver/tables/adempiere__pa_achievement.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_ACHIEVEMENT_ID` | `ADEMPIERE__PA_ACHIEVEMENT.PA_ACHIEVEMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_ACHIEVEMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_ACHIEVEMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_ACHIEVEMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_ACHIEVEMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_ACHIEVEMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_ACHIEVEMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_ACHIEVEMENT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_ACHIEVEMENT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_ACHIEVEMENT.DESCRIPTION` |  |  |
| `NOTE` | `ADEMPIERE__PA_ACHIEVEMENT.NOTE` |  |  |
| `SEQNO` | `ADEMPIERE__PA_ACHIEVEMENT.SEQNO` |  |  |
| `PA_MEASURE_ID` | `ADEMPIERE__PA_ACHIEVEMENT.PA_MEASURE_ID` |  |  |
| `MANUALACTUAL` | `ADEMPIERE__PA_ACHIEVEMENT.MANUALACTUAL` |  |  |
| `ISACHIEVED` | `ADEMPIERE__PA_ACHIEVEMENT.ISACHIEVED` |  |  |
| `DATEDOC` | `ADEMPIERE__PA_ACHIEVEMENT.DATEDOC` |  |  |
| `PA_ACHIEVEMENT_UU` | `ADEMPIERE__PA_ACHIEVEMENT.PA_ACHIEVEMENT_UU` |  |  |
