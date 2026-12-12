---
title: "C_PERIOD"
order: 130
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c72a3d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PERIOD

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Period`, access level 2 - Client.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_period_id` | Period | numeric(10,0) | PK | yes |  | Period of the Calendar |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `periodno` | Period No | numeric(10,0) |  | yes |  | Unique Period Number |
| `c_year_id` | Year | numeric(10,0) | → [C_YEAR](../../../source/data-model/c/c_year.md) | yes |  | Calendar Year |
| `startdate` | Start Date | timestamp without time zone |  | yes |  | First effective day (inclusive) |
| `enddate` | End Date | timestamp without time zone |  |  |  | Last effective date (inclusive) |
| `periodtype` | Period Type | character(1) |  | yes | `A` Adjustment Period, `S` Standard Calendar Period | Period Type |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `c_period_uu` | C_Period_UU | character varying(36) |  |  |  | C_Period_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_period.c_period_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_period.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_period.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_YEAR](../../../source/data-model/c/c_year.md) | c_period.c_year_id → c_year.c_year_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_DISPOSED](../../../source/data-model/a/a_asset_disposed.md) | a_asset_disposed.c_period_id → c_period.c_period_id | NO ACTION |
| [A_ASSET_REVAL_ENTRY](../../../source/data-model/a/a_asset_reval_entry.md) | a_asset_reval_entry.c_period_id → c_period.c_period_id | NO ACTION |
| [A_ASSET_SPLIT](../../../source/data-model/a/a_asset_split.md) | a_asset_split.c_period_id → c_period.c_period_id | NO ACTION |
| [A_ASSET_TRANSFER](../../../source/data-model/a/a_asset_transfer.md) | a_asset_transfer.c_period_id → c_period.c_period_id | NO ACTION |
| [A_DEPRECIATION_BUILD](../../../source/data-model/a/a_depreciation_build.md) | a_depreciation_build.c_period_id → c_period.c_period_id | NO ACTION |
| [A_DEPRECIATION_ENTRY](../../../source/data-model/a/a_depreciation_entry.md) | a_depreciation_entry.c_period_id → c_period.c_period_id | NO ACTION |
| [C_ACCTSCHEMA](../../../source/data-model/c/c_acctschema.md) | c_acctschema.c_period_id → c_period.c_period_id | NO ACTION |
| [C_PERIODCONTROL](../../../source/data-model/c/c_periodcontrol.md) | c_periodcontrol.c_period_id → c_period.c_period_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.c_period_id → c_period.c_period_id | NO ACTION |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.c_period_id → c_period.c_period_id | NO ACTION |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | gl_journal.c_period_id → c_period.c_period_id | NO ACTION |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | gl_journalbatch.c_period_id → c_period.c_period_id | NO ACTION |
| [HR_PERIOD](../../../source/data-model/hr/hr_period.md) | hr_period.c_period_id → c_period.c_period_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.c_period_id → c_period.c_period_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.c_period_id → c_period.c_period_id | SET NULL |
| [M_DEMANDLINE](../../../source/data-model/m/m_demandline.md) | m_demandline.c_period_id → c_period.c_period_id | NO ACTION |
| [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) | m_forecastline.c_period_id → c_period.c_period_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_PERIOD : ""
  AD_ORG ||--o{ C_PERIOD : ""
  C_PERIOD ||--o{ A_ASSET_DISPOSED : ""
  C_PERIOD ||--o{ A_ASSET_REVAL_ENTRY : ""
  C_PERIOD ||--o{ A_ASSET_SPLIT : ""
  C_PERIOD ||--o{ A_ASSET_TRANSFER : ""
  C_PERIOD ||--o{ A_DEPRECIATION_BUILD : ""
  C_PERIOD ||--o{ A_DEPRECIATION_ENTRY : ""
  C_PERIOD ||--o{ C_ACCTSCHEMA : ""
  C_PERIOD ||--o{ C_PERIODCONTROL : ""
  C_PERIOD ||--o{ FACT_ACCT : ""
  C_PERIOD ||--o{ FACT_ACCT_SUMMARY : ""
  C_PERIOD ||--o{ GL_JOURNAL : ""
  C_PERIOD ||--o{ GL_JOURNALBATCH : ""
  C_PERIOD ||--o{ HR_PERIOD : ""
  C_PERIOD ||--o{ I_FAJOURNAL : ""
  C_PERIOD ||--o{ I_GLJOURNAL : ""
  C_PERIOD ||--o{ M_DEMANDLINE : ""
  C_PERIOD ||--o{ M_FORECASTLINE : ""
  C_YEAR ||--o{ C_PERIOD : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `PERIODTYPE` | `A` | Adjustment Period |
| `PERIODTYPE` | `S` | Standard Calendar Period |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.base.process` | read |

## Schema history

16 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_PERIOD_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_period.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
