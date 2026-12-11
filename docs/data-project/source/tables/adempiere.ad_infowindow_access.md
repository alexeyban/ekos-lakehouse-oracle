---
title: "ADEMPIERE.AD_INFOWINDOW_ACCESS"
order: 160
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6d3fed
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_INFOWINDOW_ACCESS

<!-- ekos:manual id="source-adempiere.ad_infowindow_access" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_INFOWINDOW_ACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 3 | `AD_INFOWINDOW_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_INFOWINDOW.AD_INFOWINDOW_ID](../../source/tables/adempiere.ad_infowindow.md) |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_INFOWINDOW](../../source/tables/adempiere.ad_infowindow.md) | AD_INFOWINDOW_ID → AD_INFOWINDOW_ID | ADINFOWINDOW_ADINFOWINDOWACCES |
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADINFOWINDOWACCESS |

```mermaid
erDiagram
  ADEMPIERE_AD_INFOWINDOW_ACCESS {
    NUMBER AD_CLIENT_ID
    VARCHAR2 AD_INFOWINDOW_ACCESS_UU
    NUMBER AD_INFOWINDOW_ID PK,FK
    NUMBER AD_ORG_ID
    NUMBER AD_ROLE_ID PK,FK
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
  }
  ADEMPIERE_AD_INFOWINDOW {
    NUMBER AD_INFOWINDOW_ID PK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER PO_WINDOW_ID FK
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
  ADEMPIERE_AD_INFOWINDOW_ACCESS }o--|| ADEMPIERE_AD_INFOWINDOW : "AD_INFOWINDOW_ID"
  ADEMPIERE_AD_INFOWINDOW_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_INFOWINDOW_ACCESS` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 76 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_INFOWINDOW_ACCESS](../../target/silver/tables/adempiere__ad_infowindow_access.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_INFOWINDOW_ACCESS.AD_CLIENT_ID` |  |  |
| `AD_INFOWINDOW_ACCESS_UU` | `ADEMPIERE__AD_INFOWINDOW_ACCESS.AD_INFOWINDOW_ACCESS_UU` |  |  |
| `AD_INFOWINDOW_ID` | `ADEMPIERE__AD_INFOWINDOW_ACCESS.AD_INFOWINDOW_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_INFOWINDOW_ACCESS.AD_ORG_ID` |  |  |
| `AD_ROLE_ID` | `ADEMPIERE__AD_INFOWINDOW_ACCESS.AD_ROLE_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_INFOWINDOW_ACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_INFOWINDOW_ACCESS.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_INFOWINDOW_ACCESS.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_INFOWINDOW_ACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_INFOWINDOW_ACCESS.UPDATEDBY` |  |  |
