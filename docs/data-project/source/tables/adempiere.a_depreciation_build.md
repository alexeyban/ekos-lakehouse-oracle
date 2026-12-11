---
title: "ADEMPIERE.A_DEPRECIATION_BUILD"
order: 383
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6352ab
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_DEPRECIATION_BUILD

<!-- ekos:manual id="source-adempiere.a_depreciation_build" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_DEPRECIATION_BUILD_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 3 | `A_END_ASSET_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 4 | `C_PERIOD_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_PERIOD.C_PERIOD_ID](../../source/tables/adempiere.c_period.md) |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 6 | `DATEDOC` | `DATE` | null | yes |  |  |  |  |  |
| 7 | `PERIODNO` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 8 | `PROCESSED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 11 | `PROCESSING` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 12 | `POSTINGTYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 13 | `ISACTIVE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 14 | `DATEACCT` | `DATE` | null | yes |  |  |  |  |  |
| 15 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 16 | `A_START_ASSET_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 17 | `AD_ORG_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 18 | `A_DEPRECIATION_BUILD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_END_ASSET_ID → A_ASSET_ID | AENDASSET_ADEPRECIATIONBUILD |
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_START_ASSET_ID → A_ASSET_ID | ASTARTASSET_ADEPRECIATIONBUILD |
| → references | [ADEMPIERE.C_PERIOD](../../source/tables/adempiere.c_period.md) | C_PERIOD_ID → C_PERIOD_ID | CPERIOD_ADEPRECIATIONBUILD |

```mermaid
erDiagram
  ADEMPIERE_A_DEPRECIATION_BUILD {
    NUMBER A_DEPRECIATION_BUILD_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER A_END_ASSET_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER CREATEDBY
    DATE DATEDOC
    NUMBER PERIODNO
    CHAR PROCESSED
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR PROCESSING
    CHAR POSTINGTYPE
    CHAR ISACTIVE
    DATE DATEACCT
    DATE CREATED
    NUMBER A_START_ASSET_ID FK
    NUMBER AD_ORG_ID
    VARCHAR2 A_DEPRECIATION_BUILD_UU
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
  ADEMPIERE_C_PERIOD {
    NUMBER C_PERIOD_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_YEAR_ID FK
  }
  ADEMPIERE_A_DEPRECIATION_BUILD }o--o| ADEMPIERE_A_ASSET : "A_END_ASSET_ID"
  ADEMPIERE_A_DEPRECIATION_BUILD }o--o| ADEMPIERE_A_ASSET : "A_START_ASSET_ID"
  ADEMPIERE_A_DEPRECIATION_BUILD }o--o| ADEMPIERE_C_PERIOD : "C_PERIOD_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_DEPRECIATION_BUILD` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_DEPRECIATION_BUILD](../../target/silver/tables/adempiere__a_depreciation_build.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_DEPRECIATION_BUILD_ID` | `ADEMPIERE__A_DEPRECIATION_BUILD.A_DEPRECIATION_BUILD_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_DEPRECIATION_BUILD.AD_CLIENT_ID` |  |  |
| `A_END_ASSET_ID` | `ADEMPIERE__A_DEPRECIATION_BUILD.A_END_ASSET_ID` |  |  |
| `C_PERIOD_ID` | `ADEMPIERE__A_DEPRECIATION_BUILD.C_PERIOD_ID` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_DEPRECIATION_BUILD.CREATEDBY` |  |  |
| `DATEDOC` | `ADEMPIERE__A_DEPRECIATION_BUILD.DATEDOC` |  |  |
| `PERIODNO` | `ADEMPIERE__A_DEPRECIATION_BUILD.PERIODNO` |  |  |
| `PROCESSED` | `ADEMPIERE__A_DEPRECIATION_BUILD.PROCESSED` |  |  |
| `UPDATED` | `ADEMPIERE__A_DEPRECIATION_BUILD.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_DEPRECIATION_BUILD.UPDATEDBY` |  |  |
| `PROCESSING` | `ADEMPIERE__A_DEPRECIATION_BUILD.PROCESSING` |  |  |
| `POSTINGTYPE` | `ADEMPIERE__A_DEPRECIATION_BUILD.POSTINGTYPE` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_DEPRECIATION_BUILD.ISACTIVE` |  |  |
| `DATEACCT` | `ADEMPIERE__A_DEPRECIATION_BUILD.DATEACCT` |  |  |
| `CREATED` | `ADEMPIERE__A_DEPRECIATION_BUILD.CREATED` |  |  |
| `A_START_ASSET_ID` | `ADEMPIERE__A_DEPRECIATION_BUILD.A_START_ASSET_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_DEPRECIATION_BUILD.AD_ORG_ID` |  |  |
| `A_DEPRECIATION_BUILD_UU` | `ADEMPIERE__A_DEPRECIATION_BUILD.A_DEPRECIATION_BUILD_UU` |  |  |
