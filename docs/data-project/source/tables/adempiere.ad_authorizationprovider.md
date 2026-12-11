---
title: "ADEMPIERE.AD_AUTHORIZATIONPROVIDER"
order: 111
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1a924d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_AUTHORIZATIONPROVIDER

<!-- ekos:manual id="source-adempiere.ad_authorizationprovider" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_AUTHORIZATIONPROVIDER_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `AD_AUTHORIZATIONPROVIDER_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `AUTHORIZATIONENDPOINT` | `VARCHAR2(2000 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 14 | `TOKENENDPOINT` | `VARCHAR2(2000 CHAR)` | NOT NULL | yes |  |  |  | credential |  |
| 15 | `REVOKEENDPOINT` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `AD_AUTHORIZATIONTYPE` | `VARCHAR2(10 CHAR)` | NOT NULL |  |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL](../../source/tables/adempiere.ad_authorizationcredential.md) | AD_AUTHORIZATIONPROVIDER_ID → AD_AUTHORIZATIONPROVIDER_ID | ADAUTHORIZATIONPROVIDER_ADAUTH |
| ← referenced by | [ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV](../../source/tables/adempiere.ad_authorizationscopeprov.md) | AD_AUTHORIZATIONPROVIDER_ID → AD_AUTHORIZATIONPROVIDER_ID | ADAUTHORIZATIONPROVAUTHSCOPEPR |

```mermaid
erDiagram
  ADEMPIERE_AD_AUTHORIZATIONPROVIDER {
    NUMBER AD_AUTHORIZATIONPROVIDER_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 AD_AUTHORIZATIONPROVIDER_UU
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 AUTHORIZATIONENDPOINT
    VARCHAR2 TOKENENDPOINT
    VARCHAR2 REVOKEENDPOINT
    VARCHAR2 AD_AUTHORIZATIONTYPE
  }
  ADEMPIERE_AD_AUTHORIZATIONCREDENTIAL {
    NUMBER AD_AUTHORIZATIONCREDENTIAL_ID PK
    NUMBER AD_AUTHORIZATIONPROVIDER_ID FK
  }
  ADEMPIERE_AD_AUTHORIZATIONSCOPEPROV {
    NUMBER AD_AUTHORIZATIONSCOPEPROV_ID PK
    NUMBER AD_AUTHORIZATIONPROVIDER_ID FK
  }
  ADEMPIERE_AD_AUTHORIZATIONCREDENTIAL }o--|| ADEMPIERE_AD_AUTHORIZATIONPROVIDER : "AD_AUTHORIZATIONPROVIDER_ID"
  ADEMPIERE_AD_AUTHORIZATIONSCOPEPROV }o--o| ADEMPIERE_AD_AUTHORIZATIONPROVIDER : "AD_AUTHORIZATIONPROVIDER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONPROVIDER` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_AUTHORIZATIONPROVIDER](../../target/silver/tables/adempiere__ad_authorizationprovider.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_AUTHORIZATIONPROVIDER_ID` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.AD_AUTHORIZATIONPROVIDER_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.ISACTIVE` |  |  |
| `AD_AUTHORIZATIONPROVIDER_UU` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.AD_AUTHORIZATIONPROVIDER_UU` |  |  |
| `NAME` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.UPDATEDBY` |  |  |
| `AUTHORIZATIONENDPOINT` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.AUTHORIZATIONENDPOINT` |  |  |
| `TOKENENDPOINT` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.TOKENENDPOINT` |  |  |
| `REVOKEENDPOINT` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.REVOKEENDPOINT` |  |  |
| `AD_AUTHORIZATIONTYPE` | `ADEMPIERE__AD_AUTHORIZATIONPROVIDER.AD_AUTHORIZATIONTYPE` |  |  |
