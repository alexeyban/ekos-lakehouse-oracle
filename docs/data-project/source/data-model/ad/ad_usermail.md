---
title: "AD_USERMAIL"
order: 224
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5bab17
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_USERMAIL

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserMail`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_usermail_id` | numeric(10,0) | PK | yes | User Mail |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_user_id` | numeric(10,0) |  | yes | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `r_mailtext_id` | numeric(10,0) |  |  | Mail Template | [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  |  |
| `w_mailmsg_id` | numeric(10,0) |  |  |  |  |  |  |
| `messageid` | character varying(120) |  |  | Message ID |  |  |  |
| `deliveryconfirmation` | character varying(120) |  |  | Delivery Confirmation |  |  |  |
| `isdelivered` | character(1) |  |  | Delivered |  |  |  |
| `subject` | character varying(255) |  |  | Subject |  |  |  |
| `mailtext` | character varying(2000) |  |  | Mail Text |  |  |  |
| `ad_usermail_uu` | character varying(36) |  |  | AD_UserMail_UU |  |  |  |
| `emailfrom` | character varying(255) |  |  | EMail sent from |  |  |  |
| `recipientbcc` | character varying(2000) |  |  | Bcc |  |  |  |
| `recipientcc` | character varying(2000) |  |  | Cc |  |  |  |
| `recipientto` | character varying(2000) |  |  | To |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_usermail.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
