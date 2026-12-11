---
title: "ADEMPIERE.CM_CONTAINERTTABLE"
order: 424
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ff6a94
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CONTAINERTTABLE

<!-- ekos:manual id="source-adempiere.cm_containerttable" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CONTAINERTTABLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `CM_CONTAINER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_CONTAINER.CM_CONTAINER_ID](../../source/tables/adempiere.cm_container.md) |  |  |  |
| 12 | `CM_TEMPLATETABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_TEMPLATETABLE.CM_TEMPLATETABLE_ID](../../source/tables/adempiere.cm_templatetable.md) |  |  |  |
| 13 | `RECORD_ID` | `NUMBER(10,0)` | null |  |  |  |  |  |  |
| 14 | `WHERECLAUSE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `OTHERCLAUSE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `CM_CONTAINERTTABLE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_CONTAINER](../../source/tables/adempiere.cm_container.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMCONTAINERTTABLE |
| → references | [ADEMPIERE.CM_TEMPLATETABLE](../../source/tables/adempiere.cm_templatetable.md) | CM_TEMPLATETABLE_ID → CM_TEMPLATETABLE_ID | CMTTABLE_CMCONTAINERTABLE |

```mermaid
erDiagram
  ADEMPIERE_CM_CONTAINERTTABLE {
    NUMBER CM_CONTAINERTTABLE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER CM_CONTAINER_ID FK
    NUMBER CM_TEMPLATETABLE_ID FK
    NUMBER RECORD_ID
    VARCHAR2 WHERECLAUSE
    VARCHAR2 OTHERCLAUSE
    VARCHAR2 CM_CONTAINERTTABLE_UU
  }
  ADEMPIERE_CM_CONTAINER {
    NUMBER CM_CONTAINER_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER CM_CONTAINERLINK_ID FK
  }
  ADEMPIERE_CM_TEMPLATETABLE {
    NUMBER CM_TEMPLATETABLE_ID PK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_CM_CONTAINERTTABLE }o--|| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_CONTAINERTTABLE }o--|| ADEMPIERE_CM_TEMPLATETABLE : "CM_TEMPLATETABLE_ID"
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINERLINK_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CONTAINERTTABLE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CONTAINERTTABLE](../../target/silver/tables/adempiere__cm_containerttable.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CONTAINERTTABLE_ID` | `ADEMPIERE__CM_CONTAINERTTABLE.CM_CONTAINERTTABLE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CONTAINERTTABLE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CONTAINERTTABLE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CONTAINERTTABLE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CONTAINERTTABLE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CONTAINERTTABLE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CONTAINERTTABLE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CONTAINERTTABLE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_CONTAINERTTABLE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_CONTAINERTTABLE.DESCRIPTION` |  |  |
| `CM_CONTAINER_ID` | `ADEMPIERE__CM_CONTAINERTTABLE.CM_CONTAINER_ID` |  |  |
| `CM_TEMPLATETABLE_ID` | `ADEMPIERE__CM_CONTAINERTTABLE.CM_TEMPLATETABLE_ID` |  |  |
| `RECORD_ID` | `ADEMPIERE__CM_CONTAINERTTABLE.RECORD_ID` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__CM_CONTAINERTTABLE.WHERECLAUSE` |  |  |
| `OTHERCLAUSE` | `ADEMPIERE__CM_CONTAINERTTABLE.OTHERCLAUSE` |  |  |
| `CM_CONTAINERTTABLE_UU` | `ADEMPIERE__CM_CONTAINERTTABLE.CM_CONTAINERTTABLE_UU` |  |  |
