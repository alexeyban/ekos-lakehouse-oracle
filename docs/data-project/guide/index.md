---
title: "Guide"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.a61e90
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Guide

Start here: this guide explains the data for people, by what you came to do. The reference behind it holds every table, column and rule.

## If you analyse the data

- [The questions the marts answer](../guide/questions.md)
- Core entities: [Invoice](../guide/entities/c_invoice.md), [Order](../guide/entities/c_order.md), [Shipment/Receipt](../guide/entities/m_inout.md), [RMA](../guide/entities/m_rma.md), [Journal](../guide/entities/gl_journal.md), [Phys.Inventory](../guide/entities/m_inventory.md), [Business Partner](../guide/entities/c_bpartner.md), [Deposit Batch](../guide/entities/c_depositbatch.md)
- Sales and purchases share tables: each entity page's *What it is* names the column that splits them
- How documents flow: [Order to cash](../guide/processes/order-to-cash.md), [Procure to pay](../guide/processes/procure-to-pay.md), [Inventory](../guide/processes/inventory.md), [Record to report](../guide/processes/record-to-report.md)
- [Code values and their meanings](../source/data-dictionary.md)

## If you join the engineering team

- [How data flows](../architecture/data-flow.md)
- [The standard silver pattern and its exceptions](../lineage/stm/bronze-to-silver.md)
- [Runbooks](../operations/runbooks/index.md)

## If you look after the data

- [What needs attention](../guide/attention.md)
- Glossary
- [Personal data and security](../governance/pii-and-security.md)

## If you review the architecture

- [Architecture](../architecture/index.md)
- [Decisions](../architecture/decisions/index.md)
- Risks
- [Why these tables are core, and what is not in the lakehouse](../source/scope.md)
- Documentation coverage
