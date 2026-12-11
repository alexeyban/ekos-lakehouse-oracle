---
title: "ADEMPIERE.AD_TABLE_TRL"
order: 270
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e06f18
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_TABLE_TRL

<!-- ekos:manual id="source-adempiere.ad_table_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_TABLE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_TABLE.AD_TABLE_ID](../../source/tables/adempiere.ad_table.md) |  |  | AD_Table_ID Definition |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `AD_TABLE_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADTABLETRL |
| → references | [ADEMPIERE.AD_TABLE](../../source/tables/adempiere.ad_table.md) | AD_TABLE_ID → AD_TABLE_ID | ADTABLE_ADTABLETRL |

```mermaid
erDiagram
  ADEMPIERE_AD_TABLE_TRL {
    NUMBER AD_TABLE_ID PK,FK "AD_Table_ID Definition"
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    CHAR ISTRANSLATED
    VARCHAR2 AD_TABLE_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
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
  ADEMPIERE_AD_TABLE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_TABLE_TRL }o--|| ADEMPIERE_AD_TABLE : "AD_TABLE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_TABLE_TRL` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1056 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_TABLE_TRL](../../target/silver/tables/adempiere__ad_table_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_TABLE_ID` | `ADEMPIERE__AD_TABLE_TRL.AD_TABLE_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_TABLE_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_TABLE_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_TABLE_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_TABLE_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_TABLE_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_TABLE_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_TABLE_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_TABLE_TRL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_TABLE_TRL.NAME` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_TABLE_TRL.ISTRANSLATED` |  |  |
| `AD_TABLE_TRL_UU` | `ADEMPIERE__AD_TABLE_TRL.AD_TABLE_TRL_UU` |  |  |
