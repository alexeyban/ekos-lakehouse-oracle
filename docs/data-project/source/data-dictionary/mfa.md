---
title: "Data dictionary — MFA"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 2.5f7ed9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Data dictionary — MFA

Every column of area **MFA**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `mfa_method_id` | numeric(10,0) | no | identifier | MFA Method | Multi-factor Authentication Method |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `description` | character varying(255) | yes | text | Description | Optional short description of the record |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `mfa_method_uu` | character varying(36) | yes | text | MFA_Method_UU | MFA_Method_UU |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `name` | character varying(60) | no | text | Name | Alphanumeric identifier of the entity |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `method` | character varying(60) | no | code | Method | Method | `EMail` = EMail; `TOTP` = Time-Based One-Time Password |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `mfatype` | character(1) | yes | code | MFA Type | Multi-factor authentication type (Something you Know/Have/Are, Location) | `A` = Something you Are (Biometrics); `H` = Something you Have; `K` = Something you Know; `L` = Location |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `mfaissuer` | character varying(2000) | yes | text | Issuer | Issuer |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `mfaallowedtimediscrepancy` | numeric(10,0) | yes | number | Allowed Time Period Discrepancy | Allowed Time Period Discrepancy |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `mfatimeprovider` | character(1) | yes | code | Time Provider | Time Provider | `N` = Ntp; `S` = System |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `mfatimeserver` | character varying(255) | yes | text | Time Server | Time Server |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `expireinminutes` | numeric(10,0) | yes | number | Expire in Minutes | Expire in Minutes |  |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `r_mailtext_id` | numeric(10,0) | yes | identifier | Mail Template | Text templates for mailings | → [R_MAILTEXT](../../source/data-model/r/r_mailtext.md) |
| [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) | `mfa_elementprm_id` | numeric(10,0) | yes | identifier | Parameter Element | Parameter Element | → [AD_ELEMENT](../../source/data-model/ad/ad_element.md) |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `mfa_registereddevice_id` | numeric(10,0) | no | identifier | MFA Registered Device | MFA Registered Device |  |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `mfa_registereddevice_uu` | character varying(36) | yes | text | MFA_RegisteredDevice_UU | MFA_RegisteredDevice_UU |  |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `mfadeviceidentifier` | character varying(2000) | no | text | MFA Device Identifier | Multi-factor Authentication Device Identifier |  |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `expiration` | timestamp without time zone | yes | timestamp | Expire On | Expire On |  |
| [MFA_REGISTEREDDEVICE](../../source/data-model/mfa/mfa_registereddevice.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `mfa_registration_id` | numeric(10,0) | no | identifier | MFA Registration | MFA Registration |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `name` | character varying(1000) | yes | text | Name | Alphanumeric identifier of the entity |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `mfa_registration_uu` | character varying(36) | yes | text | MFA_Registration_UU | MFA_Registration_UU |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `mfa_method_id` | numeric(10,0) | no | identifier | MFA Method | Multi-factor Authentication Method | → [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `ad_user_id` | numeric(10,0) | no | identifier | User/Contact | User within the system - Internal or Business Partner Contact | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `mfasecret` | character varying(2000) | yes | text | MFA Secret | Multi-factor Authentication Secret |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `isvalid` | character(1) | no | flag | Valid | Element is valid | `Y`, `N`<br>check `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `mfavalidatedat` | timestamp without time zone | yes | timestamp | Validated at | Validated at |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `mfaunregisteredat` | timestamp without time zone | yes | timestamp | Unregistered at | Unregistered at |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `isusermfapreferred` | character(1) | no | flag | Preferred | Preferred | `Y`, `N`<br>check `isusermfapreferred = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `expiration` | timestamp without time zone | yes | timestamp | Expire On | Expire On |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `parametervalue` | character varying(2000) | yes | text | Parameter Value | Parameter Value |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `mfalastsecret` | character varying(2000) | yes | text | Last MFA Secret | Last MFA Secret |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `lastsuccess` | timestamp without time zone | yes | timestamp | Last Success | Last Success |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `lastfailure` | timestamp without time zone | yes | timestamp | Last Failure | Last Failure |  |
| [MFA_REGISTRATION](../../source/data-model/mfa/mfa_registration.md) | `failedlogincount` | numeric(10,0) | yes | number | Failed Login Count | Failed Login Count |  |
| [MFA_RULE](../../source/data-model/mfa/mfa_rule.md) | `mfa_rule_id` | numeric(10,0) | no | identifier | MFA Rule | Multi-factor Authentication Rule |  |
| [MFA_RULE](../../source/data-model/mfa/mfa_rule.md) | `ad_client_id` | numeric(10,0) | no | identifier | Tenant | Tenant for this installation. |  |
| [MFA_RULE](../../source/data-model/mfa/mfa_rule.md) | `ad_org_id` | numeric(10,0) | no | identifier | Organization | Organizational entity within tenant |  |
| [MFA_RULE](../../source/data-model/mfa/mfa_rule.md) | `created` | timestamp without time zone | no | timestamp | Created | Date this record was created |  |
| [MFA_RULE](../../source/data-model/mfa/mfa_rule.md) | `createdby` | numeric(10,0) | no | number | Created By | User who created this records |  |
| [MFA_RULE](../../source/data-model/mfa/mfa_rule.md) | `help` | character varying(2000) | yes | text | Comment/Help | Comment or Hint |  |
| [MFA_RULE](../../source/data-model/mfa/mfa_rule.md) | `isactive` | character(1) | no | flag | Active | The record is active in the system | `Y`, `N`<br>check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [MFA_RULE](../../source/data-model/mfa/mfa_rule.md) | `mfa_rule_uu` | character varying(36) | yes | text | MFA_Rule_UU | MFA_Rule_UU |  |
| [MFA_RULE](../../source/data-model/mfa/mfa_rule.md) | `updated` | timestamp without time zone | no | timestamp | Updated | Date this record was updated |  |
| [MFA_RULE](../../source/data-model/mfa/mfa_rule.md) | `updatedby` | numeric(10,0) | no | number | Updated By | User who updated this records |  |
| [MFA_RULE](../../source/data-model/mfa/mfa_rule.md) | `mfa_method_id` | numeric(10,0) | no | identifier | MFA Method | Multi-factor Authentication Method | → [MFA_METHOD](../../source/data-model/mfa/mfa_method.md) |
