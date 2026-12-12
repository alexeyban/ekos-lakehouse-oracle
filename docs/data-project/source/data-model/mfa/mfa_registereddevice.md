---
title: "MFA_REGISTEREDDEVICE"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.27f81d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# MFA_REGISTEREDDEVICE

Area [MFA](../../../source/data-model/mfa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_MFA_RegisteredDevice`, access level 6 - System - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `mfa_registereddevice_id` | MFA Registered Device | numeric(10,0) | PK | yes | MFA Registered Device |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `mfa_registereddevice_uu` | MFA_RegisteredDevice_UU | character varying(36) |  |  | MFA_RegisteredDevice_UU; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User within the system - Internal or Business Partner Contact |
| `mfadeviceidentifier` | MFA Device Identifier | character varying(2000) |  | yes | Multi-factor Authentication Device Identifier |
| `expiration` | Expire On | timestamp without time zone |  |  | Expire On |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint; default `NULL::character varying` |

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `mfa_registereddevice.mfa_registereddevice_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | mfa_registereddevice.ad_user_id → ad_user.ad_user_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_USER ||--o{ MFA_REGISTEREDDEVICE : ""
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

30 change(s); the latest:

release: i8.2 (all 15 rows).

tickets: IDEMPIERE-4782 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2021-05-30T14:48 | `add_column` | Created |
| 2021-05-30T14:48 | `add_column` | Expiration |
| 2021-05-30T14:48 | `add_column` | CreatedBy |
| 2021-05-30T14:48 | `create_table` |  |
| 2021-05-30T14:48 | `add_column` | MFA_RegisteredDevice_UU |
| 2021-05-30T14:48 | `add_column` | Updated |
| 2021-05-30T14:48 | `add_column` | MFADeviceIdentifier |
| 2021-05-30T14:48 | `add_column` | AD_Client_ID |
| 2021-05-30T14:48 | `create_table` |  |
| 2021-05-30T14:48 | `add_column` | Help |
| 2021-05-30T14:48 | `add_column` | AD_User_ID |
| 2021-05-30T14:48 | `add_column` | IsActive |
| 2021-05-30T14:48 | `add_constraint` |  |
| 2021-05-30T14:48 | `add_column` | Expiration |
| 2021-05-30T14:48 | `add_constraint` |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.mfa_registereddevice.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
