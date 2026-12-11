---
title: "ADEMPIERE.A_ASSET_TYPE"
order: 380
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bdbf40
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_ASSET_TYPE

<!-- ekos:manual id="source-adempiere.a_asset_type" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_ASSET_TYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `NAME` | `VARCHAR2(120 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 3 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `ISOWNED` | `VARCHAR2(2 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ISINPOSESSION` | `VARCHAR2(2 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ISDEPRECIABLE` | `VARCHAR2(2 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `A_ASSET_TYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.A_ASSET](../../source/tables/adempiere.a_asset.md) | A_ASSET_TYPE_ID → A_ASSET_TYPE_ID | AASSETTYPE_AASSET |
| ← referenced by | [ADEMPIERE.A_ASSET_GROUP](../../source/tables/adempiere.a_asset_group.md) | A_ASSET_TYPE_ID → A_ASSET_TYPE_ID | AASSETTYPE_AASSETGROUP |

```mermaid
erDiagram
  ADEMPIERE_A_ASSET_TYPE {
    NUMBER A_ASSET_TYPE_ID PK
    VARCHAR2 NAME
    VARCHAR2 VALUE
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 ISOWNED
    VARCHAR2 ISINPOSESSION
    VARCHAR2 ISDEPRECIABLE
    VARCHAR2 A_ASSET_TYPE_UU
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
  ADEMPIERE_A_ASSET }o--|| ADEMPIERE_A_ASSET_GROUP : "A_ASSET_GROUP_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET_TYPE : "A_ASSET_TYPE_ID"
  ADEMPIERE_A_ASSET }o--o| ADEMPIERE_A_ASSET : "A_PARENT_ASSET_ID"
  ADEMPIERE_A_ASSET_GROUP }o--o| ADEMPIERE_A_ASSET_TYPE : "A_ASSET_TYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_ASSET_TYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_ASSET_TYPE](../../target/silver/tables/adempiere__a_asset_type.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_ASSET_TYPE_ID` | `ADEMPIERE__A_ASSET_TYPE.A_ASSET_TYPE_ID` |  |  |
| `NAME` | `ADEMPIERE__A_ASSET_TYPE.NAME` |  |  |
| `VALUE` | `ADEMPIERE__A_ASSET_TYPE.VALUE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_ASSET_TYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_ASSET_TYPE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_ASSET_TYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__A_ASSET_TYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_ASSET_TYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_ASSET_TYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_ASSET_TYPE.UPDATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_ASSET_TYPE.DESCRIPTION` |  |  |
| `ISOWNED` | `ADEMPIERE__A_ASSET_TYPE.ISOWNED` |  |  |
| `ISINPOSESSION` | `ADEMPIERE__A_ASSET_TYPE.ISINPOSESSION` |  |  |
| `ISDEPRECIABLE` | `ADEMPIERE__A_ASSET_TYPE.ISDEPRECIABLE` |  |  |
| `A_ASSET_TYPE_UU` | `ADEMPIERE__A_ASSET_TYPE.A_ASSET_TYPE_UU` |  |  |
