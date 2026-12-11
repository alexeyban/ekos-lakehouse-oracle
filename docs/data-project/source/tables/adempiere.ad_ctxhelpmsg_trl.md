---
title: "ADEMPIERE.AD_CTXHELPMSG_TRL"
order: 129
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bc1b94
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_CTXHELPMSG_TRL

<!-- ekos:manual id="source-adempiere.ad_ctxhelpmsg_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_CTXHELPMSG_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_CTXHELPMSG.AD_CTXHELPMSG_ID](../../source/tables/adempiere.ad_ctxhelpmsg.md) |  |  |  |
| 3 | `AD_CTXHELPMSG_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 4 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 5 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `MSGTEXT` | `VARCHAR2(2000 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CTXHELPMSG](../../source/tables/adempiere.ad_ctxhelpmsg.md) | AD_CTXHELPMSG_ID → AD_CTXHELPMSG_ID | ADCTXHELPMSG_ADCTXHELPMSGTRL |
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGU_ADCTXHELPMSGTRL |

```mermaid
erDiagram
  ADEMPIERE_AD_CTXHELPMSG_TRL {
    NUMBER AD_CLIENT_ID
    NUMBER AD_CTXHELPMSG_ID PK,FK
    VARCHAR2 AD_CTXHELPMSG_TRL_UU
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    VARCHAR2 MSGTEXT
    DATE UPDATED
    NUMBER UPDATEDBY
  }
  ADEMPIERE_AD_CTXHELPMSG {
    NUMBER AD_CTXHELP_ID FK
    NUMBER AD_CTXHELPMSG_ID PK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_CTXHELPMSG_TRL }o--|| ADEMPIERE_AD_CTXHELPMSG : "AD_CTXHELPMSG_ID"
  ADEMPIERE_AD_CTXHELPMSG_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_CTXHELPMSG_TRL` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__AD_CTXHELPMSG_TRL](../../target/silver/tables/adempiere__ad_ctxhelpmsg_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_CTXHELPMSG_TRL.AD_CLIENT_ID` |  |  |
| `AD_CTXHELPMSG_ID` | `ADEMPIERE__AD_CTXHELPMSG_TRL.AD_CTXHELPMSG_ID` |  |  |
| `AD_CTXHELPMSG_TRL_UU` | `ADEMPIERE__AD_CTXHELPMSG_TRL.AD_CTXHELPMSG_TRL_UU` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_CTXHELPMSG_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_CTXHELPMSG_TRL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_CTXHELPMSG_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_CTXHELPMSG_TRL.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_CTXHELPMSG_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_CTXHELPMSG_TRL.ISTRANSLATED` |  |  |
| `MSGTEXT` | `ADEMPIERE__AD_CTXHELPMSG_TRL.MSGTEXT` |  |  |
| `UPDATED` | `ADEMPIERE__AD_CTXHELPMSG_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_CTXHELPMSG_TRL.UPDATEDBY` |  |  |
