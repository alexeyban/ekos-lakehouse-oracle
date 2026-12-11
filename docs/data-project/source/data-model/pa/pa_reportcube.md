---
title: "PA_REPORTCUBE"
order: 23
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.929fef
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_REPORTCUBE

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_ReportCube`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_calendar_id` | numeric(10,0) |  | yes | Calendar | [C_CALENDAR](../../../source/data-model/c/c_calendar.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `isactive` | character(1) |  |  | Active |  |  |  |
| `isactivitydim` | character(1) |  |  | Activity Dimension |  |  |  |
| `isbpartnerdim` | character(1) |  |  | Business Partner Dimension |  |  |  |
| `iscampaigndim` | character(1) |  |  | Campaign Dimension |  |  |  |
| `isglbudgetdim` | character(1) |  |  | GL Budget Dimension |  |  |  |
| `islocfromdim` | character(1) |  |  | Location From Dimension |  |  |  |
| `isloctodim` | character(1) |  |  | Location To  Dimension |  |  |  |
| `isorgtrxdim` | character(1) |  |  | OrgTrx Dimension |  |  |  |
| `isproductdim` | character(1) |  |  | Product Dimension |  |  |  |
| `isprojectdim` | character(1) |  |  | Project Dimension |  |  |  |
| `isprojectphasedim` | character(1) |  |  | Project Phase  Dimension |  |  |  |
| `isprojecttaskdim` | character(1) |  |  | Project Task  Dimension |  |  |  |
| `issalesregiondim` | character(1) |  |  | Sales Region Dimension |  |  |  |
| `issubacctdim` | character(1) |  |  | Sub Acct Dimension |  |  |  |
| `isuser1dim` | character(1) |  |  | User Element List 1 Dimension |  |  |  |
| `isuser2dim` | character(1) |  |  | User Element List 2 Dimension |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `pa_reportcube_id` | numeric(10,0) | PK | yes | Report Cube |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `lastrecalculated` | timestamp without time zone |  |  | Last Recalculated |  |  |  |
| `isuserelement2dim` | character(1) |  |  | User Column 2 Dimension |  |  |  |
| `isuserelement1dim` | character(1) |  |  | User Column 1 Dimension |  |  |  |
| `pa_reportcube_uu` | character varying(36) |  |  | PA_ReportCube_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `pa_reportcube.pa_reportcube_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isactivitydim_check` | `isactivitydim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isbpartnerdim_check` | `isbpartnerdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_iscampaigndim_check` | `iscampaigndim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isglbudgetdim_check` | `isglbudgetdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_islocfromdim_check` | `islocfromdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isloctodim_check` | `isloctodim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isorgtrxdim_check` | `isorgtrxdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isproductdim_check` | `isproductdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isprojectdim_check` | `isprojectdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isprojectphasedim_check` | `isprojectphasedim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isprojecttaskdim_check` | `isprojecttaskdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_issalesregiondim_check` | `issalesregiondim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_issubacctdim_check` | `issubacctdim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isuser1dim_check` | `isuser1dim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isuser2dim_check` | `isuser2dim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isuserelement1dim_check` | `isuserelement1dim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_isuserelement2dim_check` | `isuserelement2dim = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_reportcube.pa_reportcube_processing_check` | `processing = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_CALENDAR](../../../source/data-model/c/c_calendar.md) | pa_reportcube.c_calendar_id → c_calendar.c_calendar_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.pa_reportcube_id → pa_reportcube.pa_reportcube_id | NO ACTION |
| [PA_REPORT](../../../source/data-model/pa/pa_report.md) | pa_report.pa_reportcube_id → pa_reportcube.pa_reportcube_id | NO ACTION |

```mermaid
erDiagram
  C_CALENDAR ||--o{ PA_REPORTCUBE : ""
  PA_REPORTCUBE ||--o{ FACT_ACCT_SUMMARY : ""
  PA_REPORTCUBE ||--o{ PA_REPORT : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PA_REPORTCUBE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.pa_reportcube.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
