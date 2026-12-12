---
title: "PA_REPORTCUBE"
order: 23
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.aed8e4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_REPORTCUBE

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_ReportCube`, access level 3 - Client - Org.

## Columns

31 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `c_calendar_id` | Calendar | numeric(10,0) | yes |  | Accounting Calendar Name |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | `Y` yes, `N` no | The record is active in the system; default `NULL::bpchar` |
| `isactivitydim` | Activity Dimension | character(1) |  | `Y` yes, `N` no | Include Activity as a cube dimension; default `NULL::bpchar` |
| `isbpartnerdim` | Business Partner Dimension | character(1) |  | `Y` yes, `N` no | Include Business Partner as a cube dimension; default `NULL::bpchar` |
| `iscampaigndim` | Campaign Dimension | character(1) |  | `Y` yes, `N` no | Include Campaign as a cube dimension; default `NULL::bpchar` |
| `isglbudgetdim` | GL Budget Dimension | character(1) |  | `Y` yes, `N` no | Include GL Budget as a cube dimension; default `NULL::bpchar` |
| `islocfromdim` | Location From Dimension | character(1) |  | `Y` yes, `N` no | Include Location From as a cube dimension; default `NULL::bpchar` |
| `isloctodim` | Location To  Dimension | character(1) |  | `Y` yes, `N` no | Include Location To as a cube dimension; default `NULL::bpchar` |
| `isorgtrxdim` | OrgTrx Dimension | character(1) |  | `Y` yes, `N` no | Include OrgTrx as a cube dimension; default `NULL::bpchar` |
| `isproductdim` | Product Dimension | character(1) |  | `Y` yes, `N` no | Include Product as a cube dimension; default `NULL::bpchar` |
| `isprojectdim` | Project Dimension | character(1) |  | `Y` yes, `N` no | Include Project as a cube dimension; default `NULL::bpchar` |
| `isprojectphasedim` | Project Phase  Dimension | character(1) |  | `Y` yes, `N` no | Include Project Phase as a cube dimension; default `NULL::bpchar` |
| `isprojecttaskdim` | Project Task  Dimension | character(1) |  | `Y` yes, `N` no | Include Project Task as a cube dimension; default `NULL::bpchar` |
| `issalesregiondim` | Sales Region Dimension | character(1) |  | `Y` yes, `N` no | Include Sales Region as a cube dimension; default `NULL::bpchar` |
| `issubacctdim` | Sub Acct Dimension | character(1) |  | `Y` yes, `N` no | Include Sub Acct as a cube dimension; default `NULL::bpchar` |
| `isuser1dim` | User Element List 1 Dimension | character(1) |  | `Y` yes, `N` no | Include User Element List 1 as a cube dimension; default `NULL::bpchar` |
| `isuser2dim` | User Element List 2 Dimension | character(1) |  | `Y` yes, `N` no | Include User Element List 2 as a cube dimension; default `NULL::bpchar` |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `pa_reportcube_id` | Report Cube | numeric(10,0) | yes |  | Define reporting cube for pre-calculation of summary accounting data. |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `processing` | Process Now | character(1) | yes | `Y` yes, `N` no | Process Now; default `'N'::bpchar` |
| `lastrecalculated` | Last Recalculated | timestamp without time zone |  |  | The time last recalculated. |
| `isuserelement2dim` | User Column 2 Dimension | character(1) |  | `Y` yes, `N` no | Include User Element 2 as a cube dimension; default `NULL::bpchar` |
| `isuserelement1dim` | User Column 1 Dimension | character(1) |  | `Y` yes, `N` no | Include User Element 1 as a cube dimension; default `NULL::bpchar` |
| `pa_reportcube_uu` | PA_ReportCube_UU | character varying(36) |  |  | PA_ReportCube_UU; default `NULL::character varying` |

key is given for 2 of 31 rows only: `c_calendar_id` (→ [C_CALENDAR](../../../source/data-model/c/c_calendar.md)); `pa_reportcube_id` (PK).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_reportcube.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
