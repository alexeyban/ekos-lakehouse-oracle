---
title: "ADEMPIERE.AD_PROCESS_PARA_TRL"
order: 223
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.275003
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PROCESS_PARA_TRL

<!-- ekos:manual id="source-adempiere.ad_process_para_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PROCESS_PARA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_PROCESS_PARA.AD_PROCESS_PARA_ID](../../source/tables/adempiere.ad_process_para.md) |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `AD_PROCESS_PARA_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `PLACEHOLDER` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `PLACEHOLDER2` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADPROCESSPARATRL |
| → references | [ADEMPIERE.AD_PROCESS_PARA](../../source/tables/adempiere.ad_process_para.md) | AD_PROCESS_PARA_ID → AD_PROCESS_PARA_ID | ADPROCPARA_ADPROCPARATRL |

```mermaid
erDiagram
  ADEMPIERE_AD_PROCESS_PARA_TRL {
    NUMBER AD_PROCESS_PARA_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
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
    CHAR ISTRANSLATED
    VARCHAR2 AD_PROCESS_PARA_TRL_UU
    VARCHAR2 PLACEHOLDER
    VARCHAR2 PLACEHOLDER2
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_PROCESS_PARA {
    NUMBER AD_PROCESS_PARA_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
    NUMBER AD_VAL_RULE_ID FK
    NUMBER AD_ELEMENT_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_FIELDGROUP_ID FK
  }
  ADEMPIERE_AD_PROCESS_PARA_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_PROCESS_PARA_TRL }o--|| ADEMPIERE_AD_PROCESS_PARA : "AD_PROCESS_PARA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PROCESS_PARA_TRL` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 1187 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_PROCESS_PARA_TRL](../../target/silver/tables/adempiere__ad_process_para_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PROCESS_PARA_ID` | `ADEMPIERE__AD_PROCESS_PARA_TRL.AD_PROCESS_PARA_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_PROCESS_PARA_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PROCESS_PARA_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PROCESS_PARA_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PROCESS_PARA_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PROCESS_PARA_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PROCESS_PARA_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PROCESS_PARA_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PROCESS_PARA_TRL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_PROCESS_PARA_TRL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_PROCESS_PARA_TRL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_PROCESS_PARA_TRL.HELP` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_PROCESS_PARA_TRL.ISTRANSLATED` |  |  |
| `AD_PROCESS_PARA_TRL_UU` | `ADEMPIERE__AD_PROCESS_PARA_TRL.AD_PROCESS_PARA_TRL_UU` |  |  |
| `PLACEHOLDER` | `ADEMPIERE__AD_PROCESS_PARA_TRL.PLACEHOLDER` |  |  |
| `PLACEHOLDER2` | `ADEMPIERE__AD_PROCESS_PARA_TRL.PLACEHOLDER2` |  |  |
