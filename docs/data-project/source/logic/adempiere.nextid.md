---
title: "adempiere.nextid()"
order: 45
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.409741
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.nextid()

A plpgsql function of the source database: it reads 1 table(s) and writes 1, returns `integer`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/nextid(p_ad_sequence_id integer, p_system character varying, OUT o_nextid integer)`
- language: plpgsql · fidelity: statements · statements recovered: 12
- arguments: `p_ad_sequence_id integer, p_system character varying, OUT o_nextid integer`
- returns: `integer`

**Reads:** [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md)

**Writes:** [AD_SEQUENCE](../../source/data-model/ad/ad_sequence.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 22 | `block` |  |  |  |
| 26 | · `if` | `(p_System = 'Y')` |  |  |
| 27 | · · `raise` |  |  |  |
| 28 | · · `sql` |  | ad_sequence |  |
| 33 | · · `sql` |  |  | ad_sequence |
| 38 | · · `assign` |  |  |  |
| 39 | · · `if` | `Isnativeseqon = 'Y'` |  |  |
| 40 | · · · `sql` |  | ad_sequence |  |
| 45 | · · · `dynamic_execute` |  |  |  |
| 48 | · · · `sql` |  | ad_sequence |  |
| 53 | · · · `sql` |  |  | ad_sequence |
| 61 | · `raise` |  |  |  |

