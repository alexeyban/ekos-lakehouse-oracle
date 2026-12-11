---
title: "ADEMPIERE.AD_REF_LIST_TRL"
order: 230
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ee77eb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_REF_LIST_TRL

<!-- ekos:manual id="source-adempiere.ad_ref_list_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_REF_LIST_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_REF_LIST.AD_REF_LIST_ID](../../source/tables/adempiere.ad_ref_list.md) |  |  |  |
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
| 13 | `AD_REF_LIST_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | AD_LANGUAGE_REFLISTTRL |
| → references | [ADEMPIERE.AD_REF_LIST](../../source/tables/adempiere.ad_ref_list.md) | AD_REF_LIST_ID → AD_REF_LIST_ID | AD_REFLISTTRL |

```mermaid
erDiagram
  ADEMPIERE_AD_REF_LIST_TRL {
    NUMBER AD_REF_LIST_ID PK,FK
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
    VARCHAR2 AD_REF_LIST_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_REF_LIST {
    NUMBER AD_REF_LIST_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_REFERENCE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_AD_REF_LIST_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_REF_LIST_TRL }o--|| ADEMPIERE_AD_REF_LIST : "AD_REF_LIST_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_REF_LIST_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_REF_LIST_TRL](../../target/silver/tables/adempiere__ad_ref_list_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_REF_LIST_ID` | `ADEMPIERE__AD_REF_LIST_TRL.AD_REF_LIST_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_REF_LIST_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_REF_LIST_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_REF_LIST_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_REF_LIST_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__AD_REF_LIST_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_REF_LIST_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__AD_REF_LIST_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_REF_LIST_TRL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__AD_REF_LIST_TRL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_REF_LIST_TRL.DESCRIPTION` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_REF_LIST_TRL.ISTRANSLATED` |  |  |
| `AD_REF_LIST_TRL_UU` | `ADEMPIERE__AD_REF_LIST_TRL.AD_REF_LIST_TRL_UU` |  |  |
