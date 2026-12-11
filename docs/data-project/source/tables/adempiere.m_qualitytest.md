---
title: "ADEMPIERE.M_QUALITYTEST"
order: 797
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7fdf60
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_QUALITYTEST

<!-- ekos:manual id="source-adempiere.m_qualitytest" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_QUALITYTEST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `M_QUALITYTEST_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.M_PRODUCT_QUALITYTEST](../../source/tables/adempiere.m_product_qualitytest.md) | M_QUALITYTEST_ID → M_QUALITYTEST_ID | MQUALITYTEST_MPRODUCTQUALITYTE |
| ← referenced by | [ADEMPIERE.M_QUALITYTESTRESULT](../../source/tables/adempiere.m_qualitytestresult.md) | M_QUALITYTEST_ID → M_QUALITYTEST_ID | MQUALITYTEST_MQUALITYTESTRESUL |

```mermaid
erDiagram
  ADEMPIERE_M_QUALITYTEST {
    NUMBER M_QUALITYTEST_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 HELP
    VARCHAR2 M_QUALITYTEST_UU
  }
  ADEMPIERE_M_PRODUCT_QUALITYTEST {
    NUMBER M_PRODUCT_QUALITYTEST_ID PK
    NUMBER M_PRODUCT_ID FK
    NUMBER M_QUALITYTEST_ID FK
  }
  ADEMPIERE_M_QUALITYTESTRESULT {
    NUMBER M_QUALITYTESTRESULT_ID PK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_QUALITYTEST_ID FK
  }
  ADEMPIERE_M_PRODUCT_QUALITYTEST }o--|| ADEMPIERE_M_QUALITYTEST : "M_QUALITYTEST_ID"
  ADEMPIERE_M_QUALITYTESTRESULT }o--|| ADEMPIERE_M_QUALITYTEST : "M_QUALITYTEST_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_QUALITYTEST` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_QUALITYTEST](../../target/silver/tables/adempiere__m_qualitytest.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_QUALITYTEST_ID` | `ADEMPIERE__M_QUALITYTEST.M_QUALITYTEST_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_QUALITYTEST.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_QUALITYTEST.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_QUALITYTEST.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_QUALITYTEST.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__M_QUALITYTEST.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_QUALITYTEST.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__M_QUALITYTEST.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__M_QUALITYTEST.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_QUALITYTEST.UPDATEDBY` |  |  |
| `HELP` | `ADEMPIERE__M_QUALITYTEST.HELP` |  |  |
| `M_QUALITYTEST_UU` | `ADEMPIERE__M_QUALITYTEST.M_QUALITYTEST_UU` |  |  |
