---
title: "ADEMPIERE.AD_VIEWCOMPONENT"
order: 316
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3fc214
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_VIEWCOMPONENT

<!-- ekos:manual id="source-adempiere.ad_viewcomponent" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 4 | `AD_VIEWCOMPONENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 5 | `AD_VIEWCOMPONENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `ENTITYTYPE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  | [ADEMPIERE.AD_ENTITYTYPE.ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) |  |  |  |
| 10 | `FROMCLAUSE` | `VARCHAR2(4000 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `NAME` | `VARCHAR2(50 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `OTHERCLAUSE` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `REFERENCED_TABLE_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 16 | `SEQNO` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 17 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 18 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 19 | `WHERECLAUSE` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `ISUNIONALL` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `ISDISTINCT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADVIEWCOMPONENT |
| → references | [ADEMPIERE.AD_ENTITYTYPE](../../source/tables/adempiere.ad_entitytype.md) | ENTITYTYPE → ENTITYTYPE | ENTITYT_ADVIEWCOMPONENT |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | REFERENCED_TABLE_ID → AD_TABLE_ID | REFERENCEDTABLE_ADVIEWCOMPONEN |
| ← referenced by | [ADEMPIERE.AD_VIEWCOLUMN](../../source/tables/adempiere.ad_viewcolumn.md) | AD_VIEWCOMPONENT_ID → AD_VIEWCOMPONENT_ID | ADVIEWCOMPONENT_ADVIEWCOLUMN |

```mermaid
erDiagram
  ADEMPIERE_AD_VIEWCOMPONENT {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER AD_TABLE_ID FK
    NUMBER AD_VIEWCOMPONENT_ID PK
    VARCHAR2 AD_VIEWCOMPONENT_UU
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 ENTITYTYPE FK
    VARCHAR2 FROMCLAUSE
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 OTHERCLAUSE
    NUMBER REFERENCED_TABLE_ID FK
    NUMBER SEQNO
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 WHERECLAUSE
    CHAR ISUNIONALL
    CHAR ISDISTINCT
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
  ADEMPIERE_AD_VIEWCOLUMN {
    NUMBER AD_VIEWCOLUMN_ID PK
    NUMBER AD_VIEWCOMPONENT_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_VIEWCOMPONENT }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_AD_VIEWCOMPONENT }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_VIEWCOMPONENT }o--o| ADEMPIERE_AD_TABLE : "REFERENCED_TABLE_ID"
  ADEMPIERE_AD_TABLE }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
  ADEMPIERE_AD_VIEWCOLUMN }o--|| ADEMPIERE_AD_VIEWCOMPONENT : "AD_VIEWCOMPONENT_ID"
  ADEMPIERE_AD_VIEWCOLUMN }o--|| ADEMPIERE_AD_ENTITYTYPE : "ENTITYTYPE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_VIEWCOMPONENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_VIEWCOMPONENT](../../target/silver/tables/adempiere__ad_viewcomponent.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_VIEWCOMPONENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_VIEWCOMPONENT.AD_ORG_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__AD_VIEWCOMPONENT.AD_TABLE_ID` |  |  |
| `AD_VIEWCOMPONENT_ID` | `ADEMPIERE__AD_VIEWCOMPONENT.AD_VIEWCOMPONENT_ID` |  |  |
| `AD_VIEWCOMPONENT_UU` | `ADEMPIERE__AD_VIEWCOMPONENT.AD_VIEWCOMPONENT_UU` |  |  |
| `CREATED` | `ADEMPIERE__AD_VIEWCOMPONENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_VIEWCOMPONENT.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_VIEWCOMPONENT.DESCRIPTION` |  |  |
| `ENTITYTYPE` | `ADEMPIERE__AD_VIEWCOMPONENT.ENTITYTYPE` |  |  |
| `FROMCLAUSE` | `ADEMPIERE__AD_VIEWCOMPONENT.FROMCLAUSE` |  |  |
| `HELP` | `ADEMPIERE__AD_VIEWCOMPONENT.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_VIEWCOMPONENT.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__AD_VIEWCOMPONENT.NAME` |  |  |
| `OTHERCLAUSE` | `ADEMPIERE__AD_VIEWCOMPONENT.OTHERCLAUSE` |  |  |
| `REFERENCED_TABLE_ID` | `ADEMPIERE__AD_VIEWCOMPONENT.REFERENCED_TABLE_ID` |  |  |
| `SEQNO` | `ADEMPIERE__AD_VIEWCOMPONENT.SEQNO` |  |  |
| `UPDATED` | `ADEMPIERE__AD_VIEWCOMPONENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_VIEWCOMPONENT.UPDATEDBY` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__AD_VIEWCOMPONENT.WHERECLAUSE` |  |  |
| `ISUNIONALL` | `ADEMPIERE__AD_VIEWCOMPONENT.ISUNIONALL` |  |  |
| `ISDISTINCT` | `ADEMPIERE__AD_VIEWCOMPONENT.ISDISTINCT` |  |  |
