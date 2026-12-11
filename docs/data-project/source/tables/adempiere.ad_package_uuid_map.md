---
title: "ADEMPIERE.AD_PACKAGE_UUID_MAP"
order: 194
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b90936
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PACKAGE_UUID_MAP

<!-- ekos:manual id="source-adempiere.ad_package_uuid_map" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_PACKAGE_UUID_MAP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `AD_PACKAGE_UUID_MAP_UU` | `VARCHAR2(36 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 5 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `SOURCE_UUID` | `VARCHAR2(36 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `TARGET_UUID` | `VARCHAR2(36 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADPACKAGEUUIDMAP |

```mermaid
erDiagram
  ADEMPIERE_AD_PACKAGE_UUID_MAP {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_PACKAGE_UUID_MAP_ID PK
    VARCHAR2 AD_PACKAGE_UUID_MAP_UU
    NUMBER AD_TABLE_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    VARCHAR2 SOURCE_UUID
    VARCHAR2 TARGET_UUID
    DATE UPDATED
    NUMBER UPDATEDBY
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_AD_PACKAGE_UUID_MAP }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PACKAGE_UUID_MAP` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_PACKAGE_UUID_MAP](../../target/silver/tables/adempiere__ad_package_uuid_map.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.AD_ORG_ID` |  |  |
| `AD_PACKAGE_UUID_MAP_ID` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.AD_PACKAGE_UUID_MAP_ID` |  |  |
| `AD_PACKAGE_UUID_MAP_UU` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.AD_PACKAGE_UUID_MAP_UU` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.AD_TABLE_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.ISACTIVE` |  |  |
| `SOURCE_UUID` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.SOURCE_UUID` |  |  |
| `TARGET_UUID` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.TARGET_UUID` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PACKAGE_UUID_MAP.UPDATEDBY` |  |  |
