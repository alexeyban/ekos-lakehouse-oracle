---
title: "ADEMPIERE.PA_REPORTCOLUMN_TRL"
order: 849
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1db7a0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_REPORTCOLUMN_TRL

<!-- ekos:manual id="source-adempiere.pa_reportcolumn_trl" -->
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
| 9 | `NAME` | `VARCHAR2(255 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PA_REPORTCOLUMN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.PA_REPORTCOLUMN.PA_REPORTCOLUMN_ID](../../source/tables/adempiere.pa_reportcolumn.md) |  |  |  |
| 11 | `PA_REPORTCOLUMN_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 13 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_PAREPORTCOLUMNTRL |
| → references | [ADEMPIERE.PA_REPORTCOLUMN](../../source/tables/adempiere.pa_reportcolumn.md) | PA_REPORTCOLUMN_ID → PA_REPORTCOLUMN_ID | PAREPORTCOLUMN_PAREPORTCOLUMNT |

```mermaid
erDiagram
  ADEMPIERE_PA_REPORTCOLUMN_TRL {
    NUMBER AD_CLIENT_ID
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    VARCHAR2 NAME
    NUMBER PA_REPORTCOLUMN_ID PK,FK
    VARCHAR2 PA_REPORTCOLUMN_TRL_UU
    DATE UPDATED
    NUMBER UPDATEDBY
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_PA_REPORTCOLUMN {
    NUMBER PA_REPORTCOLUMN_ID PK
    NUMBER PA_REPORTCOLUMNSET_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER OPER_1_ID FK
    NUMBER OPER_2_ID FK
    NUMBER ORG_ID FK
    NUMBER C_ELEMENTVALUE_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER AD_ORGTRX_ID FK
  }
  ADEMPIERE_PA_REPORTCOLUMN_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_PA_REPORTCOLUMN_TRL }o--|| ADEMPIERE_PA_REPORTCOLUMN : "PA_REPORTCOLUMN_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_1_ID"
  ADEMPIERE_PA_REPORTCOLUMN }o--o| ADEMPIERE_PA_REPORTCOLUMN : "OPER_2_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_REPORTCOLUMN_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_REPORTCOLUMN_TRL](../../target/silver/tables/adempiere__pa_reportcolumn_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.AD_CLIENT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.NAME` |  |  |
| `PA_REPORTCOLUMN_ID` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.PA_REPORTCOLUMN_ID` |  |  |
| `PA_REPORTCOLUMN_TRL_UU` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.PA_REPORTCOLUMN_TRL_UU` |  |  |
| `UPDATED` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_REPORTCOLUMN_TRL.UPDATEDBY` |  |  |
