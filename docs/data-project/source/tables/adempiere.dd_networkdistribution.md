---
title: "ADEMPIERE.DD_NETWORKDISTRIBUTION"
order: 641
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.000d40
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.DD_NETWORKDISTRIBUTION

<!-- ekos:manual id="source-adempiere.dd_networkdistribution" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `VALIDFROM` | `DATE` | null |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `COPYFROM` | `CHAR(1)` | null |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 9 | `DD_NETWORKDISTRIBUTION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 10 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `M_CHANGENOTICE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_CHANGENOTICE.M_CHANGENOTICE_ID](../../source/tables/adempiere.m_changenotice.md) |  |  |  |
| 14 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 15 | `VALUE` | `VARCHAR2(80 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 16 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 17 | `DOCUMENTNO` | `VARCHAR2(22 CHAR)` | null |  |  |  |  |  |  |
| 18 | `REVISION` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 19 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 20 | `DD_NETWORKDISTRIBUTION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_CHANGENOTICE](../../source/tables/adempiere.m_changenotice.md) | M_CHANGENOTICE_ID → M_CHANGENOTICE_ID | MCHANGENOTICE_DDNETWORKDISTRIB |
| ← referenced by | [ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE](../../source/tables/adempiere.dd_networkdistributionline.md) | DD_NETWORKDISTRIBUTION_ID → DD_NETWORKDISTRIBUTION_ID | DDNETWORKDISTRIBUTION_DDNETWOR |
| ← referenced by | [ADEMPIERE.PP_PRODUCT_PLANNING](../../source/tables/adempiere.pp_product_planning.md) | DD_NETWORKDISTRIBUTION_ID → DD_NETWORKDISTRIBUTION_ID | DDNETWORKDISTRIBUTION_PPPRODUC |

```mermaid
erDiagram
  ADEMPIERE_DD_NETWORKDISTRIBUTION {
    DATE VALIDFROM
    NUMBER AD_ORG_ID
    CHAR COPYFROM
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE VALIDTO
    NUMBER DD_NETWORKDISTRIBUTION_ID PK
    NUMBER AD_CLIENT_ID
    VARCHAR2 HELP
    CHAR ISACTIVE
    NUMBER M_CHANGENOTICE_ID FK
    CHAR PROCESSING
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DOCUMENTNO
    VARCHAR2 REVISION
    VARCHAR2 DESCRIPTION
    VARCHAR2 DD_NETWORKDISTRIBUTION_UU
  }
  ADEMPIERE_M_CHANGENOTICE {
    NUMBER M_CHANGENOTICE_ID PK
  }
  ADEMPIERE_DD_NETWORKDISTRIBUTIONLINE {
    NUMBER DD_NETWORKDISTRIBUTIONLINE_ID PK
    NUMBER M_SHIPPER_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER DD_NETWORKDISTRIBUTION_ID FK
    NUMBER M_WAREHOUSE_ID FK
  }
  ADEMPIERE_PP_PRODUCT_PLANNING {
    NUMBER AD_WORKFLOW_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_PRODUCT_BOM_ID FK
    NUMBER PP_PRODUCT_PLANNING_ID PK
    NUMBER PLANNER_ID FK
    NUMBER S_RESOURCE_ID FK
    NUMBER DD_NETWORKDISTRIBUTION_ID FK
  }
  ADEMPIERE_DD_NETWORKDISTRIBUTION }o--o| ADEMPIERE_M_CHANGENOTICE : "M_CHANGENOTICE_ID"
  ADEMPIERE_DD_NETWORKDISTRIBUTIONLINE }o--|| ADEMPIERE_DD_NETWORKDISTRIBUTION : "DD_NETWORKDISTRIBUTION_ID"
  ADEMPIERE_PP_PRODUCT_PLANNING }o--o| ADEMPIERE_DD_NETWORKDISTRIBUTION : "DD_NETWORKDISTRIBUTION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.DD_NETWORKDISTRIBUTION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__DD_NETWORKDISTRIBUTION](../../target/silver/tables/adempiere__dd_networkdistribution.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `VALIDFROM` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.VALIDFROM` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.AD_ORG_ID` |  |  |
| `COPYFROM` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.COPYFROM` |  |  |
| `CREATED` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.UPDATEDBY` |  |  |
| `VALIDTO` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.VALIDTO` |  |  |
| `DD_NETWORKDISTRIBUTION_ID` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.DD_NETWORKDISTRIBUTION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.AD_CLIENT_ID` |  |  |
| `HELP` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.ISACTIVE` |  |  |
| `M_CHANGENOTICE_ID` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.M_CHANGENOTICE_ID` |  |  |
| `PROCESSING` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.PROCESSING` |  |  |
| `VALUE` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.VALUE` |  |  |
| `NAME` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.NAME` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.DOCUMENTNO` |  |  |
| `REVISION` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.REVISION` |  |  |
| `DESCRIPTION` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.DESCRIPTION` |  |  |
| `DD_NETWORKDISTRIBUTION_UU` | `ADEMPIERE__DD_NETWORKDISTRIBUTION.DD_NETWORKDISTRIBUTION_UU` |  |  |
