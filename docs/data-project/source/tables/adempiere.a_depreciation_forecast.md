---
title: "ADEMPIERE.A_DEPRECIATION_FORECAST"
order: 387
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.69cf11
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_DEPRECIATION_FORECAST

<!-- ekos:manual id="source-adempiere.a_depreciation_forecast" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_DEPRECIATION_FORECAST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `A_END_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `DATEDOC` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 6 | `POSTINGTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 7 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `PROCESSED` | `CHAR(1)` | null |  |  |  |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 12 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `A_START_ASSET_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 14 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `A_DEPRECIATION_FORECAST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_END_ASSET_ID → A_ASSET_ID | AENDASSET_ADEPRECIATIONFORECAS |
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_START_ASSET_ID → A_ASSET_ID | ASTARTASSET_ADEPRECIATIONFOREC |

```mermaid
erDiagram
  ADEMPIERE_A_DEPRECIATION_FORECAST {
    NUMBER A_DEPRECIATION_FORECAST_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER A_END_ASSET_ID FK
    DATE CREATED
    DATE DATEDOC
    CHAR POSTINGTYPE
    CHAR PROCESSING
    NUMBER UPDATEDBY
    DATE UPDATED
    CHAR PROCESSED
    CHAR ISACTIVE
    NUMBER CREATEDBY
    NUMBER A_START_ASSET_ID FK
    NUMBER AD_ORG_ID
    VARCHAR2 A_DEPRECIATION_FORECAST_UU
  }
  ADEMPIERE_A_ASSET {
    NUMBER A_ASSET_ID PK
    NUMBER A_ASSET_GROUP_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER M_INOUTLINE_ID FK
    NUMBER LEASE_BPARTNER_ID FK
    NUMBER A_PARENT_ASSET_ID FK
    NUMBER A_ASSET_CLASS_ID FK
    NUMBER A_ASSET_TYPE_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_A_DEPRECIATION_FORECAST }o--|| ADEMPIERE_A_ASSET : "A_END_ASSET_ID"
  ADEMPIERE_A_DEPRECIATION_FORECAST }o--|| ADEMPIERE_A_ASSET : "A_START_ASSET_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_DEPRECIATION_FORECAST` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_DEPRECIATION_FORECAST](../../target/silver/tables/adempiere__a_depreciation_forecast.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_DEPRECIATION_FORECAST_ID` | `ADEMPIERE__A_DEPRECIATION_FORECAST.A_DEPRECIATION_FORECAST_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_DEPRECIATION_FORECAST.AD_CLIENT_ID` |  |  |
| `A_END_ASSET_ID` | `ADEMPIERE__A_DEPRECIATION_FORECAST.A_END_ASSET_ID` |  |  |
| `CREATED` | `ADEMPIERE__A_DEPRECIATION_FORECAST.CREATED` |  |  |
| `DATEDOC` | `ADEMPIERE__A_DEPRECIATION_FORECAST.DATEDOC` |  |  |
| `POSTINGTYPE` | `ADEMPIERE__A_DEPRECIATION_FORECAST.POSTINGTYPE` |  |  |
| `PROCESSING` | `ADEMPIERE__A_DEPRECIATION_FORECAST.PROCESSING` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_DEPRECIATION_FORECAST.UPDATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_DEPRECIATION_FORECAST.UPDATED` |  |  |
| `PROCESSED` | `ADEMPIERE__A_DEPRECIATION_FORECAST.PROCESSED` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_DEPRECIATION_FORECAST.ISACTIVE` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_DEPRECIATION_FORECAST.CREATEDBY` |  |  |
| `A_START_ASSET_ID` | `ADEMPIERE__A_DEPRECIATION_FORECAST.A_START_ASSET_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_DEPRECIATION_FORECAST.AD_ORG_ID` |  |  |
| `A_DEPRECIATION_FORECAST_UU` | `ADEMPIERE__A_DEPRECIATION_FORECAST.A_DEPRECIATION_FORECAST_UU` |  |  |
