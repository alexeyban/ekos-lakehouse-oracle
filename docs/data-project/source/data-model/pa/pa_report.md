---
title: "PA_REPORT"
order: 19
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c92664
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PA_REPORT

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_Report`, access level 3 - Client - Org.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `pa_report_id` | Financial Report | numeric(10,0) | PK | yes |  | Financial Report |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) |  |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `pa_reportlineset_id` | Report Line Set | numeric(10,0) | → [PA_REPORTLINESET](../../../source/data-model/pa/pa_reportlineset.md) | yes |  | Report Line Set |
| `pa_reportcolumnset_id` | Report Column Set | numeric(10,0) | → [PA_REPORTCOLUMNSET](../../../source/data-model/pa/pa_reportcolumnset.md) | yes |  | Collection of Columns for Report |
| `c_acctschema_id` | Accounting Schema | numeric(10,0) | → [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | yes |  | Rules for accounting |
| `c_calendar_id` | Calendar | numeric(10,0) | → [C_CALENDAR](../../../source/data-model/c/c_calendar.md) | yes |  | Accounting Calendar Name |
| `processing` | Process Now | character(1) |  | yes | `Y` yes, `N` no | Process Now |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Data Print Format |
| `listsources` | List Sources | character(1) |  | yes | `Y` yes, `N` no | List Report Line Sources; default `'N'::bpchar` |
| `listtrx` | List Transactions | character(1) |  | yes | `Y` yes, `N` no | List the report transactions; default `'N'::bpchar` |
| `jasperprocess_id` | Jasper Process | numeric(10,0) | → [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  | The Jasper Process used by the print engine if any process defined |
| `jasperprocessing` | Jasper Process Now | character(1) |  |  |  | Jasper Process Now |
| `pa_reportcube_id` | Report Cube | numeric(10,0) | → [PA_REPORTCUBE](../../../source/data-model/pa/pa_reportcube.md) |  |  | Define reporting cube for pre-calculation of summary accounting data.; default `NULL::numeric` |
| `pa_report_uu` | PA_Report_UU | character varying(36) |  |  |  | PA_Report_UU; default `NULL::character varying` |
| `listsourcesxtrx` | Include source accounts with no transaction | character(1) |  |  | `Y` yes, `N` no | Include source accounts with no transaction for list report line sources; default `'N'::bpchar` |
| `excludeadjustmentperiods` | Exclude Adjustment Periods | character(1) |  | yes | `0` No, `1` Only Report Period, `2` All Adjustment Periods | Exclude Adjustment Periods; default `'1'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `pa_report.pa_report_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pa_report.pa_report_listsourcesxtrx_check` | `listsourcesxtrx = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | pa_report.ad_org_id → ad_org.ad_org_id | CASCADE |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | pa_report.ad_printformat_id → ad_printformat.ad_printformat_id | SET NULL |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | pa_report.jasperprocess_id → ad_process.ad_process_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | pa_report.c_acctschema_id → c_acctschema.c_acctschema_id | NO ACTION |
| [C_CALENDAR](../../../source/data-model/c/c_calendar.md) | pa_report.c_calendar_id → c_calendar.c_calendar_id | NO ACTION |
| [PA_REPORTCOLUMNSET](../../../source/data-model/pa/pa_reportcolumnset.md) | pa_report.pa_reportcolumnset_id → pa_reportcolumnset.pa_reportcolumnset_id | NO ACTION |
| [PA_REPORTCUBE](../../../source/data-model/pa/pa_reportcube.md) | pa_report.pa_reportcube_id → pa_reportcube.pa_reportcube_id | NO ACTION |
| [PA_REPORTLINESET](../../../source/data-model/pa/pa_reportlineset.md) | pa_report.pa_reportlineset_id → pa_reportlineset.pa_reportlineset_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ORG ||--o{ PA_REPORT : ""
  AD_PRINTFORMAT ||--o{ PA_REPORT : ""
  AD_PROCESS ||--o{ PA_REPORT : ""
  C_ACCTSCHEMA ||--o{ PA_REPORT : ""
  C_CALENDAR ||--o{ PA_REPORT : ""
  PA_REPORTCOLUMNSET ||--o{ PA_REPORT : ""
  PA_REPORTCUBE ||--o{ PA_REPORT : ""
  PA_REPORTLINESET ||--o{ PA_REPORT : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `EXCLUDEADJUSTMENTPERIODS` | `0` | No |
| `EXCLUDEADJUSTMENTPERIODS` | `1` | Only Report Period |
| `EXCLUDEADJUSTMENTPERIODS` | `2` | All Adjustment Periods |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

33 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pa_report.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
