---
title: "Area PA"
order: 19
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.23cabc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Area PA

30 table(s), 30 in scope.

```mermaid
erDiagram
  PA_BENCHMARK ||--o{ PA_BENCHMARKDATA : ""
  PA_BENCHMARK ||--o{ PA_MEASURE : ""
  PA_COLORSCHEMA ||--o{ PA_GOAL : ""
  PA_DASHBOARDCONTENT ||--o{ PA_DASHBOARDCONTENT_ACCESS : ""
  PA_DASHBOARDCONTENT ||--o{ PA_DASHBOARDCONTENT_TRL : ""
  PA_DASHBOARDCONTENT ||--o{ PA_DASHBOARDPREFERENCE : ""
  PA_DOCUMENTSTATUS ||--o{ PA_DOCUMENTSTATUSACCESS : ""
  PA_DOCUMENTSTATUS ||--o{ PA_DOCUMENTSTATUS_TRL : ""
  PA_GOAL ||--o{ PA_DASHBOARDCONTENT : ""
  PA_GOAL ||--o{ PA_GOAL : ""
  PA_GOAL ||--o{ PA_GOALRESTRICTION : ""
  PA_HIERARCHY ||--o{ PA_MEASURE : ""
  PA_MEASURE ||--o{ PA_ACHIEVEMENT : ""
  PA_MEASURE ||--o{ PA_GOAL : ""
  PA_MEASURECALC ||--o{ PA_MEASURE : ""
  PA_MEASURECALC ||--o{ PA_RATIOELEMENT : ""
  PA_RATIO ||--o{ PA_MEASURE : ""
  PA_RATIO ||--o{ PA_RATIOELEMENT : ""
  PA_REPORTCOLUMN ||--o{ PA_REPORTCOLUMN : ""
  PA_REPORTCOLUMN ||--o{ PA_REPORTCOLUMN_TRL : ""
  PA_REPORTCOLUMNSET ||--o{ PA_REPORT : ""
  PA_REPORTCOLUMNSET ||--o{ PA_REPORTCOLUMN : ""
  PA_REPORTCUBE ||--o{ PA_REPORT : ""
  PA_REPORTLINE ||--o{ PA_REPORTLINE : ""
  PA_REPORTLINE ||--o{ PA_REPORTLINE_TRL : ""
  PA_REPORTLINE ||--o{ PA_REPORTSOURCE : ""
  PA_REPORTLINESET ||--o{ PA_REPORT : ""
  PA_REPORTLINESET ||--o{ PA_REPORTLINE : ""
  PA_SLA_CRITERIA ||--o{ PA_SLA_GOAL : ""
  PA_SLA_GOAL ||--o{ PA_SLA_MEASURE : ""
```

scope: in (all 30 rows).

| table | class |
|---|---|
| [PA_ACHIEVEMENT](../../../source/data-model/pa/pa_achievement.md) | business |
| [PA_BENCHMARK](../../../source/data-model/pa/pa_benchmark.md) | business |
| [PA_BENCHMARKDATA](../../../source/data-model/pa/pa_benchmarkdata.md) | business |
| [PA_COLORSCHEMA](../../../source/data-model/pa/pa_colorschema.md) | business |
| [PA_DASHBOARDCONTENT](../../../source/data-model/pa/pa_dashboardcontent.md) | business |
| [PA_DASHBOARDCONTENT_ACCESS](../../../source/data-model/pa/pa_dashboardcontent_access.md) | business |
| [PA_DASHBOARDCONTENT_TRL](../../../source/data-model/pa/pa_dashboardcontent_trl.md) | translation |
| [PA_DASHBOARDPREFERENCE](../../../source/data-model/pa/pa_dashboardpreference.md) | business |
| [PA_DOCUMENTSTATUS](../../../source/data-model/pa/pa_documentstatus.md) | business |
| [PA_DOCUMENTSTATUSACCESS](../../../source/data-model/pa/pa_documentstatusaccess.md) | business |
| [PA_DOCUMENTSTATUS_TRL](../../../source/data-model/pa/pa_documentstatus_trl.md) | translation |
| [PA_GOAL](../../../source/data-model/pa/pa_goal.md) | business |
| [PA_GOALRESTRICTION](../../../source/data-model/pa/pa_goalrestriction.md) | business |
| [PA_HIERARCHY](../../../source/data-model/pa/pa_hierarchy.md) | business |
| [PA_MEASURE](../../../source/data-model/pa/pa_measure.md) | business |
| [PA_MEASURECALC](../../../source/data-model/pa/pa_measurecalc.md) | business |
| [PA_RATIO](../../../source/data-model/pa/pa_ratio.md) | business |
| [PA_RATIOELEMENT](../../../source/data-model/pa/pa_ratioelement.md) | business |
| [PA_REPORT](../../../source/data-model/pa/pa_report.md) | business |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | business |
| [PA_REPORTCOLUMNSET](../../../source/data-model/pa/pa_reportcolumnset.md) | business |
| [PA_REPORTCOLUMN_TRL](../../../source/data-model/pa/pa_reportcolumn_trl.md) | translation |
| [PA_REPORTCUBE](../../../source/data-model/pa/pa_reportcube.md) | business |
| [PA_REPORTLINE](../../../source/data-model/pa/pa_reportline.md) | business |
| [PA_REPORTLINESET](../../../source/data-model/pa/pa_reportlineset.md) | business |
| [PA_REPORTLINE_TRL](../../../source/data-model/pa/pa_reportline_trl.md) | translation |
| [PA_REPORTSOURCE](../../../source/data-model/pa/pa_reportsource.md) | business |
| [PA_SLA_CRITERIA](../../../source/data-model/pa/pa_sla_criteria.md) | business |
| [PA_SLA_GOAL](../../../source/data-model/pa/pa_sla_goal.md) | business |
| [PA_SLA_MEASURE](../../../source/data-model/pa/pa_sla_measure.md) | business |
