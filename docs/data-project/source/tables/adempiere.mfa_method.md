---
title: "ADEMPIERE.MFA_METHOD"
order: 701
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.de15c5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.MFA_METHOD

<!-- ekos:manual id="source-adempiere.mfa_method" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `MFA_METHOD_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `MFA_METHOD_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 12 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 13 | `METHOD` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 14 | `MFATYPE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `MFAISSUER` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 16 | `MFAALLOWEDTIMEDISCREPANCY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 17 | `MFATIMEPROVIDER` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 18 | `MFATIMESERVER` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `EXPIREINMINUTES` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 20 | `R_MAILTEXT_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.R_MAILTEXT.R_MAILTEXT_ID](../../source/tables/adempiere.r_mailtext.md) |  |  |  |
| 21 | `MFA_ELEMENTPRM_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.AD_ELEMENT.AD_ELEMENT_ID](../../source/tables/adempiere.ad_element.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.AD_ELEMENT](../../source/tables/adempiere.ad_element.md) | MFA_ELEMENTPRM_ID → AD_ELEMENT_ID | MFAELEMENTPRM_MFAMETHOD |
| → references | [ADEMPIERE.R_MAILTEXT](../../source/tables/adempiere.r_mailtext.md) | R_MAILTEXT_ID → R_MAILTEXT_ID | RMAILTEXT_MFAMETHOD |
| ← referenced by | [ADEMPIERE.MFA_REGISTRATION](../../source/tables/adempiere.mfa_registration.md) | MFA_METHOD_ID → MFA_METHOD_ID | MFAMETHOD_MFAREGISTRATION |
| ← referenced by | [ADEMPIERE.MFA_RULE](../../source/tables/adempiere.mfa_rule.md) | MFA_METHOD_ID → MFA_METHOD_ID | MFAMETHOD_MFARULE |

```mermaid
erDiagram
  ADEMPIERE_MFA_METHOD {
    NUMBER MFA_METHOD_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 MFA_METHOD_UU
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 METHOD
    CHAR MFATYPE
    VARCHAR2 MFAISSUER
    NUMBER MFAALLOWEDTIMEDISCREPANCY
    CHAR MFATIMEPROVIDER
    VARCHAR2 MFATIMESERVER
    NUMBER EXPIREINMINUTES
    NUMBER R_MAILTEXT_ID FK
    NUMBER MFA_ELEMENTPRM_ID FK
  }
  ADEMPIERE_AD_ELEMENT {
    NUMBER AD_ELEMENT_ID PK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_R_MAILTEXT {
    NUMBER R_MAILTEXT_ID PK
  }
  ADEMPIERE_MFA_REGISTRATION {
    NUMBER MFA_REGISTRATION_ID PK
    NUMBER MFA_METHOD_ID FK
    NUMBER AD_USER_ID FK
  }
  ADEMPIERE_MFA_RULE {
    NUMBER MFA_RULE_ID PK
    NUMBER MFA_METHOD_ID FK
  }
  ADEMPIERE_MFA_METHOD }o--o| ADEMPIERE_AD_ELEMENT : "MFA_ELEMENTPRM_ID"
  ADEMPIERE_MFA_METHOD }o--o| ADEMPIERE_R_MAILTEXT : "R_MAILTEXT_ID"
  ADEMPIERE_MFA_REGISTRATION }o--|| ADEMPIERE_MFA_METHOD : "MFA_METHOD_ID"
  ADEMPIERE_MFA_RULE }o--|| ADEMPIERE_MFA_METHOD : "MFA_METHOD_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.MFA_METHOD` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__MFA_METHOD](../../target/silver/tables/adempiere__mfa_method.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `MFA_METHOD_ID` | `ADEMPIERE__MFA_METHOD.MFA_METHOD_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__MFA_METHOD.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__MFA_METHOD.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__MFA_METHOD.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__MFA_METHOD.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__MFA_METHOD.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__MFA_METHOD.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__MFA_METHOD.ISACTIVE` |  |  |
| `MFA_METHOD_UU` | `ADEMPIERE__MFA_METHOD.MFA_METHOD_UU` |  |  |
| `NAME` | `ADEMPIERE__MFA_METHOD.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__MFA_METHOD.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__MFA_METHOD.UPDATEDBY` |  |  |
| `METHOD` | `ADEMPIERE__MFA_METHOD.METHOD` |  |  |
| `MFATYPE` | `ADEMPIERE__MFA_METHOD.MFATYPE` |  |  |
| `MFAISSUER` | `ADEMPIERE__MFA_METHOD.MFAISSUER` |  |  |
| `MFAALLOWEDTIMEDISCREPANCY` | `ADEMPIERE__MFA_METHOD.MFAALLOWEDTIMEDISCREPANCY` |  |  |
| `MFATIMEPROVIDER` | `ADEMPIERE__MFA_METHOD.MFATIMEPROVIDER` |  |  |
| `MFATIMESERVER` | `ADEMPIERE__MFA_METHOD.MFATIMESERVER` |  |  |
| `EXPIREINMINUTES` | `ADEMPIERE__MFA_METHOD.EXPIREINMINUTES` |  |  |
| `R_MAILTEXT_ID` | `ADEMPIERE__MFA_METHOD.R_MAILTEXT_ID` |  |  |
| `MFA_ELEMENTPRM_ID` | `ADEMPIERE__MFA_METHOD.MFA_ELEMENTPRM_ID` |  |  |
