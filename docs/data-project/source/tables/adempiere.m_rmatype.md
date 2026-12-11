---
title: "ADEMPIERE.M_RMATYPE"
order: 806
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.00e2a1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_RMATYPE

<!-- ekos:manual id="source-adempiere.m_rmatype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_RMATYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `M_RMATYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.M_RMA](../../source/tables/adempiere.m_rma.md) | M_RMATYPE_ID → M_RMATYPE_ID | MRMATYPE_MRMA |

```mermaid
erDiagram
  ADEMPIERE_M_RMATYPE {
    NUMBER M_RMATYPE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 M_RMATYPE_UU
  }
  ADEMPIERE_M_RMA {
    NUMBER M_RMA_ID PK
    NUMBER INOUT_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_RMATYPE_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER REF_RMA_ID FK
  }
  ADEMPIERE_M_RMA }o--o| ADEMPIERE_M_RMATYPE : "M_RMATYPE_ID"
  ADEMPIERE_M_RMA }o--o| ADEMPIERE_M_RMA : "REF_RMA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_RMATYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_RMATYPE](../../target/silver/tables/adempiere__m_rmatype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_RMATYPE_ID` | `ADEMPIERE__M_RMATYPE.M_RMATYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_RMATYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_RMATYPE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_RMATYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_RMATYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_RMATYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_RMATYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_RMATYPE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_RMATYPE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_RMATYPE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_RMATYPE.HELP` |  |  |
| `M_RMATYPE_UU` | `ADEMPIERE__M_RMATYPE.M_RMATYPE_UU` |  |  |
