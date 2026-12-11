---
title: "ADEMPIERE.PA_RATIOELEMENT"
order: 845
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.2a6f0d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_RATIOELEMENT

<!-- ekos:manual id="source-adempiere.pa_ratioelement" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_RATIOELEMENT_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 2 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 4 | `ISACTIVE` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 6 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 7 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 8 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 9 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 10 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null |  |  |  |  |  |  |
| 11 | `PA_RATIO_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PA_RATIO.PA_RATIO_ID](../../source/tables/adempiere.pa_ratio.md) |  |  |  |
| 12 | `RATIOOPERAND` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 13 | `RATIOELEMENTTYPE` | `CHAR(1)` | NOT NULL |  |  |  |  |  |  |
| 14 | `ACCOUNT_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.C_ELEMENTVALUE.C_ELEMENTVALUE_ID](../../source/tables/adempiere.c_elementvalue.md) |  |  |  |
| 15 | `PA_RATIOUSED_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PA_RATIO.PA_RATIO_ID](../../source/tables/adempiere.pa_ratio.md) |  |  |  |
| 16 | `PA_MEASURECALC_ID` | `NUMBER(10,0)` | null |  |  | [ADEMPIERE.PA_MEASURECALC.PA_MEASURECALC_ID](../../source/tables/adempiere.pa_measurecalc.md) |  |  |  |
| 17 | `CONSTANTVALUE` | `NUMBER` | null |  |  |  |  |  |  |
| 18 | `SEQNO` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 19 | `POSTINGTYPE` | `CHAR(1)` | null |  |  |  |  |  |  |
| 20 | `PA_RATIOELEMENT_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_ELEMENTVALUE](../../source/tables/adempiere.c_elementvalue.md) | ACCOUNT_ID → C_ELEMENTVALUE_ID | CELEMENTVALUE_PARATIOELEMENT |
| → references | [ADEMPIERE.PA_MEASURECALC](../../source/tables/adempiere.pa_measurecalc.md) | PA_MEASURECALC_ID → PA_MEASURECALC_ID | PAMEASURECALC_PARATIOELEMENT |
| → references | [ADEMPIERE.PA_RATIO](../../source/tables/adempiere.pa_ratio.md) | PA_RATIOUSED_ID → PA_RATIO_ID | PARATIOUSED_PARATIOELEMENT |
| → references | [ADEMPIERE.PA_RATIO](../../source/tables/adempiere.pa_ratio.md) | PA_RATIO_ID → PA_RATIO_ID | PARATIO_PARATIOELEMENT |

```mermaid
erDiagram
  ADEMPIERE_PA_RATIOELEMENT {
    NUMBER PA_RATIOELEMENT_ID PK
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    CHAR ISACTIVE
    DATE CREATED
    NUMBER CREATEDBY
    DATE UPDATED
    NUMBER UPDATEDBY
    VARCHAR2 NAME
    VARCHAR2 DESCRIPTION
    NUMBER PA_RATIO_ID FK
    CHAR RATIOOPERAND
    CHAR RATIOELEMENTTYPE
    NUMBER ACCOUNT_ID FK
    NUMBER PA_RATIOUSED_ID FK
    NUMBER PA_MEASURECALC_ID FK
    NUMBER CONSTANTVALUE
    NUMBER SEQNO
    CHAR POSTINGTYPE
    VARCHAR2 PA_RATIOELEMENT_UU
  }
  ADEMPIERE_C_ELEMENTVALUE {
    NUMBER C_ELEMENTVALUE_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_ELEMENT_ID FK
    NUMBER C_BANKACCOUNT_ID FK
    NUMBER C_CURRENCY_ID FK
  }
  ADEMPIERE_PA_MEASURECALC {
    NUMBER PA_MEASURECALC_ID PK
    NUMBER AD_TABLE_ID FK
    VARCHAR2 ENTITYTYPE FK
  }
  ADEMPIERE_PA_RATIO {
    NUMBER PA_RATIO_ID PK
    NUMBER C_ACCTSCHEMA_ID FK
  }
  ADEMPIERE_PA_RATIOELEMENT }o--o| ADEMPIERE_C_ELEMENTVALUE : "ACCOUNT_ID"
  ADEMPIERE_PA_RATIOELEMENT }o--o| ADEMPIERE_PA_MEASURECALC : "PA_MEASURECALC_ID"
  ADEMPIERE_PA_RATIOELEMENT }o--o| ADEMPIERE_PA_RATIO : "PA_RATIOUSED_ID"
  ADEMPIERE_PA_RATIOELEMENT }o--|| ADEMPIERE_PA_RATIO : "PA_RATIO_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_RATIOELEMENT` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_RATIOELEMENT](../../target/silver/tables/adempiere__pa_ratioelement.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_RATIOELEMENT_ID` | `ADEMPIERE__PA_RATIOELEMENT.PA_RATIOELEMENT_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_RATIOELEMENT.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_RATIOELEMENT.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_RATIOELEMENT.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_RATIOELEMENT.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_RATIOELEMENT.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_RATIOELEMENT.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_RATIOELEMENT.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_RATIOELEMENT.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_RATIOELEMENT.DESCRIPTION` |  |  |
| `PA_RATIO_ID` | `ADEMPIERE__PA_RATIOELEMENT.PA_RATIO_ID` |  |  |
| `RATIOOPERAND` | `ADEMPIERE__PA_RATIOELEMENT.RATIOOPERAND` |  |  |
| `RATIOELEMENTTYPE` | `ADEMPIERE__PA_RATIOELEMENT.RATIOELEMENTTYPE` |  |  |
| `ACCOUNT_ID` | `ADEMPIERE__PA_RATIOELEMENT.ACCOUNT_ID` |  |  |
| `PA_RATIOUSED_ID` | `ADEMPIERE__PA_RATIOELEMENT.PA_RATIOUSED_ID` |  |  |
| `PA_MEASURECALC_ID` | `ADEMPIERE__PA_RATIOELEMENT.PA_MEASURECALC_ID` |  |  |
| `CONSTANTVALUE` | `ADEMPIERE__PA_RATIOELEMENT.CONSTANTVALUE` |  |  |
| `SEQNO` | `ADEMPIERE__PA_RATIOELEMENT.SEQNO` |  |  |
| `POSTINGTYPE` | `ADEMPIERE__PA_RATIOELEMENT.POSTINGTYPE` |  |  |
| `PA_RATIOELEMENT_UU` | `ADEMPIERE__PA_RATIOELEMENT.PA_RATIOELEMENT_UU` |  |  |
