---
title: "AD_USERPREFERENCE"
order: 225
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.219cfc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_USERPREFERENCE

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserPreference`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_user_id` | numeric(10,0) |  | yes | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_userpreference_id` | numeric(10,0) | PK | yes | AD_UserPreference_ID |  |  |  |
| `ad_userpreference_uu` | character varying(36) |  |  | AD_UserPreference_UU |  |  |  |
| `autocommit` | character(1) |  |  | Save on Navigate |  |  |  |
| `autonew` | character(1) |  |  | Automatic New Record |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `automaticdecimalplacesforamoun` | numeric(10,0) |  |  | Automatic Decimal Places For Amounts |  |  |  |
| `toggleondoubleclick` | character(1) |  |  | Toggle on Double Click |  |  |  |
| `isdetailedzoomacross` | character(1) |  |  | Detailed Zoom Across |  |  |  |
| `isusesimilarto` | character(1) |  |  | Use Similar To |  |  |  |
| `viewfindresult` | character(1) |  | yes | View find result |  |  |  |
| `gridafterfindthreshold` | numeric(10,0) |  |  | Threshold |  |  |  |
| `migrationscriptcomment` | character varying(255) |  |  | Migration Script Comment |  |  |  |
| `isreadonlysession` | character(1) |  | yes | Read Only Session |  |  |  |
| `isshowtechnicalinfonhelp` | character(1) |  | yes | Show Technical Information on Help |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_userpreference.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
