---
title: "ADEMPIERE.M_WAREHOUSE_ACCT"
order: 827
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ed7ad0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_WAREHOUSE_ACCT

<!-- ekos:manual id="source-adempiere.m_warehouse_acct" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_WAREHOUSE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.M_WAREHOUSE.M_WAREHOUSE_ID](../../source/tables/adempiere.m_warehouse.md) |  |  |  |
| 2 | `C_ACCTSCHEMA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_ACCTSCHEMA.C_ACCTSCHEMA_ID](../../source/tables/adempiere.c_acctschema.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `W_INVENTORY_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 11 | `W_INVACTUALADJUST_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 12 | `W_DIFFERENCES_ACCT` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 13 | `W_REVALUATION_ACCT` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_VALIDCOMBINATION.C_VALIDCOMBINATION_ID](../../source/tables/adempiere.c_validcombination.md) |  |  |  |
| 14 | `M_WAREHOUSE_ACCT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ACCTSCHEMA](../../source/tables/adempiere.c_acctschema.md) | C_ACCTSCHEMA_ID → C_ACCTSCHEMA_ID | CACCTSCHEMA_MWAREHOUSEACCT |
| → references | [ADEMPIERE.M_WAREHOUSE](../../source/tables/adempiere.m_warehouse.md) | M_WAREHOUSE_ID → M_WAREHOUSE_ID | M_WAREHOUSE_WAREHOUSE_ACCT |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | W_DIFFERENCES_ACCT → C_VALIDCOMBINATION_ID | VC_WDIFFERENCES_MWAREHOUSE |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | W_INVACTUALADJUST_ACCT → C_VALIDCOMBINATION_ID | VC_WINVACTUALADJUST_MWAREHOUSE |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | W_INVENTORY_ACCT → C_VALIDCOMBINATION_ID | VC_WINVENTORY_MWAREHOUSE |
| → references | [ADEMPIERE.C_VALIDCOMBINATION](../../source/tables/adempiere.c_validcombination.md) | W_REVALUATION_ACCT → C_VALIDCOMBINATION_ID | VC_WREVALUATION_MWAREHOUSE |

```mermaid
erDiagram
  ADEMPIERE_M_WAREHOUSE_ACCT {
    NUMBER M_WAREHOUSE_ID PK,FK
    NUMBER C_ACCTSCHEMA_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER W_INVENTORY_ACCT FK
    NUMBER W_INVACTUALADJUST_ACCT FK
    NUMBER W_DIFFERENCES_ACCT FK
    NUMBER W_REVALUATION_ACCT FK
    VARCHAR2 M_WAREHOUSE_ACCT_UU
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
  ADEMPIERE_M_WAREHOUSE {
    NUMBER M_WAREHOUSE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER M_WAREHOUSESOURCE_ID FK
    NUMBER M_RESERVELOCATOR_ID FK
  }
  ADEMPIERE_C_VALIDCOMBINATION {
    NUMBER C_VALIDCOMBINATION_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
    NUMBER C_SUBACCT_ID FK
  }
  ADEMPIERE_M_WAREHOUSE_ACCT }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
  ADEMPIERE_M_WAREHOUSE_ACCT }o--|| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSE_ID"
  ADEMPIERE_M_WAREHOUSE_ACCT }o--|| ADEMPIERE_C_VALIDCOMBINATION : "W_DIFFERENCES_ACCT"
  ADEMPIERE_M_WAREHOUSE_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "W_INVACTUALADJUST_ACCT"
  ADEMPIERE_M_WAREHOUSE_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "W_INVENTORY_ACCT"
  ADEMPIERE_M_WAREHOUSE_ACCT }o--o| ADEMPIERE_C_VALIDCOMBINATION : "W_REVALUATION_ACCT"
  ADEMPIERE_M_WAREHOUSE }o--o| ADEMPIERE_M_WAREHOUSE : "M_WAREHOUSESOURCE_ID"
  ADEMPIERE_C_VALIDCOMBINATION }o--|| ADEMPIERE_C_ACCTSCHEMA : "C_ACCTSCHEMA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_WAREHOUSE_ACCT` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 22 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__M_WAREHOUSE_ACCT](../../target/silver/tables/adempiere__m_warehouse_acct.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_WAREHOUSE_ID` | `ADEMPIERE__M_WAREHOUSE_ACCT.M_WAREHOUSE_ID` |  |  |
| `C_ACCTSCHEMA_ID` | `ADEMPIERE__M_WAREHOUSE_ACCT.C_ACCTSCHEMA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_WAREHOUSE_ACCT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_WAREHOUSE_ACCT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_WAREHOUSE_ACCT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_WAREHOUSE_ACCT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_WAREHOUSE_ACCT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_WAREHOUSE_ACCT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_WAREHOUSE_ACCT.UPDATEDBY` |  |  |
| `W_INVENTORY_ACCT` | `ADEMPIERE__M_WAREHOUSE_ACCT.W_INVENTORY_ACCT` |  |  |
| `W_INVACTUALADJUST_ACCT` | `ADEMPIERE__M_WAREHOUSE_ACCT.W_INVACTUALADJUST_ACCT` |  |  |
| `W_DIFFERENCES_ACCT` | `ADEMPIERE__M_WAREHOUSE_ACCT.W_DIFFERENCES_ACCT` |  |  |
| `W_REVALUATION_ACCT` | `ADEMPIERE__M_WAREHOUSE_ACCT.W_REVALUATION_ACCT` |  |  |
| `M_WAREHOUSE_ACCT_UU` | `ADEMPIERE__M_WAREHOUSE_ACCT.M_WAREHOUSE_ACCT_UU` |  |  |
