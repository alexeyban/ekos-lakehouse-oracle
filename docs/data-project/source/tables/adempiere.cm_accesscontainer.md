---
title: "ADEMPIERE.CM_ACCESSCONTAINER"
order: 408
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.acd3e3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_ACCESSCONTAINER

<!-- ekos:manual id="source-adempiere.cm_accesscontainer" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_ACCESSPROFILE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.CM_ACCESSPROFILE.CM_ACCESSPROFILE_ID](../../source/tables/adempiere.cm_accessprofile.md) |  |  |  |
| 2 | `CM_CONTAINER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.CM_CONTAINER.CM_CONTAINER_ID](../../source/tables/adempiere.cm_container.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `CM_ACCESSCONTAINER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_ACCESSPROFILE](../../source/tables/adempiere.cm_accessprofile.md) | CM_ACCESSPROFILE_ID → CM_ACCESSPROFILE_ID | CMACCESSPROFILE_CMACCCONTAINER |
| → references | [ADEMPIERE.CM_CONTAINER](../../source/tables/adempiere.cm_container.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMACCESSCONTAINER |

```mermaid
erDiagram
  ADEMPIERE_CM_ACCESSCONTAINER {
    NUMBER CM_ACCESSPROFILE_ID PK,FK
    NUMBER CM_CONTAINER_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 CM_ACCESSCONTAINER_UU
  }
  ADEMPIERE_CM_ACCESSPROFILE {
    NUMBER CM_ACCESSPROFILE_ID PK
  }
  ADEMPIERE_CM_CONTAINER {
    NUMBER CM_CONTAINER_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER CM_CONTAINERLINK_ID FK
  }
  ADEMPIERE_CM_ACCESSCONTAINER }o--|| ADEMPIERE_CM_ACCESSPROFILE : "CM_ACCESSPROFILE_ID"
  ADEMPIERE_CM_ACCESSCONTAINER }o--|| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINERLINK_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_ACCESSCONTAINER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_ACCESSCONTAINER](../../target/silver/tables/adempiere__cm_accesscontainer.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_ACCESSPROFILE_ID` | `ADEMPIERE__CM_ACCESSCONTAINER.CM_ACCESSPROFILE_ID` |  |  |
| `CM_CONTAINER_ID` | `ADEMPIERE__CM_ACCESSCONTAINER.CM_CONTAINER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_ACCESSCONTAINER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_ACCESSCONTAINER.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_ACCESSCONTAINER.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_ACCESSCONTAINER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_ACCESSCONTAINER.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_ACCESSCONTAINER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_ACCESSCONTAINER.UPDATEDBY` |  |  |
| `CM_ACCESSCONTAINER_UU` | `ADEMPIERE__CM_ACCESSCONTAINER.CM_ACCESSCONTAINER_UU` |  |  |
