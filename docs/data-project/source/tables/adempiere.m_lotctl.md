---
title: "ADEMPIERE.M_LOTCTL"
order: 754
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.97b9c5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_LOTCTL

<!-- ekos:manual id="source-adempiere.m_lotctl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_LOTCTL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `STARTNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `INCREMENTNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `CURRENTNEXT` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 14 | `PREFIX` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 15 | `SUFFIX` | `VARCHAR2(10 CHAR)` | null |  |  |  |  |  |  |
| 16 | `M_LOTCTL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.M_ATTRIBUTESET](../../source/tables/adempiere.m_attributeset.md) | M_LOTCTL_ID → M_LOTCTL_ID | MLOTCTL_MATTRIBUTESET |
| ← referenced by | [ADEMPIERE.M_LOT](../../source/tables/adempiere.m_lot.md) | M_LOTCTL_ID → M_LOTCTL_ID | MLOTCTL_MLOT |
| ← referenced by | [ADEMPIERE.M_LOTCTLEXCLUDE](../../source/tables/adempiere.m_lotctlexclude.md) | M_LOTCTL_ID → M_LOTCTL_ID | MLOTCTL_MLOTCTLEXCLUDE |

```mermaid
erDiagram
  ADEMPIERE_M_LOTCTL {
    NUMBER M_LOTCTL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER STARTNO
    NUMBER INCREMENTNO
    NUMBER CURRENTNEXT
    VARCHAR2 PREFIX
    VARCHAR2 SUFFIX
    VARCHAR2 M_LOTCTL_UU
  }
  ADEMPIERE_M_ATTRIBUTESET {
    NUMBER M_ATTRIBUTESET_ID PK
    NUMBER M_SERNOCTL_ID FK
    NUMBER M_LOTCTL_ID FK
  }
  ADEMPIERE_M_LOT {
    NUMBER M_LOT_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_LOTCTL_ID FK
  }
  ADEMPIERE_M_LOTCTLEXCLUDE {
    NUMBER M_LOTCTLEXCLUDE_ID PK
    NUMBER M_LOTCTL_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_M_ATTRIBUTESET }o--o| ADEMPIERE_M_LOTCTL : "M_LOTCTL_ID"
  ADEMPIERE_M_LOT }o--o| ADEMPIERE_M_LOTCTL : "M_LOTCTL_ID"
  ADEMPIERE_M_LOTCTLEXCLUDE }o--|| ADEMPIERE_M_LOTCTL : "M_LOTCTL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_LOTCTL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_LOTCTL](../../target/silver/tables/adempiere__m_lotctl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_LOTCTL_ID` | `ADEMPIERE__M_LOTCTL.M_LOTCTL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_LOTCTL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_LOTCTL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_LOTCTL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_LOTCTL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_LOTCTL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_LOTCTL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_LOTCTL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_LOTCTL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_LOTCTL.DESCRIPTION` |  |  |
| `STARTNO` | `ADEMPIERE__M_LOTCTL.STARTNO` |  |  |
| `INCREMENTNO` | `ADEMPIERE__M_LOTCTL.INCREMENTNO` |  |  |
| `CURRENTNEXT` | `ADEMPIERE__M_LOTCTL.CURRENTNEXT` |  |  |
| `PREFIX` | `ADEMPIERE__M_LOTCTL.PREFIX` |  |  |
| `SUFFIX` | `ADEMPIERE__M_LOTCTL.SUFFIX` |  |  |
| `M_LOTCTL_UU` | `ADEMPIERE__M_LOTCTL.M_LOTCTL_UU` |  |  |
