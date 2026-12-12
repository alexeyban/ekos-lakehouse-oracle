---
title: "idempiere — data documentation"
order: 0
ekos_generated: true
doc_id: HOME
purpose: "What this documentation covers, the numbers at a glance and where everything is."
owner: "Data Architect"
status: generated
version: 2.1f754c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# idempiere — data documentation

Documentation of **idempiere**, composed by EKOS from its knowledge ledger and the pipeline's own output: start with the guide for what you came to do; the reference sections below hold every table, column and rule.

## Start here

- **You analyse the data:** [the questions the marts answer](guide/questions.md), then the core entities in [the guide](guide/index.md).
- **You join the engineering team:** [the guide's engineering section](guide/index.md#if-you-join-the-engineering-team) — data flow, the standard silver pattern, runbooks.
- **You look after the data:** [what needs attention](guide/attention.md).
- **You review the architecture:** [the guide's architecture section](guide/index.md#if-you-review-the-architecture) and the appendix below.

## Contents

### Guide

- [Guide for readers](guide/index.md)

### Business

- [Business overview](business/index.md)
- [Glossary](business/glossary.md)
- [Business rules](business/business-rules.md)
- [Requirements and implemented constraints](business/requirements.md)

### Architecture

- [Logical data flow](architecture/data-flow.md)
- [Integration patterns](architecture/integration-patterns.md)
- [Data lifecycle](architecture/data-lifecycle.md)
- [Consumers](architecture/consumers.md)
- [System context (C4 level 1)](architecture/system-context.md)
- [Containers (C4 level 2)](architecture/containers.md)
- [Components (C4 level 3)](architecture/components.md)
- [Deployment](architecture/deployment.md)
- [Security architecture](architecture/security.md)
- [Technology stack](architecture/technology-stack.md)
- [Non-functional requirements](architecture/nfr.md)
- [Capacity](architecture/capacity.md)
- [Naming conventions](architecture/naming-conventions.md)
- [Architecture decision records](architecture/decisions/index.md)
- [Risk register](architecture/decisions/risks.md)
- [Technical debt register](architecture/decisions/tech-debt.md)

### Source

- [Source systems inventory](source/systems.md)
- [Source conceptual data model](source/conceptual-model.md)
- [Source logical data model](source/logical-model.md)
- [Source physical data model](source/physical-model.md)
- [Source data dictionary](source/data-dictionary.md)
- [Source logic](source/logic/index.md)
- [Document lifecycles](source/lifecycles/index.md)
- [Source schema history](source/history/index.md)
- [Source findings](source/findings/index.md)

### Target

- [Target conceptual data model](target/conceptual-model.md)
- [Target logical data model](target/logical-model.md)
- [Dimensional model](target/gold/dimensional-model.md)
- [History strategy](target/history-strategy.md)
- [Transformation specifications](target/transformations/index.md)
- [Target physical data model](target/physical-model.md)

### Lineage

- [Source-to-target mapping](lineage/source-to-target-mapping.md)
- [Lineage](lineage/index.md)

### Data quality

- [Data quality rules](quality/data-quality-rules.md)

### Governance

- [Target data dictionary](governance/data-dictionary.md)
- [PII and masking](governance/pii-and-security.md)
- [Data classification](governance/data-classification.md)
- [Data ownership](governance/data-ownership.md)
- [Metadata management](governance/metadata.md)

### Operations

- [Pipeline catalog](operations/pipeline-catalog.md)
- [Error handling](operations/error-handling.md)
- [Monitoring](operations/monitoring.md)
- [Runbooks](operations/runbooks/index.md)
- [Backup and recovery](operations/backup-recovery.md)
- [CI/CD](operations/ci-cd.md)
- [Changes](operations/schema-changes.md)
- [Operations overview](operations/index.md)

## At a glance

### Source estate (idempiere)

|  | count |
|---|---|
| tables | 927 |
| tables in scope | 872 |
| functional areas | 30 |
| business entities (conceptual model) | 546 |
| foreign keys | 3128 |
| application-model tables | 763 |
| document types with a lifecycle | 26 |
| routines | 153 |
| glossary terms | 3700 |
| migration scripts | 3356 |
| open conflicts | 440 |

### Data product (EKOS Lakehouse — data documentation)

|  | Value |
|---|---|
| Source tables (planned / refused) | 849 / 1 |
| Source columns | 16920 |
| Silver models | 849 |
| Gold marts | 4 |
| Other dbt models (e.g. Pentaho translations) | 0 |
| Generated dbt tests | 15417 |
| Proposals in the repository | 4 |

## Appendix: documentation coverage

**Must: 21 of 21 generated** — the standard deliverables, which exist and which need a person: [Documentation coverage](coverage.md).

<details><summary>Provenance</summary>

- ledger committed: 2026-11-08T15:03:16Z
- ledger commit: 64614ad829e4
- profile: `data-project@2`, level `auto`

**Source estate (idempiere)**

- ledger committed: 2026-11-08 15:03 UTC
- source revision: 3355eb5fc940
- generator: EKOS 1.8.3 (estate v5)

**Data product (EKOS Lakehouse — data documentation)**

Every page is generated from the deployed plan (`lakehouse.lock.json`), the generated dbt project, mart descriptions, proposals, git history and collected run evidence. Edit only inside the marked manual sections — regeneration keeps them and replaces everything else.

|  |  |
|---|---|
| Pipeline repository | `pipeline` |
| Pipeline commit | `3b432106` |
| Plan format | 3 |
| Source catalog (Trino) | `idempiere` |
| Target catalog (Iceberg) | `iceberg` |
| Evidence collected | not collected |
| Pipeline commit date | 2026-12-11 |

</details>

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="home.purpose" -->
<!-- What this data product is for, in a sentence or two. -->
<!-- /ekos:manual -->
<!-- ekos:manual id="home-intro" -->
<!-- A one-paragraph introduction for readers new to this data product. -->
<!-- /ekos:manual -->
