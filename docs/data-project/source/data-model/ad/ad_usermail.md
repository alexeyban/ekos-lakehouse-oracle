---
title: "AD_USERMAIL"
order: 224
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ce2d68
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERMAIL

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserMail`, access level 7 - System - Client - Org.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_usermail_id` | User Mail | numeric(10,0) | PK | yes | Mail sent to the user |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User within the system - Internal or Business Partner Contact |
| `r_mailtext_id` | Mail Template | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  | Text templates for mailings |
| `w_mailmsg_id` |  | numeric(10,0) | → [W_MAILMSG](../../../source/data-model/w/w_mailmsg.md) |  |  |
| `messageid` | Message ID | character varying(120) |  |  | EMail Message ID |
| `deliveryconfirmation` | Delivery Confirmation | character varying(120) |  |  | EMail Delivery confirmation |
| `isdelivered` | Delivered | character(1) |  |  | Delivered |
| `subject` | Subject | character varying(255) |  |  | Email Message Subject |
| `mailtext` | Mail Text | character varying(2000) |  |  | Text used for Mail message |
| `ad_usermail_uu` | AD_UserMail_UU | character varying(36) |  |  | AD_UserMail_UU; default `NULL::character varying` |
| `emailfrom` | EMail sent from | character varying(255) |  |  | EMail sent from; ⚠️ may hold personal data (email); default `NULL::character varying` |
| `recipientbcc` | Bcc | character varying(2000) |  |  | Bcc |
| `recipientcc` | Cc | character varying(2000) |  |  | Cc |
| `recipientto` | To | character varying(2000) |  |  | To; default `NULL::character varying` |

values is given for 2 of 21 rows only: `isactive` (`Y` yes, `N` no); `isdelivered` (`N` No, `Y` Yes).

## Check constraints

| name | expression |
|---|---|
| `ad_usermail.ad_usermail_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_usermail.ad_user_id → ad_user.ad_user_id | CASCADE |
| [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) | ad_usermail.r_mailtext_id → r_mailtext.r_mailtext_id | CASCADE |
| [W_MAILMSG](../../../source/data-model/w/w_mailmsg.md) | ad_usermail.w_mailmsg_id → w_mailmsg.w_mailmsg_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ AD_USERMAIL : ""
  R_MAILTEXT ||--o{ AD_USERMAIL : ""
  W_MAILMSG ||--o{ AD_USERMAIL : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ISDELIVERED` | `N` | No |
| `ISDELIVERED` | `Y` | Yes |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Schema history

35 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DELIVERYCONFIRMATION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | EMAILFROM | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | RECIPIENTCC | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MAILTEXT | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_usermail.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
