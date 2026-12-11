---
title: "AD_REPORTVIEW_COLUMN"
order: 153
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a938d0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_REPORTVIEW_COLUMN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ReportView_Column`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  |  | Tenant |  |  |  |
| `ad_column_id` | numeric(10,0) | PK | yes | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_reportview_column_uu` | character varying(36) |  |  | AD_ReportView_Column_UU |  |  |  |
| `ad_reportview_id` | numeric(10,0) | PK | yes | Report View | [AD_REPORTVIEW](../../../source/data-model/ad/ad_reportview.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_REPORTVIEW_COLUMN_UU | IDEMPIERE-3862 |
| 2014-01-17T20:19 | i2.0z | `create_table` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `create_table` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |
| 2014-01-17T20:19 | i2.0z | `add_constraint` |  | IDEMPIERE-1697 |

## Notes

<!-- ekos:manual id="table.ad_reportview_column.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
