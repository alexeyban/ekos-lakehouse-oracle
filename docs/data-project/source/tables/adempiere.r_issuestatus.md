---
title: "ADEMPIERE.R_ISSUESTATUS"
order: 893
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.592095
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_ISSUESTATUS

<!-- ekos:manual id="source-adempiere.r_issuestatus" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_ISSUESTATUS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `R_ISSUESTATUS_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.R_ISSUEKNOWN](../../source/tables/adempiere.r_issueknown.md) | R_ISSUESTATUS_ID → R_ISSUESTATUS_ID | RISSUESTATUS_RISSUEKNOWN |

```mermaid
erDiagram
  ADEMPIERE_R_ISSUESTATUS {
    NUMBER R_ISSUESTATUS_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 R_ISSUESTATUS_UU
  }
  ADEMPIERE_R_ISSUEKNOWN {
    NUMBER R_ISSUEKNOWN_ID PK
    NUMBER R_ISSUESTATUS_ID FK
    NUMBER R_REQUEST_ID FK
    NUMBER R_ISSUERECOMMENDATION_ID FK
  }
  ADEMPIERE_R_ISSUEKNOWN }o--o| ADEMPIERE_R_ISSUESTATUS : "R_ISSUESTATUS_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_ISSUESTATUS` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_ISSUESTATUS](../../target/silver/tables/adempiere__r_issuestatus.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_ISSUESTATUS_ID` | `ADEMPIERE__R_ISSUESTATUS.R_ISSUESTATUS_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_ISSUESTATUS.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_ISSUESTATUS.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_ISSUESTATUS.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_ISSUESTATUS.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_ISSUESTATUS.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_ISSUESTATUS.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_ISSUESTATUS.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__R_ISSUESTATUS.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__R_ISSUESTATUS.DESCRIPTION` |  |  |
| `R_ISSUESTATUS_UU` | `ADEMPIERE__R_ISSUESTATUS.R_ISSUESTATUS_UU` |  |  |
