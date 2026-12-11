---
title: "ADEMPIERE.AD_TABLE_ACCESS"
order: 268
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0e88b7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TABLE_ACCESS

<!-- ekos:manual id="source-adempiere.ad_table_access" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 2 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 3 | `ACCESSTYPERULE` | `CHAR(1)` | NOT NULL | yes | PK |  |  |  |  |
| 4 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `ISREADONLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `ISCANREPORT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ISCANEXPORT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `ISEXCLUDE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `AD_TABLE_ACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ADTABLEACCESS |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADTABLEACCESS |
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | AD_DATAACCESSCLIENT |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | AD_DATAACCESSORG |

```mermaid
erDiagram
  ADEMPIERE_AD_TABLE_ACCESS {
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_TABLE_ID PK,FK
    CHAR ACCESSTYPERULE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    NUMBER UPDATEDBY
    DATE UPDATED
    CHAR ISREADONLY
    CHAR ISCANREPORT
    CHAR ISCANEXPORT
    CHAR ISEXCLUDE
    VARCHAR2 AD_TABLE_ACCESS_UU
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
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_TABLE_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_TABLE_ACCESS }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_TABLE_ACCESS }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TABLE_ACCESS }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_ROLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TABLE_ACCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_TABLE_ACCESS](../../target/silver/tables/adempiere__ad_table_access.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ROLE_ID` | `ADEMPIERE__AD_TABLE_ACCESS.AD_ROLE_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_TABLE_ACCESS.AD_TABLE_ID` |  |  |
| `ACCESSTYPERULE` | `ADEMPIERE__AD_TABLE_ACCESS.ACCESSTYPERULE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TABLE_ACCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TABLE_ACCESS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TABLE_ACCESS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_TABLE_ACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TABLE_ACCESS.CREATEDBY` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TABLE_ACCESS.UPDATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TABLE_ACCESS.UPDATED` |  |  |
| `ISREADONLY` | `ADEMPIERE__AD_TABLE_ACCESS.ISREADONLY` |  |  |
| `ISCANREPORT` | `ADEMPIERE__AD_TABLE_ACCESS.ISCANREPORT` |  |  |
| `ISCANEXPORT` | `ADEMPIERE__AD_TABLE_ACCESS.ISCANEXPORT` |  |  |
| `ISEXCLUDE` | `ADEMPIERE__AD_TABLE_ACCESS.ISEXCLUDE` |  |  |
| `AD_TABLE_ACCESS_UU` | `ADEMPIERE__AD_TABLE_ACCESS.AD_TABLE_ACCESS_UU` |  |  |
