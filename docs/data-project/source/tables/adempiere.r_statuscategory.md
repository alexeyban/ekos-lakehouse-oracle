---
title: "ADEMPIERE.R_STATUSCATEGORY"
order: 909
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1e64e3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_STATUSCATEGORY

<!-- ekos:manual id="source-adempiere.r_statuscategory" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_STATUSCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `ISDEFAULT` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `R_STATUSCATEGORY_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.R_REQUESTTYPE](../../source/tables/adempiere.r_requesttype.md) | R_STATUSCATEGORY_ID → R_STATUSCATEGORY_ID | RSTATUSCATEGORY_RREQUESTTYPE |
| ← referenced by | [ADEMPIERE.R_STATUS](../../source/tables/adempiere.r_status.md) | R_STATUSCATEGORY_ID → R_STATUSCATEGORY_ID | RSTATUSCATEGORY_RSTATUS |

```mermaid
erDiagram
  ADEMPIERE_R_STATUSCATEGORY {
    NUMBER R_STATUSCATEGORY_ID PK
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
    CHAR ISDEFAULT
    VARCHAR2 R_STATUSCATEGORY_UU
  }
  ADEMPIERE_R_REQUESTTYPE {
    NUMBER R_REQUESTTYPE_ID PK
    NUMBER R_STATUSCATEGORY_ID FK
  }
  ADEMPIERE_R_STATUS {
    NUMBER R_STATUS_ID PK
    NUMBER NEXT_STATUS_ID FK
    NUMBER UPDATE_STATUS_ID FK
    NUMBER R_STATUSCATEGORY_ID FK
  }
  ADEMPIERE_R_REQUESTTYPE }o--|| ADEMPIERE_R_STATUSCATEGORY : "R_STATUSCATEGORY_ID"
  ADEMPIERE_R_STATUS }o--o| ADEMPIERE_R_STATUS : "NEXT_STATUS_ID"
  ADEMPIERE_R_STATUS }o--|| ADEMPIERE_R_STATUSCATEGORY : "R_STATUSCATEGORY_ID"
  ADEMPIERE_R_STATUS }o--o| ADEMPIERE_R_STATUS : "UPDATE_STATUS_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_STATUSCATEGORY` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (soft_delete_only) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_STATUSCATEGORY](../../target/silver/tables/adempiere__r_statuscategory.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_STATUSCATEGORY_ID` | `ADEMPIERE__R_STATUSCATEGORY.R_STATUSCATEGORY_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_STATUSCATEGORY.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_STATUSCATEGORY.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_STATUSCATEGORY.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_STATUSCATEGORY.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_STATUSCATEGORY.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_STATUSCATEGORY.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_STATUSCATEGORY.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__R_STATUSCATEGORY.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__R_STATUSCATEGORY.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__R_STATUSCATEGORY.HELP` |  |  |
| `ISDEFAULT` | `ADEMPIERE__R_STATUSCATEGORY.ISDEFAULT` |  |  |
| `R_STATUSCATEGORY_UU` | `ADEMPIERE__R_STATUSCATEGORY.R_STATUSCATEGORY_UU` |  |  |
