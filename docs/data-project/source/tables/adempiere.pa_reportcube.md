---
title: "ADEMPIERE.PA_REPORTCUBE"
order: 850
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c44c0b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.PA_REPORTCUBE

<!-- ekos:manual id="source-adempiere.pa_reportcube" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 3 | `C_CALENDAR_ID` | `NUMBER(10,0)` | NOT NULL |  |  | [ADEMPIERE.C_CALENDAR.C_CALENDAR_ID](../../source/tables/adempiere.c_calendar.md) |  |  |  |
| 4 | `CREATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 5 | `CREATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 6 | `DESCRIPTION` | `VARCHAR2(255 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 8 | `ISACTIVITYDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 9 | `ISBPARTNERDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 10 | `ISCAMPAIGNDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 11 | `ISGLBUDGETDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 12 | `ISLOCFROMDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 13 | `ISLOCTODIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 14 | `ISORGTRXDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 15 | `ISPRODUCTDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 16 | `ISPROJECTDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `ISPROJECTPHASEDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 18 | `ISPROJECTTASKDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 19 | `ISSALESREGIONDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 20 | `ISSUBACCTDIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 21 | `ISUSER1DIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 22 | `ISUSER2DIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 23 | `NAME` | `VARCHAR2(60 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 24 | `PA_REPORTCUBE_ID` | `NUMBER(10,0)` | NOT NULL |  | PK |  |  |  |  |
| 25 | `UPDATED` | `DATE` | NOT NULL | yes |  |  |  |  |  |
| 26 | `UPDATEDBY` | `NUMBER(10,0)` | NOT NULL |  |  |  |  |  |  |
| 27 | `PROCESSING` | `CHAR(1)` | NOT NULL | yes |  |  |  |  |  |
| 28 | `LASTRECALCULATED` | `DATE` | null | yes |  |  |  |  |  |
| 29 | `ISUSERELEMENT2DIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 30 | `ISUSERELEMENT1DIM` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 31 | `PA_REPORTCUBE_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |

## Relations

| Direction | Table | Columns | Constraint |
|---|---|---|---|
| → references | [ADEMPIERE.C_CALENDAR](../../source/tables/adempiere.c_calendar.md) | C_CALENDAR_ID → C_CALENDAR_ID | CCALENDAR_PAREPORTCUBE |
| ← referenced by | [ADEMPIERE.FACT_ACCT_SUMMARY](../../source/tables/adempiere.fact_acct_summary.md) | PA_REPORTCUBE_ID → PA_REPORTCUBE_ID | PAREPORTCUBE_FACTACCTSUMMARY |
| ← referenced by | [ADEMPIERE.PA_REPORT](../../source/tables/adempiere.pa_report.md) | PA_REPORTCUBE_ID → PA_REPORTCUBE_ID | PAREPORTCUBE_PAREPORT |

```mermaid
erDiagram
  ADEMPIERE_PA_REPORTCUBE {
    NUMBER AD_CLIENT_ID
    NUMBER AD_ORG_ID
    NUMBER C_CALENDAR_ID FK
    DATE CREATED
    NUMBER CREATEDBY
    VARCHAR2 DESCRIPTION
    CHAR ISACTIVE
    CHAR ISACTIVITYDIM
    CHAR ISBPARTNERDIM
    CHAR ISCAMPAIGNDIM
    CHAR ISGLBUDGETDIM
    CHAR ISLOCFROMDIM
    CHAR ISLOCTODIM
    CHAR ISORGTRXDIM
    CHAR ISPRODUCTDIM
    CHAR ISPROJECTDIM
    CHAR ISPROJECTPHASEDIM
    CHAR ISPROJECTTASKDIM
    CHAR ISSALESREGIONDIM
    CHAR ISSUBACCTDIM
    CHAR ISUSER1DIM
    CHAR ISUSER2DIM
    VARCHAR2 NAME
    NUMBER PA_REPORTCUBE_ID PK
    DATE UPDATED
    NUMBER UPDATEDBY
    CHAR PROCESSING
    DATE LASTRECALCULATED
    CHAR ISUSERELEMENT2DIM
    CHAR ISUSERELEMENT1DIM
    VARCHAR2 PA_REPORTCUBE_UU
  }
  ADEMPIERE_C_CALENDAR {
    NUMBER C_CALENDAR_ID PK
    NUMBER AD_CLIENT_ID FK
    NUMBER AD_ORG_ID FK
  }
  ADEMPIERE_FACT_ACCT_SUMMARY {
    NUMBER AD_ORGTRX_ID FK
    NUMBER ACCOUNT_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_ACTIVITY_ID FK
    NUMBER C_BPARTNER_ID FK
    NUMBER C_CAMPAIGN_ID FK
    NUMBER C_LOCFROM_ID FK
    NUMBER C_LOCTO_ID FK
    NUMBER C_PERIOD_ID FK
    NUMBER C_PROJECTPHASE_ID FK
    NUMBER C_PROJECTTASK_ID FK
    NUMBER C_PROJECT_ID FK
    NUMBER C_SALESREGION_ID FK
    NUMBER C_SUBACCT_ID FK
    NUMBER GL_BUDGET_ID FK
    NUMBER M_PRODUCT_ID FK
    NUMBER PA_REPORTCUBE_ID FK
    NUMBER USER1_ID FK
    NUMBER USER2_ID FK
  }
  ADEMPIERE_PA_REPORT {
    NUMBER PA_REPORT_ID PK
    NUMBER AD_ORG_ID FK
    NUMBER PA_REPORTLINESET_ID FK
    NUMBER PA_REPORTCOLUMNSET_ID FK
    NUMBER C_ACCTSCHEMA_ID FK
    NUMBER C_CALENDAR_ID FK
    NUMBER AD_PRINTFORMAT_ID FK
    NUMBER JASPERPROCESS_ID FK
    NUMBER PA_REPORTCUBE_ID FK
  }
  ADEMPIERE_PA_REPORTCUBE }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_FACT_ACCT_SUMMARY }o--|| ADEMPIERE_PA_REPORTCUBE : "PA_REPORTCUBE_ID"
  ADEMPIERE_PA_REPORT }o--|| ADEMPIERE_C_CALENDAR : "C_CALENDAR_ID"
  ADEMPIERE_PA_REPORT }o--o| ADEMPIERE_PA_REPORTCUBE : "PA_REPORTCUBE_ID"
