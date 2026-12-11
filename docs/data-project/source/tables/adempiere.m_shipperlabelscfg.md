---
title: "ADEMPIERE.M_SHIPPERLABELSCFG"
order: 812
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1803c4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_SHIPPERLABELSCFG

<!-- ekos:manual id="source-adempiere.m_shipperlabelscfg" -->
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
| 6 | `HEIGHT` | `NUMBER` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `LABELPRINTMETHOD` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `WIDTH` | `NUMBER` | null | yes |  |  |  |  |  |
| 15 | `M_SHIPPERCFG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_SHIPPERCFG.M_SHIPPERCFG_ID](../../source/tables/adempiere.m_shippercfg.md) |  |  |  |
| 16 | `M_SHIPPERLABELSCFG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 17 | `M_SHIPPERLABELSCFG_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_SHIPPERCFG](../../source/tables/adempiere.m_shippercfg.md) | M_SHIPPERCFG_ID → M_SHIPPERCFG_ID | MSHIPPERCFG_MSHIPPERLABELSCFG |
| ← referenced by | [ADEMPIERE.M_SHIPPERLABELS](../../source/tables/adempiere.m_shipperlabels.md) | M_SHIPPERLABELSCFG_ID → M_SHIPPERLABELSCFG_ID | MSHIPPERLABELSCFG_MSHIPPERLABE |

```mermaid
erDiagram
  ADEMPIERE_M_SHIPPERLABELSCFG {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER HEIGHT
    CHAR ISACTIVE
    CHAR ISDEFAULT
    CHAR LABELPRINTMETHOD
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    NUMBER WIDTH
    NUMBER M_SHIPPERCFG_ID FK
    NUMBER M_SHIPPERLABELSCFG_ID PK
    VARCHAR2 M_SHIPPERLABELSCFG_UU
  }
  ADEMPIERE_M_SHIPPERCFG {
    NUMBER M_SHIPPERCFG_ID PK
    NUMBER M_SHIPPINGPROCESSORCFG_ID FK
  }
  ADEMPIERE_M_SHIPPERLABELS {
    NUMBER M_SHIPPER_ID FK
    NUMBER M_SHIPPERLABELS_ID PK
    NUMBER M_SHIPPERLABELSCFG_ID FK
  }
  ADEMPIERE_M_SHIPPERLABELSCFG }o--|| ADEMPIERE_M_SHIPPERCFG : "M_SHIPPERCFG_ID"
  ADEMPIERE_M_SHIPPERLABELS }o--|| ADEMPIERE_M_SHIPPERLABELSCFG : "M_SHIPPERLABELSCFG_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_SHIPPERLABELSCFG` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_SHIPPERLABELSCFG](../../target/silver/tables/adempiere__m_shipperlabelscfg.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_SHIPPERLABELSCFG.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_SHIPPERLABELSCFG.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_SHIPPERLABELSCFG.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_SHIPPERLABELSCFG.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_SHIPPERLABELSCFG.DESCRIPTION` |  |  |
| `HEIGHT` | `ADEMPIERE__M_SHIPPERLABELSCFG.HEIGHT` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_SHIPPERLABELSCFG.ISACTIVE` |  |  |
| `ISDEFAULT` | `ADEMPIERE__M_SHIPPERLABELSCFG.ISDEFAULT` |  |  |
| `LABELPRINTMETHOD` | `ADEMPIERE__M_SHIPPERLABELSCFG.LABELPRINTMETHOD` |  |  |
| `NAME` | `ADEMPIERE__M_SHIPPERLABELSCFG.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__M_SHIPPERLABELSCFG.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_SHIPPERLABELSCFG.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__M_SHIPPERLABELSCFG.VALUE` |  |  |
| `WIDTH` | `ADEMPIERE__M_SHIPPERLABELSCFG.WIDTH` |  |  |
| `M_SHIPPERCFG_ID` | `ADEMPIERE__M_SHIPPERLABELSCFG.M_SHIPPERCFG_ID` |  |  |
| `M_SHIPPERLABELSCFG_ID` | `ADEMPIERE__M_SHIPPERLABELSCFG.M_SHIPPERLABELSCFG_ID` |  |  |
| `M_SHIPPERLABELSCFG_UU` | `ADEMPIERE__M_SHIPPERLABELSCFG.M_SHIPPERLABELSCFG_UU` |  |  |
