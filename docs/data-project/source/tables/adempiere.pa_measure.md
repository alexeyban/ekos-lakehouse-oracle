---
title: "ADEMPIERE.PA_MEASURE"
order: 842
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fbe6f6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_MEASURE

<!-- ekos:manual id="source-adempiere.pa_measure" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_MEASURE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `MEASURETYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `MANUALACTUAL` | `NUMBER` | null |  |  |  |  |  |  |
| 13 | `MANUALNOTE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `CALCULATIONCLASS` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 15 | `PA_MEASURECALC_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PA_MEASURECALC.PA_MEASURECALC_ID](../../source/tables/adempiere.pa_measurecalc.md) |  |  |  |
| 16 | `PA_BENCHMARK_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PA_BENCHMARK.PA_BENCHMARK_ID](../../source/tables/adempiere.pa_benchmark.md) |  |  |  |
| 17 | `PA_RATIO_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PA_RATIO.PA_RATIO_ID](../../source/tables/adempiere.pa_ratio.md) |  |  |  |
| 18 | `PA_HIERARCHY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PA_HIERARCHY.PA_HIERARCHY_ID](../../source/tables/adempiere.pa_hierarchy.md) |  |  |  |
| 19 | `MEASUREDATATYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 20 | `R_REQUESTTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.R_REQUESTTYPE.R_REQUESTTYPE_ID](../../source/tables/adempiere.r_requesttype.md) |  |  |  |
| 21 | `C_PROJECTTYPE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PROJECTTYPE.C_PROJECTTYPE_ID](../../source/tables/adempiere.c_projecttype.md) |  |  |  |
| 22 | `PA_MEASURE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_PROJECTTYPE](../../source/tables/adempiere.c_projecttype.md) | C_PROJECTTYPE_ID → C_PROJECTTYPE_ID | CPROJECTTYPE_PAMEASURE |
| → references | [ADEMPIERE.PA_BENCHMARK](../../source/tables/adempiere.pa_benchmark.md) | PA_BENCHMARK_ID → PA_BENCHMARK_ID | PABENCHMARK_PAMEASURE |
| → references | [ADEMPIERE.PA_HIERARCHY](../../source/tables/adempiere.pa_hierarchy.md) | PA_HIERARCHY_ID → PA_HIERARCHY_ID | PAHIERARCHY_PAMEASURE |
| → references | [ADEMPIERE.PA_MEASURECALC](../../source/tables/adempiere.pa_measurecalc.md) | PA_MEASURECALC_ID → PA_MEASURECALC_ID | PAMEASURECALC_PAMEASURE |
| → references | [ADEMPIERE.PA_RATIO](../../source/tables/adempiere.pa_ratio.md) | PA_RATIO_ID → PA_RATIO_ID | PARATIO_PAMEASURE |
| → references | [ADEMPIERE.R_REQUESTTYPE](../../source/tables/adempiere.r_requesttype.md) | R_REQUESTTYPE_ID → R_REQUESTTYPE_ID | RREQUESTTYPE_PAMEASURE |
| ← referenced by | [ADEMPIERE.PA_ACHIEVEMENT](../../source/tables/adempiere.pa_achievement.md) | PA_MEASURE_ID → PA_MEASURE_ID | PAMEASURE_PAACHIEVEMENT |
| ← referenced by | [ADEMPIERE.PA_GOAL](../../source/tables/adempiere.pa_goal.md) | PA_MEASURE_ID → PA_MEASURE_ID | PAMEASURE_PAGOAL |

