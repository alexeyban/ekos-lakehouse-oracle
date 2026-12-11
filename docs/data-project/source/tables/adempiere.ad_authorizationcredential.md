---
title: "ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL"
order: 110
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8f2725
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL

<!-- ekos:manual id="source-adempiere.ad_authorizationcredential" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_AUTHORIZATIONCREDENTIAL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `AD_AUTHORIZATIONCREDENTIAL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `AUTHORIZATIONCLIENTID` | `VARCHAR2(2000 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `AUTHORIZATIONCLIENTSECRET` | `VARCHAR2(2000 CHAR)` | NOT NULL | yes |  |  |  | credential |  |
| 14 | `AUTHORIZATIONREDIRECTURL` | `VARCHAR2(2000 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 15 | `AD_AUTHORIZATIONPROVIDER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.AD_AUTHORIZATIONPROVIDER_ID](../../source/tables/adempiere.ad_authorizationprovider.md) |  |  |  |
| 16 | `AD_AUTHORIZATIONSCOPELIST` | `VARCHAR2(2000 CHAR)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER](../../source/tables/adempiere.ad_authorizationprovider.md) | AD_AUTHORIZATIONPROVIDER_ID → AD_AUTHORIZATIONPROVIDER_ID | ADAUTHORIZATIONPROVIDER_ADAUTH |
| ← referenced by | [ADEMPIERE.AD_AUTHORIZATIONACCOUNT](../../source/tables/adempiere.ad_authorizationaccount.md) | AD_AUTHORIZATIONCREDENTIAL_ID → AD_AUTHORIZATIONCREDENTIAL_ID | ADAUTHORIZATIONCREDENTIAL_ADAU |

```mermaid
erDiagram
  ADEMPIERE_AD_AUTHORIZATIONCREDENTIAL {
    NUMBER AD_AUTHORIZATIONCREDENTIAL_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 AD_AUTHORIZATIONCREDENTIAL_UU
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 AUTHORIZATIONCLIENTID
    VARCHAR2 AUTHORIZATIONCLIENTSECRET
    VARCHAR2 AUTHORIZATIONREDIRECTURL
    NUMBER AD_AUTHORIZATIONPROVIDER_ID FK
    VARCHAR2 AD_AUTHORIZATIONSCOPELIST
  }
  ADEMPIERE_AD_AUTHORIZATIONPROVIDER {
    NUMBER AD_AUTHORIZATIONPROVIDER_ID PK
  }
  ADEMPIERE_AD_AUTHORIZATIONACCOUNT {
    NUMBER AD_AUTHORIZATIONACCOUNT_ID PK
    NUMBER AD_AUTHORIZATIONCREDENTIAL_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_AD_AUTHORIZATIONCREDENTIAL }o--|| ADEMPIERE_AD_AUTHORIZATIONPROVIDER : "AD_AUTHORIZATIONPROVIDER_ID"
  ADEMPIERE_AD_AUTHORIZATIONACCOUNT }o--o| ADEMPIERE_AD_AUTHORIZATIONCREDENTIAL : "AD_AUTHORIZATIONCREDENTIAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL](../../target/silver/tables/adempiere__ad_authorizationcredential.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_AUTHORIZATIONCREDENTIAL_ID` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.AD_AUTHORIZATIONCREDENTIAL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.CREATEDBY` |  |  |
| `HELP` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.ISACTIVE` |  |  |
| `AD_AUTHORIZATIONCREDENTIAL_UU` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.AD_AUTHORIZATIONCREDENTIAL_UU` |  |  |
| `NAME` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.UPDATEDBY` |  |  |
| `AUTHORIZATIONCLIENTID` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.AUTHORIZATIONCLIENTID` |  |  |
| `AUTHORIZATIONCLIENTSECRET` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.AUTHORIZATIONCLIENTSECRET` |  |  |
| `AUTHORIZATIONREDIRECTURL` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.AUTHORIZATIONREDIRECTURL` |  |  |
| `AD_AUTHORIZATIONPROVIDER_ID` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.AD_AUTHORIZATIONPROVIDER_ID` |  |  |
| `AD_AUTHORIZATIONSCOPELIST` | `ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL.AD_AUTHORIZATIONSCOPELIST` |  |  |
