---
title: "AD_PRINTHEADERFOOTER"
order: 121
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.8e5ef5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PRINTHEADERFOOTER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintHeaderFooter`, access level 6 - System - Client.

## Columns

11 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `ad_printheaderfooter_id` | Print Header/Footer | numeric(10,0) | yes | Print Header/Footer |
| `ad_printheaderfooter_uu` | AD_PrintHeaderFooter_UU | character varying(36) |  | AD_PrintHeaderFooter_UU; default `NULL::character varying` |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `isactive` | Active | character(1) | yes | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) | yes | Alphanumeric identifier of the entity |
| `sourceclassname` | Source Class | character varying(255) | yes | Source Class Name; ⚠️ may hold personal data (national id); default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |

key is given for 1 of 11 rows only: `ad_printheaderfooter_id` (PK).

values is given for 1 of 11 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_printheaderfooter.ad_printheaderfooter_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printformat.ad_printheaderfooter_id → ad_printheaderfooter.ad_printheaderfooter_id | NO ACTION |

```mermaid
erDiagram
  AD_PRINTHEADERFOOTER ||--o{ AD_PRINTFORMAT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

8 change(s); the latest:

release: i8.2z (all 8 rows).

tickets: IDEMPIERE-4894 (all 8 rows).

| applied | operation | column |
|---|---|---|
| 2021-07-28T16:52 | `create_table` |  |
| 2021-07-28T16:52 | `modify_column` | SourceClassName |
| 2021-07-28T16:52 | `modify_column` | SourceClassName |
| 2021-07-28T16:52 | `modify_column` | SourceClassName |
| 2021-07-28T16:52 | `modify_column` | SourceClassName |
| 2021-07-28T16:52 | `add_constraint` |  |
| 2021-07-28T16:52 | `create_table` |  |
| 2021-07-28T16:52 | `add_constraint` |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_printheaderfooter.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
