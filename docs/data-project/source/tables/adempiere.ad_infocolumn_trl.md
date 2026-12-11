---
title: "ADEMPIERE.AD_INFOCOLUMN_TRL"
order: 156
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5c4981
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_INFOCOLUMN_TRL

<!-- ekos:manual id="source-adempiere.ad_infocolumn_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_INFOCOLUMN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_INFOCOLUMN.AD_INFOCOLUMN_ID](../../source/tables/adempiere.ad_infocolumn.md) |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `AD_INFOCOLUMN_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `PLACEHOLDER` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `PLACEHOLDER2` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_INFOCOLUMN](../../source/tables/adempiere.ad_infocolumn.md) | AD_INFOCOLUMN_ID → AD_INFOCOLUMN_ID | ADINFOCOLUMN_ADINFOCOLUMNTRL |
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADINFOCOLUMNTRL |

```mermaid
erDiagram
  ADEMPIERE_AD_INFOCOLUMN_TRL {
    NUMBER AD_INFOCOLUMN_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISTRANSLATED
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 AD_INFOCOLUMN_TRL_UU
    VARCHAR2 PLACEHOLDER
    VARCHAR2 PLACEHOLDER2
  }
  ADEMPIERE_AD_INFOCOLUMN {
    NUMBER AD_INFOCOLUMN_ID PK
    NUMBER AD_INFOWINDOW_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_FIELDSTYLE_ID FK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_INFOCOLUMN_TRL }o--|| ADEMPIERE_AD_INFOCOLUMN : "AD_INFOCOLUMN_ID"
  ADEMPIERE_AD_INFOCOLUMN_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_INFOCOLUMN_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class raw_sql_sets_updated: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_INFOCOLUMN_TRL](../../target/silver/tables/adempiere__ad_infocolumn_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_INFOCOLUMN_ID` | `ADEMPIERE__AD_INFOCOLUMN_TRL.AD_INFOCOLUMN_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_INFOCOLUMN_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_INFOCOLUMN_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_INFOCOLUMN_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_INFOCOLUMN_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_INFOCOLUMN_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_INFOCOLUMN_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_INFOCOLUMN_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_INFOCOLUMN_TRL.UPDATEDBY` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_INFOCOLUMN_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__AD_INFOCOLUMN_TRL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_INFOCOLUMN_TRL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_INFOCOLUMN_TRL.HELP` |  |  |
| `AD_INFOCOLUMN_TRL_UU` | `ADEMPIERE__AD_INFOCOLUMN_TRL.AD_INFOCOLUMN_TRL_UU` |  |  |
| `PLACEHOLDER` | `ADEMPIERE__AD_INFOCOLUMN_TRL.PLACEHOLDER` |  |  |
| `PLACEHOLDER2` | `ADEMPIERE__AD_INFOCOLUMN_TRL.PLACEHOLDER2` |  |  |
