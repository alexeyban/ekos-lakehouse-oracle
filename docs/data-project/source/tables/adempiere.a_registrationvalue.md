---
title: "ADEMPIERE.A_REGISTRATIONVALUE"
order: 397
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.7fd20d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_REGISTRATIONVALUE

<!-- ekos:manual id="source-adempiere.a_registrationvalue" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_REGISTRATION_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.A_REGISTRATION.A_REGISTRATION_ID](../../source/tables/adempiere.a_registration.md) |  |  |  |
| 2 | `A_REGISTRATIONATTRIBUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.A_REGISTRATIONATTRIBUTE_ID](../../source/tables/adempiere.a_registrationattribute.md) |  |  |  |
| 3 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 7 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 8 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 9 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 12 | `A_REGISTRATIONVALUE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.A_REGISTRATIONATTRIBUTE](../../source/tables/adempiere.a_registrationattribute.md) | A_REGISTRATIONATTRIBUTE_ID → A_REGISTRATIONATTRIBUTE_ID | AREGATTRIBUTE_AREGVALUE |
| → references | [ADEMPIERE.A_REGISTRATION](../../source/tables/adempiere.a_registration.md) | A_REGISTRATION_ID → A_REGISTRATION_ID | AREGISTRATION_AREGVALUE |

```mermaid
erDiagram
  ADEMPIERE_A_REGISTRATIONVALUE {
    NUMBER A_REGISTRATION_ID PK,FK
    NUMBER A_REGISTRATIONATTRIBUTE_ID PK,FK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 A_REGISTRATIONVALUE_UU
  }
  ADEMPIERE_A_REGISTRATIONATTRIBUTE {
    NUMBER A_REGISTRATIONATTRIBUTE_ID PK
    NUMBER AD_REFERENCE_ID FK
    NUMBER AD_REFERENCE_VALUE_ID FK
  }
  ADEMPIERE_A_REGISTRATION {
    NUMBER A_REGISTRATION_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_A_REGISTRATIONVALUE }o--|| ADEMPIERE_A_REGISTRATIONATTRIBUTE : "A_REGISTRATIONATTRIBUTE_ID"
  ADEMPIERE_A_REGISTRATIONVALUE }o--|| ADEMPIERE_A_REGISTRATION : "A_REGISTRATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_REGISTRATIONVALUE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users, deleted_by_cascade) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_REGISTRATIONVALUE](../../target/silver/tables/adempiere__a_registrationvalue.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_REGISTRATION_ID` | `ADEMPIERE__A_REGISTRATIONVALUE.A_REGISTRATION_ID` |  |  |
| `A_REGISTRATIONATTRIBUTE_ID` | `ADEMPIERE__A_REGISTRATIONVALUE.A_REGISTRATIONATTRIBUTE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_REGISTRATIONVALUE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_REGISTRATIONVALUE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_REGISTRATIONVALUE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__A_REGISTRATIONVALUE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_REGISTRATIONVALUE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_REGISTRATIONVALUE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_REGISTRATIONVALUE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__A_REGISTRATIONVALUE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_REGISTRATIONVALUE.DESCRIPTION` |  |  |
| `A_REGISTRATIONVALUE_UU` | `ADEMPIERE__A_REGISTRATIONVALUE.A_REGISTRATIONVALUE_UU` |  |  |
