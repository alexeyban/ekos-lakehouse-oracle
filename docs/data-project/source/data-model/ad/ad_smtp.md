---
title: "AD_SMTP"
order: 169
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.8c9c3e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_SMTP

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_SMTP`, access level 7 - System - Client - Org.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant; default `0` |
| `ad_smtp_id` | SMTP Server | numeric(10,0) | yes |  | SMTP Server |
| `ad_smtp_uu` | AD_SMTP_UU | character varying(36) |  |  | AD_SMTP_UU; default `NULL::character varying` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `emailtest` | EMail Test | character(1) |  |  | Test EMail; ⚠️ may hold personal data (email); default `NULL::bpchar` |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `issecuresmtp` | SMTP SSL/TLS | character(1) | yes | `Y` yes, `N` no | Use SSL/TLS for SMTP; default `'N'::bpchar` |
| `issmtpauthorization` | SMTP Authentication | character(1) | yes | `Y` yes, `N` no | Your mail server requires Authentication; default `'N'::bpchar` |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `requestuser` | Request User | character varying(60) |  |  | User Name (ID) of the email owner; default `NULL::character varying` |
| `requestuserpw` | Request User Password | character varying(255) |  |  | Password of the user name (ID) for mail processing; default `NULL::character varying` |
| `smtphost` | Mail Host | character varying(60) |  |  | Hostname of Mail Server for SMTP and IMAP; default `NULL::character varying` |
| `smtpport` | SMTP Port | numeric(10,0) |  |  | SMTP Port Number; default `NULL::numeric` |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `usedbyemailordomain` | Used by email or domain | character varying(255) |  |  | Used by email or domain; ⚠️ may hold personal data (email); default `NULL::character varying` |

key is given for 1 of 18 rows only: `ad_smtp_id` (PK).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_smtp.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
