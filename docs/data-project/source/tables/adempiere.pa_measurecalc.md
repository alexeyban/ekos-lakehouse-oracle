---
title: "ADEMPIERE.PA_MEASURECALC"
order: 843
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4e303d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_MEASURECALC

<!-- ekos:manual id="source-adempiere.pa_measurecalc" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_MEASURECALC_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `SELECTCLAUSE` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `WHERECLAUSE` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `DATECOLUMN` | `VARCHAR2(124 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ORGCOLUMN` | `VARCHAR2(124 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `BPARTNERCOLUMN` | `VARCHAR2(124 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `PRODUCTCOLUMN` | `VARCHAR2(124 CHAR)` | null | yes |  |  |  |  |  |
| 17 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 18 | `KEYCOLUMN` | `VARCHAR2(124 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 19 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 20 | `PA_MEASURECALC_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_PAMEASURECALC |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_PAMEASURECALC |
| ← referenced by | [ADEMPIERE.PA_MEASURE](../../source/tables/adempiere.pa_measure.md) | PA_MEASURECALC_ID → PA_MEASURECALC_ID | PAMEASURECALC_PAMEASURE |
| ← referenced by | [ADEMPIERE.PA_RATIOELEMENT](../../source/tables/adempiere.pa_ratioelement.md) | PA_MEASURECALC_ID → PA_MEASURECALC_ID | PAMEASURECALC_PARATIOELEMENT |

```mermaid
erDiagram
  ADEMPIERE_PA_MEASURECALC {
    NUMBER PA_MEASURECALC_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 SELECTCLAUSE
    VARCHAR2 WHERECLAUSE
    VARCHAR2 DATECOLUMN
    VARCHAR2 ORGCOLUMN
    VARCHAR2 BPARTNERCOLUMN
    VARCHAR2 PRODUCTCOLUMN
    NUMBER AD_TABLE_ID FK
    VARCHAR2 KEYCOLUMN
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 PA_MEASURECALC_UU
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
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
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
  ADEMPIERE_PA_RATIOELEMENT {
    NUMBER PA_RATIOELEMENT_ID PK
    NUMBER PA_RATIO_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER PA_RATIOUSED_ID FK
    NUMBER PA_MEASURECALC_ID FK
  }
  ADEMPIERE_PA_MEASURECALC }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_PA_MEASURECALC }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_PA_MEASURE }o--o| ADEMPIERE_PA_MEASURECALC : "PA_MEASURECALC_ID"
  ADEMPIERE_PA_RATIOELEMENT }o--o| ADEMPIERE_PA_MEASURECALC : "PA_MEASURECALC_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_MEASURECALC` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_MEASURECALC](../../target/silver/tables/adempiere__pa_measurecalc.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_MEASURECALC_ID` | `ADEMPIERE__PA_MEASURECALC.PA_MEASURECALC_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_MEASURECALC.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_MEASURECALC.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_MEASURECALC.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_MEASURECALC.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_MEASURECALC.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_MEASURECALC.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_MEASURECALC.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_MEASURECALC.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_MEASURECALC.DESCRIPTION` |  |  |
| `SELECTCLAUSE` | `ADEMPIERE__PA_MEASURECALC.SELECTCLAUSE` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__PA_MEASURECALC.WHERECLAUSE` |  |  |
| `DATECOLUMN` | `ADEMPIERE__PA_MEASURECALC.DATECOLUMN` |  |  |
| `ORGCOLUMN` | `ADEMPIERE__PA_MEASURECALC.ORGCOLUMN` |  |  |
| `BPARTNERCOLUMN` | `ADEMPIERE__PA_MEASURECALC.BPARTNERCOLUMN` |  |  |
| `PRODUCTCOLUMN` | `ADEMPIERE__PA_MEASURECALC.PRODUCTCOLUMN` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__PA_MEASURECALC.AD_TABLE_ID` |  |  |
| `KEYCOLUMN` | `ADEMPIERE__PA_MEASURECALC.KEYCOLUMN` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__PA_MEASURECALC.ENTITYTYPE` |  |  |
| `PA_MEASURECALC_UU` | `ADEMPIERE__PA_MEASURECALC.PA_MEASURECALC_UU` |  |  |
