---
title: "ADEMPIERE.M_SHIPPERPACKAGING"
order: 813
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.67bb63
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_SHIPPERPACKAGING

<!-- ekos:manual id="source-adempiere.m_shipperpackaging" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `M_SHIPPER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_SHIPPER.M_SHIPPER_ID](../../source/tables/adempiere.m_shipper.md) |  |  |  |
| 8 | `M_SHIPPERPACKAGING_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 9 | `M_SHIPPERPACKAGING_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `WEIGHT` | `NUMBER` | null | yes |  |  |  |  |  |
| 13 | `M_SHIPPERPACKAGINGCFG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_SHIPPERPACKAGINGCFG.M_SHIPPERPACKAGINGCFG_ID](../../source/tables/adempiere.m_shipperpackagingcfg.md) |  |  |  |
| 14 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_SHIPPERPACKAGINGCFG](../../source/tables/adempiere.m_shipperpackagingcfg.md) | M_SHIPPERPACKAGINGCFG_ID → M_SHIPPERPACKAGINGCFG_ID | MSHIPPERPACKAGINGCFG_MSHIPPERP |
| → references | [ADEMPIERE.M_SHIPPER](../../source/tables/adempiere.m_shipper.md) | M_SHIPPER_ID → M_SHIPPER_ID | MSHIPPER_MSHIPPERPACKAGING |
| ← referenced by | [ADEMPIERE.M_PACKAGE](../../source/tables/adempiere.m_package.md) | M_SHIPPERPACKAGING_ID → M_SHIPPERPACKAGING_ID | MSHIPPERPACKAGING_MPACKAGE |
| ← referenced by | [ADEMPIERE.M_SHIPPINGTRANSACTION](../../source/tables/adempiere.m_shippingtransaction.md) | M_SHIPPERPACKAGING_ID → M_SHIPPERPACKAGING_ID | MSHIPPERPACKAGING_MSHIPPINGTRA |

```mermaid
erDiagram
  ADEMPIERE_M_SHIPPERPACKAGING {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISDEFAULT
    NUMBER M_SHIPPER_ID FK
    NUMBER M_SHIPPERPACKAGING_ID PK
    VARCHAR2 M_SHIPPERPACKAGING_UU
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER WEIGHT
    NUMBER M_SHIPPERPACKAGINGCFG_ID FK
    VARCHAR2 NAME
  }
  ADEMPIERE_M_SHIPPERPACKAGINGCFG {
    NUMBER M_SHIPPERCFG_ID FK
    NUMBER M_SHIPPERPACKAGINGCFG_ID PK
  }
  ADEMPIERE_M_SHIPPER {
    NUMBER M_SHIPPER_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_SHIPPINGPROCESSOR_ID FK
    NUMBER M_SHIPPERCFG_ID FK
  }
  ADEMPIERE_M_PACKAGE {
    NUMBER M_PACKAGE_ID PK
    NUMBER M_INOUT_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER C_BP_SHIPPINGACCT_ID FK
    NUMBER M_SHIPPERLABELS_ID FK
    NUMBER M_SHIPPERPACKAGING_ID FK
    NUMBER M_SHIPPERPICKUPTYPES_ID FK
    NUMBER HOLDADDRESS_ID FK
  }
  ADEMPIERE_M_SHIPPINGTRANSACTION {
    NUMBER C_BP_SHIPPINGACCT_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER C_ORDER_ID FK
    NUMBER C_UOM_LENGTH_ID FK
    NUMBER C_UOM_WEIGHT_ID FK
    NUMBER M_INOUT_ID FK
    NUMBER M_PACKAGE_ID FK
    NUMBER M_SHIPPER_ID FK
    NUMBER M_SHIPPERLABELS_ID FK
    NUMBER M_SHIPPERPACKAGING_ID FK
    NUMBER M_SHIPPERPICKUPTYPES_ID FK
    NUMBER M_SHIPPINGPROCESSOR_ID FK
    NUMBER M_SHIPPINGTRANSACTION_ID PK
    NUMBER RETURNBPARTNER_ID FK
    NUMBER RETURNLOCATION_ID FK
    NUMBER RETURNUSER_ID FK
    NUMBER SALESREP_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_INVOICE_ID FK
    NUMBER BILL_LOCATION_ID FK
    NUMBER HOLDADDRESS_ID FK
  }
  ADEMPIERE_M_SHIPPERPACKAGING }o--|| ADEMPIERE_M_SHIPPERPACKAGINGCFG : "M_SHIPPERPACKAGINGCFG_ID"
  ADEMPIERE_M_SHIPPERPACKAGING }o--|| ADEMPIERE_M_SHIPPER : "M_SHIPPER_ID"
  ADEMPIERE_M_PACKAGE }o--o| ADEMPIERE_M_SHIPPERPACKAGING : "M_SHIPPERPACKAGING_ID"
  ADEMPIERE_M_PACKAGE }o--|| ADEMPIERE_M_SHIPPER : "M_SHIPPER_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_M_PACKAGE : "M_PACKAGE_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--o| ADEMPIERE_M_SHIPPERPACKAGING : "M_SHIPPERPACKAGING_ID"
  ADEMPIERE_M_SHIPPINGTRANSACTION }o--|| ADEMPIERE_M_SHIPPER : "M_SHIPPER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_SHIPPERPACKAGING` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_SHIPPERPACKAGING](../../target/silver/tables/adempiere__m_shipperpackaging.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__M_SHIPPERPACKAGING.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_SHIPPERPACKAGING.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_SHIPPERPACKAGING.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_SHIPPERPACKAGING.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_SHIPPERPACKAGING.ISACTIVE` |  |  |
| `ISDEFAULT` | `ADEMPIERE__M_SHIPPERPACKAGING.ISDEFAULT` |  |  |
| `M_SHIPPER_ID` | `ADEMPIERE__M_SHIPPERPACKAGING.M_SHIPPER_ID` |  |  |
| `M_SHIPPERPACKAGING_ID` | `ADEMPIERE__M_SHIPPERPACKAGING.M_SHIPPERPACKAGING_ID` |  |  |
| `M_SHIPPERPACKAGING_UU` | `ADEMPIERE__M_SHIPPERPACKAGING.M_SHIPPERPACKAGING_UU` |  |  |
| `UPDATED` | `ADEMPIERE__M_SHIPPERPACKAGING.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_SHIPPERPACKAGING.UPDATEDBY` |  |  |
| `WEIGHT` | `ADEMPIERE__M_SHIPPERPACKAGING.WEIGHT` |  |  |
| `M_SHIPPERPACKAGINGCFG_ID` | `ADEMPIERE__M_SHIPPERPACKAGING.M_SHIPPERPACKAGINGCFG_ID` |  |  |
| `NAME` | `ADEMPIERE__M_SHIPPERPACKAGING.NAME` |  |  |
