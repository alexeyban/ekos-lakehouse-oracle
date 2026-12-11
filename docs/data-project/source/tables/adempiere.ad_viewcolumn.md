---
title: "ADEMPIERE.AD_VIEWCOLUMN"
order: 315
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.44d3b5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_VIEWCOLUMN

<!-- ekos:manual id="source-adempiere.ad_viewcolumn" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_VIEWCOLUMN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `AD_VIEWCOLUMN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `AD_VIEWCOMPONENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_VIEWCOMPONENT.AD_VIEWCOMPONENT_ID](../../source/tables/adempiere.ad_viewcomponent.md) |  |  |  |
| 6 | `COLUMNNAME` | `VARCHAR2(63 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DBDATATYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 16 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 17 | `COLUMNSQL` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_VIEWCOMPONENT](../../source/tables/adempiere.ad_viewcomponent.md) | AD_VIEWCOMPONENT_ID → AD_VIEWCOMPONENT_ID | ADVIEWCOMPONENT_ADVIEWCOLUMN |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADVIEWCOLUMN |

```mermaid
erDiagram
  ADEMPIERE_AD_VIEWCOLUMN {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_VIEWCOLUMN_ID PK
    VARCHAR2 AD_VIEWCOLUMN_UU
    NUMBER AD_VIEWCOMPONENT_ID FK
    VARCHAR2 COLUMNNAME
    DATE CREATED
    NUMBER CREATEDBY
    CHAR DBDATATYPE
    VARCHAR2 DESCRIPTION
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 HELP
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER SEQNO
    VARCHAR2 COLUMNSQL
  }
  ADEMPIERE_AD_VIEWCOMPONENT {
    NUMBER AD_TABLE_ID FK
    NUMBER AD_VIEWCOMPONENT_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER REFERENCED_TABLE_ID FK
  }
  ADEMPIERE_AD_ENTITYTYPE {
    VARCHAR2 ENTITYTYPE PK
  }
  ADEMPIERE_AD_VIEWCOLUMN }o--|| ADEMPIERE_AD_VIEWCOMPONENT : "AD_VIEWCOMPONENT_ID"
  ADEMPIERE_AD_VIEWCOLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_VIEWCOMPONENT }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_VIEWCOLUMN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_VIEWCOLUMN](../../target/silver/tables/adempiere__ad_viewcolumn.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_VIEWCOLUMN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_VIEWCOLUMN.AD_ORG_ID` |  |  |
| `AD_VIEWCOLUMN_ID` | `ADEMPIERE__AD_VIEWCOLUMN.AD_VIEWCOLUMN_ID` |  |  |
| `AD_VIEWCOLUMN_UU` | `ADEMPIERE__AD_VIEWCOLUMN.AD_VIEWCOLUMN_UU` |  |  |
| `AD_VIEWCOMPONENT_ID` | `ADEMPIERE__AD_VIEWCOLUMN.AD_VIEWCOMPONENT_ID` |  |  |
| `COLUMNNAME` | `ADEMPIERE__AD_VIEWCOLUMN.COLUMNNAME` |  |  |
| `CREATED` | `ADEMPIERE__AD_VIEWCOLUMN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_VIEWCOLUMN.CREATEDBY` |  |  |
| `DBDATATYPE` | `ADEMPIERE__AD_VIEWCOLUMN.DBDATATYPE` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_VIEWCOLUMN.DESCRIPTION` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_VIEWCOLUMN.ENTITYTYPE` |  |  |
| `HELP` | `ADEMPIERE__AD_VIEWCOLUMN.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_VIEWCOLUMN.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__AD_VIEWCOLUMN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_VIEWCOLUMN.UPDATEDBY` |  |  |
| `SEQNO` | `ADEMPIERE__AD_VIEWCOLUMN.SEQNO` |  |  |
| `COLUMNSQL` | `ADEMPIERE__AD_VIEWCOLUMN.COLUMNSQL` |  |  |
