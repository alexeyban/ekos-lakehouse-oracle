---
title: "ADEMPIERE.M_SERNOCTL"
order: 807
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.3eca54
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_SERNOCTL

<!-- ekos:manual id="source-adempiere.m_sernoctl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_SERNOCTL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 8 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 9 | `STARTNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `INCREMENTNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `CURRENTNEXT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `PREFIX` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 13 | `SUFFIX` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 14 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 15 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 16 | `M_SERNOCTL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.M_ATTRIBUTESET](../../source/tables/adempiere.m_attributeset.md) | M_SERNOCTL_ID → M_SERNOCTL_ID | MSERNOCTL_ATTRIBUTESET |
| ← referenced by | [ADEMPIERE.M_SERNOCTLEXCLUDE](../../source/tables/adempiere.m_sernoctlexclude.md) | M_SERNOCTL_ID → M_SERNOCTL_ID | MSERNOCTL_MSERNOCTLEXCLUDE |

```mermaid
erDiagram
  ADEMPIERE_M_SERNOCTL {
    NUMBER M_SERNOCTL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER STARTNO
    NUMBER INCREMENTNO
    NUMBER CURRENTNEXT
    VARCHAR2 PREFIX
    VARCHAR2 SUFFIX
    NUMBER CREATEDBY
    DATE UPDATED
    VARCHAR2 M_SERNOCTL_UU
  }
  ADEMPIERE_M_ATTRIBUTESET {
    NUMBER M_ATTRIBUTESET_ID PK
    NUMBER M_SERNOCTL_ID FK
    NUMBER M_LOTCTL_ID FK
  }
  ADEMPIERE_M_SERNOCTLEXCLUDE {
    NUMBER M_SERNOCTLEXCLUDE_ID PK
    NUMBER M_SERNOCTL_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESET }o--o| ADEMPIERE_M_SERNOCTL : "M_SERNOCTL_ID"
  ADEMPIERE_M_SERNOCTLEXCLUDE }o--|| ADEMPIERE_M_SERNOCTL : "M_SERNOCTL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_SERNOCTL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_SERNOCTL](../../target/silver/tables/adempiere__m_sernoctl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_SERNOCTL_ID` | `ADEMPIERE__M_SERNOCTL.M_SERNOCTL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_SERNOCTL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_SERNOCTL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_SERNOCTL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_SERNOCTL.CREATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_SERNOCTL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_SERNOCTL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_SERNOCTL.DESCRIPTION` |  |  |
| `STARTNO` | `ADEMPIERE__M_SERNOCTL.STARTNO` |  |  |
| `INCREMENTNO` | `ADEMPIERE__M_SERNOCTL.INCREMENTNO` |  |  |
| `CURRENTNEXT` | `ADEMPIERE__M_SERNOCTL.CURRENTNEXT` |  |  |
| `PREFIX` | `ADEMPIERE__M_SERNOCTL.PREFIX` |  |  |
| `SUFFIX` | `ADEMPIERE__M_SERNOCTL.SUFFIX` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_SERNOCTL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_SERNOCTL.UPDATED` |  |  |
| `M_SERNOCTL_UU` | `ADEMPIERE__M_SERNOCTL.M_SERNOCTL_UU` |  |  |
