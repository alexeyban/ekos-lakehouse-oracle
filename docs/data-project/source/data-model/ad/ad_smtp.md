---
title: "AD_SMTP"
order: 169
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ee5edb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_SMTP

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_SMTP`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_smtp_id` | numeric(10,0) | PK | yes | SMTP Server |  |  |  |
| `ad_smtp_uu` | character varying(36) |  |  | AD_SMTP_UU |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `emailtest` | character(1) |  |  | EMail Test |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `issecuresmtp` | character(1) |  | yes | SMTP SSL/TLS |  |  |  |
| `issmtpauthorization` | character(1) |  | yes | SMTP Authentication |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `requestuser` | character varying(60) |  |  | Request User |  |  |  |
| `requestuserpw` | character varying(255) |  |  | Request User Password |  |  |  |
| `smtphost` | character varying(60) |  |  | Mail Host |  |  |  |
| `smtpport` | numeric(10,0) |  |  | SMTP Port |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `usedbyemailordomain` | character varying(255) |  |  | Used by email or domain |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_smtp.ad_smtp_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_smtp.ad_smtp_issecuresmtp_check` | `issecuresmtp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_smtp.ad_smtp_issmtpauthorization_check` | `issmtpauthorization = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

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

## Schema history

2 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-07-20T08:30 | i8.2z | `create_table` |  | IDEMPIERE-4866 |
| 2021-07-20T08:30 | i8.2z | `create_table` |  | IDEMPIERE-4866 |

## Notes

<!-- ekos:manual id="table.ad_smtp.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
