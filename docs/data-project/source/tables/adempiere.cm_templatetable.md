---
title: "ADEMPIERE.CM_TEMPLATETABLE"
order: 440
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6cb5a5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_TEMPLATETABLE

<!-- ekos:manual id="source-adempiere.cm_templatetable" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_TEMPLATETABLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `CM_TEMPLATE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_TEMPLATE.CM_TEMPLATE_ID](../../source/tables/adempiere.cm_template.md) |  |  |  |
| 12 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 13 | `WHERECLAUSE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `OTHERCLAUSE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `CM_TEMPLATETABLE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_CMTEMPLATETABLE |
| → references | [ADEMPIERE.CM_TEMPLATE](../../source/tables/adempiere.cm_template.md) | CM_TEMPLATE_ID → CM_TEMPLATE_ID | CMTEMPLATE_CMTTABLE |
| ← referenced by | [ADEMPIERE.CM_CONTAINERTTABLE](../../source/tables/adempiere.cm_containerttable.md) | CM_TEMPLATETABLE_ID → CM_TEMPLATETABLE_ID | CMTTABLE_CMCONTAINERTABLE |
| ← referenced by | [ADEMPIERE.CM_CSTAGETTABLE](../../source/tables/adempiere.cm_cstagettable.md) | CM_TEMPLATETABLE_ID → CM_TEMPLATETABLE_ID | CMTTABLE_CMSTAGETTABLE |

```mermaid
erDiagram
  ADEMPIERE_CM_TEMPLATETABLE {
    NUMBER CM_TEMPLATETABLE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER CM_TEMPLATE_ID FK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 WHERECLAUSE
    VARCHAR2 OTHERCLAUSE
    VARCHAR2 CM_TEMPLATETABLE_UU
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
  ADEMPIERE_CM_TEMPLATE {
    NUMBER CM_TEMPLATE_ID PK
    NUMBER CM_WEBPROJECT_ID FK
  }
  ADEMPIERE_CM_CONTAINERTTABLE {
    NUMBER CM_CONTAINERTTABLE_ID PK
    NUMBER CM_CONTAINER_ID FK
    NUMBER CM_TEMPLATETABLE_ID FK
  }
  ADEMPIERE_CM_CSTAGETTABLE {
    NUMBER CM_CSTAGETTABLE_ID PK
    NUMBER CM_CSTAGE_ID FK
    NUMBER CM_TEMPLATETABLE_ID FK
  }
  ADEMPIERE_CM_TEMPLATETABLE }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
  ADEMPIERE_CM_TEMPLATETABLE }o--|| ADEMPIERE_CM_TEMPLATE : "CM_TEMPLATE_ID"
  ADEMPIERE_CM_CONTAINERTTABLE }o--|| ADEMPIERE_CM_TEMPLATETABLE : "CM_TEMPLATETABLE_ID"
  ADEMPIERE_CM_CSTAGETTABLE }o--|| ADEMPIERE_CM_TEMPLATETABLE : "CM_TEMPLATETABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_TEMPLATETABLE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_TEMPLATETABLE](../../target/silver/tables/adempiere__cm_templatetable.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_TEMPLATETABLE_ID` | `ADEMPIERE__CM_TEMPLATETABLE.CM_TEMPLATETABLE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_TEMPLATETABLE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_TEMPLATETABLE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_TEMPLATETABLE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_TEMPLATETABLE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_TEMPLATETABLE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_TEMPLATETABLE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_TEMPLATETABLE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_TEMPLATETABLE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_TEMPLATETABLE.DESCRIPTION` |  |  |
| `CM_TEMPLATE_ID` | `ADEMPIERE__CM_TEMPLATETABLE.CM_TEMPLATE_ID` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__CM_TEMPLATETABLE.AD_TABLE_ID` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__CM_TEMPLATETABLE.WHERECLAUSE` |  |  |
| `OTHERCLAUSE` | `ADEMPIERE__CM_TEMPLATETABLE.OTHERCLAUSE` |  |  |
| `CM_TEMPLATETABLE_UU` | `ADEMPIERE__CM_TEMPLATETABLE.CM_TEMPLATETABLE_UU` |  |  |
