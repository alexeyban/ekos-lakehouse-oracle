---
title: "Area R"
order: 22
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.67bfab
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area R

28 table(s), 27 in scope.

```mermaid
erDiagram
  R_CATEGORY ||--o{ R_CATEGORYUPDATES : ""
  R_CATEGORY ||--o{ R_REQUEST : ""
  R_CATEGORY ||--o{ R_REQUESTACTION : ""
  R_GROUP ||--o{ R_GROUPUPDATES : ""
  R_GROUP ||--o{ R_REQUEST : ""
  R_GROUP ||--o{ R_REQUESTACTION : ""
  R_INTERESTAREA ||--o{ R_CONTACTINTEREST : ""
  R_ISSUEPROJECT ||--o{ R_ISSUESOURCE : ""
  R_ISSUERECOMMENDATION ||--o{ R_ISSUEKNOWN : ""
  R_ISSUESTATUS ||--o{ R_ISSUEKNOWN : ""
  R_ISSUESYSTEM ||--o{ R_ISSUESOURCE : ""
  R_ISSUEUSER ||--o{ R_ISSUESOURCE : ""
  R_MAILTEXT ||--o{ R_MAILTEXT_TRL : ""
  R_MAILTEXT ||--o{ R_REQUEST : ""
  R_REQUEST ||--o{ R_ISSUEKNOWN : ""
  R_REQUEST ||--o{ R_REQUEST : ""
  R_REQUEST ||--o{ R_REQUESTACTION : ""
  R_REQUEST ||--o{ R_REQUESTUPDATE : ""
  R_REQUEST ||--o{ R_REQUESTUPDATES : ""
  R_REQUESTPROCESSOR ||--o{ R_REQUESTPROCESSOR_ROUTE : ""
  R_REQUESTTYPE ||--o{ R_REQUEST : ""
  R_REQUESTTYPE ||--o{ R_REQUESTACTION : ""
  R_REQUESTTYPE ||--o{ R_REQUESTPROCESSOR : ""
  R_REQUESTTYPE ||--o{ R_REQUESTPROCESSOR_ROUTE : ""
  R_REQUESTTYPE ||--o{ R_REQUESTTYPEUPDATES : ""
  R_RESOLUTION ||--o{ R_REQUEST : ""
  R_RESOLUTION ||--o{ R_REQUESTACTION : ""
  R_STANDARDRESPONSE ||--o{ R_REQUEST : ""
  R_STATUS ||--o{ R_REQUEST : ""
  R_STATUS ||--o{ R_REQUESTACTION : ""
  R_STATUS ||--o{ R_STATUS : ""
  R_STATUSCATEGORY ||--o{ R_REQUESTTYPE : ""
  R_STATUSCATEGORY ||--o{ R_STATUS : ""
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [R_CATEGORY](../../../source/data-model/r/r_category.md) | business | in |  |  |
| [R_CATEGORYUPDATES](../../../source/data-model/r/r_categoryupdates.md) | business | in |  |  |
| [R_CONTACTINTEREST](../../../source/data-model/r/r_contactinterest.md) | business | in |  |  |
| [R_GROUP](../../../source/data-model/r/r_group.md) | business | in |  |  |
| [R_GROUPUPDATES](../../../source/data-model/r/r_groupupdates.md) | business | in |  |  |
| [R_INTERESTAREA](../../../source/data-model/r/r_interestarea.md) | business | in |  |  |
| [R_ISSUEKNOWN](../../../source/data-model/r/r_issueknown.md) | business | in |  |  |
| [R_ISSUEPROJECT](../../../source/data-model/r/r_issueproject.md) | business | in |  |  |
| [R_ISSUERECOMMENDATION](../../../source/data-model/r/r_issuerecommendation.md) | business | in |  |  |
| [R_ISSUESOURCE](../../../source/data-model/r/r_issuesource.md) | business | in |  |  |
| [R_ISSUESTATUS](../../../source/data-model/r/r_issuestatus.md) | business | in |  |  |
| [R_ISSUESYSTEM](../../../source/data-model/r/r_issuesystem.md) | business | in |  |  |
| [R_ISSUEUSER](../../../source/data-model/r/r_issueuser.md) | business | in |  |  |
| [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) | business | in |  |  |
| [R_MAILTEXT_TRL](../../../source/data-model/r/r_mailtext_trl.md) | translation | in |  |  |
| [R_REQUEST](../../../source/data-model/r/r_request.md) | business | in |  |  |
| [R_REQUESTACTION](../../../source/data-model/r/r_requestaction.md) | business | in |  |  |
| [R_REQUESTPROCESSOR](../../../source/data-model/r/r_requestprocessor.md) | business | in |  |  |
| `R_REQUESTPROCESSORLOG` | log | out |  |  |
| [R_REQUESTPROCESSOR_ROUTE](../../../source/data-model/r/r_requestprocessor_route.md) | business | in |  |  |
| [R_REQUESTTYPE](../../../source/data-model/r/r_requesttype.md) | business | in |  |  |
| [R_REQUESTTYPEUPDATES](../../../source/data-model/r/r_requesttypeupdates.md) | business | in |  |  |
| [R_REQUESTUPDATE](../../../source/data-model/r/r_requestupdate.md) | business | in |  |  |
| [R_REQUESTUPDATES](../../../source/data-model/r/r_requestupdates.md) | business | in |  |  |
| [R_RESOLUTION](../../../source/data-model/r/r_resolution.md) | business | in |  |  |
| [R_STANDARDRESPONSE](../../../source/data-model/r/r_standardresponse.md) | business | in |  |  |
| [R_STATUS](../../../source/data-model/r/r_status.md) | business | in |  |  |
| [R_STATUSCATEGORY](../../../source/data-model/r/r_statuscategory.md) | business | in |  |  |
