---
title: "ADEMPIERE.C_DUNNINGLEVEL_TRL"
order: 525
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c113a2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_DUNNINGLEVEL_TRL

<!-- ekos:manual id="source-adempiere.c_dunninglevel_trl" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_LANGUAGE` | `VARCHAR2(6 CHAR)` | NOT NULL |  | PK | [ADEMPIERE.AD_LANGUAGE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) |  |  |  |
| 2 | `C_DUNNINGLEVEL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.C_DUNNINGLEVEL.C_DUNNINGLEVEL_ID](../../source/tables/adempiere.c_dunninglevel.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `PRINTNAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `NOTE` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `ISTRANSLATED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `C_DUNNINGLEVEL_TRL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_LANGUAGE](../../source/tables/adempiere.ad_language.md) | AD_LANGUAGE → AD_LANGUAGE | ADLANGUAGE_CDUNNINGLEVEL |
| → references | [ADEMPIERE.C_DUNNINGLEVEL](../../source/tables/adempiere.c_dunninglevel.md) | C_DUNNINGLEVEL_ID → C_DUNNINGLEVEL_ID | CDUNNINGLEVEL_CDLTRL |

```mermaid
erDiagram
  ADEMPIERE_C_DUNNINGLEVEL_TRL {
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER C_DUNNINGLEVEL_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 PRINTNAME
    VARCHAR2 NOTE
    CHAR ISTRANSLATED
    VARCHAR2 C_DUNNINGLEVEL_TRL_UU
  }
  ADEMPIERE_AD_LANGUAGE {
    VARCHAR2 AD_LANGUAGE PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_PRINTPAPER_ID FK
  }
  ADEMPIERE_C_DUNNINGLEVEL {
    NUMBER C_DUNNINGLEVEL_ID PK
    NUMBER C_DUNNING_ID FK
    NUMBER DUNNING_PRINTFORMAT_ID FK
    NUMBER C_PAYMENTTERM_ID FK
  }
  ADEMPIERE_C_DUNNINGLEVEL_TRL }o--|| ADEMPIERE_AD_LANGUAGE : "AD_LANGUAGE"
  ADEMPIERE_C_DUNNINGLEVEL_TRL }o--|| ADEMPIERE_C_DUNNINGLEVEL : "C_DUNNINGLEVEL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_DUNNINGLEVEL_TRL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_DUNNINGLEVEL_TRL](../../target/silver/tables/adempiere__c_dunninglevel_trl.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_LANGUAGE` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.AD_LANGUAGE` |  |  |
| `C_DUNNINGLEVEL_ID` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.C_DUNNINGLEVEL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.UPDATEDBY` |  |  |
| `PRINTNAME` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.PRINTNAME` |  |  |
| `NOTE` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.NOTE` |  |  |
| `ISTRANSLATED` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.ISTRANSLATED` |  |  |
| `C_DUNNINGLEVEL_TRL_UU` | `ADEMPIERE__C_DUNNINGLEVEL_TRL.C_DUNNINGLEVEL_TRL_UU` |  |  |
