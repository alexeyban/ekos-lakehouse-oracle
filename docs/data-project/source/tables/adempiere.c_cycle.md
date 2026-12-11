---
title: "ADEMPIERE.C_CYCLE"
order: 513
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f91084
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CYCLE

<!-- ekos:manual id="source-adempiere.c_cycle" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_CYCLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `C_CURRENCY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CURRENCY.C_CURRENCY_ID](../../source/tables/adempiere.c_currency.md) |  |  |  |
| 12 | `C_CYCLE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CURRENCY](../../source/tables/adempiere.c_currency.md) | C_CURRENCY_ID → C_CURRENCY_ID | CCURRENCY_CCYCLE |
| ← referenced by | [ADEMPIERE.C_CYCLESTEP](../../source/tables/adempiere.c_cyclestep.md) | C_CYCLE_ID → C_CYCLE_ID | CCYCLE_CCYCLESTEP |

```mermaid
erDiagram
  ADEMPIERE_C_CYCLE {
    NUMBER C_CYCLE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER C_CURRENCY_ID FK
    VARCHAR2 C_CYCLE_UU
  }
  ADEMPIERE_C_CURRENCY {
    NUMBER C_CURRENCY_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_C_CYCLESTEP {
    NUMBER C_CYCLESTEP_ID PK
    NUMBER C_CYCLE_ID FK
  }
  ADEMPIERE_C_CYCLE }o--|| ADEMPIERE_C_CURRENCY : "C_CURRENCY_ID"
  ADEMPIERE_C_CYCLESTEP }o--|| ADEMPIERE_C_CYCLE : "C_CYCLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CYCLE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_CYCLE](../../target/silver/tables/adempiere__c_cycle.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_CYCLE_ID` | `ADEMPIERE__C_CYCLE.C_CYCLE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_CYCLE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CYCLE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CYCLE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_CYCLE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CYCLE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_CYCLE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CYCLE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_CYCLE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_CYCLE.DESCRIPTION` |  |  |
| `C_CURRENCY_ID` | `ADEMPIERE__C_CYCLE.C_CURRENCY_ID` |  |  |
| `C_CYCLE_UU` | `ADEMPIERE__C_CYCLE.C_CYCLE_UU` |  |  |
