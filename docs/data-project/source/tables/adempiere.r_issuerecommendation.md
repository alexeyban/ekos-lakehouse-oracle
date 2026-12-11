---
title: "ADEMPIERE.R_ISSUERECOMMENDATION"
order: 891
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a4294b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.R_ISSUERECOMMENDATION

<!-- ekos:manual id="source-adempiere.r_issuerecommendation" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `R_ISSUERECOMMENDATION_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 12 | `R_ISSUERECOMMENDATION_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.R_ISSUEKNOWN](../../source/tables/adempiere.r_issueknown.md) | R_ISSUERECOMMENDATION_ID → R_ISSUERECOMMENDATION_ID | RISSUERECOMMENDATION_RISSUEKNO |

```mermaid
erDiagram
  ADEMPIERE_R_ISSUERECOMMENDATION {
    NUMBER R_ISSUERECOMMENDATION_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    VARCHAR2 R_ISSUERECOMMENDATION_UU
  }
  ADEMPIERE_R_ISSUEKNOWN {
    NUMBER R_ISSUEKNOWN_ID PK
    NUMBER R_ISSUESTATUS_ID FK
    NUMBER R_REQUEST_ID FK
    NUMBER R_ISSUERECOMMENDATION_ID FK
  }
  ADEMPIERE_R_ISSUEKNOWN }o--o| ADEMPIERE_R_ISSUERECOMMENDATION : "R_ISSUERECOMMENDATION_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.R_ISSUERECOMMENDATION` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__R_ISSUERECOMMENDATION](../../target/silver/tables/adempiere__r_issuerecommendation.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `R_ISSUERECOMMENDATION_ID` | `ADEMPIERE__R_ISSUERECOMMENDATION.R_ISSUERECOMMENDATION_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__R_ISSUERECOMMENDATION.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__R_ISSUERECOMMENDATION.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__R_ISSUERECOMMENDATION.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__R_ISSUERECOMMENDATION.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__R_ISSUERECOMMENDATION.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__R_ISSUERECOMMENDATION.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__R_ISSUERECOMMENDATION.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__R_ISSUERECOMMENDATION.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__R_ISSUERECOMMENDATION.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__R_ISSUERECOMMENDATION.HELP` |  |  |
| `R_ISSUERECOMMENDATION_UU` | `ADEMPIERE__R_ISSUERECOMMENDATION.R_ISSUERECOMMENDATION_UU` |  |  |
