---
title: "ADEMPIERE.AD_FORM_TRL"
order: 147
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e43034
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_FORM_TRL

<!-- ekos:manual id="source-adempiere.ad_form_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_FORM_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_FORM.AD_FORM_ID](../../source/tables/adempiere.ad_form.md) |  |  |  |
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
| 14 | `AD_FORM_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_FORM](../../source/tables/adempiere.ad_form.md) | AD_FORM_ID → AD_FORM_ID | ADFORM_ADFORMTRL |
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADFORMTRL |

```mermaid
erDiagram
  ADEMPIERE_AD_FORM_TRL {
    NUMBER AD_FORM_ID PK,FK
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
    VARCHAR2 AD_FORM_TRL_UU
  }
  ADEMPIERE_AD_FORM {
    NUMBER AD_FORM_ID PK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_CTXHELP_ID FK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_FORM_TRL }o--|| ADEMPIERE_AD_FORM : "AD_FORM_ID"
  ADEMPIERE_AD_FORM_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_FORM_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_FORM_TRL](../../target/silver/tables/adempiere__ad_form_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_FORM_ID` | `ADEMPIERE__AD_FORM_TRL.AD_FORM_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_FORM_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_FORM_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_FORM_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_FORM_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_FORM_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_FORM_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_FORM_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_FORM_TRL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_FORM_TRL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_FORM_TRL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_FORM_TRL.HELP` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_FORM_TRL.ISTRANSLATED` |  |  |
| `AD_FORM_TRL_UU` | `ADEMPIERE__AD_FORM_TRL.AD_FORM_TRL_UU` |  |  |
