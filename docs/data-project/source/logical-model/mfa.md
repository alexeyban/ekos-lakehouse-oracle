---
title: "Logical model — MFA"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.86394e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Logical model — MFA

Entities of area **MFA** with their attributes and relationships, independent of the engine: a logical type instead of the engine's, no indexes. The columns every table carries are on the [logical model](../../source/logical-model.md) page, not repeated here.

```mermaid
erDiagram
  MFA_METHOD {
    identifier mfa_method_id PK "MFA Method"
    text help "Comment/Help"
    text mfa_method_uu "MFA_Method_UU"
    code method "Method"
    code mfatype "MFA Type"
    text mfaissuer "Issuer"
    number mfaallowedtimediscrepancy "Allowed Time Period Discrepancy"
    code mfatimeprovider "Time Provider"
    text mfatimeserver "Time Server"
    number expireinminutes "Expire in Minutes"
    identifier r_mailtext_id FK "Mail Template"
    identifier mfa_elementprm_id FK "Parameter Element"
  }
  MFA_REGISTEREDDEVICE {
    identifier mfa_registereddevice_id PK "MFA Registered Device"
    text mfa_registereddevice_uu "MFA_RegisteredDevice_UU"
    identifier ad_user_id FK "User/Contact"
    text mfadeviceidentifier "MFA Device Identifier"
    timestamp expiration "Expire On"
    text help "Comment/Help"
  }
  MFA_REGISTRATION {
    identifier mfa_registration_id PK "MFA Registration"
    text help "Comment/Help"
    text mfa_registration_uu "MFA_Registration_UU"
    identifier mfa_method_id FK "MFA Method"
    identifier ad_user_id FK "User/Contact"
    text mfasecret "MFA Secret"
    flag isvalid "Valid"
    timestamp mfavalidatedat "Validated at"
    timestamp mfaunregisteredat "Unregistered at"
    flag isusermfapreferred "Preferred"
    timestamp expiration "Expire On"
    text parametervalue "Parameter Value"
    text mfalastsecret "Last MFA Secret"
    timestamp lastsuccess "Last Success"
    timestamp lastfailure "Last Failure"
    number failedlogincount "Failed Login Count"
  }
  MFA_RULE {
    identifier mfa_rule_id PK "MFA Rule"
    text help "Comment/Help"
    text mfa_rule_uu "MFA_Rule_UU"
    identifier mfa_method_id FK "MFA Method"
  }
  MFA_METHOD ||--o{ MFA_REGISTRATION : "MFA Method"
  MFA_METHOD ||--o{ MFA_RULE : "MFA Method"
```

**Coded columns** (their values and meanings are on the table page): [MFA_METHOD.method](../../source/data-model/mfa/mfa_method.md#codes), [MFA_METHOD.mfatype](../../source/data-model/mfa/mfa_method.md#codes), [MFA_METHOD.mfatimeprovider](../../source/data-model/mfa/mfa_method.md#codes).
