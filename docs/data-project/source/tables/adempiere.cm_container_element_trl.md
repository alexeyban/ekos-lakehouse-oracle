---
title: "ADEMPIERE.CM_CONTAINER_ELEMENT_TRL"
order: 426
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.715b56
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_CONTAINER_ELEMENT_TRL

<!-- ekos:manual id="source-adempiere.cm_container_element_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_CONTAINER_ELEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.CM_CONTAINER_ELEMENT.CM_CONTAINER_ELEMENT_ID](../../source/tables/adempiere.cm_container_element.md) |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 11 | `CONTENTHTML` | `CLOB` | null |  |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 14 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 15 | `CM_CONTAINER_ELEMENT_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_CMCONTAINERELETRL |
| → references | [ADEMPIERE.CM_CONTAINER_ELEMENT](../../source/tables/adempiere.cm_container_element.md) | CM_CONTAINER_ELEMENT_ID → CM_CONTAINER_ELEMENT_ID | CMCONTAINERELEMENT_CMCETRL |

```mermaid
erDiagram
  ADEMPIERE_CM_CONTAINER_ELEMENT_TRL {
    NUMBER CM_CONTAINER_ELEMENT_ID PK,FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR ISTRANSLATED
    CLOB CONTENTHTML
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 CM_CONTAINER_ELEMENT_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_CM_CONTAINER_ELEMENT {
    NUMBER CM_CONTAINER_ELEMENT_ID PK
    NUMBER CM_CONTAINER_ID FK
  }
  ADEMPIERE_CM_CONTAINER_ELEMENT_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_CM_CONTAINER_ELEMENT_TRL }o--|| ADEMPIERE_CM_CONTAINER_ELEMENT : "CM_CONTAINER_ELEMENT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_CONTAINER_ELEMENT_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_CONTAINER_ELEMENT_TRL](../../target/silver/tables/adempiere__cm_container_element_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_CONTAINER_ELEMENT_ID` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.CM_CONTAINER_ELEMENT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.AD_LANGUAGE` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.UPDATEDBY` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.ISTRANSLATED` |  |  |
| `CONTENTHTML` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.CONTENTHTML` |  |  |
| `NAME` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.HELP` |  |  |
| `CM_CONTAINER_ELEMENT_TRL_UU` | `ADEMPIERE__CM_CONTAINER_ELEMENT_TRL.CM_CONTAINER_ELEMENT_TRL_UU` |  |  |
