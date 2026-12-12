---
title: "What needs attention"
order: 2
ekos_generated: true
ekos_estate_version: 5
doc_id: GUIDE
purpose: "Where a reader starts by what they came to do, the core entities, the questions the marts answer and what needs a person."
owner: "Data Architect"
status: generated
version: 2.6de7c0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# What needs attention

What needs a person: disagreements between sources ranked by what they touch, personal data not yet masked, sign-offs still missing and sections waiting to be written.

## Conflicts between sources

440 open conflict(s) on 273 table(s); 14 of them are on tables the marts read — review these first.

On tables a mart reads, so its numbers may be affected: [C order](../source/data-model/c/c_order.md) (5), [C orderline](../source/data-model/c/c_orderline.md) (4), [C invoice](../source/data-model/c/c_invoice.md) (3), [C bpartner](../source/data-model/c/c_bpartner.md) (2).

On other core entities: [C payment](../source/data-model/c/c_payment.md) (4), [A asset addition](../source/data-model/a/a_asset_addition.md) (2), [A asset disposed](../source/data-model/a/a_asset_disposed.md) (2), [A asset reval](../source/data-model/a/a_asset_reval.md) (2), [A asset transfer](../source/data-model/a/a_asset_transfer.md) (2), [A depreciation entry](../source/data-model/a/a_depreciation_entry.md) (2) and 10 more.

On 253 reference table(s) the guide does not describe: their pages list them.


## Personal data

8 core entities have columns named like personal data: C invoice (1), C order (1), M inout (2), C bpartner (1), Dd order (1), C payment (10) and 2 more. Each entity page's *Watch out* lists them; the lakehouse masks only the columns a person approves.

## Sign-offs

6 review subject(s) are not signed off: scope (902 item(s), not signed), pii (195 item(s), not signed), conflicts (422 item(s), not signed), identity (9 item(s), not signed), write-behaviour (847 item(s), not signed), glossary (0 item(s), not signed). Until they are, what they decide is a proposal (`ekos review show <subject>`).

## Sections waiting for a person

1834 section(s) on 1814 page(s) wait for a person — business meaning, owners, reasons. Each waits at the end of its page; write between its markers and the next generation moves it into place.

| section of the tree | pages | sections |
|---|---|---|
| `architecture/` | 20 | 35 |
| `business/` | 3 | 6 |
| `governance/` | 5 | 5 |
| `guide/` | 40 | 40 |
| `index.md/` | 1 | 2 |
| `operations/` | 9 | 10 |
| `quality/` | 1 | 1 |
| `source/` | 878 | 878 |
| `target/` | 857 | 857 |

