---
title: "AD_REGISTRATION"
order: 143
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.bf87d0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_REGISTRATION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Registration`, access level 4 - System.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_registration_id` | System Registration | numeric(10,0) | PK | yes |  | System Registration |
| `ad_client_id` | Tenant | numeric(10,0) | PK → [AD_SYSTEM](../../../source/data-model/ad/ad_system.md) | yes |  | Tenant for this installation. |
| `ad_system_id` | System | numeric(10,0) | PK → [AD_SYSTEM](../../../source/data-model/ad/ad_system.md) | yes |  | System Definition |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `isregistered` | Registered | character(1) |  | yes | `Y` yes, `N` no | The application is registered.; default `'N'::bpchar` |
| `record_id` | Record ID | numeric(10,0) |  |  |  | Direct internal record ID |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Location or Address |
| `isinproduction` | In Production | character(1) |  | yes | `Y` yes, `N` no | The system is in production; default `'N'::bpchar` |
| `startproductiondate` | Start Implementation/Production | timestamp without time zone |  |  |  | The day you started the implementation (if implementing) - or production (went life) with iDempiere |
| `isallowpublish` | Allowed to be Published | character(1) |  | yes | `Y` yes, `N` no | You allow to publish the information, not just statistical summary info; default `'Y'::bpchar` |
| `isallowstatistics` | Maintain Statistics | character(1) |  | yes | `Y` yes, `N` no | Maintain general statistics; default `'Y'::bpchar` |
| `platforminfo` | Platform Info | character varying(255) |  |  |  | Information about Server and Tenant Platform |
| `industryinfo` | Industry Info | character varying(255) |  |  |  | Information of the industry (e.g. professional service, distribution of furnitures, ..) |
| `salesvolume` | Sales Volume in 1.000 | numeric(10,0) |  |  |  | Total Volume of Sales in Thousands of Currency; default `0` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record |
| `numberemployees` | Employees | numeric(10,0) |  |  |  | Number of employees; default `0` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `remote_host` | Remote Host | character varying(120) |  |  |  | Remote host Info |
| `remote_addr` | Remote Addr | character varying(60) |  |  |  | Remote Address |
| `ad_registration_uu` | AD_Registration_UU | character varying(36) |  |  |  | AD_Registration_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_registration.ad_registration_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_registration.ad_registration_isallowpublish_check` | `isallowpublish = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_registration.ad_registration_isallowstatistics_check` | `isallowstatistics = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_registration.ad_registration_isinproduction_check` | `isinproduction = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_registration.ad_registration_isregistered_check` | `isregistered = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_SYSTEM](../../../source/data-model/ad/ad_system.md) | ad_registration.ad_system_id, ad_client_id → ad_system.ad_system_id, ad_client_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | ad_registration.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | ad_registration.c_location_id → c_location.c_location_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_SYSTEM ||--o{ AD_REGISTRATION : ""
  C_CURRENCY ||--o{ AD_REGISTRATION : ""
  C_LOCATION ||--o{ AD_REGISTRATION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

26 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | INDUSTRYINFO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_registration.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
