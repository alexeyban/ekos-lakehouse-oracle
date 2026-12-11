---
title: "ADEMPIERE.CM_WIKITOKEN"
order: 444
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.739dfc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_WIKITOKEN

<!-- ekos:manual id="source-adempiere.cm_wikitoken" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_WIKITOKEN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  | credential |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `TOKENTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  | credential |  |
| 12 | `SELECTCLAUSE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `AD_TABLE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  |  |
| 14 | `WHERECLAUSE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `MACRO` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 16 | `CM_WIKITOKEN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  | credential |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_CMWIKITOKEN |

```mermaid
erDiagram
  ADEMPIERE_CM_WIKITOKEN {
    NUMBER CM_WIKITOKEN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR TOKENTYPE
    VARCHAR2 SELECTCLAUSE
    NUMBER AD_TABLE_ID FK
    VARCHAR2 WHERECLAUSE
    VARCHAR2 MACRO
    VARCHAR2 CM_WIKITOKEN_UU
  }
  ADEMPIERE_AD_TABLE {
    NUMBER AD_TABLE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER PO_WINDOW_ID FK
  }
  ADEMPIERE_CM_WIKITOKEN }o--o| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_WIKITOKEN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_WIKITOKEN](../../target/silver/tables/adempiere__cm_wikitoken.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_WIKITOKEN_ID` | `ADEMPIERE__CM_WIKITOKEN.CM_WIKITOKEN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_WIKITOKEN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_WIKITOKEN.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_WIKITOKEN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_WIKITOKEN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_WIKITOKEN.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_WIKITOKEN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_WIKITOKEN.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_WIKITOKEN.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_WIKITOKEN.DESCRIPTION` |  |  |
| `TOKENTYPE` | `ADEMPIERE__CM_WIKITOKEN.TOKENTYPE` |  |  |
| `SELECTCLAUSE` | `ADEMPIERE__CM_WIKITOKEN.SELECTCLAUSE` |  |  |
| `AD_TABLE_ID` | `ADEMPIERE__CM_WIKITOKEN.AD_TABLE_ID` |  |  |
| `WHERECLAUSE` | `ADEMPIERE__CM_WIKITOKEN.WHERECLAUSE` |  |  |
| `MACRO` | `ADEMPIERE__CM_WIKITOKEN.MACRO` |  |  |
| `CM_WIKITOKEN_UU` | `ADEMPIERE__CM_WIKITOKEN.CM_WIKITOKEN_UU` |  |  |
