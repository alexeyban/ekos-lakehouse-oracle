---
title: "ADEMPIERE.M_PRODUCTIONLINEMA"
order: 777
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d68547
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_PRODUCTIONLINEMA

<!-- ekos:manual id="source-adempiere.m_productionlinema" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_PRODUCTIONLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_PRODUCTIONLINE.M_PRODUCTIONLINE_ID](../../source/tables/adempiere.m_productionline.md) |  |  |  |
| 2 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `MOVEMENTQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 11 | `M_PRODUCTIONLINEMA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `DATEMATERIALPOLICY` | `DATE` | NOT NULL | yes | PK |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MASI_MPRODUCTIONLINEMA |
| → references | [ADEMPIERE.M_PRODUCTIONLINE](../../source/tables/adempiere.m_productionline.md) | M_PRODUCTIONLINE_ID → M_PRODUCTIONLINE_ID | MPRODUCTIONLINE_MPLINEMA |

```mermaid
erDiagram
  ADEMPIERE_M_PRODUCTIONLINEMA {
    NUMBER M_PRODUCTIONLINE_ID PK,FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER MOVEMENTQTY
    VARCHAR2 M_PRODUCTIONLINEMA_UU
    DATE DATEMATERIALPOLICY PK
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_M_PRODUCTIONLINE {
    NUMBER M_PRODUCTIONLINE_ID PK
    NUMBER M_PRODUCTIONPLAN_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_PRODUCTION_ID FK
  }
  ADEMPIERE_M_PRODUCTIONLINEMA }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_PRODUCTIONLINEMA }o--|| ADEMPIERE_M_PRODUCTIONLINE : "M_PRODUCTIONLINE_ID"
  ADEMPIERE_M_PRODUCTIONLINE }o--o| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_PRODUCTIONLINEMA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_app, deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_PRODUCTIONLINEMA](../../target/silver/tables/adempiere__m_productionlinema.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_PRODUCTIONLINE_ID` | `ADEMPIERE__M_PRODUCTIONLINEMA.M_PRODUCTIONLINE_ID` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__M_PRODUCTIONLINEMA.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_PRODUCTIONLINEMA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_PRODUCTIONLINEMA.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_PRODUCTIONLINEMA.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_PRODUCTIONLINEMA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_PRODUCTIONLINEMA.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_PRODUCTIONLINEMA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_PRODUCTIONLINEMA.UPDATEDBY` |  |  |
| `MOVEMENTQTY` | `ADEMPIERE__M_PRODUCTIONLINEMA.MOVEMENTQTY` |  |  |
| `M_PRODUCTIONLINEMA_UU` | `ADEMPIERE__M_PRODUCTIONLINEMA.M_PRODUCTIONLINEMA_UU` |  |  |
| `DATEMATERIALPOLICY` | `ADEMPIERE__M_PRODUCTIONLINEMA.DATEMATERIALPOLICY` |  |  |
