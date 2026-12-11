---
title: "AD_PRINTFORMAT"
order: 116
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d836d8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PRINTFORMAT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintFormat`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_printformat_id` | numeric(10,0) | PK | yes | Print Format |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `istablebased` | character(1) |  | yes | Table Based |  |  |  |
| `isform` | character(1) |  | yes | Form |  |  |  |
| `ad_table_id` | numeric(10,0) |  | yes | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `ad_printpaper_id` | numeric(10,0) |  | yes | Print Paper | [AD_PRINTPAPER](../../../source/data-model/ad/ad_printpaper.md) |  |  |
| `ad_printcolor_id` | numeric(10,0) |  | yes | Print Color | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `ad_printfont_id` | numeric(10,0) |  | yes | Print Font | [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  |  |
| `isstandardheaderfooter` | character(1) |  | yes | Standard Header/Footer |  |  |  |
| `headermargin` | numeric(10,0) |  | yes | Header Margin |  |  |  |
| `footermargin` | numeric(10,0) |  | yes | Footer Margin |  |  |  |
| `createcopy` | character(1) |  |  | Create Copy |  |  |  |
| `ad_reportview_id` | numeric(10,0) |  |  | Report View | [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) |  |  |
| `ad_printtableformat_id` | numeric(10,0) |  |  | Print Table Format | [AD_PRINTTABLEFORMAT](../../../source/data-model/ad/ad_printtableformat.md) |  |  |
| `printername` | character varying(40) |  |  | Printer Name |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `jasperprocess_id` | numeric(10,0) |  |  | Jasper Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `classname` | character varying(240) |  |  |  |  |  |  |
| `args` | character varying(510) |  |  |  |  |  |  |
| `ad_printformat_uu` | character varying(36) |  |  | AD_PrintFormat_UU |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `isbreakpageperrecord` | character(1) |  | yes | Page break per record |  |  |  |
| `ad_printheaderfooter_id` | numeric(10,0) |  |  | Print Header/Footer | [AD_PRINTHEADERFOOTER](../../../source/data-model/ad/ad_printheaderfooter.md) |  |  |
| `filenamepattern` | character varying(255) |  |  | File Name Pattern |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_printformat.ad_printformat_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformat.ad_printformat_isbreakpageperrecord_check` | `isbreakpageperrecord = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformat.ad_printformat_isform_check` | `isform = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformat.ad_printformat_isstandardheaderfooter_check` | `isstandardheaderfooter = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformat.ad_printformat_istablebased_check` | `istablebased = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) | ad_printformat.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) | ad_printformat.ad_printfont_id → ad_printfont.ad_printfont_id | NO ACTION |
| [AD_PRINTHEADERFOOTER](../../../source/data-model/ad/ad_printheaderfooter.md) | ad_printformat.ad_printheaderfooter_id → ad_printheaderfooter.ad_printheaderfooter_id | NO ACTION |
| [AD_PRINTPAPER](../../../source/data-model/ad/ad_printpaper.md) | ad_printformat.ad_printpaper_id → ad_printpaper.ad_printpaper_id | NO ACTION |
| [AD_PRINTTABLEFORMAT](../../../source/data-model/ad/ad_printtableformat.md) | ad_printformat.ad_printtableformat_id → ad_printtableformat.ad_printtableformat_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_printformat.jasperprocess_id → ad_process.ad_process_id | NO ACTION |
| [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | ad_printformat.ad_reportview_id → ad_reportview.ad_reportview_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_printformat.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_printformat.ad_window_id → ad_window.ad_window_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_PINSTANCE](../../../source/data-model/ad/ad_pinstance.md) | ad_pinstance.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_PRINTFORM](../../../source/data-model/ad/ad_printform.md) | ad_printform.invoice_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_PRINTFORMATITEM](../../../source/data-model/ad/ad_printformatitem.md) | ad_printformatitem.ad_printformatchild_id → ad_printformat.ad_printformat_id | SET NULL |
| [AD_PRINTFORMAT_TRL](../../../source/data-model/ad/ad_printformat_trl.md) | ad_printformat_trl.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_PRINTGRAPH](../../../source/data-model/ad/ad_printgraph.md) | ad_printgraph.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_process.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) | ad_process_drillrule.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [AD_SCHEDULER](../../../source/data-model/ad/ad_scheduler.md) | ad_scheduler.ad_printformat_id → ad_printformat.ad_printformat_id | SET NULL |
| [C_BANKACCOUNTDOC](../../../source/data-model/c/c_bankaccountdoc.md) | c_bankaccountdoc.check_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.invoice_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_doctype.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) | c_dunninglevel.dunning_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [C_RFQ_TOPIC](../../../source/data-model/c/c_rfq_topic.md) | c_rfq_topic.ad_printformat_id → ad_printformat.ad_printformat_id | SET NULL |
| [HR_PAYROLL](../../../source/data-model/hr/hr_payroll.md) | hr_payroll.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [HR_PROCESS](../../../source/data-model/hr/hr_process.md) | hr_process.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | pa_dashboardcontent.ad_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [PA_REPORT](../../../source/data-model/pa/pa_report.md) | pa_report.ad_printformat_id → ad_printformat.ad_printformat_id | SET NULL |

