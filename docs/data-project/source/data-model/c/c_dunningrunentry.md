---
title: "C_DUNNINGRUNENTRY"
order: 86
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a49c96
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_DUNNINGRUNENTRY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DunningRunEntry`, access level 3 - Client - Org.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_dunningrunentry_id` | Dunning Run Entry | numeric(10,0) | PK | yes | Dunning Run Entry |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | yes | Identifies the (ship to) address for this Business Partner |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | User within the system - Internal or Business Partner Contact |
| `c_dunningrun_id` | Dunning Run | numeric(10,0) | → [C_DUNNINGRUN](../../../source/data-model/c/c_dunningrun.md) | yes | Dunning Run |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes | The Currency for this record |
| `salesrep_id` | Sales Representative | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) (code) | yes | Sales Representative or Company Agent |
| `amt` | Amount | numeric |  | yes | Amount; default `0` |
| `qty` | Quantity | numeric |  | yes | Quantity; default `0` |
| `note` | Note | character varying(2000) |  |  | Optional additional user defined information |
| `processed` | Processed | character(1) |  | yes | The document has been processed; default `'N'::bpchar` |
| `c_dunninglevel_id` | Dunning Level | numeric(10,0) | → [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) | yes | Dunning Level; default `NULL::numeric` |
| `c_dunningrunentry_uu` | C_DunningRunEntry_UU | character varying(36) |  |  | C_DunningRunEntry_UU; default `NULL::character varying` |

values is given for 2 of 20 rows only: `isactive` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_dunningrunentry.c_dunningrunentry_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_dunningrunentry.c_dunningrunentry_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_dunningrunentry.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_dunningrunentry.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_dunningrunentry.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_dunningrunentry.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) | c_dunningrunentry.c_dunninglevel_id → c_dunninglevel.c_dunninglevel_id | NO ACTION |
| [C_DUNNINGRUN](../../../source/data-model/c/c_dunningrun.md) | c_dunningrunentry.c_dunningrun_id → c_dunningrun.c_dunningrun_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_DUNNINGRUNLINE](../../../source/data-model/c/c_dunningrunline.md) | c_dunningrunline.c_dunningrunentry_id → c_dunningrunentry.c_dunningrunentry_id | CASCADE |

```mermaid
erDiagram
  AD_USER ||--o{ C_DUNNINGRUNENTRY : ""
  C_BPARTNER ||--o{ C_DUNNINGRUNENTRY : ""
  C_BPARTNER_LOCATION ||--o{ C_DUNNINGRUNENTRY : ""
  C_CURRENCY ||--o{ C_DUNNINGRUNENTRY : ""
  C_DUNNINGLEVEL ||--o{ C_DUNNINGRUNENTRY : ""
  C_DUNNINGRUN ||--o{ C_DUNNINGRUNENTRY : ""
  C_DUNNINGRUNENTRY ||--o{ C_DUNNINGRUNLINE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| routine | `c_dunning_header_v` | read |
| routine | `c_dunning_header_vt` | read |

## Schema history

22 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_dunningrunentry.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
