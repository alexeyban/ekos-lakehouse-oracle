---
title: "ADEMPIERE.PA_DOCUMENTSTATUS_TRL"
order: 838
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cd3a47
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_DOCUMENTSTATUS_TRL

<!-- ekos:manual id="source-adempiere.pa_documentstatus_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `PA_DOCUMENTSTATUS_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.PA_DOCUMENTSTATUS.PA_DOCUMENTSTATUS_ID](../../source/tables/adempiere.pa_documentstatus.md) |  |  |  |
| 3 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PA_DOCUMENTSTATUS_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_PADOCUMENTSTATUSTRL |
| → references | [ADEMPIERE.PA_DOCUMENTSTATUS](../../source/tables/adempiere.pa_documentstatus.md) | PA_DOCUMENTSTATUS_ID → PA_DOCUMENTSTATUS_ID | PADOCUMENTSTATUS_PADOCUMENTSTA |

```mermaid
erDiagram
  ADEMPIERE_PA_DOCUMENTSTATUS_TRL {
    NUMBER AD_CLIENT_ID
    NUMBER PA_DOCUMENTSTATUS_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    VARCHAR2 NAME
    VARCHAR2 PA_DOCUMENTSTATUS_TRL_UU
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 DESCRIPTION
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_PA_DOCUMENTSTATUS {
    NUMBER PA_DOCUMENTSTATUS_ID PK
    NUMBER AD_ROLE_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER NAME_PRINTCOLOR_ID FK
    NUMBER NAME_PRINTFONT_ID FK
    NUMBER NUMBER_PRINTCOLOR_ID FK
    NUMBER NUMBER_PRINTFONT_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_WINDOW_ID FK
    NUMBER AD_FORM_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_PA_DOCUMENTSTATUS_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_PA_DOCUMENTSTATUS_TRL }o--|| ADEMPIERE_PA_DOCUMENTSTATUS : "PA_DOCUMENTSTATUS_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_DOCUMENTSTATUS_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_DOCUMENTSTATUS_TRL](../../target/silver/tables/adempiere__pa_documentstatus_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.AD_CLIENT_ID` |  |  |
| `PA_DOCUMENTSTATUS_ID` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.PA_DOCUMENTSTATUS_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.NAME` |  |  |
| `PA_DOCUMENTSTATUS_TRL_UU` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.PA_DOCUMENTSTATUS_TRL_UU` |  |  |
| `UPDATED` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.UPDATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_DOCUMENTSTATUS_TRL.DESCRIPTION` |  |  |
