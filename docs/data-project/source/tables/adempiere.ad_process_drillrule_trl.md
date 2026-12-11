---
title: "ADEMPIERE.AD_PROCESS_DRILLRULE_TRL"
order: 221
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.635568
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_PROCESS_DRILLRULE_TRL

<!-- ekos:manual id="source-adempiere.ad_process_drillrule_trl" -->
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
| 9 | `AD_PROCESS_DRILLRULE_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `AD_PROCESS_DRILLRULE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.AD_PROCESS_DRILLRULE.AD_PROCESS_DRILLRULE_ID](../../source/tables/adempiere.ad_process_drillrule.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_ADPROCESSDRILLRULET |
| → references | [ADEMPIERE.AD_PROCESS_DRILLRULE](../../source/tables/adempiere.ad_process_drillrule.md) | AD_PROCESS_DRILLRULE_ID → AD_PROCESS_DRILLRULE_ID | ADPROCESSDRILLRULE_TRL |

```mermaid
erDiagram
  ADEMPIERE_AD_PROCESS_DRILLRULE_TRL {
    NUMBER AD_CLIENT_ID
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    VARCHAR2 AD_PROCESS_DRILLRULE_TRL_UU
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_PROCESS_DRILLRULE_ID PK,FK
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_AD_PROCESS_DRILLRULE {
    NUMBER AD_PROCESS_DRILLRULE_ID PK
    NUMBER AD_PROCESS_ID FK
    NUMBER AD_TABLE_ID FK
    NUMBER AD_REPORTVIEW_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER AD_PROCESS_PARA_ID FK
  }
  ADEMPIERE_AD_PROCESS_DRILLRULE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_AD_PROCESS_DRILLRULE_TRL }o--|| ADEMPIERE_AD_PROCESS_DRILLRULE : "AD_PROCESS_DRILLRULE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_PROCESS_DRILLRULE_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_PROCESS_DRILLRULE_TRL](../../target/silver/tables/adempiere__ad_process_drillrule_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.AD_CLIENT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.ISTRANSLATED` |  |  |
| `AD_PROCESS_DRILLRULE_TRL_UU` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.AD_PROCESS_DRILLRULE_TRL_UU` |  |  |
| `NAME` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.UPDATEDBY` |  |  |
| `AD_PROCESS_DRILLRULE_ID` | `ADEMPIERE__AD_PROCESS_DRILLRULE_TRL.AD_PROCESS_DRILLRULE_ID` |  |  |
