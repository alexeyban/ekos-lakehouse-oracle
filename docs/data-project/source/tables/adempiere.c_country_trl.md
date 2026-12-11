---
title: "ADEMPIERE.C_COUNTRY_TRL"
order: 509
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ff989e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_COUNTRY_TRL

<!-- ekos:manual id="source-adempiere.c_country_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_COUNTRY_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_COUNTRY.C_COUNTRY_ID](../../source/tables/adempiere.c_country.md) |  |  |  |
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
| 13 | `REGIONNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 14 | `C_COUNTRY_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 15 | `PLACEHOLDERADDRESS1` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 16 | `PLACEHOLDERADDRESS2` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 17 | `PLACEHOLDERADDRESS3` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 18 | `PLACEHOLDERADDRESS4` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 19 | `PLACEHOLDERADDRESS5` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  | postaladdress |  |
| 20 | `PLACEHOLDERCITY` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 21 | `PLACEHOLDERCOMMENTS` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 22 | `PLACEHOLDERPOSTAL` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 23 | `PLACEHOLDERPOSTAL_ADD` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_CCOUNTRYTRL |
| → references | [ADEMPIERE.C_COUNTRY](../../source/tables/adempiere.c_country.md) | C_COUNTRY_ID → C_COUNTRY_ID | CCOUNTRY_CCOUNTRYTRL |

```mermaid
erDiagram
  ADEMPIERE_C_COUNTRY_TRL {
    NUMBER C_COUNTRY_ID PK,FK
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
    VARCHAR2 REGIONNAME
    VARCHAR2 C_COUNTRY_TRL_UU
    VARCHAR2 PLACEHOLDERADDRESS1
    VARCHAR2 PLACEHOLDERADDRESS2
    VARCHAR2 PLACEHOLDERADDRESS3
    VARCHAR2 PLACEHOLDERADDRESS4
    VARCHAR2 PLACEHOLDERADDRESS5
    VARCHAR2 PLACEHOLDERCITY
    VARCHAR2 PLACEHOLDERCOMMENTS
    VARCHAR2 PLACEHOLDERPOSTAL
    VARCHAR2 PLACEHOLDERPOSTAL_ADD
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_C_COUNTRY {
    NUMBER C_COUNTRY_ID PK,FK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_C_COUNTRY_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_COUNTRY_TRL }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
  ADEMPIERE_C_COUNTRY }o--o| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_COUNTRY }o--|| ADEMPIERE_C_COUNTRY : "C_COUNTRY_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_COUNTRY_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_COUNTRY_TRL](../../target/silver/tables/adempiere__c_country_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_COUNTRY_ID` | `ADEMPIERE__C_COUNTRY_TRL.C_COUNTRY_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__C_COUNTRY_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_COUNTRY_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_COUNTRY_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_COUNTRY_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_COUNTRY_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_COUNTRY_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_COUNTRY_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_COUNTRY_TRL.UPDATEDBY` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__C_COUNTRY_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__C_COUNTRY_TRL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_COUNTRY_TRL.DESCRIPTION` |  |  |
| `REGIONNAME` | `ADEMPIERE__C_COUNTRY_TRL.REGIONNAME` |  |  |
| `C_COUNTRY_TRL_UU` | `ADEMPIERE__C_COUNTRY_TRL.C_COUNTRY_TRL_UU` |  |  |
| `PLACEHOLDERADDRESS1` | `ADEMPIERE__C_COUNTRY_TRL.PLACEHOLDERADDRESS1` |  |  |
| `PLACEHOLDERADDRESS2` | `ADEMPIERE__C_COUNTRY_TRL.PLACEHOLDERADDRESS2` |  |  |
| `PLACEHOLDERADDRESS3` | `ADEMPIERE__C_COUNTRY_TRL.PLACEHOLDERADDRESS3` |  |  |
| `PLACEHOLDERADDRESS4` | `ADEMPIERE__C_COUNTRY_TRL.PLACEHOLDERADDRESS4` |  |  |
| `PLACEHOLDERADDRESS5` | `ADEMPIERE__C_COUNTRY_TRL.PLACEHOLDERADDRESS5` |  |  |
| `PLACEHOLDERCITY` | `ADEMPIERE__C_COUNTRY_TRL.PLACEHOLDERCITY` |  |  |
| `PLACEHOLDERCOMMENTS` | `ADEMPIERE__C_COUNTRY_TRL.PLACEHOLDERCOMMENTS` |  |  |
| `PLACEHOLDERPOSTAL` | `ADEMPIERE__C_COUNTRY_TRL.PLACEHOLDERPOSTAL` |  |  |
| `PLACEHOLDERPOSTAL_ADD` | `ADEMPIERE__C_COUNTRY_TRL.PLACEHOLDERPOSTAL_ADD` |  |  |
