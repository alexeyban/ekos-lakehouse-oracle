---
title: "ADEMPIERE.HR_LISTTYPE"
order: 677
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.91767e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_LISTTYPE

<!-- ekos:manual id="source-adempiere.hr_listtype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 6 | `HR_LISTTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `VALUE` | `VARCHAR2(40 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HR_LISTTYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.HR_LIST](../../source/tables/adempiere.hr_list.md) | HR_LISTTYPE_ID → HR_LISTTYPE_ID | HRLISTTYPE_HRLIST |

```mermaid
erDiagram
  ADEMPIERE_HR_LISTTYPE {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER HR_LISTTYPE_ID PK
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_CLIENT_ID
    VARCHAR2 VALUE
    VARCHAR2 HR_LISTTYPE_UU
  }
  ADEMPIERE_HR_LIST {
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER HR_LISTTYPE_ID FK
    NUMBER HR_LIST_ID PK
    NUMBER HR_PAYROLL_ID FK
  }
  ADEMPIERE_HR_LIST }o--o| ADEMPIERE_HR_LISTTYPE : "HR_LISTTYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_LISTTYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_LISTTYPE](../../target/silver/tables/adempiere__hr_listtype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__HR_LISTTYPE.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_LISTTYPE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_LISTTYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_LISTTYPE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__HR_LISTTYPE.DESCRIPTION` |  |  |
| `HR_LISTTYPE_ID` | `ADEMPIERE__HR_LISTTYPE.HR_LISTTYPE_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_LISTTYPE.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__HR_LISTTYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_LISTTYPE.UPDATEDBY` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_LISTTYPE.AD_CLIENT_ID` |  |  |
| `VALUE` | `ADEMPIERE__HR_LISTTYPE.VALUE` |  |  |
| `HR_LISTTYPE_UU` | `ADEMPIERE__HR_LISTTYPE.HR_LISTTYPE_UU` |  |  |
