---
title: "ADEMPIERE.C_CYCLESTEP"
order: 515
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a4ce5e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CYCLESTEP

<!-- ekos:manual id="source-adempiere.c_cyclestep" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_CYCLESTEP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_CYCLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CYCLE.C_CYCLE_ID](../../source/tables/adempiere.c_cycle.md) |  |  |  |
| 10 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `RELATIVEWEIGHT` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `C_CYCLESTEP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CYCLE](../../source/tables/adempiere.c_cycle.md) | C_CYCLE_ID → C_CYCLE_ID | CCYCLE_CCYCLESTEP |
| ← referenced by | [ADEMPIERE.C_CYCLEPHASE](../../source/tables/adempiere.c_cyclephase.md) | C_CYCLESTEP_ID → C_CYCLESTEP_ID | CCYCLESTEP_CCYCLEPHASE |

```mermaid
erDiagram
  ADEMPIERE_C_CYCLESTEP {
    NUMBER C_CYCLESTEP_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_CYCLE_ID FK
    NUMBER SEQNO
    NUMBER RELATIVEWEIGHT
    VARCHAR2 NAME
    VARCHAR2 C_CYCLESTEP_UU
  }
  ADEMPIERE_C_CYCLE {
    NUMBER C_CYCLE_ID PK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_CYCLEPHASE {
    NUMBER C_CYCLESTEP_ID PK,FK
    NUMBER C_PHASE_ID PK,FK
  }
  ADEMPIERE_C_CYCLESTEP }o--|| ADEMPIERE_C_CYCLE : "C_CYCLE_ID"
  ADEMPIERE_C_CYCLEPHASE }o--|| ADEMPIERE_C_CYCLESTEP : "C_CYCLESTEP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CYCLESTEP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_CYCLESTEP](../../target/silver/tables/adempiere__c_cyclestep.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_CYCLESTEP_ID` | `ADEMPIERE__C_CYCLESTEP.C_CYCLESTEP_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_CYCLESTEP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CYCLESTEP.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CYCLESTEP.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_CYCLESTEP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CYCLESTEP.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_CYCLESTEP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CYCLESTEP.UPDATEDBY` |  |  |
| `C_CYCLE_ID` | `ADEMPIERE__C_CYCLESTEP.C_CYCLE_ID` |  |  |
| `SEQNO` | `ADEMPIERE__C_CYCLESTEP.SEQNO` |  |  |
| `RELATIVEWEIGHT` | `ADEMPIERE__C_CYCLESTEP.RELATIVEWEIGHT` |  |  |
| `NAME` | `ADEMPIERE__C_CYCLESTEP.NAME` |  |  |
| `C_CYCLESTEP_UU` | `ADEMPIERE__C_CYCLESTEP.C_CYCLESTEP_UU` |  |  |
