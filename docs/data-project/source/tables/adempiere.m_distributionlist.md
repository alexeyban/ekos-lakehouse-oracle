---
title: "ADEMPIERE.M_DISTRIBUTIONLIST"
order: 733
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0a53f4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_DISTRIBUTIONLIST

<!-- ekos:manual id="source-adempiere.m_distributionlist" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_DISTRIBUTIONLIST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `RATIOTOTAL` | `NUMBER` | null |  |  |  |  |  |  |
| 13 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 14 | `M_DISTRIBUTIONLIST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.M_DISTRIBUTIONLISTLINE](../../source/tables/adempiere.m_distributionlistline.md) | M_DISTRIBUTIONLIST_ID → M_DISTRIBUTIONLIST_ID | MDISTRIBUTIONLIST_LINE |
| ← referenced by | [ADEMPIERE.M_DISTRIBUTIONRUNLINE](../../source/tables/adempiere.m_distributionrunline.md) | M_DISTRIBUTIONLIST_ID → M_DISTRIBUTIONLIST_ID | MDISTRIBUTIONLIST_RUNLINE |

```mermaid
erDiagram
  ADEMPIERE_M_DISTRIBUTIONLIST {
    NUMBER M_DISTRIBUTIONLIST_ID PK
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
    NUMBER RATIOTOTAL
    CHAR PROCESSING
    VARCHAR2 M_DISTRIBUTIONLIST_UU
  }
  ADEMPIERE_M_DISTRIBUTIONLISTLINE {
    NUMBER M_DISTRIBUTIONLISTLINE_ID PK
    NUMBER M_DISTRIBUTIONLIST_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
  }
  ADEMPIERE_M_DISTRIBUTIONRUNLINE {
    NUMBER M_DISTRIBUTIONRUNLINE_ID PK
    NUMBER M_DISTRIBUTIONRUN_ID FK
    NUMBER M_DISTRIBUTIONLIST_ID FK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_M_DISTRIBUTIONLISTLINE }o--|| ADEMPIERE_M_DISTRIBUTIONLIST : "M_DISTRIBUTIONLIST_ID"
  ADEMPIERE_M_DISTRIBUTIONRUNLINE }o--|| ADEMPIERE_M_DISTRIBUTIONLIST : "M_DISTRIBUTIONLIST_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_DISTRIBUTIONLIST` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__M_DISTRIBUTIONLIST](../../target/silver/tables/adempiere__m_distributionlist.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_DISTRIBUTIONLIST_ID` | `ADEMPIERE__M_DISTRIBUTIONLIST.M_DISTRIBUTIONLIST_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_DISTRIBUTIONLIST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_DISTRIBUTIONLIST.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_DISTRIBUTIONLIST.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__M_DISTRIBUTIONLIST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_DISTRIBUTIONLIST.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__M_DISTRIBUTIONLIST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_DISTRIBUTIONLIST.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__M_DISTRIBUTIONLIST.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_DISTRIBUTIONLIST.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__M_DISTRIBUTIONLIST.HELP` |  |  |
| `RATIOTOTAL` | `ADEMPIERE__M_DISTRIBUTIONLIST.RATIOTOTAL` |  |  |
| `PROCESSING` | `ADEMPIERE__M_DISTRIBUTIONLIST.PROCESSING` |  |  |
| `M_DISTRIBUTIONLIST_UU` | `ADEMPIERE__M_DISTRIBUTIONLIST.M_DISTRIBUTIONLIST_UU` |  |  |
