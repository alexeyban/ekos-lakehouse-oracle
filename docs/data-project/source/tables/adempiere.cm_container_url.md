---
title: "ADEMPIERE.CM_CONTAINER_URL"
order: 428
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3ce92a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CONTAINER_URL

<!-- ekos:manual id="source-adempiere.cm_container_url" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CONTAINER_URL_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `CM_CONTAINER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_CONTAINER.CM_CONTAINER_ID](../../source/tables/adempiere.cm_container.md) |  |  |  |
| 10 | `CHECKED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 11 | `STATUS` | `CHAR(2)` | NOT NULL |  |  |  |  |  |  |
| 12 | `LAST_RESULT` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `CM_CONTAINER_URL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_CONTAINER](../../source/tables/adempiere.cm_container.md) | CM_CONTAINER_ID → CM_CONTAINER_ID | CMCONTAINER_CMCONTAINERURL |

```mermaid
erDiagram
  ADEMPIERE_CM_CONTAINER_URL {
    NUMBER CM_CONTAINER_URL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER CM_CONTAINER_ID FK
    DATE CHECKED
    CHAR STATUS
    VARCHAR2 LAST_RESULT
    VARCHAR2 CM_CONTAINER_URL_UU
  }
  ADEMPIERE_CM_CONTAINER {
    NUMBER CM_CONTAINER_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER CM_TEMPLATE_ID FK
    NUMBER CM_CONTAINERLINK_ID FK
  }
  ADEMPIERE_CM_CONTAINER_URL }o--|| ADEMPIERE_CM_CONTAINER : "CM_CONTAINER_ID"
  ADEMPIERE_CM_CONTAINER }o--o| ADEMPIERE_CM_CONTAINER : "CM_CONTAINERLINK_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CONTAINER_URL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CONTAINER_URL](../../target/silver/tables/adempiere__cm_container_url.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CONTAINER_URL_ID` | `ADEMPIERE__CM_CONTAINER_URL.CM_CONTAINER_URL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CONTAINER_URL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CONTAINER_URL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CONTAINER_URL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CONTAINER_URL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CONTAINER_URL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CONTAINER_URL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CONTAINER_URL.UPDATEDBY` |  |  |
| `CM_CONTAINER_ID` | `ADEMPIERE__CM_CONTAINER_URL.CM_CONTAINER_ID` |  |  |
| `CHECKED` | `ADEMPIERE__CM_CONTAINER_URL.CHECKED` |  |  |
| `STATUS` | `ADEMPIERE__CM_CONTAINER_URL.STATUS` |  |  |
| `LAST_RESULT` | `ADEMPIERE__CM_CONTAINER_URL.LAST_RESULT` |  |  |
| `CM_CONTAINER_URL_UU` | `ADEMPIERE__CM_CONTAINER_URL.CM_CONTAINER_URL_UU` |  |  |
