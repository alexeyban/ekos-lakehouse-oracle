---
title: "Integration patterns"
order: 23
ekos_generated: true
doc_id: DA-INT
purpose: "The load patterns in use, with delivery guarantees, rerun behaviour and deleted-row handling."
owner: "Data Architect"
status: generated
version: 2.b0c1a2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Integration patterns

Only the patterns this project uses, with the tables that use each.

| Pattern | Tables | Delivery guarantee | Error handling | Rerun | Hard-deleted rows |
|---|---|---|---|---|---|
| Full refresh | 134: `ADEMPIERE.AD_ALERT`, `ADEMPIERE.AD_ATTRIBUTE_VALUE`, `ADEMPIERE.AD_AUTHORIZATIONACCOUNT`, `ADEMPIERE.AD_CLIENT`, `ADEMPIERE.AD_CLIENTINFO`, `ADEMPIERE.AD_COLUMN`, `ADEMPIERE.AD_COLUMN_TRL`, `ADEMPIERE.AD_CTXHELPMSG_TRL`, `ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS`, `ADEMPIERE.AD_ELEMENT_TRL`, `ADEMPIERE.AD_FIELD`, `ADEMPIERE.AD_FIELD_TRL` and 122 more | exactly the source as of the run: the table is replaced in one Iceberg commit | a failed statement leaves the previous copy in place | a rerun replaces the table again: idempotent | a row deleted in the source is gone after the next run |
| Incremental (watermark) | 715: `ADEMPIERE.AD_ALERTPROCESSOR`, `ADEMPIERE.AD_ALERTRECIPIENT`, `ADEMPIERE.AD_ALERTRULE`, `ADEMPIERE.AD_ARCHIVE`, `ADEMPIERE.AD_ATTACHMENT`, `ADEMPIERE.AD_ATTACHMENTNOTE`, `ADEMPIERE.AD_ATTRIBUTE`, `ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL`, `ADEMPIERE.AD_AUTHORIZATIONPROVIDER`, `ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV`, `ADEMPIERE.AD_BROADCASTMESSAGE`, `ADEMPIERE.AD_BROADCASTMESSAGE_TRL` and 703 more | at least once: rows changed at or after the highest loaded watermark are appended (`>=`), so a boundary row may arrive twice; silver keeps the latest row per key | a failed insert commits nothing; the watermark does not move | a rerun appends the same rows again; silver deduplicates them | not seen by the watermark: found by the key-set diff where enabled, else kept until a reload |
