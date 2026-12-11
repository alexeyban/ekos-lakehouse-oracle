---
title: "ADEMPIERE.C_PROJECTTYPE"
order: 585
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.03528f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.C_PROJECTTYPE

<!-- ekos:manual id="source-adempiere.c_projecttype" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `C_PROJECTTYPE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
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
| 12 | `PROJECTCATEGORY` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 13 | `C_PROJECTTYPE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| ← referenced by | [ADEMPIERE.C_PHASE](../../source/tables/adempiere.c_phase.md) | C_PROJECTTYPE_ID → C_PROJECTTYPE_ID | CPROJECTTYPE_CPHASE |
| ← referenced by | [ADEMPIERE.C_PROJECT](../../source/tables/adempiere.c_project.md) | C_PROJECTTYPE_ID → C_PROJECTTYPE_ID | CPROJECTTYPE_CPROJECT |
| ← referenced by | [ADEMPIERE.PA_MEASURE](../../source/tables/adempiere.pa_measure.md) | C_PROJECTTYPE_ID → C_PROJECTTYPE_ID | CPROJECTTYPE_PAMEASURE |

```mermaid
erDiagram
  ADEMPIERE_C_PROJECTTYPE {
    NUMBER C_PROJECTTYPE_ID PK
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
    CHAR PROJECTCATEGORY
    VARCHAR2 C_PROJECTTYPE_UU
  }
  ADEMPIERE_C_PHASE {
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID PK
    NUMBER M_PRODUCT_ID FK
  }
  ADEMPIERE_C_PROJECT {
    NUMBER C_PROJECT_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
    NUMBER AD_USER_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_BPARTNER_LOCATION_ID FK
    NUMBER C_PAYMENTTERM_ID FK
    NUMBER C_CURRENCY_ID FK
    NUMBER M_PRICELIST_VERSION_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER SALESREP_ID FK
    NUMBER C_PROJECTTYPE_ID FK
    NUMBER C_PHASE_ID FK
    NUMBER M_WAREHOUSE_ID FK
    NUMBER C_BPARTNERSR_ID FK
    NUMBER AD_ORGTRX_ID FK
    NUMBER C_ACTIVITY_ID FK
  }
  ADEMPIERE_PA_MEASURE {
    NUMBER PA_MEASURE_ID PK
    NUMBER PA_MEASURECALC_ID FK
    NUMBER PA_BENCHMARK_ID FK
    NUMBER PA_RATIO_ID FK
    NUMBER PA_HIERARCHY_ID FK
    NUMBER R_REQUESTTYPE_ID FK
    NUMBER C_PROJECTTYPE_ID FK
  }
  ADEMPIERE_C_PHASE }o--|| ADEMPIERE_C_PROJECTTYPE : "C_PROJECTTYPE_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_PHASE : "C_PHASE_ID"
  ADEMPIERE_C_PROJECT }o--o| ADEMPIERE_C_PROJECTTYPE : "C_PROJECTTYPE_ID"
  ADEMPIERE_PA_MEASURE }o--o| ADEMPIERE_C_PROJECTTYPE : "C_PROJECTTYPE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.C_PROJECTTYPE` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__C_PROJECTTYPE](../../target/silver/tables/adempiere__c_projecttype.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `C_PROJECTTYPE_ID` | `ADEMPIERE__C_PROJECTTYPE.C_PROJECTTYPE_ID` |  |  |
| `AD_CLIENT_ID` | `ADEMPIERE__C_PROJECTTYPE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__C_PROJECTTYPE.AD_ORG_ID` |  |  |
| `ISACTIVE` | `ADEMPIERE__C_PROJECTTYPE.ISACTIVE` |  |  |
| `CREATED` | `ADEMPIERE__C_PROJECTTYPE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__C_PROJECTTYPE.CREATEDBY` |  |  |
| `UPDATED` | `ADEMPIERE__C_PROJECTTYPE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__C_PROJECTTYPE.UPDATEDBY` |  |  |
| `NAME` | `ADEMPIERE__C_PROJECTTYPE.NAME` |  |  |
| `DESCRIPTION` | `ADEMPIERE__C_PROJECTTYPE.DESCRIPTION` |  |  |
| `HELP` | `ADEMPIERE__C_PROJECTTYPE.HELP` |  |  |
| `PROJECTCATEGORY` | `ADEMPIERE__C_PROJECTTYPE.PROJECTCATEGORY` |  |  |
| `C_PROJECTTYPE_UU` | `ADEMPIERE__C_PROJECTTYPE.C_PROJECTTYPE_UU` |  |  |
