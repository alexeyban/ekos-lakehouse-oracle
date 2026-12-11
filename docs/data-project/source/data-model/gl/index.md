---
title: "Area GL"
order: 11
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.315465
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Area GL

14 table(s), 14 in scope.

```mermaid
erDiagram
  GL_BUDGET ||--o{ GL_BUDGETCONTROL : ""
  GL_BUDGET ||--o{ GL_JOURNAL : ""
  GL_CATEGORY ||--o{ GL_CATEGORY_TRL : ""
  GL_CATEGORY ||--o{ GL_JOURNAL : ""
  GL_CATEGORY ||--o{ GL_JOURNALBATCH : ""
  GL_CATEGORY ||--o{ GL_JOURNALGENERATOR : ""
  GL_CATEGORY ||--o{ GL_JOURNALGENERATORSOURCE : ""
  GL_DISTRIBUTION ||--o{ GL_DISTRIBUTIONLINE : ""
  GL_FUND ||--o{ GL_FUNDRESTRICTION : ""
  GL_JOURNAL ||--o{ GL_JOURNAL : ""
  GL_JOURNAL ||--o{ GL_JOURNALLINE : ""
  GL_JOURNALBATCH ||--o{ GL_JOURNAL : ""
  GL_JOURNALBATCH ||--o{ GL_JOURNALBATCH : ""
  GL_JOURNALGENERATOR ||--o{ GL_JOURNALGENERATORLINE : ""
  GL_JOURNALGENERATORLINE ||--o{ GL_JOURNALGENERATORSOURCE : ""
```

| table | class | scope | rows | description |
|---|---|---|---|---|
| [GL_BUDGET](../../../source/data-model/gl/gl_budget.md) | business | in |  |  |
| [GL_BUDGETCONTROL](../../../source/data-model/gl/gl_budgetcontrol.md) | business | in |  |  |
| [GL_CATEGORY](../../../source/data-model/gl/gl_category.md) | business | in |  |  |
| [GL_CATEGORY_TRL](../../../source/data-model/gl/gl_category_trl.md) | translation | in |  |  |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | business | in |  |  |
| [GL_DISTRIBUTIONLINE](../../../source/data-model/gl/gl_distributionline.md) | business | in |  |  |
| [GL_FUND](../../../source/data-model/gl/gl_fund.md) | business | in |  |  |
| [GL_FUNDRESTRICTION](../../../source/data-model/gl/gl_fundrestriction.md) | business | in |  |  |
| [GL_JOURNAL](../../../source/data-model/gl/gl_journal.md) | business | in |  |  |
| [GL_JOURNALBATCH](../../../source/data-model/gl/gl_journalbatch.md) | business | in |  |  |
| [GL_JOURNALGENERATOR](../../../source/data-model/gl/gl_journalgenerator.md) | business | in |  |  |
| [GL_JOURNALGENERATORLINE](../../../source/data-model/gl/gl_journalgeneratorline.md) | business | in |  |  |
| [GL_JOURNALGENERATORSOURCE](../../../source/data-model/gl/gl_journalgeneratorsource.md) | business | in |  |  |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | business | in |  |  |
