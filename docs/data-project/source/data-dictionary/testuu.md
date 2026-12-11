---
title: "Data dictionary — TESTUU"
order: 1
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-DICT
purpose: "Every source column with its business name, meaning and allowed values."
owner: "Data Steward"
status: generated
version: 1.caf807
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Data dictionary — TESTUU

Every column of area **TESTUU**. Allowed values come from code lists, the application model's yes/no columns, check constraints and references; no value is ever read from a row.

| table | column | type | nullable | logical type | business name | description | allowed values |
|---|---|---|---|---|---|---|---|
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `ad_client_id` | numeric(10,0) | no | identifier |  |  | → [AD_CLIENT](../../source/data-model/ad/ad_client.md) |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `ad_language` | character varying(6) | no | identifier |  |  | → [AD_LANGUAGE](../../source/data-model/ad/ad_language.md) |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `ad_org_id` | numeric(10,0) | no | identifier |  |  | → [AD_ORG](../../source/data-model/ad/ad_org.md) |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `created` | timestamp without time zone | no | timestamp |  |  |  |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `createdby` | numeric(10,0) | no | identifier |  |  | → [AD_USER](../../source/data-model/ad/ad_user.md) |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `description` | character varying(255) | yes | text |  |  |  |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `help` | character varying(2000) | yes | text |  |  |  |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `isactive` | character(1) | no | text |  |  | check `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `istranslated` | character(1) | no | text |  |  | check `istranslated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `name` | character varying(60) | no | text |  |  |  |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `testuu_trl_uu` | character varying(36) | yes | text |  |  |  |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `testuu_uu` | character varying(36) | no | identifier |  |  | → [TESTUU](../../source/data-model/other/testuu.md) |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `updated` | timestamp without time zone | no | timestamp |  |  |  |
| [TESTUU_TRL](../../source/data-model/testuu/testuu_trl.md) | `updatedby` | numeric(10,0) | no | number |  |  |  |
