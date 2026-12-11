---
title: "ADEMPIERE.A_REGISTRATIONATTRIBUTE"
order: 395
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1aec94
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_REGISTRATIONATTRIBUTE

<!-- ekos:manual id="source-adempiere.a_registrationattribute" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_REGISTRATIONATTRIBUTE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `SEQNO` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `AD_REFERENCE_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 13 | `COLUMNNAME` | `VARCHAR2(63 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `AD_REFERENCE_VALUE_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.AD_REFERENCE.AD_REFERENCE_ID](../../source/tables/adempiere.ad_reference.md) |  |  |  |
| 15 | `ISSELFSERVICE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 16 | `A_REGISTRATIONATTRIBUTE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_VALUE_ID → AD_REFERENCE_ID | ADREFERENCEVALUE_AREGATTRIBUTE |
| → references | [ADEMPIERE.AD_REFERENCE](../../source/tables/adempiere.ad_reference.md) | AD_REFERENCE_ID → AD_REFERENCE_ID | ADREFERENCE_AREGATTRIBUTE |
| ← referenced by | [ADEMPIERE.A_REGISTRATIONPRODUCT](../../source/tables/adempiere.a_registrationproduct.md) | A_REGISTRATIONATTRIBUTE_ID → A_REGISTRATIONATTRIBUTE_ID | AREGATTRIBUTE_AREGPRODUCT |
| ← referenced by | [ADEMPIERE.A_REGISTRATIONVALUE](../../source/tables/adempiere.a_registrationvalue.md) | A_REGISTRATIONATTRIBUTE_ID → A_REGISTRATIONATTRIBUTE_ID | AREGATTRIBUTE_AREGVALUE |

```mermaid
erDiagram
  ADEMPIERE_A_REGISTRATIONATTRIBUTE {
    NUMBER A_REGISTRATIONATTRIBUTE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER SEQNO
    NUMBER AD_REFERENCE_ID FK
    VARCHAR2 COLUMNNAME
    NUMBER AD_REFERENCE_VALUE_ID FK
    CHAR ISSELFSERVICE
    VARCHAR2 A_REGISTRATIONATTRIBUTE_UU
  }
  ADEMPIERE_AD_REFERENCE {
    NUMBER AD_REFERENCE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    VARCHAR2 ENTITYTYPE FK
    NUMBER AD_ELEMENT_ID FK
  }
  ADEMPIERE_A_REGISTRATIONPRODUCT {
    NUMBER A_REGISTRATIONATTRIBUTE_ID PK,FK
    NUMBER M_PRODUCT_ID PK,FK
  }
  ADEMPIERE_A_REGISTRATIONVALUE {
    NUMBER A_REGISTRATION_ID PK,FK
    NUMBER A_REGISTRATIONATTRIBUTE_ID PK,FK
  }
  ADEMPIERE_A_REGISTRATIONATTRIBUTE }o--o| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_VALUE_ID"
  ADEMPIERE_A_REGISTRATIONATTRIBUTE }o--|| ADEMPIERE_AD_REFERENCE : "AD_REFERENCE_ID"
  ADEMPIERE_A_REGISTRATIONPRODUCT }o--|| ADEMPIERE_A_REGISTRATIONATTRIBUTE : "A_REGISTRATIONATTRIBUTE_ID"
  ADEMPIERE_A_REGISTRATIONVALUE }o--|| ADEMPIERE_A_REGISTRATIONATTRIBUTE : "A_REGISTRATIONATTRIBUTE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_REGISTRATIONATTRIBUTE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_REGISTRATIONATTRIBUTE](../../target/silver/tables/adempiere__a_registrationattribute.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_REGISTRATIONATTRIBUTE_ID` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.A_REGISTRATIONATTRIBUTE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.DESCRIPTION` |  |  |
| `SEQNO` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.SEQNO` |  |  |
| `AD_REFERENCE_ID` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.AD_REFERENCE_ID` |  |  |
| `COLUMNNAME` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.COLUMNNAME` |  |  |
| `AD_REFERENCE_VALUE_ID` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.AD_REFERENCE_VALUE_ID` |  |  |
| `ISSELFSERVICE` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.ISSELFSERVICE` |  |  |
| `A_REGISTRATIONATTRIBUTE_UU` | `ADEMPIERE__A_REGISTRATIONATTRIBUTE.A_REGISTRATIONATTRIBUTE_UU` |  |  |
