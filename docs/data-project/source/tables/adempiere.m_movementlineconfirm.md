---
title: "ADEMPIERE.M_MOVEMENTLINECONFIRM"
order: 761
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c61413
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_MOVEMENTLINECONFIRM

<!-- ekos:manual id="source-adempiere.m_movementlineconfirm" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_MOVEMENTLINECONFIRM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_MOVEMENTCONFIRM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_MOVEMENTCONFIRM.M_MOVEMENTCONFIRM_ID](../../source/tables/adempiere.m_movementconfirm.md) |  |  |  |
| 10 | `M_MOVEMENTLINE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_MOVEMENTLINE.M_MOVEMENTLINE_ID](../../source/tables/adempiere.m_movementline.md) |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `TARGETQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `CONFIRMEDQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 14 | `DIFFERENCEQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 15 | `SCRAPPEDQTY` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 16 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `M_INVENTORYLINE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_INVENTORYLINE.M_INVENTORYLINE_ID](../../source/tables/adempiere.m_inventoryline.md) |  |  |  |
| 18 | `M_MOVEMENTLINECONFIRM_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_INVENTORYLINE](../../source/tables/adempiere.m_inventoryline.md) | M_INVENTORYLINE_ID → M_INVENTORYLINE_ID | MINVENTORYLINE_MMOVLINECONFIRM |
| → references | [ADEMPIERE.M_MOVEMENTCONFIRM](../../source/tables/adempiere.m_movementconfirm.md) | M_MOVEMENTCONFIRM_ID → M_MOVEMENTCONFIRM_ID | MMOVEMENTCONFIRM_MMOVLINECONF |
| → references | [ADEMPIERE.M_MOVEMENTLINE](../../source/tables/adempiere.m_movementline.md) | M_MOVEMENTLINE_ID → M_MOVEMENTLINE_ID | MMOVEMENTLINE_MMOVLINECONFIRM |

```mermaid
erDiagram
  ADEMPIERE_M_MOVEMENTLINECONFIRM {
    NUMBER M_MOVEMENTLINECONFIRM_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_MOVEMENTCONFIRM_ID FK
    NUMBER M_MOVEMENTLINE_ID FK
    VARCHAR2 DESCRIPTION
    NUMBER TARGETQTY
    NUMBER CONFIRMEDQTY
    NUMBER DIFFERENCEQTY
    NUMBER SCRAPPEDQTY
    CHAR PROCESSED
    NUMBER M_INVENTORYLINE_ID FK
    VARCHAR2 M_MOVEMENTLINECONFIRM_UU
  }
  ADEMPIERE_M_INVENTORYLINE {
    NUMBER M_INVENTORYLINE_ID PK
    NUMBER M_INVENTORY_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER REVERSALLINE_ID FK
  }
  ADEMPIERE_M_MOVEMENTCONFIRM {
    NUMBER M_MOVEMENTCONFIRM_ID PK
    NUMBER M_MOVEMENT_ID FK
    NUMBER M_INVENTORY_ID FK
  }
  ADEMPIERE_M_MOVEMENTLINE {
    NUMBER M_MOVEMENTLINE_ID PK
    NUMBER M_MOVEMENT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_LOCATORTO_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_ATTRIBUTESETINSTANCETO_ID FK
    NUMBER DD_ORDERLINE_ID FK
    NUMBER REVERSALLINE_ID FK
  }
  ADEMPIERE_M_MOVEMENTLINECONFIRM }o--o| ADEMPIERE_M_INVENTORYLINE : "M_INVENTORYLINE_ID"
  ADEMPIERE_M_MOVEMENTLINECONFIRM }o--|| ADEMPIERE_M_MOVEMENTCONFIRM : "M_MOVEMENTCONFIRM_ID"
  ADEMPIERE_M_MOVEMENTLINECONFIRM }o--|| ADEMPIERE_M_MOVEMENTLINE : "M_MOVEMENTLINE_ID"
  ADEMPIERE_M_INVENTORYLINE }o--o| ADEMPIERE_M_INVENTORYLINE : "REVERSALLINE_ID"
  ADEMPIERE_M_MOVEMENTLINE }o--o| ADEMPIERE_M_MOVEMENTLINE : "REVERSALLINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_MOVEMENTLINECONFIRM` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_MOVEMENTLINECONFIRM](../../target/silver/tables/adempiere__m_movementlineconfirm.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_MOVEMENTLINECONFIRM_ID` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.M_MOVEMENTLINECONFIRM_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.UPDATEDBY` |  |  |
| `M_MOVEMENTCONFIRM_ID` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.M_MOVEMENTCONFIRM_ID` |  |  |
| `M_MOVEMENTLINE_ID` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.M_MOVEMENTLINE_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.DESCRIPTION` |  |  |
| `TARGETQTY` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.TARGETQTY` |  |  |
| `CONFIRMEDQTY` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.CONFIRMEDQTY` |  |  |
| `DIFFERENCEQTY` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.DIFFERENCEQTY` |  |  |
| `SCRAPPEDQTY` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.SCRAPPEDQTY` |  |  |
| `PROCESSED` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.PROCESSED` |  |  |
| `M_INVENTORYLINE_ID` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.M_INVENTORYLINE_ID` |  |  |
| `M_MOVEMENTLINECONFIRM_UU` | `ADEMPIERE__M_MOVEMENTLINECONFIRM.M_MOVEMENTLINECONFIRM_UU` |  |  |
