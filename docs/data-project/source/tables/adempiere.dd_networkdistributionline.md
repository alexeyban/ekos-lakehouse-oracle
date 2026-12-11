---
title: "ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE"
order: 642
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e94e3e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE

<!-- ekos:manual id="source-adempiere.dd_networkdistributionline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `DD_NETWORKDISTRIBUTIONLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 7 | `M_SHIPPER_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.M_SHIPPER.M_SHIPPER_ID](../../source/tables/adempiere.m_shipper.md) |  |  |  |
| 8 | `M_WAREHOUSESOURCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 9 | `PERCENT` | `NUMBER` | null |  |  |  |  |  |  |
| 10 | `TRANSFERTTIME` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 14 | `PRIORITYNO` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 15 | `DD_NETWORKDISTRIBUTION_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.DD_NETWORKDISTRIBUTION.DD_NETWORKDISTRIBUTION_ID](../../source/tables/adempiere.dd_networkdistribution.md) |  |  |  |
| 16 | `M_WAREHOUSE_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 17 | `VALIDFROM` | `DATE` | null |  |  |  |  |  |  |
| 18 | `DD_NETWORKDISTRIBUTIONLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.DD_NETWORKDISTRIBUTION](../../source/tables/adempiere.dd_networkdistribution.md) | DD_NETWORKDISTRIBUTION_ID → DD_NETWORKDISTRIBUTION_ID | DDNETWORKDISTRIBUTION_DDNETWOR |
| → references | [ADEMPIERE.M_SHIPPER](../../source/tables/adempiere.m_shipper.md) | M_SHIPPER_ID → M_SHIPPER_ID | MSHIPPER_DDNETWORKDISTRIBUTION |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSESOURCE_ID → M_WAREHOUSE_ID | MWAREHOUSESOURCE_DDNETWORKDIST |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSE_ID → M_WAREHOUSE_ID | MWAREHOUSE_DDNETWORKDISTRIBUTI |

```mermaid
erDiagram
  ADEMPIERE_DD_NETWORKDISTRIBUTIONLINE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    NUMBER DD_NETWORKDISTRIBUTIONLINE_ID PK
    CHAR ISACTIVE
    NUMBER M_SHIPPER_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER PERCENT
    NUMBER TRANSFERTTIME
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE VALIDTO
    NUMBER PRIORITYNO
    NUMBER DD_NETWORKDISTRIBUTION_ID FK
    NUMBER M_WAREHOUSE_ID FK
    DATE VALIDFROM
    VARCHAR2 DD_NETWORKDISTRIBUTIONLINE_UU
  }
  ADEMPIERE_DD_NETWORKDISTRIBUTION {
    NUMBER DD_NETWORKDISTRIBUTION_ID PK
    NUMBER M_CHANGENOTICE_ID FK
  }
  ADEMPIERE_M_SHIPPER {
    NUMBER M_SHIPPER_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_SHIPPINGPROCESSOR_ID FK
    NUMBER M_SHIPPERCFG_ID FK
  }
  ADEMPIERE_M_WAREHOUSE {
    NUMBER M_WAREHOUSE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_RESERVELOCATOR_ID FK
  }
  ADEMPIERE_DD_NETWORKDISTRIBUTIONLINE }o--|| ADEMPIERE_DD_NETWORKDISTRIBUTION : "DD_NETWORKDISTRIBUTION_ID"
  ADEMPIERE_DD_NETWORKDISTRIBUTIONLINE }o--|| ADEMPIERE_M_SHIPPER : "M_SHIPPER_ID"
  ADEMPIERE_DD_NETWORKDISTRIBUTIONLINE }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
  ADEMPIERE_DD_NETWORKDISTRIBUTIONLINE }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE](../../target/silver/tables/adempiere__dd_networkdistributionline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.CREATEDBY` |  |  |
| `DD_NETWORKDISTRIBUTIONLINE_ID` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.DD_NETWORKDISTRIBUTIONLINE_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.ISACTIVE` |  |  |
| `M_SHIPPER_ID` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.M_SHIPPER_ID` |  |  |
| `M_WAREHOUSESOURCE_ID` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.M_WAREHOUSESOURCE_ID` |  |  |
| `PERCENT` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.PERCENT` |  |  |
| `TRANSFERTTIME` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.TRANSFERTTIME` |  |  |
| `UPDATED` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.UPDATEDBY` |  |  |
| `VALIDTO` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.VALIDTO` |  |  |
| `PRIORITYNO` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.PRIORITYNO` |  |  |
| `DD_NETWORKDISTRIBUTION_ID` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.DD_NETWORKDISTRIBUTION_ID` |  |  |
| `M_WAREHOUSE_ID` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.M_WAREHOUSE_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.VALIDFROM` |  |  |
| `DD_NETWORKDISTRIBUTIONLINE_UU` | `ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE.DD_NETWORKDISTRIBUTIONLINE_UU` |  |  |
