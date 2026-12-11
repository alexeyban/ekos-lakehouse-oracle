---
title: "ADEMPIERE.MFA_RULE"
order: 704
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.fa40f2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.MFA_RULE

<!-- ekos:manual id="source-adempiere.mfa_rule" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `MFA_RULE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `HELP` | `VARCHAR2(2000 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 8 | `MFA_RULE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 10 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 11 | `MFA_METHOD_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.MFA_METHOD.MFA_METHOD_ID](../../source/tables/adempiere.mfa_method.md) |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.MFA_METHOD](../../source/tables/adempiere.mfa_method.md) | MFA_METHOD_ID → MFA_METHOD_ID | MFAMETHOD_MFARULE |

```mermaid
erDiagram
  ADEMPIERE_MFA_RULE {
    NUMBER MFA_RULE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 MFA_RULE_UU
    DATE UPDATED
    NUMBER UPDATEDBY
    NUMBER MFA_METHOD_ID FK
  }
  ADEMPIERE_MFA_METHOD {
    NUMBER MFA_METHOD_ID PK
    NUMBER R_MAILTEXT_ID FK
    NUMBER MFA_ELEMENTPRM_ID FK
  }
  ADEMPIERE_MFA_RULE }o--|| ADEMPIERE_MFA_METHOD : "MFA_METHOD_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.MFA_RULE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__MFA_RULE](../../target/silver/tables/adempiere__mfa_rule.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `MFA_RULE_ID` | `ADEMPIERE__MFA_RULE.MFA_RULE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__MFA_RULE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__MFA_RULE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__MFA_RULE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__MFA_RULE.CREATEDBY` |  |  |
| `HELP` | `ADEMPIERE__MFA_RULE.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__MFA_RULE.ISACTIVE` |  |  |
| `MFA_RULE_UU` | `ADEMPIERE__MFA_RULE.MFA_RULE_UU` |  |  |
| `UPDATED` | `ADEMPIERE__MFA_RULE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__MFA_RULE.UPDATEDBY` |  |  |
| `MFA_METHOD_ID` | `ADEMPIERE__MFA_RULE.MFA_METHOD_ID` |  |  |
