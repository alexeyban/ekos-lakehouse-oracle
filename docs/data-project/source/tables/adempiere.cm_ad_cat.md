---
title: "ADEMPIERE.CM_AD_CAT"
order: 416
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.20fe14
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.CM_AD_CAT

<!-- ekos:manual id="source-adempiere.cm_ad_cat" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `CM_AD_CAT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `CM_WEBPROJECT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.CM_WEBPROJECT.CM_WEBPROJECT_ID](../../source/tables/adempiere.cm_webproject.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 13 | `CM_AD_CAT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.CM_WEBPROJECT](../../source/tables/adempiere.cm_webproject.md) | CM_WEBPROJECT_ID → CM_WEBPROJECT_ID | CMWEBPROJECT_CMADCAT |
| ← referenced by | [ADEMPIERE.CM_AD](../../source/tables/adempiere.cm_ad.md) | CM_AD_CAT_ID → CM_AD_CAT_ID | CMADCAT_CMAD |
| ← referenced by | [ADEMPIERE.CM_TEMPLATE_AD_CAT](../../source/tables/adempiere.cm_template_ad_cat.md) | CM_AD_CAT_ID → CM_AD_CAT_ID | CMADCAT_CMTEMPLATEADCAT |

```mermaid
erDiagram
  ADEMPIERE_CM_AD_CAT {
    NUMBER CM_AD_CAT_ID PK
    NUMBER CM_WEBPROJECT_ID FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 CM_AD_CAT_UU
  }
  ADEMPIERE_CM_WEBPROJECT {
    NUMBER CM_WEBPROJECT_ID PK
    NUMBER AD_TREECMC_ID FK
    NUMBER AD_TREECMS_ID FK
    NUMBER AD_TREECMM_ID FK
    NUMBER AD_TREECMT_ID FK
  }
  ADEMPIERE_CM_AD {
    NUMBER CM_AD_ID PK
    NUMBER CM_AD_CAT_ID FK
    NUMBER CM_MEDIA_ID FK
  }
  ADEMPIERE_CM_TEMPLATE_AD_CAT {
    NUMBER CM_AD_CAT_ID PK,FK
    NUMBER CM_TEMPLATE_ID PK,FK
  }
  ADEMPIERE_CM_AD_CAT }o--|| ADEMPIERE_CM_WEBPROJECT : "CM_WEBPROJECT_ID"
  ADEMPIERE_CM_AD }o--|| ADEMPIERE_CM_AD_CAT : "CM_AD_CAT_ID"
  ADEMPIERE_CM_TEMPLATE_AD_CAT }o--|| ADEMPIERE_CM_AD_CAT : "CM_AD_CAT_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.CM_AD_CAT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__CM_AD_CAT](../../target/silver/tables/adempiere__cm_ad_cat.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `CM_AD_CAT_ID` | `ADEMPIERE__CM_AD_CAT.CM_AD_CAT_ID` |  |  |
| `CM_WEBPROJECT_ID` | `ADEMPIERE__CM_AD_CAT.CM_WEBPROJECT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__CM_AD_CAT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__CM_AD_CAT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__CM_AD_CAT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__CM_AD_CAT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__CM_AD_CAT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__CM_AD_CAT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__CM_AD_CAT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__CM_AD_CAT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__CM_AD_CAT.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__CM_AD_CAT.HELP` |  |  |
| `CM_AD_CAT_UU` | `ADEMPIERE__CM_AD_CAT.CM_AD_CAT_UU` |  |  |
