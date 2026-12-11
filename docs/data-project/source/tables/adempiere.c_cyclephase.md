---
title: "ADEMPIERE.C_CYCLEPHASE"
order: 514
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cccf9e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CYCLEPHASE

<!-- ekos:manual id="source-adempiere.c_cyclephase" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_CYCLESTEP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_CYCLESTEP.C_CYCLESTEP_ID](../../source/tables/adempiere.c_cyclestep.md) |  |  |  |
| 2 | `C_PHASE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_PHASE.C_PHASE_ID](../../source/tables/adempiere.c_phase.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `C_CYCLEPHASE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CYCLESTEP](../../source/tables/adempiere.c_cyclestep.md) | C_CYCLESTEP_ID → C_CYCLESTEP_ID | CCYCLESTEP_CCYCLEPHASE |
| → references | [ADEMPIERE.C_PHASE](../../source/tables/adempiere.c_phase.md) | C_PHASE_ID → C_PHASE_ID | CPHASE_CCYCLEPHASE |

```mermaid
erDiagram
  ADEMPIERE_C_CYCLEPHASE {
    NUMBER C_CYCLESTEP_ID PK,FK
    NUMBER C_PHASE_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 C_CYCLEPHASE_UU
  }
  ADEMPIERE_C_CYCLESTEP {
    NUMBER C_CYCLESTEP_ID PK
    NUMBER C_CYCLE_ID FK
  }
  ADEMPIERE_C_PHASE {
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID PK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_CYCLEPHASE }o--|| ADEMPIERE_C_CYCLESTEP : "C_CYCLESTEP_ID"
  ADEMPIERE_C_CYCLEPHASE }o--|| ADEMPIERE_C_PHASE : "C_PHASE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CYCLEPHASE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_CYCLEPHASE](../../target/silver/tables/adempiere__c_cyclephase.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_CYCLESTEP_ID` | `ADEMPIERE__C_CYCLEPHASE.C_CYCLESTEP_ID` |  |  |
| `C_PHASE_ID` | `ADEMPIERE__C_CYCLEPHASE.C_PHASE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_CYCLEPHASE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CYCLEPHASE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CYCLEPHASE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_CYCLEPHASE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CYCLEPHASE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_CYCLEPHASE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CYCLEPHASE.UPDATEDBY` |  |  |
| `C_CYCLEPHASE_UU` | `ADEMPIERE__C_CYCLEPHASE.C_CYCLEPHASE_UU` |  |  |
