---
title: "ADEMPIERE.R_ISSUESOURCE"
order: 892
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a5d5f5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_ISSUESOURCE

<!-- ekos:manual id="source-adempiere.r_issuesource" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_ISSUESOURCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `R_ISSUESYSTEM_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.R_ISSUESYSTEM.R_ISSUESYSTEM_ID](../../source/tables/adempiere.r_issuesystem.md) |  |  |  |
| 10 | `R_ISSUEPROJECT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.R_ISSUEPROJECT.R_ISSUEPROJECT_ID](../../source/tables/adempiere.r_issueproject.md) |  |  |  |
| 11 | `R_ISSUEUSER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.R_ISSUEUSER.R_ISSUEUSER_ID](../../source/tables/adempiere.r_issueuser.md) |  |  |  |
| 12 | `STATISTICSINFO` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 13 | `PROFILEINFO` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.R_ISSUEPROJECT](../../source/tables/adempiere.r_issueproject.md) | R_ISSUEPROJECT_ID → R_ISSUEPROJECT_ID | RISSUEPROJECT_RISSUESOURCE |
| → references | [ADEMPIERE.R_ISSUESYSTEM](../../source/tables/adempiere.r_issuesystem.md) | R_ISSUESYSTEM_ID → R_ISSUESYSTEM_ID | RISSUESYSTEM_RISSUESOURCE |
| → references | [ADEMPIERE.R_ISSUEUSER](../../source/tables/adempiere.r_issueuser.md) | R_ISSUEUSER_ID → R_ISSUEUSER_ID | RISSUEUSER_RISSUESOURCE |

```mermaid
erDiagram
  ADEMPIERE_R_ISSUESOURCE {
    NUMBER R_ISSUESOURCE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER R_ISSUESYSTEM_ID FK
    NUMBER R_ISSUEPROJECT_ID FK
    NUMBER R_ISSUEUSER_ID FK
    VARCHAR2 STATISTICSINFO
    VARCHAR2 PROFILEINFO
  }
  ADEMPIERE_R_ISSUEPROJECT {
    NUMBER R_ISSUEPROJECT_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER C_PROJECT_ID FK
  }
  ADEMPIERE_R_ISSUESYSTEM {
    NUMBER R_ISSUESYSTEM_ID PK
    NUMBER A_ASSET_ID FK
  }
  ADEMPIERE_R_ISSUEUSER {
    NUMBER R_ISSUEUSER_ID PK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_R_ISSUESOURCE }o--|| ADEMPIERE_R_ISSUEPROJECT : "R_ISSUEPROJECT_ID"
  ADEMPIERE_R_ISSUESOURCE }o--|| ADEMPIERE_R_ISSUESYSTEM : "R_ISSUESYSTEM_ID"
  ADEMPIERE_R_ISSUESOURCE }o--|| ADEMPIERE_R_ISSUEUSER : "R_ISSUEUSER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_ISSUESOURCE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: audited every 7 days (never_deleted_in_code) by bucketed key diff, a delete found contradicts the code |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_ISSUESOURCE](../../target/silver/tables/adempiere__r_issuesource.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_ISSUESOURCE_ID` | `ADEMPIERE__R_ISSUESOURCE.R_ISSUESOURCE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_ISSUESOURCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_ISSUESOURCE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_ISSUESOURCE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_ISSUESOURCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_ISSUESOURCE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_ISSUESOURCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_ISSUESOURCE.UPDATEDBY` |  |  |
| `R_ISSUESYSTEM_ID` | `ADEMPIERE__R_ISSUESOURCE.R_ISSUESYSTEM_ID` |  |  |
| `R_ISSUEPROJECT_ID` | `ADEMPIERE__R_ISSUESOURCE.R_ISSUEPROJECT_ID` |  |  |
| `R_ISSUEUSER_ID` | `ADEMPIERE__R_ISSUESOURCE.R_ISSUEUSER_ID` |  |  |
| `STATISTICSINFO` | `ADEMPIERE__R_ISSUESOURCE.STATISTICSINFO` |  |  |
| `PROFILEINFO` | `ADEMPIERE__R_ISSUESOURCE.PROFILEINFO` |  |  |
