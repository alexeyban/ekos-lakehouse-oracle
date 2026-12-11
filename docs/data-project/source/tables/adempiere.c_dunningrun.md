---
title: "ADEMPIERE.C_DUNNINGRUN"
order: 526
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b4c894
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_DUNNINGRUN

<!-- ekos:manual id="source-adempiere.c_dunningrun" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_DUNNINGRUN_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `DUNNINGDATE` | `DATE` | NOT NULL |  |  |  |  |  |  |
| 10 | `C_DUNNINGLEVEL_ID` | `NUMBER(10,0)` | null | yes |  | [ADEMPIERE.C_DUNNINGLEVEL.C_DUNNINGLEVEL_ID](../../source/tables/adempiere.c_dunninglevel.md) |  |  |  |
| 11 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 12 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 13 | `SENDIT` | `CHAR(1)` | null |  |  |  |  |  |  |
| 14 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 15 | `C_DUNNING_ID` | `NUMBER(10,0)` | NOT NULL | yes |  | [ADEMPIERE.C_DUNNING.C_DUNNING_ID](../../source/tables/adempiere.c_dunning.md) |  |  |  |
| 16 | `C_DUNNINGRUN_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_DUNNINGLEVEL](../../source/tables/adempiere.c_dunninglevel.md) | C_DUNNINGLEVEL_ID → C_DUNNINGLEVEL_ID | CDUNNINGLEVEL_CDUNNINGRUN |
| → references | [ADEMPIERE.C_DUNNING](../../source/tables/adempiere.c_dunning.md) | C_DUNNING_ID → C_DUNNING_ID | CDUNNING_CDUNNINGRUN |
| ← referenced by | [ADEMPIERE.C_DUNNINGRUNENTRY](../../source/tables/adempiere.c_dunningrunentry.md) | C_DUNNINGRUN_ID → C_DUNNINGRUN_ID | CDUNNINGRUN_CDUNNINGRUNENTRY |

```mermaid
erDiagram
  ADEMPIERE_C_DUNNINGRUN {
    NUMBER C_DUNNINGRUN_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    DATE DUNNINGDATE
    NUMBER C_DUNNINGLEVEL_ID FK
    CHAR PROCESSED
    CHAR PROCESSING
    CHAR SENDIT
    VARCHAR2 DESCRIPTION
    NUMBER C_DUNNING_ID FK
    VARCHAR2 C_DUNNINGRUN_UU
  }
  ADEMPIERE_C_DUNNINGLEVEL {
    NUMBER C_DUNNINGLEVEL_ID PK
    NUMBER C_DUNNING_ID FK
    NUMBER DUNNING_PRINTFORMAT_ID FK
    NUMBER C_PAYMENTTERM_ID FK
  }
  ADEMPIERE_C_DUNNING {
    NUMBER C_DUNNING_ID PK
  }
  ADEMPIERE_C_DUNNINGRUNENTRY {
    NUMBER C_DUNNINGRUNENTRY_ID PK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_DUNNINGRUN_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_DUNNINGLEVEL_ID FK
  }
  ADEMPIERE_C_DUNNINGRUN }o--o| ADEMPIERE_C_DUNNINGLEVEL : "C_DUNNINGLEVEL_ID"
  ADEMPIERE_C_DUNNINGRUN }o--|| ADEMPIERE_C_DUNNING : "C_DUNNING_ID"
  ADEMPIERE_C_DUNNINGLEVEL }o--|| ADEMPIERE_C_DUNNING : "C_DUNNING_ID"
  ADEMPIERE_C_DUNNINGRUNENTRY }o--|| ADEMPIERE_C_DUNNINGLEVEL : "C_DUNNINGLEVEL_ID"
  ADEMPIERE_C_DUNNINGRUNENTRY }o--|| ADEMPIERE_C_DUNNINGRUN : "C_DUNNINGRUN_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_DUNNINGRUN` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_DUNNINGRUN](../../target/silver/tables/adempiere__c_dunningrun.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_DUNNINGRUN_ID` | `ADEMPIERE__C_DUNNINGRUN.C_DUNNINGRUN_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_DUNNINGRUN.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_DUNNINGRUN.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_DUNNINGRUN.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_DUNNINGRUN.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_DUNNINGRUN.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_DUNNINGRUN.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_DUNNINGRUN.UPDATEDBY` |  |  |
| `DUNNINGDATE` | `ADEMPIERE__C_DUNNINGRUN.DUNNINGDATE` |  |  |
| `C_DUNNINGLEVEL_ID` | `ADEMPIERE__C_DUNNINGRUN.C_DUNNINGLEVEL_ID` |  |  |
| `PROCESSED` | `ADEMPIERE__C_DUNNINGRUN.PROCESSED` |  |  |
| `PROCESSING` | `ADEMPIERE__C_DUNNINGRUN.PROCESSING` |  |  |
| `SENDIT` | `ADEMPIERE__C_DUNNINGRUN.SENDIT` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_DUNNINGRUN.DESCRIPTION` |  |  |
| `C_DUNNING_ID` | `ADEMPIERE__C_DUNNINGRUN.C_DUNNING_ID` |  |  |
| `C_DUNNINGRUN_UU` | `ADEMPIERE__C_DUNNINGRUN.C_DUNNINGRUN_UU` |  |  |
