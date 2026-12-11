---
title: "ADEMPIERE.AD_ELEMENT_TRL"
order: 136
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cc5d52
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_ELEMENT_TRL

<!-- ekos:manual id="source-adempiere.ad_element_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_ELEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_ELEMENT.AD_ELEMENT_ID](../../source/tables/adempiere.ad_element.md) |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `PRINTNAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 12 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 13 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `PO_NAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 15 | `PO_PRINTNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 16 | `PO_DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 17 | `PO_HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 18 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 19 | `AD_ELEMENT_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `PLACEHOLDER` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ELEMENT](../../source/tables/adempiere.ad_element.md) | AD_ELEMENT_ID → AD_ELEMENT_ID | ADELEMENT_ADELEMENTTRL |
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | AD_LANGUAGE_AD_ELEMENT_TRL |

```mermaid
erDiagram
  ADEMPIERE_AD_ELEMENT_TRL {
    NUMBER AD_ELEMENT_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 PRINTNAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 PO_NAME
    VARCHAR2 PO_PRINTNAME
    VARCHAR2 PO_DESCRIPTION
    VARCHAR2 PO_HELP
    CHAR ISTRANSLATED
    VARCHAR2 AD_ELEMENT_TRL_UU
    VARCHAR2 PLACEHOLDER
  }
  ADEMPIERE_AD_ELEMENT {
    NUMBER AD_ELEMENT_ID PK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_ELEMENT_TRL }o--|| ADEMPIERE_AD_ELEMENT : "AD_ELEMENT_ID"
  ADEMPIERE_AD_ELEMENT_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_ELEMENT_TRL` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 5923 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_ELEMENT_TRL](../../target/silver/tables/adempiere__ad_element_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_ELEMENT_ID` | `ADEMPIERE__AD_ELEMENT_TRL.AD_ELEMENT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_ELEMENT_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_ELEMENT_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_ELEMENT_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_ELEMENT_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_ELEMENT_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_ELEMENT_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_ELEMENT_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_ELEMENT_TRL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_ELEMENT_TRL.NAME` |  |  |
| `PRINTNAME` | `ADEMPIERE__AD_ELEMENT_TRL.PRINTNAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_ELEMENT_TRL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_ELEMENT_TRL.HELP` |  |  |
| `PO_NAME` | `ADEMPIERE__AD_ELEMENT_TRL.PO_NAME` |  |  |
| `PO_PRINTNAME` | `ADEMPIERE__AD_ELEMENT_TRL.PO_PRINTNAME` |  |  |
| `PO_DESCRIPTION` | `ADEMPIERE__AD_ELEMENT_TRL.PO_DESCRIPTION` |  |  |
| `PO_HELP` | `ADEMPIERE__AD_ELEMENT_TRL.PO_HELP` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_ELEMENT_TRL.ISTRANSLATED` |  |  |
| `AD_ELEMENT_TRL_UU` | `ADEMPIERE__AD_ELEMENT_TRL.AD_ELEMENT_TRL_UU` |  |  |
| `PLACEHOLDER` | `ADEMPIERE__AD_ELEMENT_TRL.PLACEHOLDER` |  |  |
