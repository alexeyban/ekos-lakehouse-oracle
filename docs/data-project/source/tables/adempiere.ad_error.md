---
title: "ADEMPIERE.AD_ERROR"
order: 138
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.dfaf5f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ERROR

<!-- ekos:manual id="source-adempiere.ad_error" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ERROR_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  | ID is generated from Sequence |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `CODE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 11 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | null |  |  | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 12 | `AD_ERROR_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGU_ADERROR |

```mermaid
erDiagram
  ADEMPIERE_AD_ERROR {
    NUMBER AD_ERROR_ID PK "ID is generated from Sequence"
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 CODE
    VARCHAR2 AD_LANGUAGE FK
    VARCHAR2 AD_ERROR_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_ERROR }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ERROR` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_ERROR](../../target/silver/tables/adempiere__ad_error.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ERROR_ID` | `ADEMPIERE__AD_ERROR.AD_ERROR_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ERROR.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ERROR.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ERROR.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ERROR.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ERROR.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ERROR.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ERROR.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_ERROR.NAME` |  |  |
| `CODE` | `ADEMPIERE__AD_ERROR.CODE` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_ERROR.AD_LANGUAGE` |  |  |
| `AD_ERROR_UU` | `ADEMPIERE__AD_ERROR.AD_ERROR_UU` |  |  |
