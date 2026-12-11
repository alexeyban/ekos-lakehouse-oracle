---
title: "MFA_REGISTEREDDEVICE"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.82202e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# MFA_REGISTEREDDEVICE

Area [MFA](../../../source/data-model/mfa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_MFA_RegisteredDevice`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `mfa_registereddevice_id` | numeric(10,0) | PK | yes | MFA Registered Device |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `mfa_registereddevice_uu` | character varying(36) |  |  | MFA_RegisteredDevice_UU |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_user_id` | numeric(10,0) |  | yes | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `mfadeviceidentifier` | character varying(2000) |  | yes | MFA Device Identifier |  |  |  |
| `expiration` | timestamp without time zone |  |  | Expire On |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-05-30T14:48 | i8.2 | `add_column` | Created | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | Expiration | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | CreatedBy | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `create_table` |  | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | MFA_RegisteredDevice_UU | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | Updated | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | MFADeviceIdentifier | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | AD_Client_ID | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `create_table` |  | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | Help | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | AD_User_ID | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | IsActive | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_constraint` |  | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | Expiration | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_constraint` |  | IDEMPIERE-4782 |

## Notes

<!-- ekos:manual id="table.mfa_registereddevice.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
