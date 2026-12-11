---
title: "idempiere — data documentation"
order: 0
ekos_generated: true
doc_id: HOME
purpose: "What this documentation covers, the numbers at a glance and where everything is."
owner: "Data Architect"
status: generated
version: 1.da0265
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# idempiere — data documentation

Documentation of **idempiere**, composed by EKOS from its knowledge ledger and the generators' own output. Edit only inside the sections marked for notes: regeneration keeps them and replaces everything else.

<!-- ekos:manual id="home.purpose" -->
_What this data product is for, in a sentence or two._
<!-- /ekos:manual -->

**Must: 20 of 20 generated** — see [Documentation coverage](coverage.md).

## Contents

### Business

- [Business overview](business/index.md) — generated
- [Glossary](business/glossary.md) — generated
- [Business rules](business/business-rules.md) — generated
- [Requirements and implemented constraints](business/requirements.md) — generated

### Architecture

- [Logical data flow](architecture/data-flow.md) — generated
- [Integration patterns](architecture/integration-patterns.md) — generated
- [Data lifecycle](architecture/data-lifecycle.md) — generated
- [Consumers](architecture/consumers.md) — generated
- [System context (C4 level 1)](architecture/system-context.md) — generated
- [Containers (C4 level 2)](architecture/containers.md) — generated
- [Components (C4 level 3)](architecture/components.md) — generated
- [Deployment](architecture/deployment.md) — generated
- [Security architecture](architecture/security.md) — generated
- [Technology stack](architecture/technology-stack.md) — generated
- [Non-functional requirements](architecture/nfr.md) — generated
- [Capacity](architecture/capacity.md) — generated
- [Naming conventions](architecture/naming-conventions.md) — generated
- [Architecture decision records](architecture/decisions/index.md) — generated
- [Risk register](architecture/decisions/risks.md) — generated
- [Technical debt register](architecture/decisions/tech-debt.md) — generated

### Source

- [Source systems inventory](source/systems.md) — generated
- [Source conceptual data model](source/conceptual-model.md) — generated
- [Source logical data model](source/logical-model.md) — generated
- [Source physical data model](source/physical-model.md) — generated
- [Source data dictionary](source/data-dictionary.md) — generated
- [Source logic](source/logic/index.md) — generated
- [Document lifecycles](source/lifecycles/index.md) — generated
- [Source schema history](source/history/index.md) — generated
- [Source findings](source/findings/index.md) — generated

### Target

- [Target conceptual data model](target/conceptual-model.md) — generated
- [Target logical data model](target/logical-model.md) — generated
- [Dimensional model](target/gold/dimensional-model.md) — generated
- [History strategy](target/history-strategy.md) — generated
- [Transformation specifications](target/transformations/index.md) — generated
- [Target physical data model](target/physical-model.md) — generated

### Lineage

- [Source-to-target mapping](lineage/source-to-target-mapping.md) — generated
- [Lineage](lineage/index.md) — generated

### Data quality

- [Data quality rules](quality/data-quality-rules.md) — generated

### Governance

- [Target data dictionary](governance/data-dictionary.md) — generated
- [PII and masking](governance/pii-and-security.md) — generated
- [Data classification](governance/data-classification.md) — generated
- [Data ownership](governance/data-ownership.md) — generated
- [Metadata management](governance/metadata.md) — generated

### Operations

- [Pipeline catalog](operations/pipeline-catalog.md) — generated
- [Error handling](operations/error-handling.md) — generated
- [Monitoring](operations/monitoring.md) — generated
- [Runbooks](operations/runbooks/index.md) — generated
- [Backup and recovery](operations/backup-recovery.md) — generated
- [CI/CD](operations/ci-cd.md) — generated
- [Changes](operations/schema-changes.md) — generated
- [Operations overview](operations/index.md) — generated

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
| Talend jobs | 0 |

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

## Provenance

- ledger committed: 2026-11-08T15:03:16Z
- ledger commit: 64614ad829e4
- profile: `data-project@1`, level `auto`

### Source estate (idempiere)

- ledger committed: 2026-11-08 15:03 UTC
- source revision: 3355eb5fc940
- generator: EKOS 1.8.3 (estate v5)

### Data product (EKOS Lakehouse — data documentation)

Every page is generated from the deployed plan (`lakehouse.lock.json`), the generated dbt project, mart descriptions, proposals, git history and collected run evidence. Edit only inside the marked manual sections — regeneration keeps them and replaces everything else.

|  |  |
|---|---|
| Pipeline repository | `pipeline` |
| Pipeline commit | `not a git repository` |
| Plan format | 3 |
| Source catalog (Trino) | `idempiere` |
| Target catalog (Iceberg) | `iceberg` |
| Evidence collected | not collected |
| Pipeline commit date | not a git repository |
