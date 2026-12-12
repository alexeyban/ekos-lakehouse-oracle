---
title: "Source logical data model"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-LOG
purpose: "Entities, attributes, relationships and cardinality of the source, independent of the engine."
owner: "Data Architect"
status: generated
version: 2.c314ad
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Source logical data model

Entities, attributes, relationships and cardinality of the source, independent of the engine. One diagram per functional area; the [physical model](../source/physical-model.md) has the engine's types and constraints.

## Logical types

| logical type | rule |
|---|---|
| identifier | a primary or foreign key column, or a numeric column named `…_ID` |
| flag | a yes/no column: the application model's boolean, or a one-character column named `IS…` |
| code | a column with a code list (see the table's *Codes*) |
| timestamp / date | an engine type with a time, or a date type |
| amount / quantity | a numeric column named for an amount (`AMT`, `PRICE`, `COST`, `TOTAL`, `BALANCE`) or a quantity (`QTY`) |
| number | any other numeric column |
| text | a character column |

## Cardinality

`||` the parent is required (the key column is not null), `|o` it may be missing; `o{` a parent has any number of children, `o|` at most one (the key is the child's whole primary key).

## Columns every table carries

These columns appear in at least half of the 872 tables and are left out of the diagrams: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`.

## Areas

| area | tables | attributes |
|---|---|---|
| [A](../source/logical-model/a.md) | 42 | 1056 |
| [AD](../source/logical-model/ad.md) | 252 | 4683 |
| [ASP](../source/logical-model/asp.md) | 13 | 170 |
| [ASU](../source/logical-model/asu.md) | 1 | 14 |
| [B](../source/logical-model/b.md) | 10 | 147 |
| [C](../source/logical-model/c.md) | 197 | 4106 |
| [CM](../source/logical-model/cm.md) | 37 | 590 |
| [DD](../source/logical-model/dd.md) | 4 | 145 |
| [EXP](../source/logical-model/exp.md) | 5 | 87 |
| [FACT](../source/logical-model/fact.md) | 3 | 92 |
| [GL](../source/logical-model/gl.md) | 14 | 338 |
| [HR](../source/logical-model/hr.md) | 18 | 370 |
| [IMP](../source/logical-model/imp.md) | 3 | 53 |
| [K](../source/logical-model/k.md) | 12 | 162 |
| [M](../source/logical-model/m.md) | 123 | 2477 |
| [MFA](../source/logical-model/mfa.md) | 4 | 69 |
| [OTHER](../source/logical-model/other.md) | 5 | 62 |
| [PA](../source/logical-model/pa.md) | 30 | 614 |
| [PP](../source/logical-model/pp.md) | 24 | 629 |
| [QM](../source/logical-model/qm.md) | 2 | 35 |
| [R](../source/logical-model/r.md) | 27 | 478 |
| [S](../source/logical-model/s.md) | 10 | 202 |
| [SSO](../source/logical-model/sso.md) | 2 | 35 |
| [T](../source/logical-model/t.md) | 1 | 0 |
| [TESTUU](../source/logical-model/testuu.md) | 1 | 14 |
| [U](../source/logical-model/u.md) | 5 | 90 |
| [W](../source/logical-model/w.md) | 11 | 217 |
| [WS](../source/logical-model/ws.md) | 7 | 96 |
| [X](../source/logical-model/x.md) | 9 | 145 |
