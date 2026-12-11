---
title: "ADEMPIERE.M_SHIPPERPICKUPTYPESCFG"
order: 816
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.913228
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_SHIPPERPICKUPTYPESCFG

<!-- ekos:manual id="source-adempiere.m_shipperpickuptypescfg" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `M_SHIPPERCFG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_SHIPPERCFG.M_SHIPPERCFG_ID](../../source/tables/adempiere.m_shippercfg.md) |  |  |  |
| 13 | `M_SHIPPERPICKUPTYPESCFG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 14 | `M_SHIPPERPICKUPTYPESCFG_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_SHIPPERCFG](../../source/tables/adempiere.m_shippercfg.md) | M_SHIPPERCFG_ID → M_SHIPPERCFG_ID | MSHIPPERCFG_MSHIPPERPICKUPTYPE |
| ← referenced by | [ADEMPIERE.M_SHIPPERPICKUPTYPES](../../source/tables/adempiere.m_shipperpickuptypes.md) | M_SHIPPERPICKUPTYPESCFG_ID → M_SHIPPERPICKUPTYPESCFG_ID | MSHIPPERPICKUPTYPESCFG_MSHIPPE |

```mermaid
erDiagram
  ADEMPIERE_M_SHIPPERPICKUPTYPESCFG {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    CHAR ISDEFAULT
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    NUMBER M_SHIPPERCFG_ID FK
    NUMBER M_SHIPPERPICKUPTYPESCFG_ID PK
    VARCHAR2 M_SHIPPERPICKUPTYPESCFG_UU
  }
  ADEMPIERE_M_SHIPPERCFG {
    NUMBER M_SHIPPERCFG_ID PK
    NUMBER M_SHIPPINGPROCESSORCFG_ID FK
  }
  ADEMPIERE_M_SHIPPERPICKUPTYPES {
    NUMBER M_SHIPPER_ID FK
    NUMBER M_SHIPPERPICKUPTYPES_ID PK
    NUMBER M_SHIPPERPICKUPTYPESCFG_ID FK
  }
  ADEMPIERE_M_SHIPPERPICKUPTYPESCFG }o--|| ADEMPIERE_M_SHIPPERCFG : "M_SHIPPERCFG_ID"
  ADEMPIERE_M_SHIPPERPICKUPTYPES }o--|| ADEMPIERE_M_SHIPPERPICKUPTYPESCFG : "M_SHIPPERPICKUPTYPESCFG_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_SHIPPERPICKUPTYPESCFG` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_SHIPPERPICKUPTYPESCFG](../../target/silver/tables/adempiere__m_shipperpickuptypescfg.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.ISACTIVE` |  |  |
| `ISDEFAULT` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.ISDEFAULT` |  |  |
| `NAME` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.VALUE` |  |  |
| `M_SHIPPERCFG_ID` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.M_SHIPPERCFG_ID` |  |  |
| `M_SHIPPERPICKUPTYPESCFG_ID` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.M_SHIPPERPICKUPTYPESCFG_ID` |  |  |
| `M_SHIPPERPICKUPTYPESCFG_UU` | `ADEMPIERE__M_SHIPPERPICKUPTYPESCFG.M_SHIPPERPICKUPTYPESCFG_UU` |  |  |
