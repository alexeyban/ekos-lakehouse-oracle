---
title: "C_COUNTRYGROUPCOUNTRY"
order: 65
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ab2125
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_COUNTRYGROUPCOUNTRY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CountryGroupCountry`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_countrygroupcountry_id` | numeric(10,0) | PK | yes | Country on Country Group |  |  |  |
| `c_countrygroupcountry_uu` | character varying(36) |  |  | C_CountryGroupCountry_UU |  |  |  |
| `c_countrygroup_id` | numeric(10,0) |  |  | Country Group | [C_COUNTRYGROUP](../../../source/data-model/c/c_countrygroup.md) |  |  |
| `c_country_id` | numeric(10,0) |  |  | Country | [C_COUNTRY](../../../source/data-model/c/c_country.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `datefrom` | timestamp without time zone |  |  | Date From |  |  |  |
| `dateto` | timestamp without time zone |  |  | Date To |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_COUNTRYGROUPCOUNTRY_UU | IDEMPIERE-3862 |
| 2014-08-07T18:40 | i2.0z | `create_table` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `create_table` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |
| 2014-08-07T18:40 | i2.0z | `add_constraint` |  | IDEMPIERE-2127 |

## Notes

<!-- ekos:manual id="table.c_countrygroupcountry.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
