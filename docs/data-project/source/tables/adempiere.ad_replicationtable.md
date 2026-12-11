---
title: "ADEMPIERE.AD_REPLICATIONTABLE"
order: 237
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7b4c87
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_REPLICATIONTABLE

<!-- ekos:manual id="source-adempiere.ad_replicationtable" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_REPLICATIONTABLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `AD_REPLICATIONSTRATEGY_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_REPLICATIONSTRATEGY.AD_REPLICATIONSTRATEGY_ID](../../source/tables/adempiere.ad_replicationstrategy.md) |  |  |  |
| 10 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 11 | `REPLICATIONTYPE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `AD_REPLICATIONTABLE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_REPLICATIONSTRATEGY](../../source/tables/adempiere.ad_replicationstrategy.md) | AD_REPLICATIONSTRATEGY_ID → AD_REPLICATIONSTRATEGY_ID | ADREPSTRATEGY_ADREPTABLE |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADREPLICATIONTABLE |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADREPLICATIONTABLE |

```mermaid
erDiagram
  ADEMPIERE_AD_REPLICATIONTABLE {
    NUMBER AD_REPLICATIONTABLE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_TABLE_ID FK
    CHAR REPLICATIONTYPE
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 DESCRIPTION
    VARCHAR2 AD_REPLICATIONTABLE_UU
  }
  ADEMPIERE_AD_REPLICATIONSTRATEGY {
    NUMBER AD_REPLICATIONSTRATEGY_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER EXP_PROCESSOR_ID FK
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
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_REPLICATIONTABLE }o--|| ADEMPIERE_AD_REPLICATIONSTRATEGY : "AD_REPLICATIONSTRATEGY_ID"
  ADEMPIERE_AD_REPLICATIONTABLE }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_REPLICATIONTABLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_REPLICATIONSTRATEGY }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_REPLICATIONTABLE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_REPLICATIONTABLE](../../target/silver/tables/adempiere__ad_replicationtable.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_REPLICATIONTABLE_ID` | `ADEMPIERE__AD_REPLICATIONTABLE.AD_REPLICATIONTABLE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_REPLICATIONTABLE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_REPLICATIONTABLE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_REPLICATIONTABLE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_REPLICATIONTABLE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_REPLICATIONTABLE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_REPLICATIONTABLE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_REPLICATIONTABLE.UPDATEDBY` |  |  |
| `AD_REPLICATIONSTRATEGY_ID` | `ADEMPIERE__AD_REPLICATIONTABLE.AD_REPLICATIONSTRATEGY_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_REPLICATIONTABLE.AD_TABLE_ID` |  |  |
| `REPLICATIONTYPE` | `ADEMPIERE__AD_REPLICATIONTABLE.REPLICATIONTYPE` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_REPLICATIONTABLE.ENTITYTYPE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_REPLICATIONTABLE.DESCRIPTION` |  |  |
| `AD_REPLICATIONTABLE_UU` | `ADEMPIERE__AD_REPLICATIONTABLE.AD_REPLICATIONTABLE_UU` |  |  |
