---
title: "ADEMPIERE.PP_ORDER_BOMLINE_TRL"
order: 864
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.85a5c3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PP_ORDER_BOMLINE_TRL

<!-- ekos:manual id="source-adempiere.pp_order_bomline_trl" -->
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
| 7 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PP_ORDER_BOMLINE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.PP_ORDER_BOMLINE.PP_ORDER_BOMLINE_ID](../../source/tables/adempiere.pp_order_bomline.md) |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `PP_ORDER_BOMLINE_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGU_PPORDERBOMLINETRL |
| → references | [ADEMPIERE.PP_ORDER_BOMLINE](../../source/tables/adempiere.pp_order_bomline.md) | PP_ORDER_BOMLINE_ID → PP_ORDER_BOMLINE_ID | PPORDERBOMLINE_PPORDERBOMLINET |

```mermaid
erDiagram
  ADEMPIERE_PP_ORDER_BOMLINE_TRL {
    NUMBER AD_CLIENT_ID
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    NUMBER PP_ORDER_BOMLINE_ID PK,FK
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PP_ORDER_BOMLINE_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_PP_ORDER_BOMLINE {
    NUMBER M_PRODUCT_ID FK
    NUMBER C_UOM_ID FK
    NUMBER M_ATTRIBUTESETINSTANCE_ID FK
    NUMBER M_CHANGENOTICE_ID FK
    NUMBER M_LOCATOR_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER PP_ORDER_BOMLINE_ID PK
    NUMBER PP_ORDER_BOM_ID FK
    NUMBER PP_ORDER_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_PP_ORDER_BOMLINE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_PP_ORDER_BOMLINE_TRL }o--|| ADEMPIERE_PP_ORDER_BOMLINE : "PP_ORDER_BOMLINE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PP_ORDER_BOMLINE_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PP_ORDER_BOMLINE_TRL](../../target/silver/tables/adempiere__pp_order_bomline_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.AD_CLIENT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.ISTRANSLATED` |  |  |
| `PP_ORDER_BOMLINE_ID` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.PP_ORDER_BOMLINE_ID` |  |  |
| `UPDATED` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.UPDATEDBY` |  |  |
| `PP_ORDER_BOMLINE_TRL_UU` | `ADEMPIERE__PP_ORDER_BOMLINE_TRL.PP_ORDER_BOMLINE_TRL_UU` |  |  |
