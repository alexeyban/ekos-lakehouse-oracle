---
title: "ADEMPIERE.PA_SLA_GOAL"
order: 856
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.10027f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_SLA_GOAL

<!-- ekos:manual id="source-adempiere.pa_sla_goal" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `PA_SLA_GOAL_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `PA_SLA_CRITERIA_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.PA_SLA_CRITERIA.PA_SLA_CRITERIA_ID](../../source/tables/adempiere.pa_sla_criteria.md) |  |  |  |
| 13 | `C_BPARTNER_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_BPARTNER.C_BPARTNER_ID](../../source/tables/adempiere.c_bpartner.md) |  |  |  |
| 14 | `VALIDFROM` | `DATE` | null |  |  |  |  |  |  |
| 15 | `VALIDTO` | `DATE` | null |  |  |  |  |  |  |
| 16 | `MEASURETARGET` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 17 | `MEASUREACTUAL` | `NUMBER` | NOT NULL | yes |  |  |  |  |  |
| 18 | `DATELASTRUN` | `DATE` | null |  |  |  |  |  |  |
| 19 | `PROCESSING` | `CHAR(1)` | null |  |  |  |  |  |  |
| 20 | `PROCESSED` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 21 | `PA_SLA_GOAL_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_BPARTNER](../../source/tables/adempiere.c_bpartner.md) | C_BPARTNER_ID → C_BPARTNER_ID | CBPARTNER_PASLAGOAL |
| → references | [ADEMPIERE.PA_SLA_CRITERIA](../../source/tables/adempiere.pa_sla_criteria.md) | PA_SLA_CRITERIA_ID → PA_SLA_CRITERIA_ID | PASLACRITERIA_PASLAGOAL |
| ← referenced by | [ADEMPIERE.PA_SLA_MEASURE](../../source/tables/adempiere.pa_sla_measure.md) | PA_SLA_GOAL_ID → PA_SLA_GOAL_ID | PASLAGOAL_PASLAMEASURE |

```mermaid
erDiagram
  ADEMPIERE_PA_SLA_GOAL {
    NUMBER PA_SLA_GOAL_ID PK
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
    NUMBER PA_SLA_CRITERIA_ID FK
    NUMBER C_BPARTNER_ID FK
    DATE VALIDFROM
    DATE VALIDTO
    NUMBER MEASURETARGET
    NUMBER MEASUREACTUAL
    DATE DATELASTRUN
    CHAR PROCESSING
    CHAR PROCESSED
    VARCHAR2 PA_SLA_GOAL_UU
  }
  ADEMPIERE_C_BPARTNER {
    NUMBER C_BPARTNER_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER C_BP_GROUP_ID FK
    VARCHAR2 AD_LANGUAGE FK
    NUMBER C_INVOICESCHEDULE_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER M_PRICELIST_ID FK
    NUMBER M_DISCOUNTSCHEMA_ID FK
    NUMBER C_DUNNING_ID FK
    NUMBER PO_PRICELIST_ID FK
    NUMBER PO_DISCOUNTSCHEMA_ID FK
    NUMBER PO_PAYMENTTERM_ID FK
    NUMBER C_GREETING_ID FK
    NUMBER SALESREP_ID FK
    NUMBER BPARTNER_PARENT_ID FK
    NUMBER INVOICE_PRINTFORMAT_ID FK
    NUMBER AD_ORGBP_ID FK
    NUMBER C_TAXGROUP_ID FK
    NUMBER LOGO_ID FK
    NUMBER DEFAULT1099BOX_ID FK
  }
  ADEMPIERE_PA_SLA_CRITERIA {
    NUMBER PA_SLA_CRITERIA_ID PK
  }
  ADEMPIERE_PA_SLA_MEASURE {
    NUMBER PA_SLA_MEASURE_ID PK
    NUMBER PA_SLA_GOAL_ID FK
    NUMBER AD_TABLE_ID FK
  }
  ADEMPIERE_PA_SLA_GOAL }o--|| ADEMPIERE_C_BPARTNER : "C_BPARTNER_ID"
  ADEMPIERE_PA_SLA_GOAL }o--|| ADEMPIERE_PA_SLA_CRITERIA : "PA_SLA_CRITERIA_ID"
  ADEMPIERE_C_BPARTNER }o--o| ADEMPIERE_C_BPARTNER : "BPARTNER_PARENT_ID"
  ADEMPIERE_PA_SLA_MEASURE }o--|| ADEMPIERE_PA_SLA_GOAL : "PA_SLA_GOAL_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_SLA_GOAL` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__PA_SLA_GOAL](../../target/silver/tables/adempiere__pa_sla_goal.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `PA_SLA_GOAL_ID` | `ADEMPIERE__PA_SLA_GOAL.PA_SLA_GOAL_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__PA_SLA_GOAL.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_SLA_GOAL.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_SLA_GOAL.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__PA_SLA_GOAL.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_SLA_GOAL.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__PA_SLA_GOAL.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_SLA_GOAL.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__PA_SLA_GOAL.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_SLA_GOAL.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__PA_SLA_GOAL.HELP` |  |  |
| `PA_SLA_CRITERIA_ID` | `ADEMPIERE__PA_SLA_GOAL.PA_SLA_CRITERIA_ID` |  |  |
| `C_BPARTNER_ID` | `ADEMPIERE__PA_SLA_GOAL.C_BPARTNER_ID` |  |  |
| `VALIDFROM` | `ADEMPIERE__PA_SLA_GOAL.VALIDFROM` |  |  |
| `VALIDTO` | `ADEMPIERE__PA_SLA_GOAL.VALIDTO` |  |  |
| `MEASURETARGET` | `ADEMPIERE__PA_SLA_GOAL.MEASURETARGET` |  |  |
| `MEASUREACTUAL` | `ADEMPIERE__PA_SLA_GOAL.MEASUREACTUAL` |  |  |
| `DATELASTRUN` | `ADEMPIERE__PA_SLA_GOAL.DATELASTRUN` |  |  |
| `PROCESSING` | `ADEMPIERE__PA_SLA_GOAL.PROCESSING` |  |  |
| `PROCESSED` | `ADEMPIERE__PA_SLA_GOAL.PROCESSED` |  |  |
| `PA_SLA_GOAL_UU` | `ADEMPIERE__PA_SLA_GOAL.PA_SLA_GOAL_UU` |  |  |