```mermaid
erDiagram
  AD_PRINTCOLOR ||--o{ AD_PRINTFORMAT : ""
  AD_PRINTFONT ||--o{ AD_PRINTFORMAT : ""
  AD_PRINTFORMAT ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_PRINTFORMAT ||--o{ AD_PINSTANCE : ""
  AD_PRINTFORMAT ||--o{ AD_PRINTFORM : ""
  AD_PRINTFORMAT ||--o{ AD_PRINTFORMATITEM : ""
  AD_PRINTFORMAT ||--o{ AD_PRINTFORMAT_TRL : ""
  AD_PRINTFORMAT ||--o{ AD_PRINTGRAPH : ""
  AD_PRINTFORMAT ||--o{ AD_PROCESS : ""
  AD_PRINTFORMAT ||--o{ AD_PROCESS_DRILLRULE : ""
  AD_PRINTFORMAT ||--o{ AD_SCHEDULER : ""
  AD_PRINTFORMAT ||--o{ C_BANKACCOUNTDOC : ""
  AD_PRINTFORMAT ||--o{ C_BPARTNER : ""
  AD_PRINTFORMAT ||--o{ C_DOCTYPE : ""
  AD_PRINTFORMAT ||--o{ C_DUNNINGLEVEL : ""
  AD_PRINTFORMAT ||--o{ C_RFQ_TOPIC : ""
  AD_PRINTFORMAT ||--o{ HR_PAYROLL : ""
  AD_PRINTFORMAT ||--o{ HR_PROCESS : ""
  AD_PRINTFORMAT ||--o{ PA_DASHBOARDCONTENT : ""
  AD_PRINTFORMAT ||--o{ PA_REPORT : ""
  AD_PRINTHEADERFOOTER ||--o{ AD_PRINTFORMAT : ""
  AD_PRINTPAPER ||--o{ AD_PRINTFORMAT : ""
  AD_PRINTTABLEFORMAT ||--o{ AD_PRINTFORMAT : ""
  AD_PROCESS ||--o{ AD_PRINTFORMAT : ""
  AD_REPORTVIEW ||--o{ AD_PRINTFORMAT : ""
  AD_TABLE ||--o{ AD_PRINTFORMAT : ""
  AD_WINDOW ||--o{ AD_PRINTFORMAT : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, update |  |  |
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read |  |  |
| routine | `rv_printformatdetail` | read |  |  |

## Schema history

49 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-26T18:37 | iD10 | `modify_column` | Args | IDEMPIERE-4550 |
| 2022-03-26T18:37 | iD10 | `modify_column` | Args | IDEMPIERE-4550 |
| 2022-03-15T16:32 | i9 | `add_column` | FileNamePattern | IDEMPIERE-4753 |
| 2022-03-15T16:32 | i9 | `modify_column` | FileNamePattern | IDEMPIERE-4753 |
| 2022-03-15T16:32 | i9 | `modify_column` | FileNamePattern | IDEMPIERE-4753 |
| 2022-03-15T16:32 | i9 | `add_column` | FileNamePattern | IDEMPIERE-4753 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_printformat.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
