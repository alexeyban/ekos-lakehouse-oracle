---
title: "ADEMPIERE.C_CHARGETYPE"
order: 493
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.bbd2cb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_CHARGETYPE

<!-- ekos:manual id="source-adempiere.c_chargetype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL | yes |  |  |  |  |  |
| 3 | `C_CHARGETYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 7 | `HELP` | `VARCHAR2(2000 CHAR)` | null |  |  |  |  |  |  |
| 8 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 11 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 12 | `VALUE` | `VARCHAR2(40 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 13 | `C_CHARGETYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_CHARGE](../../source/tables/adempiere.c_charge.md) | C_CHARGETYPE_ID → C_CHARGETYPE_ID | CCHARGETYPE_CCHARGE |
| ← referenced by | [ADEMPIERE.C_CHARGETYPE_DOCTYPE](../../source/tables/adempiere.c_chargetype_doctype.md) | C_CHARGETYPE_ID → C_CHARGETYPE_ID | CCHARGETYPE_CCHARGETYPEDOCTYPE |

```mermaid
erDiagram
  ADEMPIERE_C_CHARGETYPE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_CHARGETYPE_ID PK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    VARCHAR2 HELP
    CHAR ISACTIVE
    VARCHAR2 NAME
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 VALUE
    VARCHAR2 C_CHARGETYPE_UU
  }
  ADEMPIERE_C_CHARGE {
    NUMBER C_CHARGE_ID PK
    NUMBER C_TAXCATEGORY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CHARGETYPE_ID FK
  }
  ADEMPIERE_C_CHARGETYPE_DOCTYPE {
    NUMBER C_CHARGETYPE_ID PK,FK
    NUMBER C_DOCTYPE_ID PK,FK
  }
  ADEMPIERE_C_CHARGE }o--o| ADEMPIERE_C_CHARGETYPE : "C_CHARGETYPE_ID"
  ADEMPIERE_C_CHARGETYPE_DOCTYPE }o--|| ADEMPIERE_C_CHARGETYPE : "C_CHARGETYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_CHARGETYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_CHARGETYPE](../../target/silver/tables/adempiere__c_chargetype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__C_CHARGETYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_CHARGETYPE.AD_ORG_ID` |  |  |
| `C_CHARGETYPE_ID` | `ADEMPIERE__C_CHARGETYPE.C_CHARGETYPE_ID` |  |  |
| `CREATED` | `ADEMPIERE__C_CHARGETYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_CHARGETYPE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_CHARGETYPE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_CHARGETYPE.HELP` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_CHARGETYPE.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__C_CHARGETYPE.NAME` |  |  |
| `UPDATED` | `ADEMPIERE__C_CHARGETYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_CHARGETYPE.UPDATEDBY` |  |  |
| `VALUE` | `ADEMPIERE__C_CHARGETYPE.VALUE` |  |  |
| `C_CHARGETYPE_UU` | `ADEMPIERE__C_CHARGETYPE.C_CHARGETYPE_UU` |  |  |
