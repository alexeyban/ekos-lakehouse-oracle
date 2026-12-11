---
title: "Data dictionary — ASU"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 1.869233
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Data dictionary — ASU

Every column of area **ASU**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `AD_Client_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `AD_Org_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `ASU_1099Box_ID` | NUMERIC(10) | no | identifier |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `ASU_1099Box_UU` | VARCHAR(36) | yes | text |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `Bucket` | NUMERIC(10) | no | number |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `Created` | TIMESTAMP | no | timestamp |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `CreatedBy` | NUMERIC(10) | no | number |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `Description` | VARCHAR(255) | yes | text |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `Help` | VARCHAR(2000) | yes | text |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `IsActive` | CHAR(1) | no | flag |  |  | check `IsActive IN ('Y', 'N')` |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `Name` | VARCHAR(60) | no | text |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `Updated` | TIMESTAMP | no | timestamp |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `UpdatedBy` | NUMERIC(10) | no | number |  |  |  |
| [ASU_1099BOX](../../source/data-model/asu/asu_1099box.md) | `Value` | VARCHAR(40) | no | text |  |  |  |
