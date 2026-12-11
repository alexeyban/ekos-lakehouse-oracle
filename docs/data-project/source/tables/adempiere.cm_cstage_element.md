---
title: "ADEMPIERE.CM_CSTAGE_ELEMENT"
order: 431
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.62973d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CSTAGE_ELEMENT

<!-- ekos:manual id="source-adempiere.cm_cstage_element" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CSTAGE_ELEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `CM_CSTAGE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_CSTAGE.CM_CSTAGE_ID](../../source/tables/adempiere.cm_cstage.md) |  |  |  |
| 13 | `CONTENTHTML` | `CLOB` | null |  |  |  |  |  |  |
| 14 | `ISVALID` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `CM_CSTAGE_ELEMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_CSTAGE](../../source/tables/adempiere.cm_cstage.md) | CM_CSTAGE_ID → CM_CSTAGE_ID | CMCSTAGE_CMCSTAGEELEMENT |
| ← referenced by | [ADEMPIERE.CM_CSTAGE_ELEMENT_TRL](../../source/tables/adempiere.cm_cstage_element_trl.md) | CM_CSTAGE_ELEMENT_ID → CM_CSTAGE_ELEMENT_ID | CMCSTAGEELEMENT_CMCSETRL |

```mermaid
erDiagram
  ADEMPIERE_CM_CSTAGE_ELEMENT {
    NUMBER CM_CSTAGE_ELEMENT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    NUMBER CM_CSTAGE_ID FK
    CLOB CONTENTHTML
    CHAR ISVALID
    VARCHAR2 CM_CSTAGE_ELEMENT_UU
  }
  ADEMPIERE_CM_CSTAGE {
    NUMBER CM_CSTAGE_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER CM_CSTAGELINK_ID FK
  }
  ADEMPIERE_CM_CSTAGE_ELEMENT_TRL {
    NUMBER CM_CSTAGE_ELEMENT_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_CM_CSTAGE_ELEMENT }o--|| ADEMPIERE_CM_CSTAGE : "CM_CSTAGE_ID"
  ADEMPIERE_CM_CSTAGE }o--o| ADEMPIERE_CM_CSTAGE : "CM_CSTAGELINK_ID"
  ADEMPIERE_CM_CSTAGE_ELEMENT_TRL }o--|| ADEMPIERE_CM_CSTAGE_ELEMENT : "CM_CSTAGE_ELEMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CSTAGE_ELEMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CSTAGE_ELEMENT](../../target/silver/tables/adempiere__cm_cstage_element.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CSTAGE_ELEMENT_ID` | `ADEMPIERE__CM_CSTAGE_ELEMENT.CM_CSTAGE_ELEMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CSTAGE_ELEMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CSTAGE_ELEMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CSTAGE_ELEMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CSTAGE_ELEMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CSTAGE_ELEMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CSTAGE_ELEMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CSTAGE_ELEMENT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_CSTAGE_ELEMENT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_CSTAGE_ELEMENT.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_CSTAGE_ELEMENT.HELP` |  |  |
| `CM_CSTAGE_ID` | `ADEMPIERE__CM_CSTAGE_ELEMENT.CM_CSTAGE_ID` |  |  |
| `CONTENTHTML` | `ADEMPIERE__CM_CSTAGE_ELEMENT.CONTENTHTML` |  |  |
| `ISVALID` | `ADEMPIERE__CM_CSTAGE_ELEMENT.ISVALID` |  |  |
| `CM_CSTAGE_ELEMENT_UU` | `ADEMPIERE__CM_CSTAGE_ELEMENT.CM_CSTAGE_ELEMENT_UU` |  |  |
