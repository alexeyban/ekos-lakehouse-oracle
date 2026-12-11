---
title: "ADEMPIERE.CM_CONTAINER_ELEMENT"
order: 425
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e219c0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CONTAINER_ELEMENT

<!-- ekos:manual id="source-adempiere.cm_container_element" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CONTAINER_ELEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `CM_CONTAINER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_CONTAINER.CM_CONTAINER_ID](../../source/tables/adempiere.cm_container.md) |  |  |  |
| 13 | `CONTENTHTML` | `CLOB` | null |  |  |  |  |  |  |
| 14 | `ISVALID` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `CM_CONTAINER_ELEMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_CONTAINER](../../source/tables/adempiere.cm_container.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMCONTAINERELEMENT |
| ← referenced by | [ADEMPIERE.CM_CONTAINER_ELEMENT_TRL](../../source/tables/adempiere.cm_container_element_trl.md) | CM_CONTAINER_ELEMENT_ID → CM_CONTAINER_ELEMENT_ID | CMCONTAINERELEMENT_CMCETRL |

```mermaid
erDiagram
  ADEMPIERE_CM_CONTAINER_ELEMENT {
    NUMBER CM_CONTAINER_ELEMENT_ID PK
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
    NUMBER CM_CONTAINER_ID FK
    CLOB CONTENTHTML
    CHAR ISVALID
    VARCHAR2 CM_CONTAINER_ELEMENT_UU
  }
  ADEMPIERE_CM_CONTAINER {
    NUMBER CM_CONTAINER_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER CM_CONTAINERLINK_ID FK
  }
  ADEMPIERE_CM_CONTAINER_ELEMENT_TRL {
    NUMBER CM_CONTAINER_ELEMENT_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
  }
  ADEMPIERE_CM_CONTAINER_ELEMENT }o--|| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINERLINK_ID"
  ADEMPIERE_CM_CONTAINER_ELEMENT_TRL }o--|| ADEMPIERE_CM_CONTAINER_ELEMENT : "CM_CONTAINER_ELEMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CONTAINER_ELEMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CONTAINER_ELEMENT](../../target/silver/tables/adempiere__cm_container_element.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CONTAINER_ELEMENT_ID` | `ADEMPIERE__CM_CONTAINER_ELEMENT.CM_CONTAINER_ELEMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CONTAINER_ELEMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CONTAINER_ELEMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CONTAINER_ELEMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CONTAINER_ELEMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CONTAINER_ELEMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CONTAINER_ELEMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CONTAINER_ELEMENT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_CONTAINER_ELEMENT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_CONTAINER_ELEMENT.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_CONTAINER_ELEMENT.HELP` |  |  |
| `CM_CONTAINER_ID` | `ADEMPIERE__CM_CONTAINER_ELEMENT.CM_CONTAINER_ID` |  |  |
| `CONTENTHTML` | `ADEMPIERE__CM_CONTAINER_ELEMENT.CONTENTHTML` |  |  |
| `ISVALID` | `ADEMPIERE__CM_CONTAINER_ELEMENT.ISVALID` |  |  |
| `CM_CONTAINER_ELEMENT_UU` | `ADEMPIERE__CM_CONTAINER_ELEMENT.CM_CONTAINER_ELEMENT_UU` |  |  |
