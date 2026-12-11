---
title: "MFA_METHOD"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.539fbb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# MFA_METHOD

Area [MFA](../../../source/data-model/mfa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_MFA_Method`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `mfa_method_id` | numeric(10,0) | PK | yes | MFA Method |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `mfa_method_uu` | character varying(36) |  |  | MFA_Method_UU |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `method` | character varying(60) |  | yes | Method |  |  |  |
| `mfatype` | character(1) |  |  | MFA Type |  |  |  |
| `mfaissuer` | character varying(2000) |  |  | Issuer |  |  |  |
| `mfaallowedtimediscrepancy` | numeric(10,0) |  |  | Allowed Time Period Discrepancy |  |  |  |
| `mfatimeprovider` | character(1) |  |  | Time Provider |  |  |  |
| `mfatimeserver` | character varying(255) |  |  | Time Server |  |  |  |
| `expireinminutes` | numeric(10,0) |  |  | Expire in Minutes |  |  |  |
| `r_mailtext_id` | numeric(10,0) |  |  | Mail Template | [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  |  |
| `mfa_elementprm_id` | numeric(10,0) |  |  | Parameter Element | [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `mfa_method.mfa_method_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) | mfa_method.mfa_elementprm_id → ad_element.ad_element_id | NO ACTION |
| [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) | mfa_method.r_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [MFA_REGISTRATION](../../../source/data-model/mfa/mfa_registration.md) | mfa_registration.MFA_Method_ID → mfa_method.mfa_method_id |  |
| [MFA_REGISTRATION](../../../source/data-model/mfa/mfa_registration.md) | mfa_registration.mfa_method_id → mfa_method.mfa_method_id | NO ACTION |
| [MFA_RULE](../../../source/data-model/mfa/mfa_rule.md) | mfa_rule.mfa_method_id → mfa_method.mfa_method_id | NO ACTION |
| [MFA_RULE](../../../source/data-model/mfa/mfa_rule.md) | mfa_rule.MFA_Method_ID → mfa_method.mfa_method_id |  |

```mermaid
erDiagram
  AD_ELEMENT ||--o{ MFA_METHOD : ""
  MFA_METHOD ||--o{ MFA_REGISTRATION : ""
  MFA_METHOD ||--o{ MFA_RULE : ""
  R_MAILTEXT ||--o{ MFA_METHOD : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

48 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-05-30T14:48 | i8.2 | `add_column` | AD_Org_ID | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | MFATimeProvider | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | MFAType | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | CreatedBy | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | Updated | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | IsActive | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | MFA_ElementPrm_ID | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | Description | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | MFATimeServer | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | MFA_Method_UU | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | R_MailText_ID | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | Help | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | MFAAllowedTimeDiscrepancy | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | CreatedBy | IDEMPIERE-4782 |
| 2021-05-30T14:48 | i8.2 | `add_column` | MFAIssuer | IDEMPIERE-4782 |

## Notes

<!-- ekos:manual id="table.mfa_method.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
