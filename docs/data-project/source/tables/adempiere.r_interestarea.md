---
title: "ADEMPIERE.R_INTERESTAREA"
order: 888
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8139e6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_INTERESTAREA

<!-- ekos:manual id="source-adempiere.r_interestarea" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_INTERESTAREA_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `ISSELFSERVICE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `R_INTERESTAREA_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.AD_LDAPACCESS](../../source/tables/adempiere.ad_ldapaccess.md) | R_INTERESTAREA_ID → R_INTERESTAREA_ID | RINTERESTAREA_ADLDAPACCESS |
| ← referenced by | [ADEMPIERE.R_CONTACTINTEREST](../../source/tables/adempiere.r_contactinterest.md) | R_INTERESTAREA_ID → R_INTERESTAREA_ID | RINTERESTAREA_RCONTACTINTEREST |

```mermaid
erDiagram
  ADEMPIERE_R_INTERESTAREA {
    NUMBER R_INTERESTAREA_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    CHAR ISSELFSERVICE
    VARCHAR2 VALUE
    VARCHAR2 R_INTERESTAREA_UU
  }
  ADEMPIERE_AD_LDAPACCESS {
    NUMBER AD_LDAPACCESS_ID PK
    NUMBER AD_LDAPPROCESSOR_ID FK
    NUMBER AD_USER_ID FK
    NUMBER R_INTERESTAREA_ID FK
  }
  ADEMPIERE_R_CONTACTINTEREST {
    NUMBER R_INTERESTAREA_ID PK,FK
    NUMBER AD_USER_ID PK,FK
  }
  ADEMPIERE_AD_LDAPACCESS }o--o| ADEMPIERE_R_INTERESTAREA : "R_INTERESTAREA_ID"
  ADEMPIERE_R_CONTACTINTEREST }o--|| ADEMPIERE_R_INTERESTAREA : "R_INTERESTAREA_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_INTERESTAREA` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_INTERESTAREA](../../target/silver/tables/adempiere__r_interestarea.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_INTERESTAREA_ID` | `ADEMPIERE__R_INTERESTAREA.R_INTERESTAREA_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_INTERESTAREA.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_INTERESTAREA.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_INTERESTAREA.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_INTERESTAREA.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_INTERESTAREA.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_INTERESTAREA.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_INTERESTAREA.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__R_INTERESTAREA.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__R_INTERESTAREA.DESCRIPTION` |  |  |
| `ISSELFSERVICE` | `ADEMPIERE__R_INTERESTAREA.ISSELFSERVICE` |  |  |
| `VALUE` | `ADEMPIERE__R_INTERESTAREA.VALUE` |  |  |
| `R_INTERESTAREA_UU` | `ADEMPIERE__R_INTERESTAREA.R_INTERESTAREA_UU` |  |  |
