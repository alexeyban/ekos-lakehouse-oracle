---
title: "ADEMPIERE.AD_RECORD_ACCESS"
order: 226
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.13016e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_RECORD_ACCESS

<!-- ekos:manual id="source-adempiere.ad_record_access" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ROLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ROLE.AD_ROLE_ID](../../source/tables/adempiere.ad_role.md) |  |  |  |
| 2 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 3 | `RECORD_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `ISREADONLY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `ISEXCLUDE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ISDEPENDENTENTITIES` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `AD_RECORD_ACCESS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ROLE](../../source/tables/adempiere.ad_role.md) | AD_ROLE_ID → AD_ROLE_ID | ADROLE_ARDECORDACCESS |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADRECORDACCESS |

```mermaid
erDiagram
  ADEMPIERE_AD_RECORD_ACCESS {
    NUMBER AD_ROLE_ID PK,FK
    NUMBER AD_TABLE_ID PK,FK
    NUMBER RECORD_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISREADONLY
    CHAR ISEXCLUDE
    CHAR ISDEPENDENTENTITIES
    VARCHAR2 AD_RECORD_ACCESS_UU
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
  ADEMPIERE_AD_RECORD_ACCESS }o--|| ADEMPIERE_AD_ROLE : "AD_ROLE_ID"
  ADEMPIERE_AD_RECORD_ACCESS }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_RECORD_ACCESS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_RECORD_ACCESS](../../target/silver/tables/adempiere__ad_record_access.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ROLE_ID` | `ADEMPIERE__AD_RECORD_ACCESS.AD_ROLE_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_RECORD_ACCESS.AD_TABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__AD_RECORD_ACCESS.RECORD_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_RECORD_ACCESS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_RECORD_ACCESS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_RECORD_ACCESS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_RECORD_ACCESS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_RECORD_ACCESS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_RECORD_ACCESS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_RECORD_ACCESS.UPDATEDBY` |  |  |
| `ISREADONLY` | `ADEMPIERE__AD_RECORD_ACCESS.ISREADONLY` |  |  |
| `ISEXCLUDE` | `ADEMPIERE__AD_RECORD_ACCESS.ISEXCLUDE` |  |  |
| `ISDEPENDENTENTITIES` | `ADEMPIERE__AD_RECORD_ACCESS.ISDEPENDENTENTITIES` |  |  |
| `AD_RECORD_ACCESS_UU` | `ADEMPIERE__AD_RECORD_ACCESS.AD_RECORD_ACCESS_UU` |  |  |
