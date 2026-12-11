---
title: "ADEMPIERE.R_MAILTEXT_TRL"
order: 897
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.304d0a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_MAILTEXT_TRL

<!-- ekos:manual id="source-adempiere.r_mailtext_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_MAILTEXT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  |  |  |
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
| 12 | `MAILHEADER` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 13 | `MAILTEXT2` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 14 | `MAILTEXT3` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `R_MAILTEXT_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `MAILTEXT` | `CLOB` | null |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_RMAILTEXTTRL |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | R_MAILTEXT_ID → R_MAILTEXT_ID | RMAILTEXT_RMAILTEXTTRL |

```mermaid
erDiagram
  ADEMPIERE_R_MAILTEXT_TRL {
    NUMBER R_MAILTEXT_ID PK,FK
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
    VARCHAR2 MAILHEADER
    VARCHAR2 MAILTEXT2
    VARCHAR2 MAILTEXT3
    VARCHAR2 R_MAILTEXT_TRL_UU
    CLOB MAILTEXT
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_R_MAILTEXT {
    NUMBER R_MAILTEXT_ID PK
  }
  ADEMPIERE_R_MAILTEXT_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_R_MAILTEXT_TRL }o--|| ADEMPIERE_R_MAILTEXT : "R_MAILTEXT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_MAILTEXT_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_MAILTEXT_TRL](../../target/silver/tables/adempiere__r_mailtext_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_MAILTEXT_ID` | `ADEMPIERE__R_MAILTEXT_TRL.R_MAILTEXT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__R_MAILTEXT_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_MAILTEXT_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_MAILTEXT_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_MAILTEXT_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_MAILTEXT_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_MAILTEXT_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_MAILTEXT_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_MAILTEXT_TRL.UPDATEDBY` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__R_MAILTEXT_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__R_MAILTEXT_TRL.NAME` |  |  |
| `MAILHEADER` | `ADEMPIERE__R_MAILTEXT_TRL.MAILHEADER` |  |  |
| `MAILTEXT2` | `ADEMPIERE__R_MAILTEXT_TRL.MAILTEXT2` |  |  |
| `MAILTEXT3` | `ADEMPIERE__R_MAILTEXT_TRL.MAILTEXT3` |  |  |
| `R_MAILTEXT_TRL_UU` | `ADEMPIERE__R_MAILTEXT_TRL.R_MAILTEXT_TRL_UU` |  |  |
| `MAILTEXT` | `ADEMPIERE__R_MAILTEXT_TRL.MAILTEXT` |  |  |
