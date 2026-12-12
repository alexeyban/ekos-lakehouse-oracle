---
title: "AD_FORM"
order: 52
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.378df8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_FORM

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Form`, access level 4 - System.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_form_id` | Special Form | numeric(10,0) | PK | yes |  | Special Form |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `accesslevel` | Data Access Level | character(1) |  | yes | `1` Organization, `2` Client only, `3` Client+Organization, [3 more](#codes) | Access Level required |
| `classname` | Classname | character varying(60) |  |  |  | Java Classname; ⚠️ may hold personal data (national id) |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | yes |  | Dictionary Entity Type; Determines ownership and synchronization; default `'D'::character varying` |
| `isbetafunctionality` | Beta Functionality | character(1) |  | yes | `Y` yes, `N` no | This functionality is considered Beta; default `'N'::bpchar` |
| `jspurl` | jsp URL | character varying(120) |  |  |  | Web URL of the jsp function |
| `ad_form_uu` | AD_Form_UU | character varying(36) |  |  |  | AD_Form_UU; default `NULL::character varying` |
| `ad_ctxhelp_id` | Context Help | numeric(10,0) | → [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) |  |  | Context Help; default `NULL::numeric` |
| `imageurl` | Image URL | character varying(120) |  |  |  | URL of  image; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_form.ad_form_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CTXHELP](../../../source/data-model/ad/ad_ctxhelp.md) | ad_form.ad_ctxhelp_id → ad_ctxhelp.ad_ctxhelp_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_form.entitytype → ad_entitytype.entitytype | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_FORM_ACCESS](../../../source/data-model/ad/ad_form_access.md) | ad_form_access.ad_form_id → ad_form.ad_form_id | CASCADE |
| [AD_FORM_TRL](../../../source/data-model/ad/ad_form_trl.md) | ad_form_trl.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_ISSUE](../../../source/data-model/ad/ad_issue.md) | ad_issue.ad_form_id → ad_form.ad_form_id | SET NULL |
| [AD_MENU](../../../source/data-model/ad/ad_menu.md) | ad_menu.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_PACKAGE_EXP_COMMON](../../../source/data-model/ad/ad_package_exp_common.md) | ad_package_exp_common.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_PREFERENCE](../../../source/data-model/ad/ad_preference.md) | ad_preference.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_process.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [AD_WORKBENCHWINDOW](../../../source/data-model/ad/ad_workbenchwindow.md) | ad_workbenchwindow.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [ASP_CLIENTEXCEPTION](../../../source/data-model/asp/asp_clientexception.md) | asp_clientexception.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [ASP_FORM](../../../source/data-model/asp/asp_form.md) | asp_form.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | pa_documentstatus.ad_form_id → ad_form.ad_form_id | NO ACTION |
| [PP_ORDER_NODE](../../../source/data-model/pp/pp_order_node.md) | pp_order_node.ad_form_id → ad_form.ad_form_id | NO ACTION |

```mermaid
erDiagram
  AD_CTXHELP ||--o{ AD_FORM : ""
  AD_ENTITYTYPE ||--o{ AD_FORM : ""
  AD_FORM ||--o{ AD_FORM_ACCESS : ""
  AD_FORM ||--o{ AD_FORM_TRL : ""
  AD_FORM ||--o{ AD_ISSUE : ""
  AD_FORM ||--o{ AD_MENU : ""
  AD_FORM ||--o{ AD_PACKAGE_EXP_COMMON : ""
  AD_FORM ||--o{ AD_PACKAGE_EXP_DETAIL : ""
  AD_FORM ||--o{ AD_PREFERENCE : ""
  AD_FORM ||--o{ AD_PROCESS : ""
  AD_FORM ||--o{ AD_WF_NODE : ""
  AD_FORM ||--o{ AD_WORKBENCHWINDOW : ""
  AD_FORM ||--o{ ASP_CLIENTEXCEPTION : ""
  AD_FORM ||--o{ ASP_FORM : ""
  AD_FORM ||--o{ PA_DOCUMENTSTATUS : ""
  AD_FORM ||--o{ PP_ORDER_NODE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ACCESSLEVEL` | `1` | Organization |
| `ACCESSLEVEL` | `2` | Client only |
| `ACCESSLEVEL` | `3` | Client+Organization |
| `ACCESSLEVEL` | `4` | System only |
| `ACCESSLEVEL` | `6` | System+Client |
| `ACCESSLEVEL` | `7` | All |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read |

## Schema history

33 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-01-13T07:07 | iD13 | `modify_column` | Classname | IDEMPIERE-6815 |
| 2026-01-13T07:07 | iD13 | `modify_column` | Classname | IDEMPIERE-6815 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-03-24T14:49 | iD10 | `add_column` | ImageURL | IDEMPIERE-5644 |
| 2023-03-24T14:49 | iD10 | `add_column` | ImageURL | IDEMPIERE-5644 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | HELP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ENTITYTYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_form.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
