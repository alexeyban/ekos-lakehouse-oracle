---
title: "ADEMPIERE.C_SERVICELEVELLINE"
order: 611
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.71f44b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_SERVICELEVELLINE

<!-- ekos:manual id="source-adempiere.c_servicelevelline" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_SERVICELEVELLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `C_SERVICELEVEL_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_SERVICELEVEL.C_SERVICELEVEL_ID](../../source/tables/adempiere.c_servicelevel.md) |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `SERVICELEVELPROVIDED` | `NUMBER` | NOT NULL |  |  |  |  |  |  |
| 12 | `SERVICEDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 13 | `PROCESSED` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 14 | `C_SERVICELEVELLINE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_SERVICELEVEL](../../source/tables/adempiere.c_servicelevel.md) | C_SERVICELEVEL_ID → C_SERVICELEVEL_ID | CSERVICELEVEL_LINE |

```mermaid
erDiagram
  ADEMPIERE_C_SERVICELEVELLINE {
    NUMBER C_SERVICELEVELLINE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER C_SERVICELEVEL_ID FK
    VARCHAR2 DESCRIPTION
    NUMBER SERVICELEVELPROVIDED
    DATE SERVICEDATE
    CHAR PROCESSED
    VARCHAR2 C_SERVICELEVELLINE_UU
  }
  ADEMPIERE_C_SERVICELEVEL {
    NUMBER C_SERVICELEVEL_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_REVENUERECOGNITION_PLAN_ID FK
  }
  ADEMPIERE_C_SERVICELEVELLINE }o--|| ADEMPIERE_C_SERVICELEVEL : "C_SERVICELEVEL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_SERVICELEVELLINE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_SERVICELEVELLINE](../../target/silver/tables/adempiere__c_servicelevelline.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_SERVICELEVELLINE_ID` | `ADEMPIERE__C_SERVICELEVELLINE.C_SERVICELEVELLINE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_SERVICELEVELLINE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_SERVICELEVELLINE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_SERVICELEVELLINE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_SERVICELEVELLINE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_SERVICELEVELLINE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_SERVICELEVELLINE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_SERVICELEVELLINE.UPDATEDBY` |  |  |
| `C_SERVICELEVEL_ID` | `ADEMPIERE__C_SERVICELEVELLINE.C_SERVICELEVEL_ID` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_SERVICELEVELLINE.DESCRIPTION` |  |  |
| `SERVICELEVELPROVIDED` | `ADEMPIERE__C_SERVICELEVELLINE.SERVICELEVELPROVIDED` |  |  |
| `SERVICEDATE` | `ADEMPIERE__C_SERVICELEVELLINE.SERVICEDATE` |  |  |
| `PROCESSED` | `ADEMPIERE__C_SERVICELEVELLINE.PROCESSED` |  |  |
| `C_SERVICELEVELLINE_UU` | `ADEMPIERE__C_SERVICELEVELLINE.C_SERVICELEVELLINE_UU` |  |  |
