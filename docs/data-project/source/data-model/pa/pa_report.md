---
title: "PA_REPORT"
order: 19
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5f9ecc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# PA_REPORT

Area [PA](../../../source/data-model/pa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_PA_Report`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `pa_report_id` | numeric(10,0) | PK | yes | Financial Report |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  |  | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `pa_reportlineset_id` | numeric(10,0) |  | yes | Report Line Set | [PA_REPORTLINESET](../../../source/data-model/pa/pa_reportlineset.md) |  |  |
| `pa_reportcolumnset_id` | numeric(10,0) |  | yes | Report Column Set | [PA_REPORTCOLUMNSET](../../../source/data-model/pa/pa_reportcolumnset.md) |  |  |
| `c_acctschema_id` | numeric(10,0) |  | yes | Accounting Schema | [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) |  |  |
| `c_calendar_id` | numeric(10,0) |  | yes | Calendar | [C_CALENDAR](../../../source/data-model/c/c_calendar.md) |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `ad_printformat_id` | numeric(10,0) |  |  | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `listsources` | character(1) |  | yes | List Sources |  |  |  |
| `listtrx` | character(1) |  | yes | List Transactions |  |  |  |
| `jasperprocess_id` | numeric(10,0) |  |  | Jasper Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `jasperprocessing` | character(1) |  |  | Jasper Process Now |  |  |  |
| `pa_reportcube_id` | numeric(10,0) |  |  | Report Cube | [PA_REPORTCUBE](../../../source/data-model/pa/pa_reportcube.md) |  |  |
| `pa_report_uu` | character varying(36) |  |  | PA_Report_UU |  |  |  |
| `listsourcesxtrx` | character(1) |  |  | Include source accounts with no transaction |  |  |  |
| `excludeadjustmentperiods` | character(1) |  | yes | Exclude Adjustment Periods |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Schema history

33 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.pa_report.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
