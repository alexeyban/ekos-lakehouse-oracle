---
title: "ADEMPIERE.S_RESOURCEUNAVAILABLE"
order: 915
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.afba61
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.S_RESOURCEUNAVAILABLE

<!-- ekos:manual id="source-adempiere.s_resourceunavailable" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `S_RESOURCEUNAVAILABLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `S_RESOURCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.S_RESOURCE.S_RESOURCE_ID](../../source/tables/adempiere.s_resource.md) |  |  |  |
| 10 | `DATEFROM` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 11 | `DATETO` | `DATE` | null |  |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `S_RESOURCEUNAVAILABLE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.S_RESOURCE](../../source/tables/adempiere.s_resource.md) | S_RESOURCE_ID → S_RESOURCE_ID | SRESOURCE_SRESUNAVAILABLE |

```mermaid
erDiagram
  ADEMPIERE_S_RESOURCEUNAVAILABLE {
    NUMBER S_RESOURCEUNAVAILABLE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER S_RESOURCE_ID FK
    DATE DATEFROM
    DATE DATETO
    VARCHAR2 DESCRIPTION
    VARCHAR2 S_RESOURCEUNAVAILABLE_UU
  }
  ADEMPIERE_S_RESOURCE {
    NUMBER S_RESOURCE_ID PK
    NUMBER S_RESOURCETYPE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_S_RESOURCEUNAVAILABLE }o--|| ADEMPIERE_S_RESOURCE : "S_RESOURCE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.S_RESOURCEUNAVAILABLE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__S_RESOURCEUNAVAILABLE](../../target/silver/tables/adempiere__s_resourceunavailable.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `S_RESOURCEUNAVAILABLE_ID` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.S_RESOURCEUNAVAILABLE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.UPDATEDBY` |  |  |
| `S_RESOURCE_ID` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.S_RESOURCE_ID` |  |  |
| `DATEFROM` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.DATEFROM` |  |  |
| `DATETO` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.DATETO` |  |  |
| `DESCRIPTION` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.DESCRIPTION` |  |  |
| `S_RESOURCEUNAVAILABLE_UU` | `ADEMPIERE__S_RESOURCEUNAVAILABLE.S_RESOURCEUNAVAILABLE_UU` |  |  |
