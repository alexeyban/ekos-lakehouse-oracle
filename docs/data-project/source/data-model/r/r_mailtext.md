---
title: "R_MAILTEXT"
order: 14
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.bb72d9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# R_MAILTEXT

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_R_MailText`, access level 7 - System - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `r_mailtext_id` | Mail Template | numeric(10,0) | yes |  | Text templates for mailings |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `ishtml` | HTML | character(1) | yes | `Y` yes, `N` no | Text has HTML tags; default `'N'::bpchar` |
| `mailheader` | Subject | character varying(2000) |  |  | Mail Header (Subject) |
| `mailtext` | Mail Text | text | yes |  | Text used for Mail message |
| `mailtext2` | Mail Text 2 | character varying(2000) |  |  | Optional second text part used for Mail message |
| `mailtext3` | Mail Text 3 | character varying(2000) |  |  | Optional third text part used for Mail message |
| `r_mailtext_uu` | R_MailText_UU | character varying(36) |  |  | R_MailText_UU; default `NULL::character varying` |

key is given for 1 of 15 rows only: `r_mailtext_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `r_mailtext.r_mailtext_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `r_mailtext.r_mailtext_ishtml_check` | `ishtml = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORM](../../../source/data-model/ad/ad_printform.md) | ad_printform.distrib_order_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |
| [AD_SCHEDULER](../../../source/data-model/ad/ad_scheduler.md) | ad_scheduler.r_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.r_defaultmailtext_id → r_mailtext.r_mailtext_id | NO ACTION |
| [AD_USERMAIL](../../../source/data-model/ad/ad_usermail.md) | ad_usermail.r_mailtext_id → r_mailtext.r_mailtext_id | CASCADE |
| [AD_WF_NODE](../../../source/data-model/ad/ad_wf_node.md) | ad_wf_node.r_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |
| [MFA_METHOD](../../../source/data-model/mfa/mfa_method.md) | mfa_method.r_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.r_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |
| [R_MAILTEXT_TRL](../../../source/data-model/r/r_mailtext_trl.md) | r_mailtext_trl.r_mailtext_id → r_mailtext.r_mailtext_id | CASCADE |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | r_request.r_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |

```mermaid
erDiagram
  R_MAILTEXT ||--o{ AD_PRINTFORM : ""
  R_MAILTEXT ||--o{ AD_SCHEDULER : ""
  R_MAILTEXT ||--o{ AD_USER : ""
  R_MAILTEXT ||--o{ AD_USERMAIL : ""
  R_MAILTEXT ||--o{ AD_WF_NODE : ""
  R_MAILTEXT ||--o{ MFA_METHOD : ""
  R_MAILTEXT ||--o{ M_PRODUCT : ""
  R_MAILTEXT ||--o{ R_MAILTEXT_TRL : ""
  R_MAILTEXT ||--o{ R_REQUEST : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | R_MAILTEXT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MAILTEXT2 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MAILHEADER | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MAILTEXT3 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.r_mailtext.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
