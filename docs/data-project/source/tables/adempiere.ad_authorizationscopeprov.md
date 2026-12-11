---
title: "ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV"
order: 112
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e25ba0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV

<!-- ekos:manual id="source-adempiere.ad_authorizationscopeprov" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_AUTHORIZATIONSCOPEPROV_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `AD_AUTHORIZATIONSCOPEPROV_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `AD_AUTHORIZATIONPROVIDER_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER.AD_AUTHORIZATIONPROVIDER_ID](../../source/tables/adempiere.ad_authorizationprovider.md) |  |  |  |
| 11 | `AD_AUTHORIZATIONSCOPE` | `VARCHAR2(10 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `SCOPEURL` | `VARCHAR2(2000 CHAR)` | NOT NULL | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_AUTHORIZATIONPROVIDER](../../source/tables/adempiere.ad_authorizationprovider.md) | AD_AUTHORIZATIONPROVIDER_ID → AD_AUTHORIZATIONPROVIDER_ID | ADAUTHORIZATIONPROVAUTHSCOPEPR |

```mermaid
erDiagram
  ADEMPIERE_AD_AUTHORIZATIONSCOPEPROV {
    NUMBER AD_AUTHORIZATIONSCOPEPROV_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    VARCHAR2 AD_AUTHORIZATIONSCOPEPROV_UU
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER AD_AUTHORIZATIONPROVIDER_ID FK
    VARCHAR2 AD_AUTHORIZATIONSCOPE
    VARCHAR2 SCOPEURL
  }
  ADEMPIERE_AD_AUTHORIZATIONPROVIDER {
    NUMBER AD_AUTHORIZATIONPROVIDER_ID PK
  }
  ADEMPIERE_AD_AUTHORIZATIONSCOPEPROV }o--o| ADEMPIERE_AD_AUTHORIZATIONPROVIDER : "AD_AUTHORIZATIONPROVIDER_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV](../../target/silver/tables/adempiere__ad_authorizationscopeprov.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_AUTHORIZATIONSCOPEPROV_ID` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.AD_AUTHORIZATIONSCOPEPROV_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.ISACTIVE` |  |  |
| `AD_AUTHORIZATIONSCOPEPROV_UU` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.AD_AUTHORIZATIONSCOPEPROV_UU` |  |  |
| `UPDATED` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.UPDATEDBY` |  |  |
| `AD_AUTHORIZATIONPROVIDER_ID` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.AD_AUTHORIZATIONPROVIDER_ID` |  |  |
| `AD_AUTHORIZATIONSCOPE` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.AD_AUTHORIZATIONSCOPE` |  |  |
| `SCOPEURL` | `ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV.SCOPEURL` |  |  |
