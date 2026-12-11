---
title: "ADEMPIERE.GL_JOURNALGENERATORSOURCE"
order: 665
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.0862cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.GL_JOURNALGENERATORSOURCE

<!-- ekos:manual id="source-adempiere.gl_journalgeneratorsource" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `GL_JOURNALGENERATORSOURCE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `GL_JOURNALGENERATORLINE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.GL_JOURNALGENERATORLINE.GL_JOURNALGENERATORLINE_ID](../../source/tables/adempiere.gl_journalgeneratorline.md) |  |  |  |
| 11 | `C_ELEMENTVALUE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENTVALUE_ID](../../source/tables/adempiere.c_elementvalue.md) |  |  |  |
| 12 | `AMTMULTIPLIER` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 13 | `ROUNDFACTOR` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 14 | `GL_CATEGORY_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.GL_CATEGORY.GL_CATEGORY_ID](../../source/tables/adempiere.gl_category.md) |  |  |  |
| 15 | `GL_JOURNALGENERATORSOURCE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ELEMENTVALUE](../../source/tables/adempiere.c_elementvalue.md) | C_ELEMENTVALUE_ID → C_ELEMENTVALUE_ID | CELEMENTVALUE_QSSJOURNALGENERA |
| → references | [ADEMPIERE.GL_CATEGORY](../../source/tables/adempiere.gl_category.md) | GL_CATEGORY_ID → GL_CATEGORY_ID | GLCATEGORY_GLJOURNALGENERATORS |
| → references | [ADEMPIERE.GL_JOURNALGENERATORLINE](../../source/tables/adempiere.gl_journalgeneratorline.md) | GL_JOURNALGENERATORLINE_ID → GL_JOURNALGENERATORLINE_ID | QSSJOURNALGENERATORLINE_QSSJOU |

```mermaid
erDiagram
  ADEMPIERE_GL_JOURNALGENERATORSOURCE {
    NUMBER GL_JOURNALGENERATORSOURCE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 HELP
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER GL_JOURNALGENERATORLINE_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER AMTMULTIPLIER
    NUMBER ROUNDFACTOR
    NUMBER GL_CATEGORY_ID FK
    VARCHAR2 GL_JOURNALGENERATORSOURCE_UU
  }
  ADEMPIERE_C_ELEMENTVALUE {
    NUMBER C_ELEMENTVALUE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_GL_CATEGORY {
    NUMBER GL_CATEGORY_ID PK
  }
  ADEMPIERE_GL_JOURNALGENERATORLINE {
    NUMBER GL_JOURNALGENERATORLINE_ID PK
    NUMBER GL_JOURNALGENERATOR_ID FK
    NUMBER C_ELEMENTVALUEDR_ID FK
    NUMBER C_ELEMENTVALUECR_ID FK
    NUMBER C_BPARTNER_ID FK
  }
  ADEMPIERE_GL_JOURNALGENERATORSOURCE }o--|| ADEMPIERE_C_ELEMENTVALUE : "C_ELEMENTVALUE_ID"
  ADEMPIERE_GL_JOURNALGENERATORSOURCE }o--o| ADEMPIERE_GL_CATEGORY : "GL_CATEGORY_ID"
  ADEMPIERE_GL_JOURNALGENERATORSOURCE }o--|| ADEMPIERE_GL_JOURNALGENERATORLINE : "GL_JOURNALGENERATORLINE_ID"
  ADEMPIERE_GL_JOURNALGENERATORLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "C_ELEMENTVALUECR_ID"
  ADEMPIERE_GL_JOURNALGENERATORLINE }o--o| ADEMPIERE_C_ELEMENTVALUE : "C_ELEMENTVALUEDR_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.GL_JOURNALGENERATORSOURCE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__GL_JOURNALGENERATORSOURCE](../../target/silver/tables/adempiere__gl_journalgeneratorsource.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `GL_JOURNALGENERATORSOURCE_ID` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.GL_JOURNALGENERATORSOURCE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.CREATEDBY` |  |  |
| `HELP` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.UPDATEDBY` |  |  |
| `GL_JOURNALGENERATORLINE_ID` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.GL_JOURNALGENERATORLINE_ID` |  |  |
| `C_ELEMENTVALUE_ID` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.C_ELEMENTVALUE_ID` |  |  |
| `AMTMULTIPLIER` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.AMTMULTIPLIER` |  |  |
| `ROUNDFACTOR` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.ROUNDFACTOR` |  |  |
| `GL_CATEGORY_ID` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.GL_CATEGORY_ID` |  |  |
| `GL_JOURNALGENERATORSOURCE_UU` | `ADEMPIERE__GL_JOURNALGENERATORSOURCE.GL_JOURNALGENERATORSOURCE_UU` |  |  |
