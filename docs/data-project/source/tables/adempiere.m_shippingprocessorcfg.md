---
title: "ADEMPIERE.M_SHIPPINGPROCESSORCFG"
order: 818
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4c2a8d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_SHIPPINGPROCESSORCFG

<!-- ekos:manual id="source-adempiere.m_shippingprocessorcfg" -->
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
| 6 | `HOSTADDRESS` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  | postaladdress |  |
| 7 | `HOSTPORT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PROXYADDRESS` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 11 | `PROXYLOGON` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `PROXYPASSWORD` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  | credential |  |
| 13 | `PROXYPORT` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 14 | `SERVICEPATH` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `SHIPPINGPROCESSORCLASS` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 17 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 18 | `M_SHIPPINGPROCESSORCFG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 19 | `M_SHIPPINGPROCESSORCFG_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.M_SHIPPERCFG](../../source/tables/adempiere.m_shippercfg.md) | M_SHIPPINGPROCESSORCFG_ID → M_SHIPPINGPROCESSORCFG_ID | MSHIPPINGPROCESSORCFG_MSHIPPER |
| ← referenced by | [ADEMPIERE.M_SHIPPINGPROCESSOR](../../source/tables/adempiere.m_shippingprocessor.md) | M_SHIPPINGPROCESSORCFG_ID → M_SHIPPINGPROCESSORCFG_ID | MSHIPPINGPROCESSORCFG_MSHIPPIN |

```mermaid
erDiagram
  ADEMPIERE_M_SHIPPINGPROCESSORCFG {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HOSTADDRESS
    NUMBER HOSTPORT
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 PROXYADDRESS
    VARCHAR2 PROXYLOGON
    VARCHAR2 PROXYPASSWORD
    NUMBER PROXYPORT
    VARCHAR2 SERVICEPATH
    VARCHAR2 SHIPPINGPROCESSORCLASS
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_SHIPPINGPROCESSORCFG_ID PK
    VARCHAR2 M_SHIPPINGPROCESSORCFG_UU
  }
  ADEMPIERE_M_SHIPPERCFG {
    NUMBER M_SHIPPERCFG_ID PK
    NUMBER M_SHIPPINGPROCESSORCFG_ID FK
  }
  ADEMPIERE_M_SHIPPINGPROCESSOR {
    NUMBER M_SHIPPINGPROCESSOR_ID PK
    NUMBER M_SHIPPINGPROCESSORCFG_ID FK
  }
  ADEMPIERE_M_SHIPPERCFG }o--o| ADEMPIERE_M_SHIPPINGPROCESSORCFG : "M_SHIPPINGPROCESSORCFG_ID"
  ADEMPIERE_M_SHIPPINGPROCESSOR }o--|| ADEMPIERE_M_SHIPPINGPROCESSORCFG : "M_SHIPPINGPROCESSORCFG_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_SHIPPINGPROCESSORCFG` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_SHIPPINGPROCESSORCFG](../../target/silver/tables/adempiere__m_shippingprocessorcfg.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.DESCRIPTION` |  |  |
| `HOSTADDRESS` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.HOSTADDRESS` |  |  |
| `HOSTPORT` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.HOSTPORT` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.NAME` |  |  |
| `PROXYADDRESS` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.PROXYADDRESS` |  |  |
| `PROXYLOGON` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.PROXYLOGON` |  |  |
| `PROXYPASSWORD` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.PROXYPASSWORD` |  |  |
| `PROXYPORT` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.PROXYPORT` |  |  |
| `SERVICEPATH` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.SERVICEPATH` |  |  |
| `SHIPPINGPROCESSORCLASS` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.SHIPPINGPROCESSORCLASS` |  |  |
| `UPDATED` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.UPDATEDBY` |  |  |
| `M_SHIPPINGPROCESSORCFG_ID` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.M_SHIPPINGPROCESSORCFG_ID` |  |  |
| `M_SHIPPINGPROCESSORCFG_UU` | `ADEMPIERE__M_SHIPPINGPROCESSORCFG.M_SHIPPINGPROCESSORCFG_UU` |  |  |
