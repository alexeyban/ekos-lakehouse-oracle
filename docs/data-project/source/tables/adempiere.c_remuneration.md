---
title: "ADEMPIERE.C_REMUNERATION"
order: 592
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.dec70c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_REMUNERATION

<!-- ekos:manual id="source-adempiere.c_remuneration" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_REMUNERATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `REMUNERATIONTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `STANDARDHOURS` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `GROSSRAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 15 | `GROSSRCOST` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 16 | `OVERTIMEAMT` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 17 | `OVERTIMECOST` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 18 | `C_REMUNERATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_JOBREMUNERATION](../../source/tables/adempiere.c_jobremuneration.md) | C_REMUNERATION_ID → C_REMUNERATION_ID | CREMUNERATION_CJOBREM |
| ← referenced by | [ADEMPIERE.C_USERREMUNERATION](../../source/tables/adempiere.c_userremuneration.md) | C_REMUNERATION_ID → C_REMUNERATION_ID | CREMUNERATION_CUSERREM |

```mermaid
erDiagram
  ADEMPIERE_C_REMUNERATION {
    NUMBER C_REMUNERATION_ID PK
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
    CHAR REMUNERATIONTYPE
    NUMBER STANDARDHOURS
    NUMBER GROSSRAMT
    NUMBER GROSSRCOST
    NUMBER OVERTIMEAMT
    NUMBER OVERTIMECOST
    VARCHAR2 C_REMUNERATION_UU
  }
  ADEMPIERE_C_JOBREMUNERATION {
    NUMBER C_JOBREMUNERATION_ID PK
    NUMBER C_JOB_ID FK
    NUMBER C_REMUNERATION_ID FK
  }
  ADEMPIERE_C_USERREMUNERATION {
    NUMBER C_USERREMUNERATION_ID PK
    NUMBER AD_USER_ID FK
    NUMBER C_REMUNERATION_ID FK
  }
  ADEMPIERE_C_JOBREMUNERATION }o--|| ADEMPIERE_C_REMUNERATION : "C_REMUNERATION_ID"
  ADEMPIERE_C_USERREMUNERATION }o--|| ADEMPIERE_C_REMUNERATION : "C_REMUNERATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_REMUNERATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_REMUNERATION](../../target/silver/tables/adempiere__c_remuneration.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_REMUNERATION_ID` | `ADEMPIERE__C_REMUNERATION.C_REMUNERATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_REMUNERATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_REMUNERATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_REMUNERATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_REMUNERATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_REMUNERATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_REMUNERATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_REMUNERATION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_REMUNERATION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_REMUNERATION.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_REMUNERATION.HELP` |  |  |
| `REMUNERATIONTYPE` | `ADEMPIERE__C_REMUNERATION.REMUNERATIONTYPE` |  |  |
| `STANDARDHOURS` | `ADEMPIERE__C_REMUNERATION.STANDARDHOURS` |  |  |
| `GROSSRAMT` | `ADEMPIERE__C_REMUNERATION.GROSSRAMT` |  |  |
| `GROSSRCOST` | `ADEMPIERE__C_REMUNERATION.GROSSRCOST` |  |  |
| `OVERTIMEAMT` | `ADEMPIERE__C_REMUNERATION.OVERTIMEAMT` |  |  |
| `OVERTIMECOST` | `ADEMPIERE__C_REMUNERATION.OVERTIMECOST` |  |  |
| `C_REMUNERATION_UU` | `ADEMPIERE__C_REMUNERATION.C_REMUNERATION_UU` |  |  |
