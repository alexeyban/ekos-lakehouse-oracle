---
title: "ADEMPIERE.PA_REPORTLINE_TRL"
order: 853
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9c24e3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_REPORTLINE_TRL

<!-- ekos:manual id="source-adempiere.pa_reportline_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PA_REPORTLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.PA_REPORTLINE.PA_REPORTLINE_ID](../../source/tables/adempiere.pa_reportline.md) |  |  |  |
| 11 | `PA_REPORTLINE_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_PAREPORTLINETRL |
| → references | [ADEMPIERE.PA_REPORTLINE](../../source/tables/adempiere.pa_reportline.md) | PA_REPORTLINE_ID → PA_REPORTLINE_ID | PAREPORTLINE_PAREPORTLINETRL |

```mermaid
erDiagram
  ADEMPIERE_PA_REPORTLINE_TRL {
    NUMBER AD_CLIENT_ID
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    VARCHAR2 NAME
    NUMBER PA_REPORTLINE_ID PK,FK
    VARCHAR2 PA_REPORTLINE_TRL_UU
    DATE UPDATED
    NUMBER UPDATEDBY
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_PA_REPORTLINE {
    NUMBER PA_REPORTLINE_ID PK
    NUMBER PA_REPORTLINESET_ID FK
    NUMBER PARENT_ID FK
    NUMBER OPER_1_ID FK
    NUMBER OPER_2_ID FK
    NUMBER GL_BUDGET_ID FK
  }
  ADEMPIERE_PA_REPORTLINE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_PA_REPORTLINE_TRL }o--|| ADEMPIERE_PA_REPORTLINE : "PA_REPORTLINE_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "OPER_1_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "OPER_2_ID"
  ADEMPIERE_PA_REPORTLINE }o--o| ADEMPIERE_PA_REPORTLINE : "PARENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_REPORTLINE_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_REPORTLINE_TRL](../../target/silver/tables/adempiere__pa_reportline_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PA_REPORTLINE_TRL.AD_CLIENT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__PA_REPORTLINE_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_REPORTLINE_TRL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__PA_REPORTLINE_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_REPORTLINE_TRL.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_REPORTLINE_TRL.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_REPORTLINE_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__PA_REPORTLINE_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__PA_REPORTLINE_TRL.NAME` |  |  |
| `PA_REPORTLINE_ID` | `ADEMPIERE__PA_REPORTLINE_TRL.PA_REPORTLINE_ID` |  |  |
| `PA_REPORTLINE_TRL_UU` | `ADEMPIERE__PA_REPORTLINE_TRL.PA_REPORTLINE_TRL_UU` |  |  |
| `UPDATED` | `ADEMPIERE__PA_REPORTLINE_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_REPORTLINE_TRL.UPDATEDBY` |  |  |
