---
title: "Area MFA"
order: 17
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9b238b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area MFA

4 table(s), 4 in scope.

```mermaid
erDiagram
  MFA_METHOD ||--o{ MFA_REGISTRATION : ""
  MFA_METHOD ||--o{ MFA_RULE : ""
  MFA_REGISTEREDDEVICE {
  }
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [MFA_METHOD](../../../source/data-model/mfa/mfa_method.md) | business | in |  |  |
| [MFA_REGISTEREDDEVICE](../../../source/data-model/mfa/mfa_registereddevice.md) | business | in |  |  |
| [MFA_REGISTRATION](../../../source/data-model/mfa/mfa_registration.md) | business | in |  |  |
| [MFA_RULE](../../../source/data-model/mfa/mfa_rule.md) | business | in |  |  |
