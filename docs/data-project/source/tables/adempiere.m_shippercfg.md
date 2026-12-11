---
title: "ADEMPIERE.M_SHIPPERCFG"
order: 810
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fbd7e1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_SHIPPERCFG

<!-- ekos:manual id="source-adempiere.m_shippercfg" -->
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
| 7 | `ISINTERNATIONAL` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `ISONLINE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `ISRESIDENTIAL` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 10 | `ISSATURDAYDELIVERY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `SHIPPINGSERVICECODE` | `VARCHAR2(40 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `TRACKINGURL` | `VARCHAR2(120 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `M_SHIPPERCFG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 17 | `M_SHIPPERCFG_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 18 | `M_SHIPPINGPROCESSORCFG_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.M_SHIPPINGPROCESSORCFG_ID](../../source/tables/adempiere.m_shippingprocessorcfg.md) |  |  |  |
| 19 | `COPYFROM` | `CHAR(1)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_SHIPPINGPROCESSORCFG](../../source/tables/adempiere.m_shippingprocessorcfg.md) | M_SHIPPINGPROCESSORCFG_ID → M_SHIPPINGPROCESSORCFG_ID | MSHIPPINGPROCESSORCFG_MSHIPPER |
| ← referenced by | [ADEMPIERE.M_SHIPPER](../../source/tables/adempiere.m_shipper.md) | M_SHIPPERCFG_ID → M_SHIPPERCFG_ID | MSHIPPERCFG_MSHIPPER |
| ← referenced by | [ADEMPIERE.M_SHIPPERLABELSCFG](../../source/tables/adempiere.m_shipperlabelscfg.md) | M_SHIPPERCFG_ID → M_SHIPPERCFG_ID | MSHIPPERCFG_MSHIPPERLABELSCFG |
| ← referenced by | [ADEMPIERE.M_SHIPPERPACKAGINGCFG](../../source/tables/adempiere.m_shipperpackagingcfg.md) | M_SHIPPERCFG_ID → M_SHIPPERCFG_ID | MSHIPPERCFG_MSHIPPERPACKAGINGC |
| ← referenced by | [ADEMPIERE.M_SHIPPERPICKUPTYPESCFG](../../source/tables/adempiere.m_shipperpickuptypescfg.md) | M_SHIPPERCFG_ID → M_SHIPPERCFG_ID | MSHIPPERCFG_MSHIPPERPICKUPTYPE |

```mermaid
erDiagram
  ADEMPIERE_M_SHIPPERCFG {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    CHAR ISINTERNATIONAL
    CHAR ISONLINE
    CHAR ISRESIDENTIAL
    CHAR ISSATURDAYDELIVERY
    VARCHAR2 NAME
    VARCHAR2 SHIPPINGSERVICECODE
    VARCHAR2 TRACKINGURL
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_SHIPPERCFG_ID PK
    VARCHAR2 M_SHIPPERCFG_UU
    NUMBER M_SHIPPINGPROCESSORCFG_ID FK
    CHAR COPYFROM
  }
  ADEMPIERE_M_SHIPPINGPROCESSORCFG {
    NUMBER M_SHIPPINGPROCESSORCFG_ID PK
  }
  ADEMPIERE_M_SHIPPER {
    NUMBER M_SHIPPER_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_SHIPPINGPROCESSOR_ID FK
    NUMBER M_SHIPPERCFG_ID FK
  }
  ADEMPIERE_M_SHIPPERLABELSCFG {
    NUMBER M_SHIPPERCFG_ID FK
    NUMBER M_SHIPPERLABELSCFG_ID PK
  }
  ADEMPIERE_M_SHIPPERPACKAGINGCFG {
    NUMBER M_SHIPPERCFG_ID FK
    NUMBER M_SHIPPERPACKAGINGCFG_ID PK
  }
  ADEMPIERE_M_SHIPPERPICKUPTYPESCFG {
    NUMBER M_SHIPPERCFG_ID FK
    NUMBER M_SHIPPERPICKUPTYPESCFG_ID PK
  }
  ADEMPIERE_M_SHIPPERCFG }o--o| ADEMPIERE_M_SHIPPINGPROCESSORCFG : "M_SHIPPINGPROCESSORCFG_ID"
  ADEMPIERE_M_SHIPPER }o--o| ADEMPIERE_M_SHIPPERCFG : "M_SHIPPERCFG_ID"
  ADEMPIERE_M_SHIPPERLABELSCFG }o--|| ADEMPIERE_M_SHIPPERCFG : "M_SHIPPERCFG_ID"
  ADEMPIERE_M_SHIPPERPACKAGINGCFG }o--|| ADEMPIERE_M_SHIPPERCFG : "M_SHIPPERCFG_ID"
  ADEMPIERE_M_SHIPPERPICKUPTYPESCFG }o--|| ADEMPIERE_M_SHIPPERCFG : "M_SHIPPERCFG_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_SHIPPERCFG` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_SHIPPERCFG](../../target/silver/tables/adempiere__m_shippercfg.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_SHIPPERCFG.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_SHIPPERCFG.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_SHIPPERCFG.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_SHIPPERCFG.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_SHIPPERCFG.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_SHIPPERCFG.ISACTIVE` |  |  |
| `ISINTERNATIONAL` | `ADEMPIERE__M_SHIPPERCFG.ISINTERNATIONAL` |  |  |
| `ISONLINE` | `ADEMPIERE__M_SHIPPERCFG.ISONLINE` |  |  |
| `ISRESIDENTIAL` | `ADEMPIERE__M_SHIPPERCFG.ISRESIDENTIAL` |  |  |
| `ISSATURDAYDELIVERY` | `ADEMPIERE__M_SHIPPERCFG.ISSATURDAYDELIVERY` |  |  |
| `NAME` | `ADEMPIERE__M_SHIPPERCFG.NAME` |  |  |
| `SHIPPINGSERVICECODE` | `ADEMPIERE__M_SHIPPERCFG.SHIPPINGSERVICECODE` |  |  |
| `TRACKINGURL` | `ADEMPIERE__M_SHIPPERCFG.TRACKINGURL` |  |  |
| `UPDATED` | `ADEMPIERE__M_SHIPPERCFG.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_SHIPPERCFG.UPDATEDBY` |  |  |
| `M_SHIPPERCFG_ID` | `ADEMPIERE__M_SHIPPERCFG.M_SHIPPERCFG_ID` |  |  |
| `M_SHIPPERCFG_UU` | `ADEMPIERE__M_SHIPPERCFG.M_SHIPPERCFG_UU` |  |  |
| `M_SHIPPINGPROCESSORCFG_ID` | `ADEMPIERE__M_SHIPPERCFG.M_SHIPPINGPROCESSORCFG_ID` |  |  |
| `COPYFROM` | `ADEMPIERE__M_SHIPPERCFG.COPYFROM` |  |  |
