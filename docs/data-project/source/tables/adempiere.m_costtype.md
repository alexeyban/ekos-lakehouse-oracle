---
title: "ADEMPIERE.M_COSTTYPE"
order: 726
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3e9f6e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_COSTTYPE

<!-- ekos:manual id="source-adempiere.m_costtype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_COSTTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `M_COSTTYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | M_COSTTYPE_ID → M_COSTTYPE_ID | MCOSTTYPE_CACCTSCHEMA |
| ← referenced by | [ADEMPIERE.M_COST](../../source/tables/adempiere.m_cost.md) | M_COSTTYPE_ID → M_COSTTYPE_ID | MCOSTTYPE_MCOST |
| ← referenced by | [ADEMPIERE.M_COSTHISTORY](../../source/tables/adempiere.m_costhistory.md) | M_COSTTYPE_ID → M_COSTTYPE_ID | MCOSTTYPE_MCOSTHISTORY |
| ← referenced by | [ADEMPIERE.M_COSTQUEUE](../../source/tables/adempiere.m_costqueue.md) | M_COSTTYPE_ID → M_COSTTYPE_ID | MCOSTTYPE_MCOSTQUEUE |
| ← referenced by | [ADEMPIERE.PP_ORDER_COST](../../source/tables/adempiere.pp_order_cost.md) | M_COSTTYPE_ID → M_COSTTYPE_ID | MCOSTTYPE_PPORDERCOST |

```mermaid
erDiagram
  ADEMPIERE_M_COSTTYPE {
    NUMBER M_COSTTYPE_ID PK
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
    VARCHAR2 M_COSTTYPE_UU
  }
  ADEMPIERE_C_ACCTSCHEMA {
    NUMBER C_ACCTSCHEMA_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER AD_ORGONLY_ID FK
  }
  ADEMPIERE_M_COST {
    NUMBER AD_CLIENT_ID PK,FK
    NUMBER AD_ORG_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
    NUMBER M_COSTTYPE_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER M_COSTELEMENT_ID PK,FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
  }
  ADEMPIERE_M_COSTHISTORY {
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTDETAIL_ID FK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER M_COSTHISTORY_ID PK
    NUMBER M_COSTTYPE_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_COSTQUEUE {
    NUMBER M_COSTQUEUE_ID PK
    NUMBER M_COSTTYPE_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTELEMENT_ID FK
  }
  ADEMPIERE_PP_ORDER_COST {
    NUMBER AD_WORKFLOW_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_COSTELEMENT_ID FK
    NUMBER M_COSTTYPE_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PP_ORDER_COST_ID PK
    NUMBER PP_ORDER_ID FK
  }
  ADEMPIERE_C_ACCTSCHEMA }o--o| ADEMPIERE_M_COSTTYPE : "M_COSTTYPE_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_M_COST }o--|| ADEMPIERE_M_COSTTYPE : "M_COSTTYPE_ID"
  ADEMPIERE_M_COSTHISTORY }o--|| ADEMPIERE_M_COSTTYPE : "M_COSTTYPE_ID"
  ADEMPIERE_M_COSTQUEUE }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_M_COSTQUEUE }o--|| ADEMPIERE_M_COSTTYPE : "M_COSTTYPE_ID"
  ADEMPIERE_PP_ORDER_COST }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_PP_ORDER_COST }o--|| ADEMPIERE_M_COSTTYPE : "M_COSTTYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_COSTTYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_COSTTYPE](../../target/silver/tables/adempiere__m_costtype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_COSTTYPE_ID` | `ADEMPIERE__M_COSTTYPE.M_COSTTYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_COSTTYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_COSTTYPE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_COSTTYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_COSTTYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_COSTTYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_COSTTYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_COSTTYPE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_COSTTYPE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_COSTTYPE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_COSTTYPE.HELP` |  |  |
| `M_COSTTYPE_UU` | `ADEMPIERE__M_COSTTYPE.M_COSTTYPE_UU` |  |  |
