---
title: "ADEMPIERE.M_QUALITYTESTRESULT"
order: 798
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1317ed
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.M_QUALITYTESTRESULT

<!-- ekos:manual id="source-adempiere.m_qualitytestresult" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `M_QUALITYTESTRESULT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `M_ATTRIBUTESETINSTANCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_ATTRIBUTESETINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../source/tables/adempiere.m_attributesetinstance.md) |  |  |  |
| 10 | `M_QUALITYTEST_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.M_QUALITYTEST.M_QUALITYTEST_ID](../../source/tables/adempiere.m_qualitytest.md) |  |  |  |
| 11 | `ISQCPASS` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `RESULT` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `M_QUALITYTESTRESULT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.M_ATTRIBUTESETINSTANCE](../../source/tables/adempiere.m_attributesetinstance.md) | M_ATTRIBUTESETINSTANCE_ID → M_ATTRIBUTESETINSTANCE_ID | MATTRIBUTESETINSTANCE_MQUALITY |
| → references | [ADEMPIERE.M_QUALITYTEST](../../source/tables/adempiere.m_qualitytest.md) | M_QUALITYTEST_ID → M_QUALITYTEST_ID | MQUALITYTEST_MQUALITYTESTRESUL |

```mermaid
erDiagram
  ADEMPIERE_M_QUALITYTESTRESULT {
    NUMBER M_QUALITYTESTRESULT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_QUALITYTEST_ID FK
    CHAR ISQCPASS
    VARCHAR2 RESULT
    CHAR PROCESSED
    VARCHAR2 M_QUALITYTESTRESULT_UU
  }
  ADEMPIERE_M_ATTRIBUTESETINSTANCE {
    NUMBER M_ATTRIBUTESETINSTANCE_ID PK
    NUMBER M_ATTRIBUTESET_ID FK
    NUMBER M_LOT_ID FK
  }
  ADEMPIERE_M_QUALITYTEST {
    NUMBER M_QUALITYTEST_ID PK
  }
  ADEMPIERE_M_QUALITYTESTRESULT }o--|| ADEMPIERE_M_ATTRIBUTESETINSTANCE : "M_ATTRIBUTESETINSTANCE_ID"
  ADEMPIERE_M_QUALITYTESTRESULT }o--|| ADEMPIERE_M_QUALITYTEST : "M_QUALITYTEST_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.M_QUALITYTESTRESULT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__M_QUALITYTESTRESULT](../../target/silver/tables/adempiere__m_qualitytestresult.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `M_QUALITYTESTRESULT_ID` | `ADEMPIERE__M_QUALITYTESTRESULT.M_QUALITYTESTRESULT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__M_QUALITYTESTRESULT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__M_QUALITYTESTRESULT.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__M_QUALITYTESTRESULT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__M_QUALITYTESTRESULT.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__M_QUALITYTESTRESULT.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__M_QUALITYTESTRESULT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__M_QUALITYTESTRESULT.UPDATEDBY` |  |  |
| `M_ATTRIBUTESETINSTANCE_ID` | `ADEMPIERE__M_QUALITYTESTRESULT.M_ATTRIBUTESETINSTANCE_ID` |  |  |
| `M_QUALITYTEST_ID` | `ADEMPIERE__M_QUALITYTESTRESULT.M_QUALITYTEST_ID` |  |  |
| `ISQCPASS` | `ADEMPIERE__M_QUALITYTESTRESULT.ISQCPASS` |  |  |
| `RESULT` | `ADEMPIERE__M_QUALITYTESTRESULT.RESULT` |  |  |
| `PROCESSED` | `ADEMPIERE__M_QUALITYTESTRESULT.PROCESSED` |  |  |
| `M_QUALITYTESTRESULT_UU` | `ADEMPIERE__M_QUALITYTESTRESULT.M_QUALITYTESTRESULT_UU` |  |  |