```mermaid
erDiagram
  ADEMPIERE_PA_MEASURE {
    NUMBER PA_MEASURE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR MEASURETYPE
    NUMBER MANUALACTUAL
    VARCHAR2 MANUALNOTE
    VARCHAR2 CALCULATIONCLASS
    NUMBER PA_MEASURECALC_ID FK
    NUMBER PA_BENCHMARK_ID FK
    NUMBER PA_RATIO_ID FK
    NUMBER PA_HIERARCHY_ID FK
    CHAR MEASUREDATATYPE
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER C_PROJECTTYPE_ID FK
    VARCHAR2 PA_MEASURE_UU
  }
  ADEMPIERE_C_PROJECTTYPE {
    NUMBER C_PROJECTTYPE_ID PK
  }
  ADEMPIERE_PA_BENCHMARK {
    NUMBER PA_BENCHMARK_ID PK
  }
  ADEMPIERE_PA_HIERARCHY {
    NUMBER PA_HIERARCHY_ID PK
    NUMBER AD_TREE_ORG_ID FK
    NUMBER AD_TREE_BPARTNER_ID FK
    NUMBER AD_TREE_PROJECT_ID FK
    NUMBER AD_TREE_SALESREGION_ID FK
    NUMBER AD_TREE_PRODUCT_ID FK
    NUMBER AD_TREE_CAMPAIGN_ID FK
    NUMBER AD_TREE_ACTIVITY_ID FK
    NUMBER AD_TREE_ACCOUNT_ID FK
  }
  ADEMPIERE_PA_MEASURECALC {
    NUMBER PA_MEASURECALC_ID PK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_PA_RATIO {
    NUMBER PA_RATIO_ID PK
    NUMBER C_ACCTSCHEMA_ID FK
  }
  ADEMPIERE_R_REQUESTTYPE {
    NUMBER R_REQUESTTYPE_ID PK
    NUMBER R_STATUSCATEGORY_ID FK
  }
  ADEMPIERE_PA_ACHIEVEMENT {
    NUMBER PA_ACHIEVEMENT_ID PK
    NUMBER PA_MEASURE_ID FK
  }
  ADEMPIERE_PA_GOAL {
    NUMBER PA_GOAL_ID PK
    NUMBER AD_USER_ID FK
    NUMBER PA_COLORSCHEMA_ID FK
    NUMBER PA_GOALPARENT_ID FK
    NUMBER PA_MEASURE_ID FK
    NUMBER AD_ROLE_ID FK
  }
  ADEMPIERE_PA_MEASURE }o--o| ADEMPIERE_C_PROJECTTYPE : "C_PROJECTTYPE_ID"
  ADEMPIERE_PA_MEASURE }o--o| ADEMPIERE_PA_BENCHMARK : "PA_BENCHMARK_ID"
  ADEMPIERE_PA_MEASURE }o--o| ADEMPIERE_PA_HIERARCHY : "PA_HIERARCHY_ID"
  ADEMPIERE_PA_MEASURE }o--o| ADEMPIERE_PA_MEASURECALC : "PA_MEASURECALC_ID"
  ADEMPIERE_PA_MEASURE }o--o| ADEMPIERE_PA_RATIO : "PA_RATIO_ID"
  ADEMPIERE_PA_MEASURE }o--o| ADEMPIERE_R_REQUESTTYPE : "R_REQUESTTYPE_ID"
  ADEMPIERE_PA_ACHIEVEMENT }o--|| ADEMPIERE_PA_MEASURE : "PA_MEASURE_ID"
  ADEMPIERE_PA_GOAL }o--o| ADEMPIERE_PA_GOAL : "PA_GOALPARENT_ID"
  ADEMPIERE_PA_GOAL }o--o| ADEMPIERE_PA_MEASURE : "PA_MEASURE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_MEASURE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_MEASURE](../../target/silver/tables/adempiere__pa_measure.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_MEASURE_ID` | `ADEMPIERE__PA_MEASURE.PA_MEASURE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_MEASURE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_MEASURE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_MEASURE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_MEASURE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_MEASURE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_MEASURE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_MEASURE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_MEASURE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_MEASURE.DESCRIPTION` |  |  |
| `MEASURETYPE` | `ADEMPIERE__PA_MEASURE.MEASURETYPE` |  |  |
| `MANUALACTUAL` | `ADEMPIERE__PA_MEASURE.MANUALACTUAL` |  |  |
| `MANUALNOTE` | `ADEMPIERE__PA_MEASURE.MANUALNOTE` |  |  |
| `CALCULATIONCLASS` | `ADEMPIERE__PA_MEASURE.CALCULATIONCLASS` |  |  |
| `PA_MEASURECALC_ID` | `ADEMPIERE__PA_MEASURE.PA_MEASURECALC_ID` |  |  |
| `PA_BENCHMARK_ID` | `ADEMPIERE__PA_MEASURE.PA_BENCHMARK_ID` |  |  |
| `PA_RATIO_ID` | `ADEMPIERE__PA_MEASURE.PA_RATIO_ID` |  |  |
| `PA_HIERARCHY_ID` | `ADEMPIERE__PA_MEASURE.PA_HIERARCHY_ID` |  |  |
| `MEASUREDATATYPE` | `ADEMPIERE__PA_MEASURE.MEASUREDATATYPE` |  |  |
| `R_REQUESTTYPE_ID` | `ADEMPIERE__PA_MEASURE.R_REQUESTTYPE_ID` |  |  |
| `C_PROJECTTYPE_ID` | `ADEMPIERE__PA_MEASURE.C_PROJECTTYPE_ID` |  |  |
| `PA_MEASURE_UU` | `ADEMPIERE__PA_MEASURE.PA_MEASURE_UU` |  |  |
