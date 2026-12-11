---
title: "ADEMPIERE.A_ASSET_CLASS"
order: 361
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fb5e10
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_CLASS

<!-- ekos:manual id="source-adempiere.a_asset_class" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_CLASS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `DESCRIPTION` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 10 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `A_LIFE_PERIOD_MIN` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `A_LIFE_PERIOD_MAX` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `A_VALUE_2004` | `VARCHAR2(40 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `A_LIFE_PERIOD_2004` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 16 | `MFX_GRUPA` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 17 | `MFX_SUBGRUPA` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 18 | `MFX_CLASA` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 19 | `MFX_SUBCLASA` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 20 | `A_ASSET_CLASS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_CLASS_ID → A_ASSET_CLASS_ID | AASSETCLASS_AASSET |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP](../../source/tables/adempiere.a_asset_group.md) | A_ASSET_CLASS_ID → A_ASSET_CLASS_ID | AASSETCLASS_AASSETGROUP |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_CLASS {
    NUMBER A_ASSET_CLASS_ID PK
    VARCHAR2 DESCRIPTION
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISACTIVE
    VARCHAR2 VALUE
    VARCHAR2 NAME
    NUMBER A_LIFE_PERIOD_MIN
    NUMBER A_LIFE_PERIOD_MAX
    VARCHAR2 A_VALUE_2004
    NUMBER A_LIFE_PERIOD_2004
    NUMBER MFX_GRUPA
    NUMBER MFX_SUBGRUPA
    NUMBER MFX_CLASA
    NUMBER MFX_SUBCLASA
    VARCHAR2 A_ASSET_CLASS_UU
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
  ADEMPIERE_A_ASSET_GROUP {
    NUMBER A_ASSET_GROUP_ID PK
    NUMBER A_ASSET_CLASS_ID FK
    NUMBER A_ASSET_TYPE_ID FK
  }
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET_CLASS : "A_ASSET_CLASS_ID"
  ADEMPIERE_A_ASSET }o--|| ADEMPIERE_A_ASSET_GROUP : "A_ASSET_GROUP_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_A_ASSET_GROUP }o--o| ADEMPIERE_A_ASSET_CLASS : "A_ASSET_CLASS_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_CLASS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_CLASS](../../target/silver/tables/adempiere__a_asset_class.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_CLASS_ID` | `ADEMPIERE__A_ASSET_CLASS.A_ASSET_CLASS_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_ASSET_CLASS.DESCRIPTION` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_CLASS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_CLASS.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_CLASS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_CLASS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_CLASS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_CLASS.UPDATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_CLASS.ISACTIVE` |  |  |
| `VALUE` | `ADEMPIERE__A_ASSET_CLASS.VALUE` |  |  |
| `NAME` | `ADEMPIERE__A_ASSET_CLASS.NAME` |  |  |
| `A_LIFE_PERIOD_MIN` | `ADEMPIERE__A_ASSET_CLASS.A_LIFE_PERIOD_MIN` |  |  |
| `A_LIFE_PERIOD_MAX` | `ADEMPIERE__A_ASSET_CLASS.A_LIFE_PERIOD_MAX` |  |  |
| `A_VALUE_2004` | `ADEMPIERE__A_ASSET_CLASS.A_VALUE_2004` |  |  |
| `A_LIFE_PERIOD_2004` | `ADEMPIERE__A_ASSET_CLASS.A_LIFE_PERIOD_2004` |  |  |
| `MFX_GRUPA` | `ADEMPIERE__A_ASSET_CLASS.MFX_GRUPA` |  |  |
| `MFX_SUBGRUPA` | `ADEMPIERE__A_ASSET_CLASS.MFX_SUBGRUPA` |  |  |
| `MFX_CLASA` | `ADEMPIERE__A_ASSET_CLASS.MFX_CLASA` |  |  |
| `MFX_SUBCLASA` | `ADEMPIERE__A_ASSET_CLASS.MFX_SUBCLASA` |  |  |
| `A_ASSET_CLASS_UU` | `ADEMPIERE__A_ASSET_CLASS.A_ASSET_CLASS_UU` |  |  |
