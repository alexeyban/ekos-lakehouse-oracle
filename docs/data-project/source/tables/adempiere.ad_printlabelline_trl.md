---
title: "ADEMPIERE.AD_PRINTLABELLINE_TRL"
order: 213
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.52e815
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PRINTLABELLINE_TRL

<!-- ekos:manual id="source-adempiere.ad_printlabelline_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_PRINTLABELLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_PRINTLABELLINE.AD_PRINTLABELLINE_ID](../../source/tables/adempiere.ad_printlabelline.md) |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PRINTNAME` | `VARCHAR2(60 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `AD_PRINTLABELLINE_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADPLABELLINETRL |
| → references | [ADEMPIERE.AD_PRINTLABELLINE](../../source/tables/adempiere.ad_printlabelline.md) | AD_PRINTLABELLINE_ID → AD_PRINTLABELLINE_ID | ADPRINTLABELLINE_TRL |

```mermaid
erDiagram
  ADEMPIERE_AD_PRINTLABELLINE_TRL {
    NUMBER AD_PRINTLABELLINE_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PRINTNAME
    CHAR ISTRANSLATED
    VARCHAR2 AD_PRINTLABELLINE_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_PRINTLABELLINE {
    NUMBER AD_PRINTLABELLINE_ID PK
    NUMBER AD_PRINTLABEL_ID FK
    NUMBER AD_COLUMN_ID FK
    NUMBER AD_LABELPRINTERFUNCTION_ID FK
  }
  ADEMPIERE_AD_PRINTLABELLINE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_PRINTLABELLINE_TRL }o--|| ADEMPIERE_AD_PRINTLABELLINE : "AD_PRINTLABELLINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PRINTLABELLINE_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PRINTLABELLINE_TRL](../../target/silver/tables/adempiere__ad_printlabelline_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_PRINTLABELLINE_ID` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.AD_PRINTLABELLINE_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.UPDATEDBY` |  |  |
| `PRINTNAME` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.PRINTNAME` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.ISTRANSLATED` |  |  |
| `AD_PRINTLABELLINE_TRL_UU` | `ADEMPIERE__AD_PRINTLABELLINE_TRL.AD_PRINTLABELLINE_TRL_UU` |  |  |
