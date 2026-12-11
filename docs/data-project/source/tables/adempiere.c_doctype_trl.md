---
title: "ADEMPIERE.C_DOCTYPE_TRL"
order: 522
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a0c82b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_DOCTYPE_TRL

<!-- ekos:manual id="source-adempiere.c_doctype_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_DOCTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_DOCTYPE.C_DOCTYPE_ID](../../source/tables/adempiere.c_doctype.md) |  |  |  |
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
| 12 | `DOCUMENTNOTE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `C_DOCTYPE_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_CDOCTYPETRL |
| → references | [ADEMPIERE.C_DOCTYPE](../../source/tables/adempiere.c_doctype.md) | C_DOCTYPE_ID → C_DOCTYPE_ID | CDOCTYPE_CDOCTYPETRL |

```mermaid
erDiagram
  ADEMPIERE_C_DOCTYPE_TRL {
    NUMBER C_DOCTYPE_ID PK,FK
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
    VARCHAR2 DOCUMENTNOTE
    CHAR ISTRANSLATED
    VARCHAR2 C_DOCTYPE_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_C_DOCTYPE {
    NUMBER C_DOCTYPE_ID PK
    NUMBER C_DOCTYPEPROFORMA_ID FK
    NUMBER C_DOCTYPESHIPMENT_ID FK
    NUMBER C_DOCTYPEINVOICE_ID FK
    NUMBER DOCNOSEQUENCE_ID FK
    NUMBER GL_CATEGORY_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER C_DOCTYPEDIFFERENCE_ID FK
    NUMBER DEFINITESEQUENCE_ID FK
  }
  ADEMPIERE_C_DOCTYPE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_DOCTYPE_TRL }o--|| ADEMPIERE_C_DOCTYPE : "C_DOCTYPE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEDIFFERENCE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEINVOICE_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPEPROFORMA_ID"
  ADEMPIERE_C_DOCTYPE }o--o| ADEMPIERE_C_DOCTYPE : "C_DOCTYPESHIPMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_DOCTYPE_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_DOCTYPE_TRL](../../target/silver/tables/adempiere__c_doctype_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_DOCTYPE_ID` | `ADEMPIERE__C_DOCTYPE_TRL.C_DOCTYPE_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__C_DOCTYPE_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_DOCTYPE_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_DOCTYPE_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_DOCTYPE_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_DOCTYPE_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_DOCTYPE_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_DOCTYPE_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_DOCTYPE_TRL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_DOCTYPE_TRL.NAME` |  |  |
| `PRINTNAME` | `ADEMPIERE__C_DOCTYPE_TRL.PRINTNAME` |  |  |
| `DOCUMENTNOTE` | `ADEMPIERE__C_DOCTYPE_TRL.DOCUMENTNOTE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__C_DOCTYPE_TRL.ISTRANSLATED` |  |  |
| `C_DOCTYPE_TRL_UU` | `ADEMPIERE__C_DOCTYPE_TRL.C_DOCTYPE_TRL_UU` |  |  |
