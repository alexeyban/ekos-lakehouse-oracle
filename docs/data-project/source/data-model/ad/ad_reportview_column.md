---
title: "AD_REPORTVIEW_COLUMN"
order: 153
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.586563
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_REPORTVIEW_COLUMN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ReportView_Column`, access level 4 - System.

## Columns

10 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) |  | Tenant for this installation.; default `NULL::numeric` |
| `ad_column_id` | Column | numeric(10,0) | PK → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | yes | Column in the table |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `ad_reportview_column_uu` | AD_ReportView_Column_UU | character varying(36) |  |  | AD_ReportView_Column_UU; default `NULL::character varying` |
| `ad_reportview_id` | Report View | numeric(10,0) | PK → [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | yes | View used to generate this report |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |

values is given for 1 of 10 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_reportview_column.ad_reportview_column_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_reportview_column.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_reportview_column.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_reportview_column.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) | ad_reportview_column.ad_reportview_id → ad_reportview.ad_reportview_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_reportview_column.createdby → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_REPORTVIEW_COLUMN : ""
  AD_COLUMN ||--o{ AD_REPORTVIEW_COLUMN : ""
  AD_ORG ||--o{ AD_REPORTVIEW_COLUMN : ""
  AD_REPORTVIEW ||--o{ AD_REPORTVIEW_COLUMN : ""
  AD_USER ||--o{ AD_REPORTVIEW_COLUMN : ""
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
| component | `org.adempiere.pipo.handlers` | read |  |  |

## Schema history

15 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | IDEMPIERE-3862 |
| 2014-01-17T20:19 | i2.0z | `create_table` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `create_table` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` | IDEMPIERE-1697 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (AD_REPORTVIEW_COLUMN_UU).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_reportview_column.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
