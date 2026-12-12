---
title: "MFA_METHOD"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.aeb71a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# MFA_METHOD

Area [MFA](../../../source/data-model/mfa/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_MFA_Method`, access level 4 - System.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `mfa_method_id` | MFA Method | numeric(10,0) | PK | yes |  | Multi-factor Authentication Method |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `mfa_method_uu` | MFA_Method_UU | character varying(36) |  |  |  | MFA_Method_UU; default `NULL::character varying` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `method` | Method | character varying(60) |  | yes | `EMail` EMail, `TOTP` Time-Based One-Time Password | Method |
| `mfatype` | MFA Type | character(1) |  |  | `A` Something you Are (Biometrics), `H` Something you Have, `K` Something you Know, [1 more](#codes) | Multi-factor authentication type (Something you Know/Have/Are, Location); default `NULL::bpchar` |
| `mfaissuer` | Issuer | character varying(2000) |  |  |  | Issuer; default `NULL::character varying` |
| `mfaallowedtimediscrepancy` | Allowed Time Period Discrepancy | numeric(10,0) |  |  |  | Allowed Time Period Discrepancy; default `NULL::numeric` |
| `mfatimeprovider` | Time Provider | character(1) |  |  | `N` Ntp, `S` System | Time Provider; default `NULL::bpchar` |
| `mfatimeserver` | Time Server | character varying(255) |  |  |  | Time Server; default `NULL::character varying` |
| `expireinminutes` | Expire in Minutes | numeric(10,0) |  |  |  | Expire in Minutes; default `NULL::numeric` |
| `r_mailtext_id` | Mail Template | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  |  | Text templates for mailings; default `NULL::numeric` |
| `mfa_elementprm_id` | Parameter Element | numeric(10,0) | → [AD_ELEMENT](../../../source/data-model/ad/ad_element.md) |  |  | Parameter Element; default `NULL::numeric` |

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

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `METHOD` | `EMail` | EMail |
| `METHOD` | `TOTP` | Time-Based One-Time Password |
| `MFATIMEPROVIDER` | `N` | Ntp |
| `MFATIMEPROVIDER` | `S` | System |
| `MFATYPE` | `A` | Something you Are (Biometrics) |
| `MFATYPE` | `H` | Something you Have |
| `MFATYPE` | `K` | Something you Know |
| `MFATYPE` | `L` | Location |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

48 change(s); the latest:

release: i8.2 (all 15 rows).

operation: `add_column` (all 15 rows).

tickets: IDEMPIERE-4782 (all 15 rows).

| applied | column |
|---|---|
| 2021-05-30T14:48 | AD_Org_ID |
| 2021-05-30T14:48 | MFATimeProvider |
| 2021-05-30T14:48 | MFAType |
| 2021-05-30T14:48 | CreatedBy |
| 2021-05-30T14:48 | Updated |
| 2021-05-30T14:48 | IsActive |
| 2021-05-30T14:48 | MFA_ElementPrm_ID |
| 2021-05-30T14:48 | Description |
| 2021-05-30T14:48 | MFATimeServer |
| 2021-05-30T14:48 | MFA_Method_UU |
| 2021-05-30T14:48 | R_MailText_ID |
| 2021-05-30T14:48 | Help |
| 2021-05-30T14:48 | MFAAllowedTimeDiscrepancy |
| 2021-05-30T14:48 | CreatedBy |
| 2021-05-30T14:48 | MFAIssuer |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.mfa_method.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
