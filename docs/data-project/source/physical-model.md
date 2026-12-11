---
title: "Source physical data model"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e8475a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Source physical data model

The source as the database states it: engine types, nullability and declared constraints. Each table's page under [data model](../source/data-model/index.md) is the detail.


Indexes, partitions and tablespaces are not recorded by EKOS's catalog readers, so they are not listed here.

## Areas

| area | tables | columns | with a primary key | foreign keys | check constraints |
|---|---|---|---|---|---|
| [A](../source/data-model/a/index.md) | 42 | 1056 | 41 | 122 | 90 |
| [AD](../source/data-model/ad/index.md) | 252 | 4683 | 248 | 752 | 510 |
| [ASP](../source/data-model/asp/index.md) | 13 | 170 | 13 | 31 | 14 |
| [ASU](../source/data-model/asu/index.md) | 1 | 14 | 1 | 0 | 1 |
| [B](../source/data-model/b/index.md) | 10 | 147 | 10 | 25 | 15 |
| [C](../source/data-model/c/index.md) | 197 | 4106 | 197 | 731 | 436 |
| [CM](../source/data-model/cm/index.md) | 37 | 590 | 37 | 64 | 55 |
| [DD](../source/data-model/dd/index.md) | 4 | 145 | 4 | 30 | 17 |
| [EXP](../source/data-model/exp/index.md) | 5 | 87 | 5 | 5 | 7 |
| [FACT](../source/data-model/fact/index.md) | 3 | 92 | 2 | 40 | 3 |
| [GL](../source/data-model/gl/index.md) | 14 | 338 | 14 | 73 | 55 |
| [HR](../source/data-model/hr/index.md) | 18 | 370 | 18 | 78 | 40 |
| [IMP](../source/data-model/imp/index.md) | 3 | 53 | 3 | 2 | 3 |
| [K](../source/data-model/k/index.md) | 12 | 162 | 12 | 19 | 17 |
| [M](../source/data-model/m/index.md) | 123 | 2477 | 123 | 444 | 255 |
| [MFA](../source/data-model/mfa/index.md) | 4 | 69 | 4 | 6 | 6 |
| [OTHER](../source/data-model/other/index.md) | 5 | 62 | 3 | 9 | 4 |
| [PA](../source/data-model/pa/index.md) | 30 | 614 | 30 | 103 | 96 |
| [PP](../source/data-model/pp/index.md) | 24 | 629 | 23 | 139 | 56 |
| [QM](../source/data-model/qm/index.md) | 2 | 35 | 2 | 6 | 2 |
| [R](../source/data-model/r/index.md) | 27 | 478 | 27 | 79 | 38 |
| [S](../source/data-model/s/index.md) | 10 | 202 | 10 | 33 | 28 |
| [SSO](../source/data-model/sso/index.md) | 2 | 35 | 2 | 0 | 3 |
| [T](../source/data-model/t/index.md) | 1 | 0 | 0 | 0 | 0 |
| [TESTUU](../source/data-model/testuu/index.md) | 1 | 14 | 1 | 5 | 2 |
| [U](../source/data-model/u/index.md) | 5 | 90 | 5 | 9 | 8 |
| [W](../source/data-model/w/index.md) | 11 | 217 | 11 | 25 | 24 |
| [WS](../source/data-model/ws/index.md) | 7 | 96 | 7 | 12 | 10 |
| [X](../source/data-model/x/index.md) | 9 | 145 | 9 | 0 | 20 |

## Engine types in use

| type | columns |
|---|---|
| `numeric` | 8457 |
| `character varying` | 3616 |
| `character` | 2814 |
| `timestamp without time zone` | 2095 |
| `varchar` | 71 |
| `timestamp` | 43 |
| `char` | 35 |
| `text` | 29 |
| `bytea` | 5 |
| `oid` | 3 |
| `timestamp with time zone` | 3 |
| `uuid` | 3 |
| `json` | 2 |
