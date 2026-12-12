---
title: "AD_ALERT"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.6124cd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_ALERT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Alert`, access level 6 - System - Client.

## Columns

18 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_alert_id` | Alert | numeric(10,0) | PK | yes |  | iDempiere Alert |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `alertsubject` | Alert Subject | character varying(255) |  | yes |  | Subject of the Alert |
| `alertmessage` | Alert Message | character varying(2000) |  | yes |  | Message of the Alert |
| `enforceclientsecurity` | Enforce Tenant Security | character(1) |  | yes | `Y` yes, `N` no | Send alerts to recipient only if the tenant security rules of the role allows; default `'Y'::bpchar` |
| `enforcerolesecurity` | Enforce Role Security | character(1) |  | yes | `Y` yes, `N` no | Send alerts to recipient only if the data security rules of the role allows; default `'Y'::bpchar` |
| `ad_alertprocessor_id` | Alert Processor | numeric(10,0) | → [AD_ALERTPROCESSOR](../../../source/data-model/ad/ad_alertprocessor.md) |  |  | Alert Processor/Server Parameter |
| `isvalid` | Valid | character(1) |  | yes | `Y` yes, `N` no | Element is valid; default `'Y'::bpchar` |
| `ad_alert_uu` | AD_Alert_UU | character varying(36) |  |  |  | AD_Alert_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_alert.ad_alert_enforceclientsecurity_check` | `enforceclientsecurity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_alert.ad_alert_enforcerolesecurity_check` | `enforcerolesecurity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_alert.ad_alert_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ALERTPROCESSOR](../../../source/data-model/ad/ad_alertprocessor.md) | ad_alert.ad_alertprocessor_id → ad_alertprocessor.ad_alertprocessor_id | SET NULL |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ALERTRECIPIENT](../../../source/data-model/ad/ad_alertrecipient.md) | ad_alertrecipient.ad_alert_id → ad_alert.ad_alert_id | NO ACTION |
| [AD_ALERTRULE](../../../source/data-model/ad/ad_alertrule.md) | ad_alertrule.ad_alert_id → ad_alert.ad_alert_id | NO ACTION |

```mermaid
erDiagram
  AD_ALERT ||--o{ AD_ALERTRECIPIENT : ""
  AD_ALERT ||--o{ AD_ALERTRULE : ""
  AD_ALERTPROCESSOR ||--o{ AD_ALERT : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |

## Schema history

33 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ALERTMESSAGE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_ALERT_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.AD_AlertProcessor_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_alert.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