```

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.PA_REPORTCUBE` |
| Mode | full |
| Hard deletes | replaced with the table |
| Evidence | about 0 rows |
| Notes | update class raw_sql_skips_updated: some code updates the table without setting UPDATED, so it is loaded in full |

## Downstream

Silver model: [ADEMPIERE__PA_REPORTCUBE](../../target/silver/tables/adempiere__pa_reportcube.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__PA_REPORTCUBE.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__PA_REPORTCUBE.AD_ORG_ID` |  |  |
| `C_CALENDAR_ID` | `ADEMPIERE__PA_REPORTCUBE.C_CALENDAR_ID` |  |  |
| `CREATED` | `ADEMPIERE__PA_REPORTCUBE.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__PA_REPORTCUBE.CREATEDBY` |  |  |
| `DESCRIPTION` | `ADEMPIERE__PA_REPORTCUBE.DESCRIPTION` |  |  |
| `ISACTIVE` | `ADEMPIERE__PA_REPORTCUBE.ISACTIVE` |  |  |
| `ISACTIVITYDIM` | `ADEMPIERE__PA_REPORTCUBE.ISACTIVITYDIM` |  |  |
| `ISBPARTNERDIM` | `ADEMPIERE__PA_REPORTCUBE.ISBPARTNERDIM` |  |  |
| `ISCAMPAIGNDIM` | `ADEMPIERE__PA_REPORTCUBE.ISCAMPAIGNDIM` |  |  |
| `ISGLBUDGETDIM` | `ADEMPIERE__PA_REPORTCUBE.ISGLBUDGETDIM` |  |  |
| `ISLOCFROMDIM` | `ADEMPIERE__PA_REPORTCUBE.ISLOCFROMDIM` |  |  |
| `ISLOCTODIM` | `ADEMPIERE__PA_REPORTCUBE.ISLOCTODIM` |  |  |
| `ISORGTRXDIM` | `ADEMPIERE__PA_REPORTCUBE.ISORGTRXDIM` |  |  |
| `ISPRODUCTDIM` | `ADEMPIERE__PA_REPORTCUBE.ISPRODUCTDIM` |  |  |
| `ISPROJECTDIM` | `ADEMPIERE__PA_REPORTCUBE.ISPROJECTDIM` |  |  |
| `ISPROJECTPHASEDIM` | `ADEMPIERE__PA_REPORTCUBE.ISPROJECTPHASEDIM` |  |  |
| `ISPROJECTTASKDIM` | `ADEMPIERE__PA_REPORTCUBE.ISPROJECTTASKDIM` |  |  |
| `ISSALESREGIONDIM` | `ADEMPIERE__PA_REPORTCUBE.ISSALESREGIONDIM` |  |  |
| `ISSUBACCTDIM` | `ADEMPIERE__PA_REPORTCUBE.ISSUBACCTDIM` |  |  |
| `ISUSER1DIM` | `ADEMPIERE__PA_REPORTCUBE.ISUSER1DIM` |  |  |
| `ISUSER2DIM` | `ADEMPIERE__PA_REPORTCUBE.ISUSER2DIM` |  |  |
| `NAME` | `ADEMPIERE__PA_REPORTCUBE.NAME` |  |  |
| `PA_REPORTCUBE_ID` | `ADEMPIERE__PA_REPORTCUBE.PA_REPORTCUBE_ID` |  |  |
| `UPDATED` | `ADEMPIERE__PA_REPORTCUBE.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__PA_REPORTCUBE.UPDATEDBY` |  |  |
| `PROCESSING` | `ADEMPIERE__PA_REPORTCUBE.PROCESSING` |  |  |
| `LASTRECALCULATED` | `ADEMPIERE__PA_REPORTCUBE.LASTRECALCULATED` |  |  |
| `ISUSERELEMENT2DIM` | `ADEMPIERE__PA_REPORTCUBE.ISUSERELEMENT2DIM` |  |  |
| `ISUSERELEMENT1DIM` | `ADEMPIERE__PA_REPORTCUBE.ISUSERELEMENT1DIM` |  |  |
| `PA_REPORTCUBE_UU` | `ADEMPIERE__PA_REPORTCUBE.PA_REPORTCUBE_UU` |  |  |
