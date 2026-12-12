---
title: "System context (C4 level 1)"
order: 26
ekos_generated: true
doc_id: SA-C4-1
purpose: "The data product, the people who use it and the systems around it."
owner: "Solution Architect"
status: generated
version: 2.2d10e7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# System context (C4 level 1)

C4 level 1: the data product, the people around it and the systems it talks to. People come from `[[owners]]`, consumers from `[[consumers]]` and the dashboards, other systems from `external-systems`.

```mermaid
C4Context
  title System context: EKOS Lakehouse
  System(dp, "EKOS Lakehouse", "bronze 849, silver 849, gold 4 tables")
  System_Ext(src, "PostgreSQL", "source")
  System_Ext(ekos, "EKOS", "plans and generates the pipeline, records every run")
  Rel(src, dp, "rows")
  Rel(ekos, dp, "generates and checks")
```

| Element | Name | Role |
|---|---|---|
| system | EKOS Lakehouse | this data product |
| external system | PostgreSQL | source |
| external system | EKOS | plans and generates the pipeline, records every run |
