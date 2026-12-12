---
title: "AD_USERPREFERENCE"
order: 225
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.3dbd7f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERPREFERENCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserPreference`, access level 7 - System - Client - Org.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User within the system - Internal or Business Partner Contact |
| `ad_userpreference_id` | AD_UserPreference_ID | numeric(10,0) | PK | yes |  | AD_UserPreference_ID |
| `ad_userpreference_uu` | AD_UserPreference_UU | character varying(36) |  |  |  | AD_UserPreference_UU; default `NULL::character varying` |
| `autocommit` | Save on Navigate | character(1) |  |  | `Y` yes, `N` no | Automatically save changes to the current record upon user navigation.; default `'Y'::bpchar` |
| `autonew` | Automatic New Record | character(1) |  |  | `Y` yes, `N` no | Automatic New Record; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `automaticdecimalplacesforamoun` | Automatic Decimal Places For Amounts | numeric(10,0) |  |  |  | Automatically insert a decimal point; default `(0)::numeric` |
| `toggleondoubleclick` | Toggle on Double Click | character(1) |  |  | `Y` yes, `N` no | Defines if double click in a field on grid mode switch to form view; default `'N'::bpchar` |
| `isdetailedzoomacross` | Detailed Zoom Across | character(1) |  |  | `Y` yes, `N` no | Detailed Zoom Across; default `'N'::bpchar` |
| `isusesimilarto` | Use Similar To | character(1) |  |  | `Y` yes, `N` no | Use Similar To; default `'N'::bpchar` |
| `viewfindresult` | View find result | character(1) |  | yes | `0` Default, `1` Always in Grid View, `2` According to threshold | Does the system must switch to grid mode after the Find panel closes; default `'0'::bpchar` |
| `gridafterfindthreshold` | Threshold | numeric(10,0) |  |  |  | Force grid view when Find panel closes if number of records exceed threshold; default `NULL::numeric` |
| `migrationscriptcomment` | Migration Script Comment | character varying(255) |  |  |  | Migration Script Comment; default `NULL::character varying` |
| `isreadonlysession` | Read Only Session | character(1) |  | yes | `Y` yes, `N` no | Read Only Session; default `'N'::bpchar` |
| `isshowtechnicalinfonhelp` | Show Technical Information on Help | character(1) |  | yes | `Y` yes, `N` no | Show Technical Information on Help; default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `ad_userpreference.ad_userpreference_autocommit_check` | `autocommit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userpreference.ad_userpreference_autonew_check` | `autonew = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userpreference.ad_userpreference_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userpreference.ad_userpreference_isdetailedzoomacross_check` | `isdetailedzoomacross = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userpreference.ad_userpreference_isreadonlysession_check` | `isreadonlysession = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userpreference.ad_userpreference_isshowtechnicalinfonhelp_check` | `isshowtechnicalinfonhelp = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userpreference.ad_userpreference_isusesimilarto_check` | `isusesimilarto = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userpreference.ad_userpreference_toggleondoubleclick_check` | `toggleondoubleclick = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_userpreference.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_userpreference.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_userpreference.ad_user_id → ad_user.ad_user_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_USERPREFERENCE : ""
  AD_ORG ||--o{ AD_USERPREFERENCE : ""
  AD_USER ||--o{ AD_USERPREFERENCE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `VIEWFINDRESULT` | `0` | Default |
| `VIEWFINDRESULT` | `1` | Always in Grid View |
| `VIEWFINDRESULT` | `2` | According to threshold |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

42 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-07-06T12:29 | iD11 | `add_column` | IsReadOnlySession | IDEMPIERE-6188 |
| 2024-07-06T12:29 | iD11 | `add_column` | IsReadOnlySession | IDEMPIERE-6188 |
| 2023-10-16T11:06 | iD12 | `add_column` | IsShowTechnicalInfOnHelp | IDEMPIERE-3989 |
| 2023-10-16T11:06 | iD12 | `add_column` | IsShowTechnicalInfOnHelp | IDEMPIERE-3989 |
| 2022-09-13T15:07 | i9 | `add_constraint` |  | IDEMPIERE-3340 |
| 2022-09-13T15:07 | i9 | `drop_constraint` |  | IDEMPIERE-3340 |
| 2022-09-13T15:07 | i9 | `add_constraint` |  | IDEMPIERE-3340 |
| 2022-09-13T15:07 | i9 | `drop_constraint` |  | IDEMPIERE-3340 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MIGRATIONSCRIPTCOMMENT | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_USERPREFERENCE_UU | IDEMPIERE-3862 |
| 2020-05-19T23:36 | i7.1z | `add_column` | MigrationScriptComment | IDEMPIERE-2523 |
| 2020-05-19T23:36 | i7.1z | `add_column` | MigrationScriptComment | IDEMPIERE-2523 |
| 2019-07-10T10:55 | i6.2z | `add_column` | ViewFindResult | IDEMPIERE-4005 |
| 2019-07-10T10:55 | i6.2z | `add_column` | ViewFindResult | IDEMPIERE-4005 |
| 2019-07-10T10:55 | i6.2z | `add_column` | GridAfterFindThreshold | IDEMPIERE-4005 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userpreference.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
