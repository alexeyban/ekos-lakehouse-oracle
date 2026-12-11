---
title: "ADEMPIERE.C_TAXCATEGORY_TRL"
order: 620
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b0b3b2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_TAXCATEGORY_TRL

<!-- ekos:manual id="source-adempiere.c_taxcategory_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_TAXCATEGORY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_TAXCATEGORY.C_TAXCATEGORY_ID](../../source/tables/adempiere.c_taxcategory.md) |  |  |  |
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
| 12 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `C_TAXCATEGORY_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_CTAXCATEGORYTRL |
| → references | [ADEMPIERE.C_TAXCATEGORY](../../source/tables/adempiere.c_taxcategory.md) | C_TAXCATEGORY_ID → C_TAXCATEGORY_ID | CTAXCATEGORY_TRL |

```mermaid
erDiagram
  ADEMPIERE_C_TAXCATEGORY_TRL {
    NUMBER C_TAXCATEGORY_ID PK,FK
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
    CHAR ISTRANSLATED
    VARCHAR2 C_TAXCATEGORY_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_C_TAXCATEGORY {
    NUMBER C_TAXCATEGORY_ID PK
  }
  ADEMPIERE_C_TAXCATEGORY_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_TAXCATEGORY_TRL }o--|| ADEMPIERE_C_TAXCATEGORY : "C_TAXCATEGORY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_TAXCATEGORY_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_TAXCATEGORY_TRL](../../target/silver/tables/adempiere__c_taxcategory_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_TAXCATEGORY_ID` | `ADEMPIERE__C_TAXCATEGORY_TRL.C_TAXCATEGORY_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__C_TAXCATEGORY_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_TAXCATEGORY_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_TAXCATEGORY_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_TAXCATEGORY_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_TAXCATEGORY_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_TAXCATEGORY_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_TAXCATEGORY_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_TAXCATEGORY_TRL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_TAXCATEGORY_TRL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_TAXCATEGORY_TRL.DESCRIPTION` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__C_TAXCATEGORY_TRL.ISTRANSLATED` |  |  |
| `C_TAXCATEGORY_TRL_UU` | `ADEMPIERE__C_TAXCATEGORY_TRL.C_TAXCATEGORY_TRL_UU` |  |  |
