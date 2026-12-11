---
title: "ADEMPIERE.A_FUNDINGMODE"
order: 392
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.febc56
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.A_FUNDINGMODE

<!-- ekos:manual id="source-adempiere.a_fundingmode" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `A_FUNDINGMODE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `VALUE` | `VARCHAR2(30 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 11 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `A_FUNDINGMODE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.A_DEPRECIATION_WORKFILE](../../source/tables/adempiere.a_depreciation_workfile.md) | A_FUNDINGMODE_ID → A_FUNDINGMODE_ID | AFUNDINGMODE_ADEPRECIATIONWORK |
| ← referenced by | [ADEMPIERE.A_FUNDINGMODE_ACCT](../../source/tables/adempiere.a_fundingmode_acct.md) | A_FUNDINGMODE_ID → A_FUNDINGMODE_ID | AFUNDINGMODE_AFUNDINGMODEACCT |

```mermaid
erDiagram
  ADEMPIERE_A_FUNDINGMODE {
    NUMBER A_FUNDINGMODE_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    DATE CREATED
    NUMBER CREATEDBY
    CHAR ISACTIVE
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    VARCHAR2 A_FUNDINGMODE_UU
  }
  ADEMPIERE_A_DEPRECIATION_WORKFILE {
    NUMBER A_DEPRECIATION_WORKFILE_ID PK
    NUMBER A_ASSET_ID FK
    NUMBER A_FUNDINGMODE_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
  }
  ADEMPIERE_A_FUNDINGMODE_ACCT {
    NUMBER A_FUNDINGMODE_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER A_FUNDINGMODE_ACCT FK
  }
  ADEMPIERE_A_DEPRECIATION_WORKFILE }o--o| ADEMPIERE_A_FUNDINGMODE : "A_FUNDINGMODE_ID"
  ADEMPIERE_A_FUNDINGMODE_ACCT }o--|| ADEMPIERE_A_FUNDINGMODE : "A_FUNDINGMODE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.A_FUNDINGMODE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__A_FUNDINGMODE](../../target/silver/tables/adempiere__a_fundingmode.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `A_FUNDINGMODE_ID` | `ADEMPIERE__A_FUNDINGMODE.A_FUNDINGMODE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__A_FUNDINGMODE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__A_FUNDINGMODE.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__A_FUNDINGMODE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__A_FUNDINGMODE.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__A_FUNDINGMODE.ISACTIVE` |  |  |
| `UPDATED` | `ADEMPIERE__A_FUNDINGMODE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__A_FUNDINGMODE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__A_FUNDINGMODE.VALUE` |  |  |
| `NAME` | `ADEMPIERE__A_FUNDINGMODE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__A_FUNDINGMODE.DESCRIPTION` |  |  |
| `A_FUNDINGMODE_UU` | `ADEMPIERE__A_FUNDINGMODE.A_FUNDINGMODE_UU` |  |  |
