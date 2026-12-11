---
title: "ADEMPIERE.M_MOVEMENTCONFIRM"
order: 759
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ba31ff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_MOVEMENTCONFIRM

<!-- ekos:manual id="source-adempiere.m_movementconfirm" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_MOVEMENTCONFIRM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_MOVEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_MOVEMENT.M_MOVEMENT_ID](../../source/tables/adempiere.m_movement.md) |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISAPPROVED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `APPROVALAMT` | `NUMBER` | null | yes |  |  |  |  |  |
| 13 | `DOCACTION` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 14 | `DOCSTATUS` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 15 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 16 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 17 | `M_INVENTORY_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.M_INVENTORY.M_INVENTORY_ID](../../source/tables/adempiere.m_inventory.md) |  |  |  |
| 18 | `DOCUMENTNO` | `VARCHAR2(30 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 19 | `M_MOVEMENTCONFIRM_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_INVENTORY](../../source/tables/adempiere.m_inventory.md) | M_INVENTORY_ID → M_INVENTORY_ID | MINVENTORY_MMOVCONFIRM |
| → references | [ADEMPIERE.M_MOVEMENT](../../source/tables/adempiere.m_movement.md) | M_MOVEMENT_ID → M_MOVEMENT_ID | MMOVEMENT_MMOVEMENTCONFIRM |
| ← referenced by | [ADEMPIERE.M_MOVEMENTLINECONFIRM](../../source/tables/adempiere.m_movementlineconfirm.md) | M_MOVEMENTCONFIRM_ID → M_MOVEMENTCONFIRM_ID | MMOVEMENTCONFIRM_MMOVLINECONF |

```mermaid
erDiagram
  ADEMPIERE_M_MOVEMENTCONFIRM {
    NUMBER M_MOVEMENTCONFIRM_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_MOVEMENT_ID FK
    VARCHAR2 DESCRIPTION
    CHAR ISAPPROVED
    NUMBER APPROVALAMT
    CHAR DOCACTION
    CHAR DOCSTATUS
    CHAR PROCESSING
    CHAR PROCESSED
    NUMBER M_INVENTORY_ID FK
    VARCHAR2 DOCUMENTNO
    VARCHAR2 M_MOVEMENTCONFIRM_UU
  }
  ADEMPIERE_M_INVENTORY {
    NUMBER M_INVENTORY_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_PERPETUALINV_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER C_CONVERSIONTYPE_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_M_MOVEMENT {
    NUMBER M_MOVEMENT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_DOCTYPE_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CHARGE_ID FK
    NUMBER DD_ORDER_ID FK
    NUMBER REVERSAL_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER M_WAREHOUSETO_ID FK
  }
  ADEMPIERE_M_MOVEMENTLINECONFIRM {
    NUMBER M_MOVEMENTLINECONFIRM_ID PK
    NUMBER M_MOVEMENTCONFIRM_ID FK
    NUMBER M_MOVEMENTLINE_ID FK
    NUMBER M_INVENTORYLINE_ID FK
  }
  ADEMPIERE_M_MOVEMENTCONFIRM }o--o| ADEMPIERE_M_INVENTORY : "M_INVENTORY_ID"
  ADEMPIERE_M_MOVEMENTCONFIRM }o--|| ADEMPIERE_M_MOVEMENT : "M_MOVEMENT_ID"
  ADEMPIERE_M_INVENTORY }o--o| ADEMPIERE_M_INVENTORY : "REVERSAL_ID"
  ADEMPIERE_M_MOVEMENT }o--o| ADEMPIERE_M_MOVEMENT : "REVERSAL_ID"
  ADEMPIERE_M_MOVEMENTLINECONFIRM }o--|| ADEMPIERE_M_MOVEMENTCONFIRM : "M_MOVEMENTCONFIRM_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_MOVEMENTCONFIRM` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_MOVEMENTCONFIRM](../../target/silver/tables/adempiere__m_movementconfirm.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_MOVEMENTCONFIRM_ID` | `ADEMPIERE__M_MOVEMENTCONFIRM.M_MOVEMENTCONFIRM_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_MOVEMENTCONFIRM.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_MOVEMENTCONFIRM.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_MOVEMENTCONFIRM.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_MOVEMENTCONFIRM.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_MOVEMENTCONFIRM.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_MOVEMENTCONFIRM.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_MOVEMENTCONFIRM.UPDATEDBY` |  |  |
| `M_MOVEMENT_ID` | `ADEMPIERE__M_MOVEMENTCONFIRM.M_MOVEMENT_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_MOVEMENTCONFIRM.DESCRIPTION` |  |  |
| `ISAPPROVED` | `ADEMPIERE__M_MOVEMENTCONFIRM.ISAPPROVED` |  |  |
| `APPROVALAMT` | `ADEMPIERE__M_MOVEMENTCONFIRM.APPROVALAMT` |  |  |
| `DOCACTION` | `ADEMPIERE__M_MOVEMENTCONFIRM.DOCACTION` |  |  |
| `DOCSTATUS` | `ADEMPIERE__M_MOVEMENTCONFIRM.DOCSTATUS` |  |  |
| `PROCESSING` | `ADEMPIERE__M_MOVEMENTCONFIRM.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__M_MOVEMENTCONFIRM.PROCESSED` |  |  |
| `M_INVENTORY_ID` | `ADEMPIERE__M_MOVEMENTCONFIRM.M_INVENTORY_ID` |  |  |
| `DOCUMENTNO` | `ADEMPIERE__M_MOVEMENTCONFIRM.DOCUMENTNO` |  |  |
| `M_MOVEMENTCONFIRM_UU` | `ADEMPIERE__M_MOVEMENTCONFIRM.M_MOVEMENTCONFIRM_UU` |  |  |
