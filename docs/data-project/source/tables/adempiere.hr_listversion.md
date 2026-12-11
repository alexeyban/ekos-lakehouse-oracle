---
title: "ADEMPIERE.HR_LISTVERSION"
order: 678
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9d0a29
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.HR_LISTVERSION

<!-- ekos:manual id="source-adempiere.hr_listversion" -->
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
| 6 | `HR_LISTBASE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.HR_LIST.HR_LIST_ID](../../source/tables/adempiere.hr_list.md) |  |  |  |
| 7 | `HR_LISTVERSION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 8 | `HR_LIST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.HR_LIST.HR_LIST_ID](../../source/tables/adempiere.hr_list.md) |  |  |  |
| 9 | `ISACTIVE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `VALIDFROM` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 13 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `VALIDTO` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 15 | `HR_LISTVERSION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.HR_LIST](../../source/tables/adempiere.hr_list.md) | HR_LISTBASE_ID → HR_LIST_ID | HRLISTBASE_HRLISTVERSION |
| → references | [ADEMPIERE.HR_LIST](../../source/tables/adempiere.hr_list.md) | HR_LIST_ID → HR_LIST_ID | HRLIST_HRLISTVERSION |
| ← referenced by | [ADEMPIERE.HR_LISTLINE](../../source/tables/adempiere.hr_listline.md) | HR_LISTVERSION_ID → HR_LISTVERSION_ID | HRLISTVERSION_HRLISTLINE |

```mermaid
erDiagram
  ADEMPIERE_HR_LISTVERSION {
    VARCHAR2 NAME
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    NUMBER HR_LISTBASE_ID FK
    NUMBER HR_LISTVERSION_ID PK
    NUMBER HR_LIST_ID FK
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE VALIDFROM
    NUMBER AD_CLIENT_ID
    DATE VALIDTO
    VARCHAR2 HR_LISTVERSION_UU
  }
  ADEMPIERE_HR_LIST {
    NUMBER HR_DEPARTMENT_ID FK
    NUMBER HR_EMPLOYEE_ID FK
    NUMBER HR_LISTTYPE_ID FK
    NUMBER HR_LIST_ID PK
    NUMBER HR_PAYROLL_ID FK
  }
  ADEMPIERE_HR_LISTLINE {
    NUMBER HR_LISTLINE_ID PK
    NUMBER HR_LISTVERSION_ID FK
  }
  ADEMPIERE_HR_LISTVERSION }o--o| ADEMPIERE_HR_LIST : "HR_LISTBASE_ID"
  ADEMPIERE_HR_LISTVERSION }o--|| ADEMPIERE_HR_LIST : "HR_LIST_ID"
  ADEMPIERE_HR_LISTLINE }o--o| ADEMPIERE_HR_LISTVERSION : "HR_LISTVERSION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.HR_LISTVERSION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__HR_LISTVERSION](../../target/silver/tables/adempiere__hr_listversion.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `NAME` | `ADEMPIERE__HR_LISTVERSION.NAME` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__HR_LISTVERSION.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__HR_LISTVERSION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__HR_LISTVERSION.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__HR_LISTVERSION.DESCRIPTION` |  |  |
| `HR_LISTBASE_ID` | `ADEMPIERE__HR_LISTVERSION.HR_LISTBASE_ID` |  |  |
| `HR_LISTVERSION_ID` | `ADEMPIERE__HR_LISTVERSION.HR_LISTVERSION_ID` |  |  |
| `HR_LIST_ID` | `ADEMPIERE__HR_LISTVERSION.HR_LIST_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__HR_LISTVERSION.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__HR_LISTVERSION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__HR_LISTVERSION.UPDATEDBY` |  |  |
| `VALIDFROM` | `ADEMPIERE__HR_LISTVERSION.VALIDFROM` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__HR_LISTVERSION.AD_CLIENT_ID` |  |  |
| `VALIDTO` | `ADEMPIERE__HR_LISTVERSION.VALIDTO` |  |  |
| `HR_LISTVERSION_UU` | `ADEMPIERE__HR_LISTVERSION.HR_LISTVERSION_UU` |  |  |
