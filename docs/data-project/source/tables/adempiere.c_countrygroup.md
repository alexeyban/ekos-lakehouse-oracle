---
title: "ADEMPIERE.C_COUNTRYGROUP"
order: 506
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.f431d0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_COUNTRYGROUP

<!-- ekos:manual id="source-adempiere.c_countrygroup" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `C_COUNTRYGROUP_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `C_COUNTRYGROUP_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 7 | `DATEFROM` | `DATE` | null | yes |  |  |  |  |  |
| 8 | `DATETO` | `DATE` | null | yes |  |  |  |  |  |
| 9 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 11 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 14 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 15 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_CCOUNTRYGROUP |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_CCOUNTRYGROUP |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_CCOUNTRYGROUP |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_CCOUNTRYGROUP |
| ← referenced by | [ADEMPIERE.C_COUNTRYGROUPCOUNTRY](../../source/tables/adempiere.c_countrygroupcountry.md) | C_COUNTRYGROUP_ID → C_COUNTRYGROUP_ID | CCOUNTRYGROUP_CCOUNTRYGROUPCOU |
| ← referenced by | [ADEMPIERE.C_COUNTRYGROUP_TRL](../../source/tables/adempiere.c_countrygroup_trl.md) | C_COUNTRYGROUP_ID → C_COUNTRYGROUP_ID | CCOUNTRYGROUP_CCOUNTRYGROUPTRL |
| ← referenced by | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | C_COUNTRYGROUPFROM_ID → C_COUNTRYGROUP_ID | CCOUNTRYGROUPFROM_CTAX |
| ← referenced by | [ADEMPIERE.C_TAX](../../source/tables/adempiere.c_tax.md) | C_COUNTRYGROUPTO_ID → C_COUNTRYGROUP_ID | CCOUNTRYGROUPTO_CTAX |

```mermaid
erDiagram
  ADEMPIERE_C_COUNTRYGROUP {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRYGROUP_ID PK
    VARCHAR2 C_COUNTRYGROUP_UU
    DATE CREATED
    NUMBER CREATEDBY FK
    DATE DATEFROM
    DATE DATETO
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY FK
    VARCHAR2 VALUE
  }
  ADEMPIERE_AD_CLIENT {
    NUMBER AD_CLIENT_ID PK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
    NUMBER AD_PASSWORDRULE_ID FK
  }
  ADEMPIERE_AD_ORG {
    NUMBER AD_ORG_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_REPLICATIONSTRATEGY_ID FK
  }
  ADEMPIERE_AD_USER {
    NUMBER AD_USER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER SUPERVISOR_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_JOB_ID FK
    NUMBER C_LOCATION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BP_LOCATION_ID FK
    NUMBER R_DEFAULTMAILTEXT_ID FK
    NUMBER AD_IMAGE_ID FK
  }
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRYGROUPCOUNTRY_ID PK
    NUMBER C_COUNTRYGROUP_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_COUNTRYGROUP_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER C_COUNTRYGROUP_ID PK,FK
    NUMBER CREATEDBY FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_C_TAX {
    NUMBER C_TAX_ID PK
    NUMBER PARENT_TAX_ID FK
    NUMBER C_COUNTRY_ID FK
    NUMBER C_REGION_ID FK
    NUMBER TO_COUNTRY_ID FK
    NUMBER TO_REGION_ID FK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER AD_RULE_ID FK
    NUMBER C_TAXPROVIDER_ID FK
    NUMBER C_COUNTRYGROUPFROM_ID FK
    NUMBER C_COUNTRYGROUPTO_ID FK
  }
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_COUNTRYGROUP }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--o| ADEMPIERE_C_COUNTRYGROUP : "C_COUNTRYGROUP_ID"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_COUNTRYGROUPCOUNTRY }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_C_COUNTRYGROUP : "C_COUNTRYGROUP_ID"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_C_COUNTRYGROUP_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_COUNTRYGROUP : "C_COUNTRYGROUPFROM_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_COUNTRYGROUP : "C_COUNTRYGROUPTO_ID"
  ADEMPIERE_C_TAX }o--o| ADEMPIERE_C_TAX : "PARENT_TAX_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_COUNTRYGROUP` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_COUNTRYGROUP](../../target/silver/tables/adempiere__c_countrygroup.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_COUNTRYGROUP.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_COUNTRYGROUP.AD_ORG_ID` |  |  |
| `C_COUNTRYGROUP_ID` | `ADEMPIERE__C_COUNTRYGROUP.C_COUNTRYGROUP_ID` |  |  |
| `C_COUNTRYGROUP_UU` | `ADEMPIERE__C_COUNTRYGROUP.C_COUNTRYGROUP_UU` |  |  |
| `CREATED` | `ADEMPIERE__C_COUNTRYGROUP.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_COUNTRYGROUP.CREATEDBY` |  |  |
| `DATEFROM` | `ADEMPIERE__C_COUNTRYGROUP.DATEFROM` |  |  |
| `DATETO` | `ADEMPIERE__C_COUNTRYGROUP.DATETO` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_COUNTRYGROUP.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_COUNTRYGROUP.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_COUNTRYGROUP.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__C_COUNTRYGROUP.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__C_COUNTRYGROUP.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_COUNTRYGROUP.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__C_COUNTRYGROUP.VALUE` |  |  |
