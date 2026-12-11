---
title: "ADEMPIERE.AD_COLUMN_ACCESS"
order: 125
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.920549
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_COLUMN_ACCESS

<!-- ekos:manual id="source-adempiere.ad_column_access" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 2 | `AD_COLUMN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_COLUMN.AD_COLUMN_ID](../../source/tables/adempiere.ad_column.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISREADONLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `ISEXCLUDE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `AD_TABLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 13 | `AD_COLUMN_ACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_COLUMN](../../source/tables/adempiere.ad_column.md) | AD_COLUMN_ID → AD_COLUMN_ID | ADCOLUMN_ADCOLUMNACCESS |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADCOLUMNACCESS |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADCOLUMNACCESS |

```mermaid
erDiagram
  ADEMPIERE_AD_COLUMN_ACCESS {
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_COLUMN_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISREADONLY
    CHAR ISEXCLUDE
    NUMBER AD_TABLE_ID FK
    VARCHAR2 AD_COLUMN_ACCESS_UU
  }
  ADEMPIERE_AD_COLUMN {
    NUMBER AD_COLUMN_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_CHART_ID FK
    NUMBER PA_DASHBOARDCONTENT_ID FK
    NUMBER AD_VAL_RULE_LOOKUP_ID FK
    NUMBER AD_INFOWINDOW_ID FK
    NUMBER FKCONSTRAINTMSG_ID FK
  }
  ADEMPIERE_AD_ROLE {
    NUMBER AD_ROLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER AD_TREE_MENU_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER AD_TREE_ORG_ID FK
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
  ADEMPIERE_AD_COLUMN_ACCESS }o--|| ADEMPIERE_AD_COLUMN : "AD_COLUMN_ID"
  ADEMPIERE_AD_COLUMN_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_COLUMN_ACCESS }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_COLUMN }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_COLUMN_ACCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_COLUMN_ACCESS](../../target/silver/tables/adempiere__ad_column_access.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ROLE_ID` | `ADEMPIERE__AD_COLUMN_ACCESS.AD_ROLE_ID` |  |  |
| `AD_COLUMN_ID` | `ADEMPIERE__AD_COLUMN_ACCESS.AD_COLUMN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_COLUMN_ACCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_COLUMN_ACCESS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_COLUMN_ACCESS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_COLUMN_ACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_COLUMN_ACCESS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_COLUMN_ACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_COLUMN_ACCESS.UPDATEDBY` |  |  |
| `ISREADONLY` | `ADEMPIERE__AD_COLUMN_ACCESS.ISREADONLY` |  |  |
| `ISEXCLUDE` | `ADEMPIERE__AD_COLUMN_ACCESS.ISEXCLUDE` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_COLUMN_ACCESS.AD_TABLE_ID` |  |  |
| `AD_COLUMN_ACCESS_UU` | `ADEMPIERE__AD_COLUMN_ACCESS.AD_COLUMN_ACCESS_UU` |  |  |
