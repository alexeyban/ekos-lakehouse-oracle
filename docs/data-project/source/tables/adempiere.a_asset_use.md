---
title: "ADEMPIERE.A_ASSET_USE"
order: 381
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0a7fc7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_USE

<!-- ekos:manual id="source-adempiere.a_asset_use" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_USE_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `A_ASSET_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../source/tables/adempiere.a_asset.md) |  |  |  |
| 10 | `USEDATE` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `USEUNITS` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `A_ASSET_USE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_ID → A_ASSET_ID | AASSET_AASSETUSE |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_USE {
    NUMBER A_ASSET_USE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER A_ASSET_ID FK
    DATE USEDATE
    NUMBER USEUNITS
    VARCHAR2 DESCRIPTION
    VARCHAR2 A_ASSET_USE_UU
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
  ADEMPIERE_A_ASSET_USE }o--|| ADEMPIERE_A_ASSET : "A_ASSET_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_USE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_USE](../../target/silver/tables/adempiere__a_asset_use.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_USE_ID` | `ADEMPIERE__A_ASSET_USE.A_ASSET_USE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_USE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_USE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_USE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_USE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_USE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_USE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_USE.UPDATEDBY` |  |  |
| `A_ASSET_ID` | `ADEMPIERE__A_ASSET_USE.A_ASSET_ID` |  |  |
| `USEDATE` | `ADEMPIERE__A_ASSET_USE.USEDATE` |  |  |
| `USEUNITS` | `ADEMPIERE__A_ASSET_USE.USEUNITS` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_ASSET_USE.DESCRIPTION` |  |  |
| `A_ASSET_USE_UU` | `ADEMPIERE__A_ASSET_USE.A_ASSET_USE_UU` |  |  |
