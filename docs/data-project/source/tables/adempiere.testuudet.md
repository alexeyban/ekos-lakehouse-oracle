---
title: "ADEMPIERE.TESTUUDET"
order: 923
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b49d28
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.TESTUUDET

<!-- ekos:manual id="source-adempiere.testuudet" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_CLIENT.AD_CLIENT_ID](../../source/tables/adempiere.ad_client.md) |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_ORG.AD_ORG_ID](../../source/tables/adempiere.ad_org.md) |  |  |  |
| 3 | `ALTTESTUU_UU` | `VARCHAR2(36 CHAR)` | null | yes |  | [ADEMPIERE.TESTUU.TESTUU_UU](../../source/tables/adempiere.testuu.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 8 | `TESTUUDET_UU` | `VARCHAR2(36 CHAR)` | NOT NULL | yes | PK |  |  |  |  |
| 9 | `TESTUU_UU` | `VARCHAR2(36 CHAR)` | NOT NULL |  |  | [ADEMPIERE.TESTUU.TESTUU_UU](../../source/tables/adempiere.testuu.md) |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_USER.AD_USER_ID](../../source/tables/adempiere.ad_user.md) |  |  |  |
| 12 | `TESTUU_UUS` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_CLIENT](../../source/tables/adempiere.ad_client.md) | AD_CLIENT_ID → AD_CLIENT_ID | ADCLIENT_TESTUUDET |
| → references | [ADEMPIERE.AD_ORG](../../source/tables/adempiere.ad_org.md) | AD_ORG_ID → AD_ORG_ID | ADORG_TESTUUDET |
| → references | [ADEMPIERE.TESTUU](../../source/tables/adempiere.testuu.md) | ALTTESTUU_UU → TESTUU_UU | ALTTESTUUUU_TESTUUDET |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | CREATEDBY → AD_USER_ID | CREATEDBY_TESTUUDET |
| → references | [ADEMPIERE.TESTUU](../../source/tables/adempiere.testuu.md) | TESTUU_UU → TESTUU_UU | TESTUUUU_TESTUUDET |
| → references | [ADEMPIERE.AD_USER](../../source/tables/adempiere.ad_user.md) | UPDATEDBY → AD_USER_ID | UPDATEDBY_TESTUUDET |

```mermaid
erDiagram
  ADEMPIERE_TESTUUDET {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ALTTESTUU_UU FK
    DATE CREATED
    NUMBER CREATEDBY FK
    CHAR ISACTIVE
    VARCHAR2 NAME
    VARCHAR2 TESTUUDET_UU PK
    VARCHAR2 TESTUU_UU FK
    DATE UPDATED
    NUMBER UPDATEDBY FK
    VARCHAR2 TESTUU_UUS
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
  ADEMPIERE_TESTUU {
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER CREATEDBY FK
    VARCHAR2 TESTUU_UU PK
    NUMBER UPDATEDBY FK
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
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_TESTUUDET }o--o| ADEMPIERE_TESTUU : "ALTTESTUU_UU"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_TESTUU : "TESTUU_UU"
  ADEMPIERE_TESTUUDET }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_ORG }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_USER : "CREATEDBY"
  ADEMPIERE_TESTUU }o--|| ADEMPIERE_AD_USER : "UPDATEDBY"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_ORG : "AD_ORGTRX_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SUPERVISOR_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_CLIENT : "AD_CLIENT_ID"
  ADEMPIERE_AD_USER }o--|| ADEMPIERE_AD_ORG : "AD_ORG_ID"
  ADEMPIERE_AD_USER }o--o| ADEMPIERE_AD_USER : "SALESREP_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.TESTUUDET` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__TESTUUDET](../../target/silver/tables/adempiere__testuudet.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__TESTUUDET.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__TESTUUDET.AD_ORG_ID` |  |  |
| `ALTTESTUU_UU` | `ADEMPIERE__TESTUUDET.ALTTESTUU_UU` |  |  |
| `CREATED` | `ADEMPIERE__TESTUUDET.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__TESTUUDET.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__TESTUUDET.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__TESTUUDET.NAME` |  |  |
| `TESTUUDET_UU` | `ADEMPIERE__TESTUUDET.TESTUUDET_UU` |  |  |
| `TESTUU_UU` | `ADEMPIERE__TESTUUDET.TESTUU_UU` |  |  |
| `UPDATED` | `ADEMPIERE__TESTUUDET.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__TESTUUDET.UPDATEDBY` |  |  |
| `TESTUU_UUS` | `ADEMPIERE__TESTUUDET.TESTUU_UUS` |  |  |
