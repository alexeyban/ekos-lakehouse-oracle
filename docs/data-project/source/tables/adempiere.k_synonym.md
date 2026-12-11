---
title: "ADEMPIERE.K_SYNONYM"
order: 698
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.88fda2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.K_SYNONYM

<!-- ekos:manual id="source-adempiere.k_synonym" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `K_SYNONYM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `SYNONYMNAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  |  | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 11 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `K_SYNONYM_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGU_KSYNONYM |

```mermaid
erDiagram
  ADEMPIERE_K_SYNONYM {
    NUMBER K_SYNONYM_ID PK
    NUMBER AD_CLIENT_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 SYNONYMNAME
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_ORG_ID
    VARCHAR2 K_SYNONYM_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_K_SYNONYM }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.K_SYNONYM` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__K_SYNONYM](../../target/silver/tables/adempiere__k_synonym.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `K_SYNONYM_ID` | `ADEMPIERE__K_SYNONYM.K_SYNONYM_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__K_SYNONYM.AD_CLIENT_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__K_SYNONYM.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__K_SYNONYM.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__K_SYNONYM.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__K_SYNONYM.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__K_SYNONYM.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__K_SYNONYM.NAME` |  |  |
| `SYNONYMNAME` | `ADEMPIERE__K_SYNONYM.SYNONYMNAME` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__K_SYNONYM.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__K_SYNONYM.AD_ORG_ID` |  |  |
| `K_SYNONYM_UU` | `ADEMPIERE__K_SYNONYM.K_SYNONYM_UU` |  |  |
