---
title: "paymentTermDueDays()"
order: 142
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.b88379
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# paymentTermDueDays()

A plpgsql function of the source database: it touches no table. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/312-313/011_PAYMENTTERMDUEDAYS.sql`
- language: plpgsql · fidelity: signature · statements recovered: 0
- arguments: `PaymentTerm_ID	IN	NUMBER, DocDate			IN	DATE, PayDate			IN	DATE`
- also defined in `db/oracle/functions/C_PaymentTerm_DueDays.sql` (plsql)
- also defined in `db/postgresql/functions/C_PaymentTerm_DueDays.sql` (plpgsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)

