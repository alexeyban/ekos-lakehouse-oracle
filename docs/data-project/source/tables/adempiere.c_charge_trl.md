---
title: "ADEMPIERE.C_CHARGE_TRL"
order: 496
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.75a014
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CHARGE_TRL

<!-- ekos:manual id="source-adempiere.c_charge_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `C_CHARGE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_CHARGE.C_CHARGE_ID](../../source/tables/adempiere.c_charge.md) |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `C_CHARGE_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGU_CCHARGETRL |
| → references | [ADEMPIERE.C_CHARGE](../../source/tables/adempiere.c_charge.md) | C_CHARGE_ID → C_CHARGE_ID | CCHARGE_CCHARGETRL |

```mermaid
erDiagram
  ADEMPIERE_C_CHARGE_TRL {
    NUMBER AD_CLIENT_ID
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID
    NUMBER C_CHARGE_ID PK,FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    CHAR ISTRANSLATED
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 C_CHARGE_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_C_CHARGE {
    NUMBER C_CHARGE_ID PK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CHARGETYPE_ID FK
  }
  ADEMPIERE_C_CHARGE_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_CHARGE_TRL }o--|| ADEMPIERE_C_CHARGE : "C_CHARGE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CHARGE_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_CHARGE_TRL](../../target/silver/tables/adempiere__c_charge_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_CHARGE_TRL.AD_CLIENT_ID` |  |  |
| `AD_LANGUAGE` | `ADEMPIERE__C_CHARGE_TRL.AD_LANGUAGE` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CHARGE_TRL.AD_ORG_ID` |  |  |
| `C_CHARGE_ID` | `ADEMPIERE__C_CHARGE_TRL.C_CHARGE_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_CHARGE_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CHARGE_TRL.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_CHARGE_TRL.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CHARGE_TRL.ISACTIVE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__C_CHARGE_TRL.ISTRANSLATED` |  |  |
| `NAME` | `ADEMPIERE__C_CHARGE_TRL.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__C_CHARGE_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CHARGE_TRL.UPDATEDBY` |  |  |
| `C_CHARGE_TRL_UU` | `ADEMPIERE__C_CHARGE_TRL.C_CHARGE_TRL_UU` |  |  |
