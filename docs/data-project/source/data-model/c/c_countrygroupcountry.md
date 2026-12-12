---
title: "C_COUNTRYGROUPCOUNTRY"
order: 65
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.851dc5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_COUNTRYGROUPCOUNTRY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CountryGroupCountry`, access level 7 - System - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `c_countrygroupcountry_id` | Country on Country Group | numeric(10,0) | PK | yes | Country on Country Group |
| `c_countrygroupcountry_uu` | C_CountryGroupCountry_UU | character varying(36) |  |  | C_CountryGroupCountry_UU; default `NULL::character varying` |
| `c_countrygroup_id` | Country Group | numeric(10,0) | → [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) |  | Country Group; default `NULL::numeric` |
| `c_country_id` | Country | numeric(10,0) | → [C_COUNTRY](../../../source/data-model/c/c_country.md) |  | Country; default `NULL::numeric` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `datefrom` | Date From | timestamp without time zone |  |  | Starting date for a range |
| `dateto` | Date To | timestamp without time zone |  |  | End date of a date range |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_countrygroupcountry.c_countrygroupcountry_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_countrygroupcountry.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_countrygroupcountry.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_countrygroupcountry.createdby → ad_user.ad_user_id | NO ACTION |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_countrygroupcountry.c_country_id → c_country.c_country_id | NO ACTION |
| [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) | c_countrygroupcountry.C_CountryGroup_ID → c_countrygroup.c_countrygroup_id |  |
| [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) | c_countrygroupcountry.c_countrygroup_id → c_countrygroup.c_countrygroup_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_COUNTRYGROUPCOUNTRY : ""
  AD_ORG ||--o{ C_COUNTRYGROUPCOUNTRY : ""
  AD_USER ||--o{ C_COUNTRYGROUPCOUNTRY : ""
  C_COUNTRY ||--o{ C_COUNTRYGROUPCOUNTRY : ""
  C_COUNTRYGROUP ||--o{ C_COUNTRYGROUPCOUNTRY : ""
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

## Schema history

15 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | IDEMPIERE-3862 |
| 2014-08-07T18:40 | i2.0z | `create_table` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `create_table` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` | IDEMPIERE-2127 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (C_COUNTRYGROUPCOUNTRY_UU).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_countrygroupcountry.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
