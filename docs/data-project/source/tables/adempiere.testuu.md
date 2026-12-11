---
title: "ADEMPIERE.TESTUU"
order: 922
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5f6fe0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.TESTUU

<!-- ekos:manual id="source-adempiere.testuu" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 5 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 6 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 9 | `TESTUU_UU` | `VARCHAR2(36 CHAR)` | NOT NULL | yes | PK |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 12 | `VALUE` | `VARCHAR2(40 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_TESTUU |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_TESTUU |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_TESTUU |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_TESTUU |
| ← referenced by | [ADEMPIERE.TESTUUDET](../../source/tables/adempiere.testuudet.md) | ALTTESTUU_UU → TESTUU_UU | ALTTESTUUUU_TESTUUDET |
| ← referenced by | [ADEMPIERE.TESTUUDET](../../source/tables/adempiere.testuudet.md) | TESTUU_UU → TESTUU_UU | TESTUUUU_TESTUUDET |
| ← referenced by | [ADEMPIERE.TESTUU_TRL](../../source/tables/adempiere.testuu_trl.md) | TESTUU_UU → TESTUU_UU | TESTUUUU_TESTUUTRL |

```mermaid
erDiagram
  ADEMPIERE_TESTUU {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    DATE CREATED
    NUMBER CREATEDBY FK
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 TESTUU_UU PK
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
  ADEMPIERE_TESTUUDET {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ALTTESTUU_UU FK
    NUMBER CREATEDBY FK
    VARCHAR2 TESTUUDET_UU PK
    VARCHAR2 TESTUU_UU FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_TESTUU_TRL {
    NUMBER AD_CLIENT_ID FK
    VARCHAR2 AD_LANGUAGE PK,FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    VARCHAR2 TESTUU_UU PK,FK
    NUMBER UPDATEDBY FK
  }
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_TESTUUDET }o--o| ADEMPIERE_TESTUU : "ALTTESTUU_UU"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_TESTUU : "TESTUU_UU"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_TESTUU : "TESTUU_UU"
  ADEMPIERE_TESTUU_TRL }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.TESTUU` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 2 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__TESTUU](../../target/silver/tables/adempiere__testuu.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__TESTUU.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__TESTUU.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__TESTUU.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__TESTUU.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__TESTUU.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__TESTUU.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__TESTUU.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__TESTUU.NAME` |  |  |
| `TESTUU_UU` | `ADEMPIERE__TESTUU.TESTUU_UU` |  |  |
| `UPDATED` | `ADEMPIERE__TESTUU.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__TESTUU.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__TESTUU.VALUE` |  |  |
