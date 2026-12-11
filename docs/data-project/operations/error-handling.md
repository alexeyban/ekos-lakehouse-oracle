---
title: "Error handling"
order: 86
ekos_generated: true
doc_id: PR-ERR
purpose: "Rejected and quarantined records, warnings and behaviour on test failure, per pipeline."
owner: "Data Engineer"
status: generated
version: 1.155f41
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# Error handling

What happens to records that cannot be loaded or do not pass a rule, layer by layer. The generated pipeline keeps no rejected-records or quarantine table: a row a filter drops is not stored, a failing test stops what depends on it.

## Bronze

Tables the plan refused (not loaded):

| Table | Reasons |
|---|---|
| `ADEMPIERE.C_CONVERSION_RATE` | MULTIPLYRATE (NUMBER): unconstrained NUMBER whose data uses precision 39, scale 38: more digits than Iceberg's 38 (a stored division result?)<br>DIVIDERATE (NUMBER): unconstrained NUMBER whose data uses precision 40, scale 39: more digits than Iceberg's 38 (a stored division result?) |

Columns whose values change on the way to Iceberg:

| Column | Source type | Bronze type | Class | Why |
|---|---|---|---|---|
| `bronze_idem_ADEMPIERE.AD_ALERT.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ALERT.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ALERT.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ALERT.ENFORCECLIENTSECURITY` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ALERT.ENFORCEROLESECURITY` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ALERT.ISVALID` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ALERTPROCESSOR.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ALERTPROCESSOR.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ALERTPROCESSOR.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ALERTPROCESSOR.FREQUENCYTYPE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ALERTPROCESSOR.DATELASTRUN` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ALERTPROCESSOR.DATENEXTRUN` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ALERTPROCESSOR.PROCESSING` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ALERTRECIPIENT.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ALERTRECIPIENT.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ALERTRECIPIENT.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ALERTRULE.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ALERTRULE.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ALERTRULE.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ALERTRULE.ISVALID` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ARCHIVE.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ARCHIVE.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ARCHIVE.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ARCHIVE.ISREPORT` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ATTACHMENT.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ATTACHMENT.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ATTACHMENT.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ATTACHMENTNOTE.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ATTACHMENTNOTE.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ATTACHMENTNOTE.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE.ISREADONLY` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE.ISUPDATEABLE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE.ISMANDATORY` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE.ISENCRYPTED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE.ISSAMELINE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE.ISHEADING` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE.ISFIELDONLY` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE_VALUE.V_NUMBER` | `NUMBER` | `decimal(38,10)` | narrowing_safe | unconstrained NUMBER with no values to measure; landed at scale 10, and a value with more digits fails the next reconciliation |
| `bronze_idem_ADEMPIERE.AD_ATTRIBUTE_VALUE.V_DATE` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT.EXPIREINSECONDS` | `NUMBER` | `decimal(38,10)` | narrowing_safe | unconstrained NUMBER with no values to measure; landed at scale 10, and a value with more digits fails the next reconciliation |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT.ACCESSTOKENTIMESTAMP` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT.ISAUTHORIZED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONACCOUNT.ISACCESSREVOKED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONPROVIDER.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONPROVIDER.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONPROVIDER.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.EXPIRATION` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.LOGACKNOWLEDGE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.TESTMESSAGE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.PUBLISH` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.EXPIRENOW` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.ISPUBLISHED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.PROCESSED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE.EXPIRED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE_TRL.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE_TRL.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE_TRL.ISTRANSLATED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_BROADCASTMESSAGE_TRL.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CHART.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CHART.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CHART.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CHART.ISDISPLAYLEGEND` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CHART.CHARTORIENTATION` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CHART.ISTIMESERIES` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CHART.TIMEUNIT` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE_TRL.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE_TRL.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE_TRL.ISTRANSLATED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE_TRL.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CHART_TRL.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CHART_TRL.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CHART_TRL.ISTRANSLATED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CHART_TRL.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CLIENT.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CLIENT.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CLIENT.ISMULTILINGUALDOCUMENT` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.ISSMTPAUTHORIZATION` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.ISUSEBETAFUNCTIONS` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.AUTOARCHIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.MMPOLICY` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.EMAILTEST` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.ISSERVEREMAIL` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.ISPOSTIMMEDIATE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.ISCOSTIMMEDIATE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.STOREATTACHMENTSONFILESYSTEM` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.STOREARCHIVEONFILESYSTEM` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.ISUSEASP` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENT.ISSECURESMTP` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENTINFO.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENTINFO.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CLIENTINFO.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CLIENTINFO.ISDISCOUNTLINEAMT` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENTINFO.FY_STARTDATE` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CLIENTINFO.ISCONFIRMONDOCCLOSE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENTINFO.ISCONFIRMONDOCVOID` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENTSHARE.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CLIENTSHARE.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CLIENTSHARE.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CLIENTSHARE.SHARETYPE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLOR.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLOR.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_COLOR.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_COLOR.ISDEFAULT` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLOR.COLORTYPE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLOR.IMAGEALPHA` | `NUMBER` | `decimal(38,10)` | narrowing_safe | unconstrained NUMBER with no values to measure; landed at scale 10, and a value with more digits fails the next reconciliation |
| `bronze_idem_ADEMPIERE.AD_COLOR_TRL.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_COLOR_TRL.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLOR_TRL.ISTRANSLATED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLOR_TRL.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_COLUMN.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_COLUMN.VERSION` | `NUMBER` | `decimal(38,1)` | narrowing_safe | unconstrained NUMBER; the data uses precision 3, scale 1 |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISKEY` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISPARENT` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISMANDATORY` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISUPDATEABLE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISIDENTIFIER` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISTRANSLATED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISENCRYPTED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISSELECTIONCOLUMN` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISSYNCDATABASE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISALWAYSUPDATEABLE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISAUTOCOMPLETE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISALLOWLOGGING` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISALLOWCOPY` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISSECURE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.FKCONSTRAINTTYPE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISTOOLBARBUTTON` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISHTML` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN.ISPARTITIONKEY` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN_ACCESS.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN_ACCESS.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_COLUMN_ACCESS.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_COLUMN_ACCESS.ISREADONLY` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN_ACCESS.ISEXCLUDE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN_TRL.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_COLUMN_TRL.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_COLUMN_TRL.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_COLUMN_TRL.ISTRANSLATED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELP.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CTXHELP.CTXTYPE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELP.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELP.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CTXHELPMSG.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CTXHELPMSG.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELPMSG.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CTXHELPMSG_TRL.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CTXHELPMSG_TRL.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELPMSG_TRL.ISTRANSLATED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELPMSG_TRL.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CTXHELPSUGGESTION.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CTXHELPSUGGESTION.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELPSUGGESTION.ISAPPROVED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELPSUGGESTION.PROCESSED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELPSUGGESTION.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_CTXHELPSUGGESTION.ACCEPTSUGGESTION` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELPSUGGESTION.REJECTSUGGESTION` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELPSUGGESTION.COMPARESUGGESTION` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_CTXHELPSUGGESTION.ISSAVEASTENANTCUSTOMIZATION` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_DESKTOP.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_DESKTOP.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_DESKTOP.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_DESKTOPWORKBENCH.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_DESKTOPWORKBENCH.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_DESKTOPWORKBENCH.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_DESKTOP_TRL.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_DESKTOP_TRL.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_DESKTOP_TRL.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_DESKTOP_TRL.ISTRANSLATED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ELEMENT.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ELEMENT.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ELEMENT.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ELEMENT_TRL.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ELEMENT_TRL.CREATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ELEMENT_TRL.UPDATED` | `DATE` | `timestamp(6)` | widening | an Oracle DATE holds a time of day to the second |
| `bronze_idem_ADEMPIERE.AD_ELEMENT_TRL.ISTRANSLATED` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |
| `bronze_idem_ADEMPIERE.AD_ENTITYTYPE.ISACTIVE` | `CHAR(1)` | `varchar` | as_text | CHAR(1) landed as varchar |

…and 5504 more; all are on the [source → bronze mapping](../lineage/stm/source-to-bronze.md).

A source row deleted between loads becomes a tombstone (`_ekos_op = 'delete'`) when the table has key-set deletes; a failed load sets the table's health to `failing`.

## Silver, gold and translated models

| Transformation | Rows dropped | Masked columns | Tests that stop the build | Tests that warn |
|---|---|---|---|---|
| [TR-001 ADEMPIERE__AD_ALERT](../target/transformations/TR-001-adempiere__ad_alert.md) | none | — | 16 | 0 |
| [TR-002 ADEMPIERE__AD_ALERTPROCESSOR](../target/transformations/TR-002-adempiere__ad_alertprocessor.md) | older versions of each AD_ALERTPROCESSOR_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-003 ADEMPIERE__AD_ALERTRECIPIENT](../target/transformations/TR-003-adempiere__ad_alertrecipient.md) | older versions of each AD_ALERTRECIPIENT_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-004 ADEMPIERE__AD_ALERTRULE](../target/transformations/TR-004-adempiere__ad_alertrule.md) | older versions of each AD_ALERTRULE_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-005 ADEMPIERE__AD_ARCHIVE](../target/transformations/TR-005-adempiere__ad_archive.md) | older versions of each AD_ARCHIVE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-006 ADEMPIERE__AD_ATTACHMENT](../target/transformations/TR-006-adempiere__ad_attachment.md) | older versions of each AD_ATTACHMENT_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-007 ADEMPIERE__AD_ATTACHMENTNOTE](../target/transformations/TR-007-adempiere__ad_attachmentnote.md) | older versions of each AD_ATTACHMENTNOTE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-008 ADEMPIERE__AD_ATTRIBUTE](../target/transformations/TR-008-adempiere__ad_attribute.md) | older versions of each AD_ATTRIBUTE_ID; rows deleted in the source (tombstones) | — | 23 | 0 |
| [TR-009 ADEMPIERE__AD_ATTRIBUTE_VALUE](../target/transformations/TR-009-adempiere__ad_attribute_value.md) | none | — | 4 | 0 |
| [TR-010 ADEMPIERE__AD_AUTHORIZATIONACCOUNT](../target/transformations/TR-010-adempiere__ad_authorizationaccount.md) | none | — | 13 | 1 |
| [TR-011 ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL](../target/transformations/TR-011-adempiere__ad_authorizationcredential.md) | older versions of each AD_AUTHORIZATIONCREDENTIAL_ID; rows deleted in the source (tombstones) | — | 16 | 1 |
| [TR-012 ADEMPIERE__AD_AUTHORIZATIONPROVIDER](../target/transformations/TR-012-adempiere__ad_authorizationprovider.md) | older versions of each AD_AUTHORIZATIONPROVIDER_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-013 ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV](../target/transformations/TR-013-adempiere__ad_authorizationscopeprov.md) | older versions of each AD_AUTHORIZATIONSCOPEPROV_ID; rows deleted in the source (tombstones) | — | 12 | 1 |
| [TR-014 ADEMPIERE__AD_BROADCASTMESSAGE](../target/transformations/TR-014-adempiere__ad_broadcastmessage.md) | older versions of each AD_BROADCASTMESSAGE_ID; rows deleted in the source (tombstones) | — | 16 | 3 |
| [TR-015 ADEMPIERE__AD_BROADCASTMESSAGE_TRL](../target/transformations/TR-015-adempiere__ad_broadcastmessage_trl.md) | older versions of each AD_BROADCASTMESSAGE_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-016 ADEMPIERE__AD_CHART](../target/transformations/TR-016-adempiere__ad_chart.md) | older versions of each AD_CHART_ID; rows deleted in the source (tombstones) | — | 15 | 3 |
| [TR-017 ADEMPIERE__AD_CHARTDATASOURCE](../target/transformations/TR-017-adempiere__ad_chartdatasource.md) | older versions of each AD_CHARTDATASOURCE_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-018 ADEMPIERE__AD_CHARTDATASOURCE_TRL](../target/transformations/TR-018-adempiere__ad_chartdatasource_trl.md) | older versions of each AD_CHARTDATASOURCE_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-019 ADEMPIERE__AD_CHART_TRL](../target/transformations/TR-019-adempiere__ad_chart_trl.md) | older versions of each AD_CHART_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-020 ADEMPIERE__AD_CLIENT](../target/transformations/TR-020-adempiere__ad_client.md) | none | — | 25 | 3 |
| [TR-021 ADEMPIERE__AD_CLIENTINFO](../target/transformations/TR-021-adempiere__ad_clientinfo.md) | none | — | 35 | 0 |
| [TR-022 ADEMPIERE__AD_CLIENTSHARE](../target/transformations/TR-022-adempiere__ad_clientshare.md) | older versions of each AD_CLIENTSHARE_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-023 ADEMPIERE__AD_COLOR](../target/transformations/TR-023-adempiere__ad_color.md) | older versions of each AD_COLOR_ID; rows deleted in the source (tombstones) | — | 18 | 2 |
| [TR-024 ADEMPIERE__AD_COLOR_TRL](../target/transformations/TR-024-adempiere__ad_color_trl.md) | older versions of each AD_COLOR_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-025 ADEMPIERE__AD_COLUMN](../target/transformations/TR-025-adempiere__ad_column.md) | none | — | 42 | 3 |
| [TR-026 ADEMPIERE__AD_COLUMN_ACCESS](../target/transformations/TR-026-adempiere__ad_column_access.md) | older versions of each AD_ROLE_ID, AD_COLUMN_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-027 ADEMPIERE__AD_COLUMN_TRL](../target/transformations/TR-027-adempiere__ad_column_trl.md) | none | — | 14 | 0 |
| [TR-028 ADEMPIERE__AD_CTXHELP](../target/transformations/TR-028-adempiere__ad_ctxhelp.md) | older versions of each AD_CTXHELP_ID; rows deleted in the source (tombstones) | — | 10 | 1 |
| [TR-029 ADEMPIERE__AD_CTXHELPMSG](../target/transformations/TR-029-adempiere__ad_ctxhelpmsg.md) | older versions of each AD_CTXHELPMSG_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-030 ADEMPIERE__AD_CTXHELPMSG_TRL](../target/transformations/TR-030-adempiere__ad_ctxhelpmsg_trl.md) | none | — | 14 | 0 |
| [TR-031 ADEMPIERE__AD_CTXHELPSUGGESTION](../target/transformations/TR-031-adempiere__ad_ctxhelpsuggestion.md) | older versions of each AD_CTXHELPSUGGESTION_ID; rows deleted in the source (tombstones) | — | 24 | 0 |
| [TR-032 ADEMPIERE__AD_DESKTOP](../target/transformations/TR-032-adempiere__ad_desktop.md) | older versions of each AD_DESKTOP_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-033 ADEMPIERE__AD_DESKTOPWORKBENCH](../target/transformations/TR-033-adempiere__ad_desktopworkbench.md) | older versions of each AD_DESKTOPWORKBENCH_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-034 ADEMPIERE__AD_DESKTOP_TRL](../target/transformations/TR-034-adempiere__ad_desktop_trl.md) | older versions of each AD_DESKTOP_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-035 ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS](../target/transformations/TR-035-adempiere__ad_document_action_access.md) | none | — | 14 | 0 |
| [TR-036 ADEMPIERE__AD_ELEMENT](../target/transformations/TR-036-adempiere__ad_element.md) | older versions of each AD_ELEMENT_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-037 ADEMPIERE__AD_ELEMENT_TRL](../target/transformations/TR-037-adempiere__ad_element_trl.md) | none | — | 15 | 0 |
| [TR-038 ADEMPIERE__AD_ENTITYTYPE](../target/transformations/TR-038-adempiere__ad_entitytype.md) | older versions of each ENTITYTYPE; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-039 ADEMPIERE__AD_ERROR](../target/transformations/TR-039-adempiere__ad_error.md) | older versions of each AD_ERROR_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-040 ADEMPIERE__AD_FIELD](../target/transformations/TR-040-adempiere__ad_field.md) | none | — | 36 | 8 |
| [TR-041 ADEMPIERE__AD_FIELDGROUP](../target/transformations/TR-041-adempiere__ad_fieldgroup.md) | older versions of each AD_FIELDGROUP_ID; rows deleted in the source (tombstones) | — | 12 | 1 |
| [TR-042 ADEMPIERE__AD_FIELDGROUP_TRL](../target/transformations/TR-042-adempiere__ad_fieldgroup_trl.md) | older versions of each AD_FIELDGROUP_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-043 ADEMPIERE__AD_FIELDSUGGESTION](../target/transformations/TR-043-adempiere__ad_fieldsuggestion.md) | older versions of each AD_FIELDSUGGESTION_ID; rows deleted in the source (tombstones) | — | 22 | 1 |
| [TR-044 ADEMPIERE__AD_FIELD_TRL](../target/transformations/TR-044-adempiere__ad_field_trl.md) | none | — | 14 | 0 |
| [TR-045 ADEMPIERE__AD_FIND](../target/transformations/TR-045-adempiere__ad_find.md) | older versions of each AD_FIND_ID; rows deleted in the source (tombstones) | — | 15 | 2 |
| [TR-046 ADEMPIERE__AD_FORM](../target/transformations/TR-046-adempiere__ad_form.md) | older versions of each AD_FORM_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-047 ADEMPIERE__AD_FORM_ACCESS](../target/transformations/TR-047-adempiere__ad_form_access.md) | none | — | 13 | 0 |
| [TR-048 ADEMPIERE__AD_FORM_TRL](../target/transformations/TR-048-adempiere__ad_form_trl.md) | older versions of each AD_FORM_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-049 ADEMPIERE__AD_HOUSEKEEPING](../target/transformations/TR-049-adempiere__ad_housekeeping.md) | older versions of each AD_HOUSEKEEPING_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-050 ADEMPIERE__AD_IMAGE](../target/transformations/TR-050-adempiere__ad_image.md) | older versions of each AD_IMAGE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-051 ADEMPIERE__AD_IMPFORMAT](../target/transformations/TR-051-adempiere__ad_impformat.md) | older versions of each AD_IMPFORMAT_ID; rows deleted in the source (tombstones) | — | 14 | 1 |
| [TR-052 ADEMPIERE__AD_IMPFORMAT_ROW](../target/transformations/TR-052-adempiere__ad_impformat_row.md) | older versions of each AD_IMPFORMAT_ROW_ID; rows deleted in the source (tombstones) | — | 18 | 1 |
| [TR-053 ADEMPIERE__AD_IMPORTTEMPLATE](../target/transformations/TR-053-adempiere__ad_importtemplate.md) | older versions of each AD_IMPORTTEMPLATE_ID; rows deleted in the source (tombstones) | — | 23 | 1 |
| [TR-054 ADEMPIERE__AD_IMPORTTEMPLATEACCESS](../target/transformations/TR-054-adempiere__ad_importtemplateaccess.md) | older versions of each AD_IMPORTTEMPLATEACCESS_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-055 ADEMPIERE__AD_INDEXCOLUMN](../target/transformations/TR-055-adempiere__ad_indexcolumn.md) | older versions of each AD_INDEXCOLUMN_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-056 ADEMPIERE__AD_INFOCOLUMN](../target/transformations/TR-056-adempiere__ad_infocolumn.md) | none | — | 32 | 1 |
| [TR-057 ADEMPIERE__AD_INFOCOLUMN_TRL](../target/transformations/TR-057-adempiere__ad_infocolumn_trl.md) | older versions of each AD_INFOCOLUMN_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-058 ADEMPIERE__AD_INFOPROCESS](../target/transformations/TR-058-adempiere__ad_infoprocess.md) | older versions of each AD_INFOPROCESS_ID; rows deleted in the source (tombstones) | — | 18 | 1 |
| [TR-059 ADEMPIERE__AD_INFORELATED](../target/transformations/TR-059-adempiere__ad_inforelated.md) | older versions of each AD_INFORELATED_ID; rows deleted in the source (tombstones) | — | 24 | 0 |
| [TR-060 ADEMPIERE__AD_INFOWINDOW](../target/transformations/TR-060-adempiere__ad_infowindow.md) | older versions of each AD_INFOWINDOW_ID; rows deleted in the source (tombstones) | — | 25 | 0 |
| [TR-061 ADEMPIERE__AD_INFOWINDOW_ACCESS](../target/transformations/TR-061-adempiere__ad_infowindow_access.md) | none | — | 12 | 0 |
| [TR-062 ADEMPIERE__AD_INFOWINDOW_TRL](../target/transformations/TR-062-adempiere__ad_infowindow_trl.md) | older versions of each AD_INFOWINDOW_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-063 ADEMPIERE__AD_ISSUE](../target/transformations/TR-063-adempiere__ad_issue.md) | older versions of each AD_ISSUE_ID; rows deleted in the source (tombstones) | — | 25 | 2 |
| [TR-064 ADEMPIERE__AD_LABEL](../target/transformations/TR-064-adempiere__ad_label.md) | older versions of each AD_LABEL_ID; rows deleted in the source (tombstones) | — | 5 | 0 |
| [TR-065 ADEMPIERE__AD_LABELASSIGNMENT](../target/transformations/TR-065-adempiere__ad_labelassignment.md) | older versions of each AD_LABELASSIGNMENT_ID; rows deleted in the source (tombstones) | — | 6 | 0 |
| [TR-066 ADEMPIERE__AD_LABELCATEGORY](../target/transformations/TR-066-adempiere__ad_labelcategory.md) | older versions of each AD_LABELCATEGORY_ID; rows deleted in the source (tombstones) | — | 4 | 0 |
| [TR-067 ADEMPIERE__AD_LABELCATEGORYTABLE](../target/transformations/TR-067-adempiere__ad_labelcategorytable.md) | older versions of each AD_LABELCATEGORYTABLE_ID; rows deleted in the source (tombstones) | — | 6 | 0 |
| [TR-068 ADEMPIERE__AD_LABELCATEGORY_TRL](../target/transformations/TR-068-adempiere__ad_labelcategory_trl.md) | older versions of each AD_LANGUAGE, AD_LABELCATEGORY_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-069 ADEMPIERE__AD_LABELPRINTER](../target/transformations/TR-069-adempiere__ad_labelprinter.md) | older versions of each AD_LABELPRINTER_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-070 ADEMPIERE__AD_LABELPRINTERFUNCTION](../target/transformations/TR-070-adempiere__ad_labelprinterfunction.md) | older versions of each AD_LABELPRINTERFUNCTION_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-071 ADEMPIERE__AD_LABEL_TRL](../target/transformations/TR-071-adempiere__ad_label_trl.md) | older versions of each AD_LANGUAGE, AD_LABEL_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-072 ADEMPIERE__AD_LANGUAGE](../target/transformations/TR-072-adempiere__ad_language.md) | older versions of each AD_LANGUAGE; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-073 ADEMPIERE__AD_LDAPACCESS](../target/transformations/TR-073-adempiere__ad_ldapaccess.md) | older versions of each AD_LDAPACCESS_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-074 ADEMPIERE__AD_LDAPPROCESSOR](../target/transformations/TR-074-adempiere__ad_ldapprocessor.md) | older versions of each AD_LDAPPROCESSOR_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-075 ADEMPIERE__AD_MENU](../target/transformations/TR-075-adempiere__ad_menu.md) | none | — | 24 | 1 |
| [TR-076 ADEMPIERE__AD_MENU_TRL](../target/transformations/TR-076-adempiere__ad_menu_trl.md) | none | — | 14 | 0 |
| [TR-077 ADEMPIERE__AD_MESSAGE](../target/transformations/TR-077-adempiere__ad_message.md) | none | — | 16 | 1 |
| [TR-078 ADEMPIERE__AD_MESSAGE_TRL](../target/transformations/TR-078-adempiere__ad_message_trl.md) | older versions of each AD_MESSAGE_ID, AD_LANGUAGE, AD_CLIENT_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-079 ADEMPIERE__AD_MIGRATIONSCRIPT](../target/transformations/TR-079-adempiere__ad_migrationscript.md) | none | — | 15 | 1 |
| [TR-080 ADEMPIERE__AD_MODELGENERATORTEMPLATE](../target/transformations/TR-080-adempiere__ad_modelgeneratortemplate.md) | older versions of each AD_MODELGENERATORTEMPLATE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-081 ADEMPIERE__AD_MODELVALIDATOR](../target/transformations/TR-081-adempiere__ad_modelvalidator.md) | older versions of each AD_MODELVALIDATOR_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-082 ADEMPIERE__AD_MODIFICATION](../target/transformations/TR-082-adempiere__ad_modification.md) | older versions of each AD_MODIFICATION_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-083 ADEMPIERE__AD_NOTE](../target/transformations/TR-083-adempiere__ad_note.md) | none | — | 15 | 0 |
| [TR-084 ADEMPIERE__AD_ORG](../target/transformations/TR-084-adempiere__ad_org.md) | older versions of each AD_ORG_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-085 ADEMPIERE__AD_ORGINFO](../target/transformations/TR-085-adempiere__ad_orginfo.md) | none | `EMAIL` | 21 | 0 |
| [TR-086 ADEMPIERE__AD_ORGTYPE](../target/transformations/TR-086-adempiere__ad_orgtype.md) | older versions of each AD_ORGTYPE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-087 ADEMPIERE__AD_PACKAGE_EXP](../target/transformations/TR-087-adempiere__ad_package_exp.md) | older versions of each AD_PACKAGE_EXP_ID; rows deleted in the source (tombstones) | — | 13 | 2 |
| [TR-088 ADEMPIERE__AD_PACKAGE_EXP_COMMON](../target/transformations/TR-088-adempiere__ad_package_exp_common.md) | older versions of each AD_PACKAGE_EXP_COMMON_ID; rows deleted in the source (tombstones) | — | 19 | 0 |
| [TR-089 ADEMPIERE__AD_PACKAGE_EXP_DETAIL](../target/transformations/TR-089-adempiere__ad_package_exp_detail.md) | older versions of each AD_PACKAGE_EXP_DETAIL_ID; rows deleted in the source (tombstones) | — | 30 | 3 |
| [TR-090 ADEMPIERE__AD_PACKAGE_IMP](../target/transformations/TR-090-adempiere__ad_package_imp.md) | none | — | 12 | 0 |
| [TR-091 ADEMPIERE__AD_PACKAGE_IMP_BACKUP](../target/transformations/TR-091-adempiere__ad_package_imp_backup.md) | older versions of each AD_PACKAGE_IMP_BACKUP_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-092 ADEMPIERE__AD_PACKAGE_IMP_DETAIL](../target/transformations/TR-092-adempiere__ad_package_imp_detail.md) | older versions of each AD_PACKAGE_IMP_DETAIL_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-093 ADEMPIERE__AD_PACKAGE_IMP_INST](../target/transformations/TR-093-adempiere__ad_package_imp_inst.md) | older versions of each AD_PACKAGE_IMP_INST_ID; rows deleted in the source (tombstones) | — | 4 | 0 |
| [TR-094 ADEMPIERE__AD_PACKAGE_IMP_PROC](../target/transformations/TR-094-adempiere__ad_package_imp_proc.md) | older versions of each AD_PACKAGE_IMP_PROC_ID; rows deleted in the source (tombstones) | — | 11 | 1 |
| [TR-095 ADEMPIERE__AD_PACKAGE_UUID_MAP](../target/transformations/TR-095-adempiere__ad_package_uuid_map.md) | none | — | 14 | 0 |
| [TR-096 ADEMPIERE__AD_PASSWORDRULE](../target/transformations/TR-096-adempiere__ad_passwordrule.md) | older versions of each AD_PASSWORDRULE_ID; rows deleted in the source (tombstones) | — | 9 | 0 |
| [TR-097 ADEMPIERE__AD_PASSWORD_HISTORY](../target/transformations/TR-097-adempiere__ad_password_history.md) | older versions of each AD_PASSWORD_HISTORY_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-098 ADEMPIERE__AD_PINSTANCE](../target/transformations/TR-098-adempiere__ad_pinstance.md) | none | — | 14 | 1 |
| [TR-099 ADEMPIERE__AD_PINSTANCE_PARA](../target/transformations/TR-099-adempiere__ad_pinstance_para.md) | older versions of each AD_PINSTANCE_ID, SEQNO; rows deleted in the source (tombstones) | — | 7 | 0 |
| [TR-100 ADEMPIERE__AD_POSTIT](../target/transformations/TR-100-adempiere__ad_postit.md) | older versions of each AD_POSTIT_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-101 ADEMPIERE__AD_PREFERENCE](../target/transformations/TR-101-adempiere__ad_preference.md) | none | — | 19 | 1 |
| [TR-102 ADEMPIERE__AD_PRINTCOLOR](../target/transformations/TR-102-adempiere__ad_printcolor.md) | older versions of each AD_PRINTCOLOR_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-103 ADEMPIERE__AD_PRINTCOLOR_TRL](../target/transformations/TR-103-adempiere__ad_printcolor_trl.md) | older versions of each AD_LANGUAGE, AD_PRINTCOLOR_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-104 ADEMPIERE__AD_PRINTFONT](../target/transformations/TR-104-adempiere__ad_printfont.md) | older versions of each AD_PRINTFONT_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-105 ADEMPIERE__AD_PRINTFORM](../target/transformations/TR-105-adempiere__ad_printform.md) | older versions of each AD_PRINTFORM_ID; rows deleted in the source (tombstones) | — | 24 | 0 |
| [TR-106 ADEMPIERE__AD_PRINTFORMAT](../target/transformations/TR-106-adempiere__ad_printformat.md) | none | — | 30 | 0 |
| [TR-107 ADEMPIERE__AD_PRINTFORMATITEM](../target/transformations/TR-107-adempiere__ad_printformatitem.md) | none | — | 57 | 6 |
| [TR-108 ADEMPIERE__AD_PRINTFORMATITEM_TRL](../target/transformations/TR-108-adempiere__ad_printformatitem_trl.md) | none | — | 14 | 0 |
| [TR-109 ADEMPIERE__AD_PRINTFORMAT_TRL](../target/transformations/TR-109-adempiere__ad_printformat_trl.md) | none | — | 14 | 0 |
| [TR-110 ADEMPIERE__AD_PRINTGRAPH](../target/transformations/TR-110-adempiere__ad_printgraph.md) | older versions of each AD_PRINTGRAPH_ID; rows deleted in the source (tombstones) | — | 21 | 1 |
| [TR-111 ADEMPIERE__AD_PRINTHEADERFOOTER](../target/transformations/TR-111-adempiere__ad_printheaderfooter.md) | older versions of each AD_PRINTHEADERFOOTER_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-112 ADEMPIERE__AD_PRINTLABEL](../target/transformations/TR-112-adempiere__ad_printlabel.md) | older versions of each AD_PRINTLABEL_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-113 ADEMPIERE__AD_PRINTLABELLINE](../target/transformations/TR-113-adempiere__ad_printlabelline.md) | older versions of each AD_PRINTLABELLINE_ID; rows deleted in the source (tombstones) | — | 19 | 1 |
| [TR-114 ADEMPIERE__AD_PRINTLABELLINE_TRL](../target/transformations/TR-114-adempiere__ad_printlabelline_trl.md) | older versions of each AD_PRINTLABELLINE_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-115 ADEMPIERE__AD_PRINTPAPER](../target/transformations/TR-115-adempiere__ad_printpaper.md) | older versions of each AD_PRINTPAPER_ID; rows deleted in the source (tombstones) | — | 17 | 1 |
| [TR-116 ADEMPIERE__AD_PRINTTABLEFORMAT](../target/transformations/TR-116-adempiere__ad_printtableformat.md) | older versions of each AD_PRINTTABLEFORMAT_ID; rows deleted in the source (tombstones) | — | 26 | 2 |
| [TR-117 ADEMPIERE__AD_PRIVATE_ACCESS](../target/transformations/TR-117-adempiere__ad_private_access.md) | older versions of each AD_USER_ID, AD_TABLE_ID, RECORD_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-118 ADEMPIERE__AD_PROCESS](../target/transformations/TR-118-adempiere__ad_process.md) | none | — | 22 | 4 |
| [TR-119 ADEMPIERE__AD_PROCESS_ACCESS](../target/transformations/TR-119-adempiere__ad_process_access.md) | none | — | 15 | 0 |
| [TR-120 ADEMPIERE__AD_PROCESS_DRILLRULE](../target/transformations/TR-120-adempiere__ad_process_drillrule.md) | older versions of each AD_PROCESS_DRILLRULE_ID; rows deleted in the source (tombstones) | — | 18 | 1 |
| [TR-121 ADEMPIERE__AD_PROCESS_DRILLRULE_PARA](../target/transformations/TR-121-adempiere__ad_process_drillrule_para.md) | older versions of each AD_PROCESS_DRILLRULE_ID, AD_PROCESS_PARA_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-122 ADEMPIERE__AD_PROCESS_DRILLRULE_TRL](../target/transformations/TR-122-adempiere__ad_process_drillrule_trl.md) | older versions of each AD_PROCESS_DRILLRULE_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-123 ADEMPIERE__AD_PROCESS_PARA](../target/transformations/TR-123-adempiere__ad_process_para.md) | none | — | 30 | 1 |
| [TR-124 ADEMPIERE__AD_PROCESS_PARA_TRL](../target/transformations/TR-124-adempiere__ad_process_para_trl.md) | none | — | 14 | 0 |
| [TR-125 ADEMPIERE__AD_PROCESS_TRL](../target/transformations/TR-125-adempiere__ad_process_trl.md) | older versions of each AD_PROCESS_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-126 ADEMPIERE__AD_RECENTITEM](../target/transformations/TR-126-adempiere__ad_recentitem.md) | older versions of each AD_RECENTITEM_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-127 ADEMPIERE__AD_RECORD_ACCESS](../target/transformations/TR-127-adempiere__ad_record_access.md) | older versions of each AD_ROLE_ID, AD_TABLE_ID, RECORD_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-128 ADEMPIERE__AD_REFERENCE](../target/transformations/TR-128-adempiere__ad_reference.md) | older versions of each AD_REFERENCE_ID; rows deleted in the source (tombstones) | — | 17 | 2 |
| [TR-129 ADEMPIERE__AD_REFERENCE_TRL](../target/transformations/TR-129-adempiere__ad_reference_trl.md) | older versions of each AD_REFERENCE_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-130 ADEMPIERE__AD_REF_LIST](../target/transformations/TR-130-adempiere__ad_ref_list.md) | older versions of each AD_REF_LIST_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-131 ADEMPIERE__AD_REF_LIST_TRL](../target/transformations/TR-131-adempiere__ad_ref_list_trl.md) | older versions of each AD_REF_LIST_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-132 ADEMPIERE__AD_REF_TABLE](../target/transformations/TR-132-adempiere__ad_ref_table.md) | older versions of each AD_REFERENCE_ID; rows deleted in the source (tombstones) | — | 23 | 0 |
| [TR-133 ADEMPIERE__AD_REGISTRATION](../target/transformations/TR-133-adempiere__ad_registration.md) | older versions of each AD_REGISTRATION_ID, AD_CLIENT_ID, AD_SYSTEM_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-134 ADEMPIERE__AD_RELATIONTYPE](../target/transformations/TR-134-adempiere__ad_relationtype.md) | older versions of each AD_RELATIONTYPE_ID; rows deleted in the source (tombstones) | — | 15 | 3 |
| [TR-135 ADEMPIERE__AD_REPLICATION](../target/transformations/TR-135-adempiere__ad_replication.md) | older versions of each AD_REPLICATION_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-136 ADEMPIERE__AD_REPLICATIONDOCUMENT](../target/transformations/TR-136-adempiere__ad_replicationdocument.md) | older versions of each AD_REPLICATIONDOCUMENT_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-137 ADEMPIERE__AD_REPLICATIONSTRATEGY](../target/transformations/TR-137-adempiere__ad_replicationstrategy.md) | older versions of each AD_REPLICATIONSTRATEGY_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-138 ADEMPIERE__AD_REPLICATIONTABLE](../target/transformations/TR-138-adempiere__ad_replicationtable.md) | older versions of each AD_REPLICATIONTABLE_ID; rows deleted in the source (tombstones) | — | 16 | 1 |
| [TR-139 ADEMPIERE__AD_REPLICATION_RUN](../target/transformations/TR-139-adempiere__ad_replication_run.md) | older versions of each AD_REPLICATION_RUN_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-140 ADEMPIERE__AD_REPORTVIEW](../target/transformations/TR-140-adempiere__ad_reportview.md) | older versions of each AD_REPORTVIEW_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-141 ADEMPIERE__AD_REPORTVIEW_COL](../target/transformations/TR-141-adempiere__ad_reportview_col.md) | older versions of each AD_REPORTVIEW_COL_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-142 ADEMPIERE__AD_REPORTVIEW_COLUMN](../target/transformations/TR-142-adempiere__ad_reportview_column.md) | older versions of each AD_COLUMN_ID, AD_REPORTVIEW_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-143 ADEMPIERE__AD_ROLE](../target/transformations/TR-143-adempiere__ad_role.md) | older versions of each AD_ROLE_ID; rows deleted in the source (tombstones) | — | 49 | 3 |
| [TR-144 ADEMPIERE__AD_ROLE_INCLUDED](../target/transformations/TR-144-adempiere__ad_role_included.md) | older versions of each AD_ROLE_ID, INCLUDED_ROLE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-145 ADEMPIERE__AD_ROLE_ORGACCESS](../target/transformations/TR-145-adempiere__ad_role_orgaccess.md) | older versions of each AD_ROLE_ID, AD_ORG_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-146 ADEMPIERE__AD_RULE](../target/transformations/TR-146-adempiere__ad_rule.md) | older versions of each AD_RULE_ID; rows deleted in the source (tombstones) | — | 12 | 3 |
| [TR-147 ADEMPIERE__AD_SCHEDULE](../target/transformations/TR-147-adempiere__ad_schedule.md) | older versions of each AD_SCHEDULE_ID; rows deleted in the source (tombstones) | — | 12 | 3 |
| [TR-148 ADEMPIERE__AD_SCHEDULER](../target/transformations/TR-148-adempiere__ad_scheduler.md) | older versions of each AD_SCHEDULER_ID; rows deleted in the source (tombstones) | — | 21 | 1 |
| [TR-149 ADEMPIERE__AD_SCHEDULERRECIPIENT](../target/transformations/TR-149-adempiere__ad_schedulerrecipient.md) | older versions of each AD_SCHEDULERRECIPIENT_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-150 ADEMPIERE__AD_SCHEDULER_PARA](../target/transformations/TR-150-adempiere__ad_scheduler_para.md) | older versions of each AD_SCHEDULER_ID, AD_PROCESS_PARA_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-151 ADEMPIERE__AD_SEARCHDEFINITION](../target/transformations/TR-151-adempiere__ad_searchdefinition.md) | older versions of each AD_SEARCHDEFINITION_ID; rows deleted in the source (tombstones) | — | 21 | 1 |
| [TR-152 ADEMPIERE__AD_SEQUENCE](../target/transformations/TR-152-adempiere__ad_sequence.md) | none | — | 18 | 0 |
| [TR-153 ADEMPIERE__AD_SEQUENCE_AUDIT](../target/transformations/TR-153-adempiere__ad_sequence_audit.md) | older versions of each AD_SEQUENCE_ID, DOCUMENTNO; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-154 ADEMPIERE__AD_SEQUENCE_NO](../target/transformations/TR-154-adempiere__ad_sequence_no.md) | older versions of each AD_SEQUENCE_ID, CALENDARYEARMONTH, AD_ORG_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-155 ADEMPIERE__AD_SESSION](../target/transformations/TR-155-adempiere__ad_session.md) | none | — | 11 | 0 |
| [TR-156 ADEMPIERE__AD_SMTP](../target/transformations/TR-156-adempiere__ad_smtp.md) | older versions of each AD_SMTP_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-157 ADEMPIERE__AD_STATUSLINE](../target/transformations/TR-157-adempiere__ad_statusline.md) | older versions of each AD_STATUSLINE_ID; rows deleted in the source (tombstones) | — | 20 | 0 |
| [TR-158 ADEMPIERE__AD_STATUSLINEUSEDIN](../target/transformations/TR-158-adempiere__ad_statuslineusedin.md) | older versions of each AD_STATUSLINEUSEDIN_ID; rows deleted in the source (tombstones) | — | 21 | 0 |
| [TR-159 ADEMPIERE__AD_STORAGEPROVIDER](../target/transformations/TR-159-adempiere__ad_storageprovider.md) | older versions of each AD_STORAGEPROVIDER_ID; rows deleted in the source (tombstones) | — | 11 | 1 |
| [TR-160 ADEMPIERE__AD_STYLE](../target/transformations/TR-160-adempiere__ad_style.md) | older versions of each AD_STYLE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-161 ADEMPIERE__AD_STYLELINE](../target/transformations/TR-161-adempiere__ad_styleline.md) | older versions of each AD_STYLELINE_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-162 ADEMPIERE__AD_SYSCONFIG](../target/transformations/TR-162-adempiere__ad_sysconfig.md) | older versions of each AD_SYSCONFIG_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-163 ADEMPIERE__AD_SYSTEM](../target/transformations/TR-163-adempiere__ad_system.md) | none | — | 17 | 2 |
| [TR-164 ADEMPIERE__AD_TAB](../target/transformations/TR-164-adempiere__ad_tab.md) | older versions of each AD_TAB_ID; rows deleted in the source (tombstones) | — | 36 | 3 |
| [TR-165 ADEMPIERE__AD_TABLE](../target/transformations/TR-165-adempiere__ad_table.md) | none | — | 26 | 2 |
| [TR-166 ADEMPIERE__AD_TABLEINDEX](../target/transformations/TR-166-adempiere__ad_tableindex.md) | older versions of each AD_TABLEINDEX_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-167 ADEMPIERE__AD_TABLEPARTITION](../target/transformations/TR-167-adempiere__ad_tablepartition.md) | older versions of each AD_TABLEPARTITION_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-168 ADEMPIERE__AD_TABLEVALRULE](../target/transformations/TR-168-adempiere__ad_tablevalrule.md) | none | — | 16 | 0 |
| [TR-169 ADEMPIERE__AD_TABLE_ACCESS](../target/transformations/TR-169-adempiere__ad_table_access.md) | older versions of each AD_ROLE_ID, AD_TABLE_ID, ACCESSTYPERULE; rows deleted in the source (tombstones) | — | 19 | 1 |
| [TR-170 ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR](../target/transformations/TR-170-adempiere__ad_table_scriptvalidator.md) | older versions of each AD_TABLE_SCRIPTVALIDATOR_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-171 ADEMPIERE__AD_TABLE_TRL](../target/transformations/TR-171-adempiere__ad_table_trl.md) | none | — | 14 | 0 |
| [TR-172 ADEMPIERE__AD_TAB_CUSTOMIZATION](../target/transformations/TR-172-adempiere__ad_tab_customization.md) | older versions of each AD_TAB_CUSTOMIZATION_ID; rows deleted in the source (tombstones) | — | 13 | 2 |
| [TR-173 ADEMPIERE__AD_TAB_TRL](../target/transformations/TR-173-adempiere__ad_tab_trl.md) | none | — | 14 | 0 |
| [TR-174 ADEMPIERE__AD_TASK](../target/transformations/TR-174-adempiere__ad_task.md) | older versions of each AD_TASK_ID; rows deleted in the source (tombstones) | — | 17 | 1 |
| [TR-175 ADEMPIERE__AD_TASKINSTANCE](../target/transformations/TR-175-adempiere__ad_taskinstance.md) | older versions of each AD_TASKINSTANCE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-176 ADEMPIERE__AD_TASK_ACCESS](../target/transformations/TR-176-adempiere__ad_task_access.md) | older versions of each AD_TASK_ID, AD_ROLE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-177 ADEMPIERE__AD_TASK_TRL](../target/transformations/TR-177-adempiere__ad_task_trl.md) | older versions of each AD_TASK_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-178 ADEMPIERE__AD_TOOLBARBUTTON](../target/transformations/TR-178-adempiere__ad_toolbarbutton.md) | older versions of each AD_TOOLBARBUTTON_ID; rows deleted in the source (tombstones) | — | 19 | 1 |
| [TR-179 ADEMPIERE__AD_TOOLBARBUTTONRESTRICT](../target/transformations/TR-179-adempiere__ad_toolbarbuttonrestrict.md) | older versions of each AD_TOOLBARBUTTONRESTRICT_ID; rows deleted in the source (tombstones) | — | 16 | 1 |
| [TR-180 ADEMPIERE__AD_TREE](../target/transformations/TR-180-adempiere__ad_tree.md) | older versions of each AD_TREE_ID; rows deleted in the source (tombstones) | — | 18 | 1 |
| [TR-181 ADEMPIERE__AD_TREEBAR](../target/transformations/TR-181-adempiere__ad_treebar.md) | older versions of each AD_TREE_ID, AD_USER_ID, NODE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-182 ADEMPIERE__AD_TREENODE](../target/transformations/TR-182-adempiere__ad_treenode.md) | none | — | 11 | 0 |
| [TR-183 ADEMPIERE__AD_TREENODEBP](../target/transformations/TR-183-adempiere__ad_treenodebp.md) | older versions of each AD_TREE_ID, NODE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-184 ADEMPIERE__AD_TREENODECMC](../target/transformations/TR-184-adempiere__ad_treenodecmc.md) | older versions of each AD_TREE_ID, NODE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-185 ADEMPIERE__AD_TREENODECMM](../target/transformations/TR-185-adempiere__ad_treenodecmm.md) | older versions of each AD_TREE_ID, NODE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-186 ADEMPIERE__AD_TREENODECMS](../target/transformations/TR-186-adempiere__ad_treenodecms.md) | older versions of each AD_TREE_ID, NODE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-187 ADEMPIERE__AD_TREENODECMT](../target/transformations/TR-187-adempiere__ad_treenodecmt.md) | older versions of each AD_TREE_ID, NODE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-188 ADEMPIERE__AD_TREENODEMM](../target/transformations/TR-188-adempiere__ad_treenodemm.md) | none | — | 11 | 0 |
| [TR-189 ADEMPIERE__AD_TREENODEPR](../target/transformations/TR-189-adempiere__ad_treenodepr.md) | older versions of each AD_TREE_ID, NODE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-190 ADEMPIERE__AD_TREENODEU1](../target/transformations/TR-190-adempiere__ad_treenodeu1.md) | older versions of each AD_TREE_ID, NODE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-191 ADEMPIERE__AD_TREENODEU2](../target/transformations/TR-191-adempiere__ad_treenodeu2.md) | older versions of each AD_TREE_ID, NODE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-192 ADEMPIERE__AD_TREENODEU3](../target/transformations/TR-192-adempiere__ad_treenodeu3.md) | older versions of each AD_TREE_ID, NODE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-193 ADEMPIERE__AD_TREENODEU4](../target/transformations/TR-193-adempiere__ad_treenodeu4.md) | older versions of each AD_TREE_ID, NODE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-194 ADEMPIERE__AD_TREE_FAVORITE](../target/transformations/TR-194-adempiere__ad_tree_favorite.md) | older versions of each AD_TREE_FAVORITE_ID; rows deleted in the source (tombstones) | — | 8 | 0 |
| [TR-195 ADEMPIERE__AD_TREE_FAVORITE_NODE](../target/transformations/TR-195-adempiere__ad_tree_favorite_node.md) | none | — | 17 | 0 |
| [TR-196 ADEMPIERE__AD_USER](../target/transformations/TR-196-adempiere__ad_user.md) | none | — | 38 | 4 |
| [TR-197 ADEMPIERE__AD_USERBPACCESS](../target/transformations/TR-197-adempiere__ad_userbpaccess.md) | older versions of each AD_USERBPACCESS_ID; rows deleted in the source (tombstones) | — | 13 | 2 |
| [TR-198 ADEMPIERE__AD_USERDEF_FIELD](../target/transformations/TR-198-adempiere__ad_userdef_field.md) | older versions of each AD_USERDEF_FIELD_ID; rows deleted in the source (tombstones) | — | 26 | 5 |
| [TR-199 ADEMPIERE__AD_USERDEF_INFO](../target/transformations/TR-199-adempiere__ad_userdef_info.md) | older versions of each AD_USERDEF_INFO_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-200 ADEMPIERE__AD_USERDEF_INFO_COLUMN](../target/transformations/TR-200-adempiere__ad_userdef_info_column.md) | older versions of each AD_USERDEF_INFO_COLUMN_ID; rows deleted in the source (tombstones) | — | 17 | 7 |
| [TR-201 ADEMPIERE__AD_USERDEF_INFO_RELATED](../target/transformations/TR-201-adempiere__ad_userdef_info_related.md) | older versions of each AD_USERDEF_INFO_RELATED_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-202 ADEMPIERE__AD_USERDEF_PROC](../target/transformations/TR-202-adempiere__ad_userdef_proc.md) | older versions of each AD_USERDEF_PROC_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-203 ADEMPIERE__AD_USERDEF_PROC_PARAMETER](../target/transformations/TR-203-adempiere__ad_userdef_proc_parameter.md) | older versions of each AD_USERDEF_PROC_PARAMETER_ID; rows deleted in the source (tombstones) | — | 17 | 1 |
| [TR-204 ADEMPIERE__AD_USERDEF_TAB](../target/transformations/TR-204-adempiere__ad_userdef_tab.md) | older versions of each AD_USERDEF_TAB_ID; rows deleted in the source (tombstones) | — | 15 | 3 |
| [TR-205 ADEMPIERE__AD_USERDEF_THEME](../target/transformations/TR-205-adempiere__ad_userdef_theme.md) | older versions of each AD_USERDEF_THEME_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-206 ADEMPIERE__AD_USERDEF_THEME_DETAIL](../target/transformations/TR-206-adempiere__ad_userdef_theme_detail.md) | older versions of each AD_USERDEF_THEME_DETAIL_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-207 ADEMPIERE__AD_USERDEF_WIN](../target/transformations/TR-207-adempiere__ad_userdef_win.md) | older versions of each AD_USERDEF_WIN_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-208 ADEMPIERE__AD_USERMAIL](../target/transformations/TR-208-adempiere__ad_usermail.md) | older versions of each AD_USERMAIL_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-209 ADEMPIERE__AD_USERPREFERENCE](../target/transformations/TR-209-adempiere__ad_userpreference.md) | older versions of each AD_USERPREFERENCE_ID; rows deleted in the source (tombstones) | — | 18 | 1 |
| [TR-210 ADEMPIERE__AD_USERQUERY](../target/transformations/TR-210-adempiere__ad_userquery.md) | older versions of each AD_USERQUERY_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-211 ADEMPIERE__AD_USER_ORGACCESS](../target/transformations/TR-211-adempiere__ad_user_orgaccess.md) | older versions of each AD_USER_ID, AD_ORG_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-212 ADEMPIERE__AD_USER_ROLES](../target/transformations/TR-212-adempiere__ad_user_roles.md) | none | — | 14 | 0 |
| [TR-213 ADEMPIERE__AD_USER_SUBSTITUTE](../target/transformations/TR-213-adempiere__ad_user_substitute.md) | older versions of each AD_USER_SUBSTITUTE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-214 ADEMPIERE__AD_VAL_RULE](../target/transformations/TR-214-adempiere__ad_val_rule.md) | older versions of each AD_VAL_RULE_ID; rows deleted in the source (tombstones) | — | 14 | 1 |
| [TR-215 ADEMPIERE__AD_VERIFYMIGRATION](../target/transformations/TR-215-adempiere__ad_verifymigration.md) | older versions of each AD_VERIFYMIGRATION_ID; rows deleted in the source (tombstones) | — | 19 | 1 |
| [TR-216 ADEMPIERE__AD_VIEWCOLUMN](../target/transformations/TR-216-adempiere__ad_viewcolumn.md) | older versions of each AD_VIEWCOLUMN_ID; rows deleted in the source (tombstones) | — | 14 | 1 |
| [TR-217 ADEMPIERE__AD_VIEWCOMPONENT](../target/transformations/TR-217-adempiere__ad_viewcomponent.md) | older versions of each AD_VIEWCOMPONENT_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-218 ADEMPIERE__AD_WF_ACTIVITY](../target/transformations/TR-218-adempiere__ad_wf_activity.md) | older versions of each AD_WF_ACTIVITY_ID; rows deleted in the source (tombstones) | — | 23 | 1 |
| [TR-219 ADEMPIERE__AD_WF_ACTIVITYAPPROVER](../target/transformations/TR-219-adempiere__ad_wf_activityapprover.md) | older versions of each AD_WF_ACTIVITYAPPROVER_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-220 ADEMPIERE__AD_WF_ACTIVITYRESULT](../target/transformations/TR-220-adempiere__ad_wf_activityresult.md) | older versions of each AD_WF_ACTIVITYRESULT_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-221 ADEMPIERE__AD_WF_BLOCK](../target/transformations/TR-221-adempiere__ad_wf_block.md) | older versions of each AD_WF_BLOCK_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-222 ADEMPIERE__AD_WF_EVENTAUDIT](../target/transformations/TR-222-adempiere__ad_wf_eventaudit.md) | older versions of each AD_WF_EVENTAUDIT_ID; rows deleted in the source (tombstones) | — | 22 | 2 |
| [TR-223 ADEMPIERE__AD_WF_NEXTCONDITION](../target/transformations/TR-223-adempiere__ad_wf_nextcondition.md) | none | — | 18 | 2 |
| [TR-224 ADEMPIERE__AD_WF_NODE](../target/transformations/TR-224-adempiere__ad_wf_node.md) | none | — | 42 | 9 |
| [TR-225 ADEMPIERE__AD_WF_NODENEXT](../target/transformations/TR-225-adempiere__ad_wf_nodenext.md) | none | — | 19 | 0 |
| [TR-226 ADEMPIERE__AD_WF_NODE_PARA](../target/transformations/TR-226-adempiere__ad_wf_node_para.md) | none | — | 14 | 0 |
| [TR-227 ADEMPIERE__AD_WF_NODE_TRL](../target/transformations/TR-227-adempiere__ad_wf_node_trl.md) | none | — | 14 | 0 |
| [TR-228 ADEMPIERE__AD_WF_PROCESS](../target/transformations/TR-228-adempiere__ad_wf_process.md) | older versions of each AD_WF_PROCESS_ID; rows deleted in the source (tombstones) | — | 23 | 1 |
| [TR-229 ADEMPIERE__AD_WF_PROCESSDATA](../target/transformations/TR-229-adempiere__ad_wf_processdata.md) | older versions of each AD_WF_PROCESSDATA_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-230 ADEMPIERE__AD_WF_RESPONSIBLE](../target/transformations/TR-230-adempiere__ad_wf_responsible.md) | older versions of each AD_WF_RESPONSIBLE_ID; rows deleted in the source (tombstones) | — | 16 | 1 |
| [TR-231 ADEMPIERE__AD_WINDOW](../target/transformations/TR-231-adempiere__ad_window.md) | older versions of each AD_WINDOW_ID; rows deleted in the source (tombstones) | — | 19 | 1 |
| [TR-232 ADEMPIERE__AD_WINDOW_ACCESS](../target/transformations/TR-232-adempiere__ad_window_access.md) | none | — | 15 | 0 |
| [TR-233 ADEMPIERE__AD_WINDOW_TRL](../target/transformations/TR-233-adempiere__ad_window_trl.md) | none | — | 14 | 0 |
| [TR-234 ADEMPIERE__AD_WIZARDPROCESS](../target/transformations/TR-234-adempiere__ad_wizardprocess.md) | older versions of each AD_WIZARDPROCESS_ID; rows deleted in the source (tombstones) | — | 12 | 1 |
| [TR-235 ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION](../target/transformations/TR-235-adempiere__ad_wlistbox_customization.md) | older versions of each AD_WLISTBOX_CUSTOMIZATION_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-236 ADEMPIERE__AD_WORKBENCH](../target/transformations/TR-236-adempiere__ad_workbench.md) | older versions of each AD_WORKBENCH_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-237 ADEMPIERE__AD_WORKBENCHWINDOW](../target/transformations/TR-237-adempiere__ad_workbenchwindow.md) | older versions of each AD_WORKBENCHWINDOW_ID; rows deleted in the source (tombstones) | — | 19 | 0 |
| [TR-238 ADEMPIERE__AD_WORKBENCH_TRL](../target/transformations/TR-238-adempiere__ad_workbench_trl.md) | older versions of each AD_WORKBENCH_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-239 ADEMPIERE__AD_WORKFLOW](../target/transformations/TR-239-adempiere__ad_workflow.md) | none | — | 33 | 5 |
| [TR-240 ADEMPIERE__AD_WORKFLOWPROCESSOR](../target/transformations/TR-240-adempiere__ad_workflowprocessor.md) | older versions of each AD_WORKFLOWPROCESSOR_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-241 ADEMPIERE__AD_WORKFLOW_ACCESS](../target/transformations/TR-241-adempiere__ad_workflow_access.md) | none | — | 15 | 0 |
| [TR-242 ADEMPIERE__AD_WORKFLOW_TRL](../target/transformations/TR-242-adempiere__ad_workflow_trl.md) | older versions of each AD_WORKFLOW_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-243 ADEMPIERE__AD_ZOOMCONDITION](../target/transformations/TR-243-adempiere__ad_zoomcondition.md) | older versions of each AD_ZOOMCONDITION_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-244 ADEMPIERE__ASP_CLIENTEXCEPTION](../target/transformations/TR-244-adempiere__asp_clientexception.md) | older versions of each ASP_CLIENTEXCEPTION_ID; rows deleted in the source (tombstones) | — | 19 | 1 |
| [TR-245 ADEMPIERE__ASP_CLIENTLEVEL](../target/transformations/TR-245-adempiere__asp_clientlevel.md) | older versions of each ASP_CLIENTLEVEL_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-246 ADEMPIERE__ASP_FIELD](../target/transformations/TR-246-adempiere__asp_field.md) | older versions of each ASP_FIELD_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-247 ADEMPIERE__ASP_FORM](../target/transformations/TR-247-adempiere__asp_form.md) | older versions of each ASP_FORM_ID; rows deleted in the source (tombstones) | — | 14 | 1 |
| [TR-248 ADEMPIERE__ASP_LEVEL](../target/transformations/TR-248-adempiere__asp_level.md) | older versions of each ASP_LEVEL_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-249 ADEMPIERE__ASP_MODULE](../target/transformations/TR-249-adempiere__asp_module.md) | older versions of each ASP_MODULE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-250 ADEMPIERE__ASP_PROCESS](../target/transformations/TR-250-adempiere__asp_process.md) | older versions of each ASP_PROCESS_ID; rows deleted in the source (tombstones) | — | 14 | 1 |
| [TR-251 ADEMPIERE__ASP_PROCESS_PARA](../target/transformations/TR-251-adempiere__asp_process_para.md) | older versions of each ASP_PROCESS_PARA_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-252 ADEMPIERE__ASP_REF_LIST](../target/transformations/TR-252-adempiere__asp_ref_list.md) | older versions of each ASP_REF_LIST_ID; rows deleted in the source (tombstones) | — | 14 | 1 |
| [TR-253 ADEMPIERE__ASP_TAB](../target/transformations/TR-253-adempiere__asp_tab.md) | older versions of each ASP_TAB_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-254 ADEMPIERE__ASP_TASK](../target/transformations/TR-254-adempiere__asp_task.md) | older versions of each ASP_TASK_ID; rows deleted in the source (tombstones) | — | 14 | 1 |
| [TR-255 ADEMPIERE__ASP_WINDOW](../target/transformations/TR-255-adempiere__asp_window.md) | older versions of each ASP_WINDOW_ID; rows deleted in the source (tombstones) | — | 14 | 1 |
| [TR-256 ADEMPIERE__ASP_WORKFLOW](../target/transformations/TR-256-adempiere__asp_workflow.md) | older versions of each ASP_WORKFLOW_ID; rows deleted in the source (tombstones) | — | 14 | 1 |
| [TR-257 ADEMPIERE__A_ASSET](../target/transformations/TR-257-adempiere__a_asset.md) | older versions of each A_ASSET_ID; rows deleted in the source (tombstones) | — | 38 | 2 |
| [TR-258 ADEMPIERE__A_ASSET_ACCT](../target/transformations/TR-258-adempiere__a_asset_acct.md) | older versions of each A_ASSET_ACCT_ID; rows deleted in the source (tombstones) | — | 43 | 3 |
| [TR-259 ADEMPIERE__A_ASSET_ADDITION](../target/transformations/TR-259-adempiere__a_asset_addition.md) | older versions of each A_ASSET_ADDITION_ID; rows deleted in the source (tombstones) | — | 44 | 5 |
| [TR-260 ADEMPIERE__A_ASSET_CHANGE](../target/transformations/TR-260-adempiere__a_asset_change.md) | older versions of each A_ASSET_CHANGE_ID; rows deleted in the source (tombstones) | — | 29 | 4 |
| [TR-261 ADEMPIERE__A_ASSET_CHANGE_AMT](../target/transformations/TR-261-adempiere__a_asset_change_amt.md) | older versions of each A_ASSET_CHANGE_ID, C_ACCTSCHEMA_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-262 ADEMPIERE__A_ASSET_CLASS](../target/transformations/TR-262-adempiere__a_asset_class.md) | older versions of each A_ASSET_CLASS_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-263 ADEMPIERE__A_ASSET_DELIVERY](../target/transformations/TR-263-adempiere__a_asset_delivery.md) | older versions of each A_ASSET_DELIVERY_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-264 ADEMPIERE__A_ASSET_DISPOSED](../target/transformations/TR-264-adempiere__a_asset_disposed.md) | older versions of each A_ASSET_DISPOSED_ID; rows deleted in the source (tombstones) | — | 31 | 7 |
| [TR-265 ADEMPIERE__A_ASSET_GROUP](../target/transformations/TR-265-adempiere__a_asset_group.md) | older versions of each A_ASSET_GROUP_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-266 ADEMPIERE__A_ASSET_GROUP_ACCT](../target/transformations/TR-266-adempiere__a_asset_group_acct.md) | older versions of each A_ASSET_GROUP_ACCT_ID; rows deleted in the source (tombstones) | — | 37 | 3 |
| [TR-267 ADEMPIERE__A_ASSET_GROUP_TRL](../target/transformations/TR-267-adempiere__a_asset_group_trl.md) | older versions of each A_ASSET_GROUP_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-268 ADEMPIERE__A_ASSET_INFO_FIN](../target/transformations/TR-268-adempiere__a_asset_info_fin.md) | older versions of each A_ASSET_INFO_FIN_ID; rows deleted in the source (tombstones) | — | 12 | 2 |
| [TR-269 ADEMPIERE__A_ASSET_INFO_INS](../target/transformations/TR-269-adempiere__a_asset_info_ins.md) | older versions of each A_ASSET_INFO_INS_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-270 ADEMPIERE__A_ASSET_INFO_LIC](../target/transformations/TR-270-adempiere__a_asset_info_lic.md) | older versions of each A_ASSET_INFO_LIC_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-271 ADEMPIERE__A_ASSET_INFO_OTH](../target/transformations/TR-271-adempiere__a_asset_info_oth.md) | older versions of each AD_CLIENT_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-272 ADEMPIERE__A_ASSET_INFO_TAX](../target/transformations/TR-272-adempiere__a_asset_info_tax.md) | older versions of each A_ASSET_INFO_TAX_ID; rows deleted in the source (tombstones) | — | 10 | 1 |
| [TR-273 ADEMPIERE__A_ASSET_PRODUCT](../target/transformations/TR-273-adempiere__a_asset_product.md) | older versions of each A_ASSET_PRODUCT_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-274 ADEMPIERE__A_ASSET_RETIREMENT](../target/transformations/TR-274-adempiere__a_asset_retirement.md) | older versions of each A_ASSET_RETIREMENT_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-275 ADEMPIERE__A_ASSET_REVAL](../target/transformations/TR-275-adempiere__a_asset_reval.md) | older versions of each A_ASSET_REVAL_ID; rows deleted in the source (tombstones) | — | 19 | 3 |
| [TR-276 ADEMPIERE__A_ASSET_REVAL_ENTRY](../target/transformations/TR-276-adempiere__a_asset_reval_entry.md) | older versions of each A_ASSET_REVAL_ENTRY_ID; rows deleted in the source (tombstones) | — | 25 | 5 |
| [TR-277 ADEMPIERE__A_ASSET_REVAL_INDEX](../target/transformations/TR-277-adempiere__a_asset_reval_index.md) | older versions of each A_ASSET_REVAL_INDEX_ID; rows deleted in the source (tombstones) | — | 13 | 2 |
| [TR-278 ADEMPIERE__A_ASSET_SPLIT](../target/transformations/TR-278-adempiere__a_asset_split.md) | older versions of each A_ASSET_SPLIT_ID; rows deleted in the source (tombstones) | — | 22 | 2 |
| [TR-279 ADEMPIERE__A_ASSET_SPREAD](../target/transformations/TR-279-adempiere__a_asset_spread.md) | older versions of each A_ASSET_SPREAD_ID; rows deleted in the source (tombstones) | — | 23 | 0 |
| [TR-280 ADEMPIERE__A_ASSET_TRANSFER](../target/transformations/TR-280-adempiere__a_asset_transfer.md) | older versions of each A_ASSET_TRANSFER_ID; rows deleted in the source (tombstones) | — | 41 | 4 |
| [TR-281 ADEMPIERE__A_ASSET_TYPE](../target/transformations/TR-281-adempiere__a_asset_type.md) | older versions of each A_ASSET_TYPE_ID; rows deleted in the source (tombstones) | — | 14 | 3 |
| [TR-282 ADEMPIERE__A_ASSET_USE](../target/transformations/TR-282-adempiere__a_asset_use.md) | older versions of each A_ASSET_USE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-283 ADEMPIERE__A_DEPRECIATION](../target/transformations/TR-283-adempiere__a_depreciation.md) | older versions of each A_DEPRECIATION_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-284 ADEMPIERE__A_DEPRECIATION_BUILD](../target/transformations/TR-284-adempiere__a_depreciation_build.md) | older versions of each A_DEPRECIATION_BUILD_ID; rows deleted in the source (tombstones) | — | 7 | 1 |
| [TR-285 ADEMPIERE__A_DEPRECIATION_CONVENTION](../target/transformations/TR-285-adempiere__a_depreciation_convention.md) | older versions of each A_DEPRECIATION_CONVENTION_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-286 ADEMPIERE__A_DEPRECIATION_ENTRY](../target/transformations/TR-286-adempiere__a_depreciation_entry.md) | older versions of each A_DEPRECIATION_ENTRY_ID; rows deleted in the source (tombstones) | — | 28 | 4 |
| [TR-287 ADEMPIERE__A_DEPRECIATION_EXP](../target/transformations/TR-287-adempiere__a_depreciation_exp.md) | none | — | 28 | 2 |
| [TR-288 ADEMPIERE__A_DEPRECIATION_FORECAST](../target/transformations/TR-288-adempiere__a_depreciation_forecast.md) | older versions of each A_DEPRECIATION_FORECAST_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-289 ADEMPIERE__A_DEPRECIATION_METHOD](../target/transformations/TR-289-adempiere__a_depreciation_method.md) | older versions of each A_DEPRECIATION_METHOD_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-290 ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL](../target/transformations/TR-290-adempiere__a_depreciation_table_detail.md) | older versions of each A_DEPRECIATION_TABLE_DETAIL_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-291 ADEMPIERE__A_DEPRECIATION_TABLE_HEADER](../target/transformations/TR-291-adempiere__a_depreciation_table_header.md) | older versions of each A_DEPRECIATION_TABLE_HEADER_ID; rows deleted in the source (tombstones) | — | 14 | 2 |
| [TR-292 ADEMPIERE__A_DEPRECIATION_WORKFILE](../target/transformations/TR-292-adempiere__a_depreciation_workfile.md) | none | — | 30 | 2 |
| [TR-293 ADEMPIERE__A_FUNDINGMODE](../target/transformations/TR-293-adempiere__a_fundingmode.md) | older versions of each A_FUNDINGMODE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-294 ADEMPIERE__A_FUNDINGMODE_ACCT](../target/transformations/TR-294-adempiere__a_fundingmode_acct.md) | none | — | 13 | 0 |
| [TR-295 ADEMPIERE__A_REGISTRATION](../target/transformations/TR-295-adempiere__a_registration.md) | older versions of each A_REGISTRATION_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-296 ADEMPIERE__A_REGISTRATIONATTRIBUTE](../target/transformations/TR-296-adempiere__a_registrationattribute.md) | older versions of each A_REGISTRATIONATTRIBUTE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-297 ADEMPIERE__A_REGISTRATIONPRODUCT](../target/transformations/TR-297-adempiere__a_registrationproduct.md) | older versions of each A_REGISTRATIONATTRIBUTE_ID, M_PRODUCT_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-298 ADEMPIERE__A_REGISTRATIONVALUE](../target/transformations/TR-298-adempiere__a_registrationvalue.md) | older versions of each A_REGISTRATION_ID, A_REGISTRATIONATTRIBUTE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-299 ADEMPIERE__B_BID](../target/transformations/TR-299-adempiere__b_bid.md) | older versions of each B_BID_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-300 ADEMPIERE__B_BIDCOMMENT](../target/transformations/TR-300-adempiere__b_bidcomment.md) | older versions of each B_TOPIC_ID, B_BIDCOMMENT_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-301 ADEMPIERE__B_BUYER](../target/transformations/TR-301-adempiere__b_buyer.md) | older versions of each AD_USER_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-302 ADEMPIERE__B_BUYERFUNDS](../target/transformations/TR-302-adempiere__b_buyerfunds.md) | older versions of each B_BUYERFUNDS_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-303 ADEMPIERE__B_OFFER](../target/transformations/TR-303-adempiere__b_offer.md) | older versions of each B_OFFER_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-304 ADEMPIERE__B_SELLER](../target/transformations/TR-304-adempiere__b_seller.md) | older versions of each AD_USER_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-305 ADEMPIERE__B_SELLERFUNDS](../target/transformations/TR-305-adempiere__b_sellerfunds.md) | older versions of each B_SELLERFUNDS_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-306 ADEMPIERE__B_TOPIC](../target/transformations/TR-306-adempiere__b_topic.md) | older versions of each B_TOPIC_ID; rows deleted in the source (tombstones) | — | 20 | 0 |
| [TR-307 ADEMPIERE__B_TOPICCATEGORY](../target/transformations/TR-307-adempiere__b_topiccategory.md) | older versions of each B_TOPICCATEGORY_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-308 ADEMPIERE__B_TOPICTYPE](../target/transformations/TR-308-adempiere__b_topictype.md) | older versions of each B_TOPICTYPE_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-309 ADEMPIERE__CM_ACCESSCONTAINER](../target/transformations/TR-309-adempiere__cm_accesscontainer.md) | older versions of each CM_ACCESSPROFILE_ID, CM_CONTAINER_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-310 ADEMPIERE__CM_ACCESSLISTBPGROUP](../target/transformations/TR-310-adempiere__cm_accesslistbpgroup.md) | older versions of each CM_ACCESSPROFILE_ID, C_BP_GROUP_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-311 ADEMPIERE__CM_ACCESSLISTROLE](../target/transformations/TR-311-adempiere__cm_accesslistrole.md) | older versions of each CM_ACCESSPROFILE_ID, AD_ROLE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-312 ADEMPIERE__CM_ACCESSMEDIA](../target/transformations/TR-312-adempiere__cm_accessmedia.md) | older versions of each CM_MEDIA_ID, CM_ACCESSPROFILE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-313 ADEMPIERE__CM_ACCESSNEWSCHANNEL](../target/transformations/TR-313-adempiere__cm_accessnewschannel.md) | older versions of each CM_ACCESSPROFILE_ID, CM_NEWSCHANNEL_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-314 ADEMPIERE__CM_ACCESSPROFILE](../target/transformations/TR-314-adempiere__cm_accessprofile.md) | older versions of each CM_ACCESSPROFILE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-315 ADEMPIERE__CM_ACCESSSTAGE](../target/transformations/TR-315-adempiere__cm_accessstage.md) | older versions of each CM_ACCESSPROFILE_ID, CM_CSTAGE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-316 ADEMPIERE__CM_AD](../target/transformations/TR-316-adempiere__cm_ad.md) | older versions of each CM_AD_ID; rows deleted in the source (tombstones) | — | 23 | 0 |
| [TR-317 ADEMPIERE__CM_AD_CAT](../target/transformations/TR-317-adempiere__cm_ad_cat.md) | older versions of each CM_AD_CAT_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-318 ADEMPIERE__CM_BROADCASTSERVER](../target/transformations/TR-318-adempiere__cm_broadcastserver.md) | older versions of each CM_BROADCASTSERVER_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-319 ADEMPIERE__CM_CHAT](../target/transformations/TR-319-adempiere__cm_chat.md) | older versions of each CM_CHAT_ID; rows deleted in the source (tombstones) | — | 14 | 2 |
| [TR-320 ADEMPIERE__CM_CHATENTRY](../target/transformations/TR-320-adempiere__cm_chatentry.md) | older versions of each CM_CHATENTRY_ID; rows deleted in the source (tombstones) | — | 16 | 3 |
| [TR-321 ADEMPIERE__CM_CHATTYPE](../target/transformations/TR-321-adempiere__cm_chattype.md) | older versions of each CM_CHATTYPE_ID; rows deleted in the source (tombstones) | — | 12 | 1 |
| [TR-322 ADEMPIERE__CM_CHATTYPEUPDATE](../target/transformations/TR-322-adempiere__cm_chattypeupdate.md) | older versions of each CM_CHATTYPE_ID, AD_USER_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-323 ADEMPIERE__CM_CHATUPDATE](../target/transformations/TR-323-adempiere__cm_chatupdate.md) | older versions of each CM_CHAT_ID, AD_USER_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-324 ADEMPIERE__CM_CONTAINER](../target/transformations/TR-324-adempiere__cm_container.md) | older versions of each CM_CONTAINER_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-325 ADEMPIERE__CM_CONTAINERTTABLE](../target/transformations/TR-325-adempiere__cm_containerttable.md) | older versions of each CM_CONTAINERTTABLE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-326 ADEMPIERE__CM_CONTAINER_ELEMENT](../target/transformations/TR-326-adempiere__cm_container_element.md) | older versions of each CM_CONTAINER_ELEMENT_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-327 ADEMPIERE__CM_CONTAINER_ELEMENT_TRL](../target/transformations/TR-327-adempiere__cm_container_element_trl.md) | older versions of each CM_CONTAINER_ELEMENT_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-328 ADEMPIERE__CM_CONTAINER_TRL](../target/transformations/TR-328-adempiere__cm_container_trl.md) | older versions of each CM_CONTAINER_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-329 ADEMPIERE__CM_CONTAINER_URL](../target/transformations/TR-329-adempiere__cm_container_url.md) | older versions of each CM_CONTAINER_URL_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-330 ADEMPIERE__CM_CSTAGE](../target/transformations/TR-330-adempiere__cm_cstage.md) | older versions of each CM_CSTAGE_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-331 ADEMPIERE__CM_CSTAGETTABLE](../target/transformations/TR-331-adempiere__cm_cstagettable.md) | older versions of each CM_CSTAGETTABLE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-332 ADEMPIERE__CM_CSTAGE_ELEMENT](../target/transformations/TR-332-adempiere__cm_cstage_element.md) | older versions of each CM_CSTAGE_ELEMENT_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-333 ADEMPIERE__CM_CSTAGE_ELEMENT_TRL](../target/transformations/TR-333-adempiere__cm_cstage_element_trl.md) | older versions of each CM_CSTAGE_ELEMENT_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-334 ADEMPIERE__CM_CSTAGE_TRL](../target/transformations/TR-334-adempiere__cm_cstage_trl.md) | older versions of each CM_CSTAGE_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-335 ADEMPIERE__CM_MEDIA](../target/transformations/TR-335-adempiere__cm_media.md) | older versions of each CM_MEDIA_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-336 ADEMPIERE__CM_MEDIADEPLOY](../target/transformations/TR-336-adempiere__cm_mediadeploy.md) | older versions of each CM_MEDIADEPLOY_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-337 ADEMPIERE__CM_MEDIA_SERVER](../target/transformations/TR-337-adempiere__cm_media_server.md) | older versions of each CM_MEDIA_SERVER_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-338 ADEMPIERE__CM_NEWSCHANNEL](../target/transformations/TR-338-adempiere__cm_newschannel.md) | older versions of each CM_NEWSCHANNEL_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-339 ADEMPIERE__CM_NEWSITEM](../target/transformations/TR-339-adempiere__cm_newsitem.md) | older versions of each CM_NEWSITEM_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-340 ADEMPIERE__CM_TEMPLATE](../target/transformations/TR-340-adempiere__cm_template.md) | older versions of each CM_TEMPLATE_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-341 ADEMPIERE__CM_TEMPLATETABLE](../target/transformations/TR-341-adempiere__cm_templatetable.md) | older versions of each CM_TEMPLATETABLE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-342 ADEMPIERE__CM_TEMPLATE_AD_CAT](../target/transformations/TR-342-adempiere__cm_template_ad_cat.md) | older versions of each CM_AD_CAT_ID, CM_TEMPLATE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-343 ADEMPIERE__CM_WEBPROJECT](../target/transformations/TR-343-adempiere__cm_webproject.md) | older versions of each CM_WEBPROJECT_ID; rows deleted in the source (tombstones) | — | 23 | 0 |
| [TR-344 ADEMPIERE__CM_WEBPROJECT_DOMAIN](../target/transformations/TR-344-adempiere__cm_webproject_domain.md) | older versions of each CM_WEBPROJECT_DOMAIN_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-345 ADEMPIERE__CM_WIKITOKEN](../target/transformations/TR-345-adempiere__cm_wikitoken.md) | older versions of each CM_WIKITOKEN_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-346 ADEMPIERE__CREATE_JAVA_LOB_TABLE_7c31827c](../target/transformations/TR-346-adempiere__create_java_lob_table_7c31827c.md) | none | — | 0 | 0 |
| [TR-347 ADEMPIERE__C_1099BOX](../target/transformations/TR-347-adempiere__c_1099box.md) | older versions of each C_1099BOX_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-348 ADEMPIERE__C_ACCTPROCESSOR](../target/transformations/TR-348-adempiere__c_acctprocessor.md) | older versions of each C_ACCTPROCESSOR_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-349 ADEMPIERE__C_ACCTSCHEMA](../target/transformations/TR-349-adempiere__c_acctschema.md) | none | — | 31 | 5 |
| [TR-350 ADEMPIERE__C_ACCTSCHEMA_DEFAULT](../target/transformations/TR-350-adempiere__c_acctschema_default.md) | older versions of each C_ACCTSCHEMA_ID; rows deleted in the source (tombstones) | — | 119 | 0 |
| [TR-351 ADEMPIERE__C_ACCTSCHEMA_ELEMENT](../target/transformations/TR-351-adempiere__c_acctschema_element.md) | none | — | 29 | 1 |
| [TR-352 ADEMPIERE__C_ACCTSCHEMA_GL](../target/transformations/TR-352-adempiere__c_acctschema_gl.md) | older versions of each C_ACCTSCHEMA_ID; rows deleted in the source (tombstones) | — | 28 | 0 |
| [TR-353 ADEMPIERE__C_ACTIVITY](../target/transformations/TR-353-adempiere__c_activity.md) | older versions of each C_ACTIVITY_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-354 ADEMPIERE__C_ACTIVITY_TRL](../target/transformations/TR-354-adempiere__c_activity_trl.md) | older versions of each AD_LANGUAGE, C_ACTIVITY_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-355 ADEMPIERE__C_ADDRESSTRANSACTION](../target/transformations/TR-355-adempiere__c_addresstransaction.md) | older versions of each C_ADDRESSTRANSACTION_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-356 ADEMPIERE__C_ADDRESSVALIDATION](../target/transformations/TR-356-adempiere__c_addressvalidation.md) | older versions of each C_ADDRESSVALIDATION_ID; rows deleted in the source (tombstones) | — | 19 | 0 |
| [TR-357 ADEMPIERE__C_ADDRESSVALIDATIONCFG](../target/transformations/TR-357-adempiere__c_addressvalidationcfg.md) | older versions of each C_ADDRESSVALIDATIONCFG_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-358 ADEMPIERE__C_ALLOCATIONHDR](../target/transformations/TR-358-adempiere__c_allocationhdr.md) | none | — | 23 | 2 |
| [TR-359 ADEMPIERE__C_ALLOCATIONLINE](../target/transformations/TR-359-adempiere__c_allocationline.md) | older versions of each C_ALLOCATIONLINE_ID; rows deleted in the source (tombstones) | — | 21 | 0 |
| [TR-360 ADEMPIERE__C_BANK](../target/transformations/TR-360-adempiere__c_bank.md) | older versions of each C_BANK_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-361 ADEMPIERE__C_BANKACCOUNT](../target/transformations/TR-361-adempiere__c_bankaccount.md) | older versions of each C_BANKACCOUNT_ID; rows deleted in the source (tombstones) | — | 20 | 1 |
| [TR-362 ADEMPIERE__C_BANKACCOUNTDOC](../target/transformations/TR-362-adempiere__c_bankaccountdoc.md) | none | — | 15 | 1 |
| [TR-363 ADEMPIERE__C_BANKACCOUNT_ACCT](../target/transformations/TR-363-adempiere__c_bankaccount_acct.md) | none | — | 30 | 0 |
| [TR-364 ADEMPIERE__C_BANKACCOUNT_PROCESSOR](../target/transformations/TR-364-adempiere__c_bankaccount_processor.md) | older versions of each C_BANKACCOUNT_ID, C_PAYMENTPROCESSOR_ID; rows deleted in the source (tombstones) | — | 26 | 0 |
| [TR-365 ADEMPIERE__C_BANKSTATEMENT](../target/transformations/TR-365-adempiere__c_bankstatement.md) | none | — | 24 | 2 |
| [TR-366 ADEMPIERE__C_BANKSTATEMENTLINE](../target/transformations/TR-366-adempiere__c_bankstatementline.md) | none | — | 29 | 0 |
| [TR-367 ADEMPIERE__C_BANKSTATEMENTLOADER](../target/transformations/TR-367-adempiere__c_bankstatementloader.md) | older versions of each C_BANKSTATEMENTLOADER_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-368 ADEMPIERE__C_BANKSTATEMENTMATCHER](../target/transformations/TR-368-adempiere__c_bankstatementmatcher.md) | older versions of each C_BANKSTATEMENTMATCHER_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-369 ADEMPIERE__C_BANKTRANSFER](../target/transformations/TR-369-adempiere__c_banktransfer.md) | older versions of each C_BANKTRANSFER_ID; rows deleted in the source (tombstones) | — | 42 | 4 |
| [TR-370 ADEMPIERE__C_BPARTNER](../target/transformations/TR-370-adempiere__c_bpartner.md) | older versions of each C_BPARTNER_ID; rows deleted in the source (tombstones) | — | 42 | 7 |
| [TR-371 ADEMPIERE__C_BPARTNER_LOCATION](../target/transformations/TR-371-adempiere__c_bpartner_location.md) | older versions of each C_BPARTNER_LOCATION_ID; rows deleted in the source (tombstones) | — | 21 | 0 |
| [TR-372 ADEMPIERE__C_BPARTNER_PRODUCT](../target/transformations/TR-372-adempiere__c_bpartner_product.md) | none | — | 15 | 0 |
| [TR-373 ADEMPIERE__C_BP_BANKACCOUNT](../target/transformations/TR-373-adempiere__c_bp_bankaccount.md) | older versions of each C_BP_BANKACCOUNT_ID; rows deleted in the source (tombstones) | — | 15 | 5 |
| [TR-374 ADEMPIERE__C_BP_CUSTOMER_ACCT](../target/transformations/TR-374-adempiere__c_bp_customer_acct.md) | none | — | 15 | 0 |
| [TR-375 ADEMPIERE__C_BP_EDI](../target/transformations/TR-375-adempiere__c_bp_edi.md) | older versions of each C_BP_EDI_ID; rows deleted in the source (tombstones) | — | 26 | 1 |
| [TR-376 ADEMPIERE__C_BP_EMPLOYEE_ACCT](../target/transformations/TR-376-adempiere__c_bp_employee_acct.md) | older versions of each C_BPARTNER_ID, C_ACCTSCHEMA_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-377 ADEMPIERE__C_BP_GROUP](../target/transformations/TR-377-adempiere__c_bp_group.md) | older versions of each C_BP_GROUP_ID; rows deleted in the source (tombstones) | — | 19 | 1 |
| [TR-378 ADEMPIERE__C_BP_GROUP_ACCT](../target/transformations/TR-378-adempiere__c_bp_group_acct.md) | none | — | 33 | 0 |
| [TR-379 ADEMPIERE__C_BP_RELATION](../target/transformations/TR-379-adempiere__c_bp_relation.md) | older versions of each C_BP_RELATION_ID; rows deleted in the source (tombstones) | — | 21 | 0 |
| [TR-380 ADEMPIERE__C_BP_SHIPPINGACCT](../target/transformations/TR-380-adempiere__c_bp_shippingacct.md) | older versions of each C_BP_SHIPPINGACCT_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-381 ADEMPIERE__C_BP_VENDOR_ACCT](../target/transformations/TR-381-adempiere__c_bp_vendor_acct.md) | none | — | 15 | 0 |
| [TR-382 ADEMPIERE__C_BP_WITHHOLDING](../target/transformations/TR-382-adempiere__c_bp_withholding.md) | none | — | 14 | 0 |
| [TR-383 ADEMPIERE__C_CALENDAR](../target/transformations/TR-383-adempiere__c_calendar.md) | older versions of each C_CALENDAR_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-384 ADEMPIERE__C_CAMPAIGN](../target/transformations/TR-384-adempiere__c_campaign.md) | older versions of each C_CAMPAIGN_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-385 ADEMPIERE__C_CAMPAIGN_TRL](../target/transformations/TR-385-adempiere__c_campaign_trl.md) | older versions of each AD_LANGUAGE, C_CAMPAIGN_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-386 ADEMPIERE__C_CASH](../target/transformations/TR-386-adempiere__c_cash.md) | none | — | 28 | 2 |
| [TR-387 ADEMPIERE__C_CASHBOOK](../target/transformations/TR-387-adempiere__c_cashbook.md) | older versions of each C_CASHBOOK_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-388 ADEMPIERE__C_CASHBOOK_ACCT](../target/transformations/TR-388-adempiere__c_cashbook_acct.md) | none | — | 17 | 0 |
| [TR-389 ADEMPIERE__C_CASHLINE](../target/transformations/TR-389-adempiere__c_cashline.md) | none | — | 20 | 1 |
| [TR-390 ADEMPIERE__C_CASHPLAN](../target/transformations/TR-390-adempiere__c_cashplan.md) | none | — | 22 | 1 |
| [TR-391 ADEMPIERE__C_CASHPLANLINE](../target/transformations/TR-391-adempiere__c_cashplanline.md) | older versions of each C_CASHPLANLINE_ID; rows deleted in the source (tombstones) | — | 26 | 0 |
| [TR-392 ADEMPIERE__C_CHANNEL](../target/transformations/TR-392-adempiere__c_channel.md) | older versions of each C_CHANNEL_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-393 ADEMPIERE__C_CHARGE](../target/transformations/TR-393-adempiere__c_charge.md) | older versions of each C_CHARGE_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-394 ADEMPIERE__C_CHARGETYPE](../target/transformations/TR-394-adempiere__c_chargetype.md) | older versions of each C_CHARGETYPE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-395 ADEMPIERE__C_CHARGETYPE_DOCTYPE](../target/transformations/TR-395-adempiere__c_chargetype_doctype.md) | older versions of each C_CHARGETYPE_ID, C_DOCTYPE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-396 ADEMPIERE__C_CHARGE_ACCT](../target/transformations/TR-396-adempiere__c_charge_acct.md) | none | — | 15 | 0 |
| [TR-397 ADEMPIERE__C_CHARGE_TRL](../target/transformations/TR-397-adempiere__c_charge_trl.md) | older versions of each AD_LANGUAGE, C_CHARGE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-398 ADEMPIERE__C_CITY](../target/transformations/TR-398-adempiere__c_city.md) | older versions of each C_CITY_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-399 ADEMPIERE__C_COMMISSION](../target/transformations/TR-399-adempiere__c_commission.md) | older versions of each C_COMMISSION_ID; rows deleted in the source (tombstones) | — | 19 | 2 |
| [TR-400 ADEMPIERE__C_COMMISSIONAMT](../target/transformations/TR-400-adempiere__c_commissionamt.md) | older versions of each C_COMMISSIONAMT_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-401 ADEMPIERE__C_COMMISSIONDETAIL](../target/transformations/TR-401-adempiere__c_commissiondetail.md) | older versions of each C_COMMISSIONDETAIL_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-402 ADEMPIERE__C_COMMISSIONLINE](../target/transformations/TR-402-adempiere__c_commissionline.md) | older versions of each C_COMMISSIONLINE_ID; rows deleted in the source (tombstones) | — | 24 | 1 |
| [TR-403 ADEMPIERE__C_COMMISSIONRUN](../target/transformations/TR-403-adempiere__c_commissionrun.md) | older versions of each C_COMMISSIONRUN_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-404 ADEMPIERE__C_CONTACTACTIVITY](../target/transformations/TR-404-adempiere__c_contactactivity.md) | older versions of each C_CONTACTACTIVITY_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-405 ADEMPIERE__C_CONVERSIONTYPE](../target/transformations/TR-405-adempiere__c_conversiontype.md) | older versions of each C_CONVERSIONTYPE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-406 ADEMPIERE__C_COUNTRY](../target/transformations/TR-406-adempiere__c_country.md) | older versions of each C_COUNTRY_ID; rows deleted in the source (tombstones) | — | 22 | 0 |
| [TR-407 ADEMPIERE__C_COUNTRYGROUP](../target/transformations/TR-407-adempiere__c_countrygroup.md) | older versions of each C_COUNTRYGROUP_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-408 ADEMPIERE__C_COUNTRYGROUPCOUNTRY](../target/transformations/TR-408-adempiere__c_countrygroupcountry.md) | older versions of each C_COUNTRYGROUPCOUNTRY_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-409 ADEMPIERE__C_COUNTRYGROUP_TRL](../target/transformations/TR-409-adempiere__c_countrygroup_trl.md) | older versions of each AD_LANGUAGE, C_COUNTRYGROUP_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-410 ADEMPIERE__C_COUNTRY_TRL](../target/transformations/TR-410-adempiere__c_country_trl.md) | older versions of each C_COUNTRY_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-411 ADEMPIERE__C_CURRENCY](../target/transformations/TR-411-adempiere__c_currency.md) | older versions of each C_CURRENCY_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-412 ADEMPIERE__C_CURRENCY_ACCT](../target/transformations/TR-412-adempiere__c_currency_acct.md) | older versions of each C_ACCTSCHEMA_ID, C_CURRENCY_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-413 ADEMPIERE__C_CURRENCY_TRL](../target/transformations/TR-413-adempiere__c_currency_trl.md) | older versions of each C_CURRENCY_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-414 ADEMPIERE__C_CYCLE](../target/transformations/TR-414-adempiere__c_cycle.md) | older versions of each C_CYCLE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-415 ADEMPIERE__C_CYCLEPHASE](../target/transformations/TR-415-adempiere__c_cyclephase.md) | older versions of each C_CYCLESTEP_ID, C_PHASE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-416 ADEMPIERE__C_CYCLESTEP](../target/transformations/TR-416-adempiere__c_cyclestep.md) | older versions of each C_CYCLESTEP_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-417 ADEMPIERE__C_DEPOSITBATCH](../target/transformations/TR-417-adempiere__c_depositbatch.md) | none | — | 21 | 2 |
| [TR-418 ADEMPIERE__C_DEPOSITBATCHLINE](../target/transformations/TR-418-adempiere__c_depositbatchline.md) | older versions of each C_DEPOSITBATCHLINE_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-419 ADEMPIERE__C_DOCBASEGROUP](../target/transformations/TR-419-adempiere__c_docbasegroup.md) | older versions of each C_DOCBASEGROUP_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-420 ADEMPIERE__C_DOCBASEGROUPLINE](../target/transformations/TR-420-adempiere__c_docbasegroupline.md) | older versions of each C_DOCBASEGROUPLINE_ID; rows deleted in the source (tombstones) | — | 16 | 1 |
| [TR-421 ADEMPIERE__C_DOCTYPE](../target/transformations/TR-421-adempiere__c_doctype.md) | older versions of each C_DOCTYPE_ID; rows deleted in the source (tombstones) | — | 36 | 3 |
| [TR-422 ADEMPIERE__C_DOCTYPECOUNTER](../target/transformations/TR-422-adempiere__c_doctypecounter.md) | older versions of each C_DOCTYPECOUNTER_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-423 ADEMPIERE__C_DOCTYPE_TRL](../target/transformations/TR-423-adempiere__c_doctype_trl.md) | older versions of each C_DOCTYPE_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-424 ADEMPIERE__C_DUNNING](../target/transformations/TR-424-adempiere__c_dunning.md) | older versions of each C_DUNNING_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-425 ADEMPIERE__C_DUNNINGLEVEL](../target/transformations/TR-425-adempiere__c_dunninglevel.md) | older versions of each C_DUNNINGLEVEL_ID; rows deleted in the source (tombstones) | — | 24 | 1 |
| [TR-426 ADEMPIERE__C_DUNNINGLEVEL_TRL](../target/transformations/TR-426-adempiere__c_dunninglevel_trl.md) | older versions of each AD_LANGUAGE, C_DUNNINGLEVEL_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-427 ADEMPIERE__C_DUNNINGRUN](../target/transformations/TR-427-adempiere__c_dunningrun.md) | older versions of each C_DUNNINGRUN_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-428 ADEMPIERE__C_DUNNINGRUNENTRY](../target/transformations/TR-428-adempiere__c_dunningrunentry.md) | none | — | 25 | 0 |
| [TR-429 ADEMPIERE__C_DUNNINGRUNLINE](../target/transformations/TR-429-adempiere__c_dunningrunline.md) | older versions of each C_DUNNINGRUNLINE_ID; rows deleted in the source (tombstones) | — | 24 | 0 |
| [TR-430 ADEMPIERE__C_ELEMENT](../target/transformations/TR-430-adempiere__c_element.md) | older versions of each C_ELEMENT_ID; rows deleted in the source (tombstones) | — | 16 | 1 |
| [TR-431 ADEMPIERE__C_ELEMENTVALUE](../target/transformations/TR-431-adempiere__c_elementvalue.md) | older versions of each C_ELEMENTVALUE_ID; rows deleted in the source (tombstones) | — | 26 | 3 |
| [TR-432 ADEMPIERE__C_ELEMENTVALUE_TRL](../target/transformations/TR-432-adempiere__c_elementvalue_trl.md) | older versions of each C_ELEMENTVALUE_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-433 ADEMPIERE__C_GREETING](../target/transformations/TR-433-adempiere__c_greeting.md) | older versions of each C_GREETING_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-434 ADEMPIERE__C_GREETING_TRL](../target/transformations/TR-434-adempiere__c_greeting_trl.md) | older versions of each AD_LANGUAGE, C_GREETING_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-435 ADEMPIERE__C_INTERORG_ACCT](../target/transformations/TR-435-adempiere__c_interorg_acct.md) | older versions of each C_ACCTSCHEMA_ID, AD_ORG_ID, AD_ORGTO_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-436 ADEMPIERE__C_INVOICE](../target/transformations/TR-436-adempiere__c_invoice.md) | none | — | 65 | 4 |
| [TR-437 ADEMPIERE__C_INVOICEBATCH](../target/transformations/TR-437-adempiere__c_invoicebatch.md) | none | — | 20 | 0 |
| [TR-438 ADEMPIERE__C_INVOICEBATCHLINE](../target/transformations/TR-438-adempiere__c_invoicebatchline.md) | none | — | 41 | 0 |
| [TR-439 ADEMPIERE__C_INVOICELINE](../target/transformations/TR-439-adempiere__c_invoiceline.md) | none | — | 44 | 1 |
| [TR-440 ADEMPIERE__C_INVOICEPAYSCHEDULE](../target/transformations/TR-440-adempiere__c_invoicepayschedule.md) | older versions of each C_INVOICEPAYSCHEDULE_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-441 ADEMPIERE__C_INVOICESCHEDULE](../target/transformations/TR-441-adempiere__c_invoiceschedule.md) | older versions of each C_INVOICESCHEDULE_ID; rows deleted in the source (tombstones) | — | 13 | 3 |
| [TR-442 ADEMPIERE__C_INVOICETAX](../target/transformations/TR-442-adempiere__c_invoicetax.md) | none | — | 17 | 0 |
| [TR-443 ADEMPIERE__C_JOB](../target/transformations/TR-443-adempiere__c_job.md) | older versions of each C_JOB_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-444 ADEMPIERE__C_JOBASSIGNMENT](../target/transformations/TR-444-adempiere__c_jobassignment.md) | older versions of each C_JOBASSIGNMENT_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-445 ADEMPIERE__C_JOBCATEGORY](../target/transformations/TR-445-adempiere__c_jobcategory.md) | older versions of each C_JOBCATEGORY_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-446 ADEMPIERE__C_JOBREMUNERATION](../target/transformations/TR-446-adempiere__c_jobremuneration.md) | older versions of each C_JOBREMUNERATION_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-447 ADEMPIERE__C_LANDEDCOST](../target/transformations/TR-447-adempiere__c_landedcost.md) | older versions of each C_LANDEDCOST_ID; rows deleted in the source (tombstones) | — | 16 | 1 |
| [TR-448 ADEMPIERE__C_LANDEDCOSTALLOCATION](../target/transformations/TR-448-adempiere__c_landedcostallocation.md) | older versions of each C_LANDEDCOSTALLOCATION_ID; rows deleted in the source (tombstones) | — | 19 | 0 |
| [TR-449 ADEMPIERE__C_LOCATION](../target/transformations/TR-449-adempiere__c_location.md) | older versions of each C_LOCATION_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-450 ADEMPIERE__C_NONBUSINESSDAY](../target/transformations/TR-450-adempiere__c_nonbusinessday.md) | older versions of each C_NONBUSINESSDAY_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-451 ADEMPIERE__C_ONLINETRXHISTORY](../target/transformations/TR-451-adempiere__c_onlinetrxhistory.md) | older versions of each C_ONLINETRXHISTORY_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-452 ADEMPIERE__C_OPPORTUNITY](../target/transformations/TR-452-adempiere__c_opportunity.md) | older versions of each C_OPPORTUNITY_ID; rows deleted in the source (tombstones) | — | 23 | 0 |
| [TR-453 ADEMPIERE__C_ORDER](../target/transformations/TR-453-adempiere__c_order.md) | none | — | 85 | 8 |
| [TR-454 ADEMPIERE__C_ORDERLANDEDCOST](../target/transformations/TR-454-adempiere__c_orderlandedcost.md) | older versions of each C_ORDERLANDEDCOST_ID; rows deleted in the source (tombstones) | — | 16 | 1 |
| [TR-455 ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION](../target/transformations/TR-455-adempiere__c_orderlandedcostallocation.md) | older versions of each C_ORDERLANDEDCOSTALLOCATION_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-456 ADEMPIERE__C_ORDERLINE](../target/transformations/TR-456-adempiere__c_orderline.md) | none | — | 55 | 0 |
| [TR-457 ADEMPIERE__C_ORDERPAYSCHEDULE](../target/transformations/TR-457-adempiere__c_orderpayschedule.md) | older versions of each C_ORDERPAYSCHEDULE_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-458 ADEMPIERE__C_ORDERSOURCE](../target/transformations/TR-458-adempiere__c_ordersource.md) | older versions of each C_ORDERSOURCE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-459 ADEMPIERE__C_ORDERTAX](../target/transformations/TR-459-adempiere__c_ordertax.md) | none | — | 17 | 0 |
| [TR-460 ADEMPIERE__C_ORGASSIGNMENT](../target/transformations/TR-460-adempiere__c_orgassignment.md) | older versions of each C_ORGASSIGNMENT_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-461 ADEMPIERE__C_PAYMENT](../target/transformations/TR-461-adempiere__c_payment.md) | none | — | 56 | 7 |
| [TR-462 ADEMPIERE__C_PAYMENTALLOCATE](../target/transformations/TR-462-adempiere__c_paymentallocate.md) | older versions of each C_PAYMENTALLOCATE_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-463 ADEMPIERE__C_PAYMENTBATCH](../target/transformations/TR-463-adempiere__c_paymentbatch.md) | older versions of each C_PAYMENTBATCH_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-464 ADEMPIERE__C_PAYMENTPROCESSOR](../target/transformations/TR-464-adempiere__c_paymentprocessor.md) | older versions of each C_PAYMENTPROCESSOR_ID; rows deleted in the source (tombstones) | — | 26 | 1 |
| [TR-465 ADEMPIERE__C_PAYMENTTERM](../target/transformations/TR-465-adempiere__c_paymentterm.md) | older versions of each C_PAYMENTTERM_ID; rows deleted in the source (tombstones) | — | 21 | 2 |
| [TR-466 ADEMPIERE__C_PAYMENTTERM_TRL](../target/transformations/TR-466-adempiere__c_paymentterm_trl.md) | older versions of each C_PAYMENTTERM_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-467 ADEMPIERE__C_PAYMENTTRANSACTION](../target/transformations/TR-467-adempiere__c_paymenttransaction.md) | older versions of each C_PAYMENTTRANSACTION_ID; rows deleted in the source (tombstones) | — | 42 | 5 |
| [TR-468 ADEMPIERE__C_PAYSCHEDULE](../target/transformations/TR-468-adempiere__c_payschedule.md) | older versions of each C_PAYSCHEDULE_ID; rows deleted in the source (tombstones) | — | 17 | 1 |
| [TR-469 ADEMPIERE__C_PAYSELECTION](../target/transformations/TR-469-adempiere__c_payselection.md) | none | — | 16 | 0 |
| [TR-470 ADEMPIERE__C_PAYSELECTIONCHECK](../target/transformations/TR-470-adempiere__c_payselectioncheck.md) | older versions of each C_PAYSELECTIONCHECK_ID; rows deleted in the source (tombstones) | — | 24 | 1 |
| [TR-471 ADEMPIERE__C_PAYSELECTIONLINE](../target/transformations/TR-471-adempiere__c_payselectionline.md) | older versions of each C_PAYSELECTIONLINE_ID; rows deleted in the source (tombstones) | — | 24 | 1 |
| [TR-472 ADEMPIERE__C_PERIOD](../target/transformations/TR-472-adempiere__c_period.md) | older versions of each C_PERIOD_ID; rows deleted in the source (tombstones) | — | 17 | 1 |
| [TR-473 ADEMPIERE__C_PERIODCONTROL](../target/transformations/TR-473-adempiere__c_periodcontrol.md) | older versions of each C_PERIODCONTROL_ID; rows deleted in the source (tombstones) | — | 13 | 3 |
| [TR-474 ADEMPIERE__C_PHASE](../target/transformations/TR-474-adempiere__c_phase.md) | older versions of each C_PHASE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-475 ADEMPIERE__C_POS](../target/transformations/TR-475-adempiere__c_pos.md) | older versions of each C_POS_ID; rows deleted in the source (tombstones) | — | 24 | 0 |
| [TR-476 ADEMPIERE__C_POSKEY](../target/transformations/TR-476-adempiere__c_poskey.md) | older versions of each C_POSKEY_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-477 ADEMPIERE__C_POSKEYLAYOUT](../target/transformations/TR-477-adempiere__c_poskeylayout.md) | older versions of each C_POSKEYLAYOUT_ID; rows deleted in the source (tombstones) | — | 12 | 1 |
| [TR-478 ADEMPIERE__C_POSPAYMENT](../target/transformations/TR-478-adempiere__c_pospayment.md) | older versions of each C_POSPAYMENT_ID; rows deleted in the source (tombstones) | — | 17 | 3 |
| [TR-479 ADEMPIERE__C_POSTENDERTYPE](../target/transformations/TR-479-adempiere__c_postendertype.md) | older versions of each C_POSTENDERTYPE_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-480 ADEMPIERE__C_PROJECT](../target/transformations/TR-480-adempiere__c_project.md) | none | — | 42 | 3 |
| [TR-481 ADEMPIERE__C_PROJECTISSUE](../target/transformations/TR-481-adempiere__c_projectissue.md) | older versions of each C_PROJECTISSUE_ID; rows deleted in the source (tombstones) | — | 27 | 2 |
| [TR-482 ADEMPIERE__C_PROJECTISSUEMA](../target/transformations/TR-482-adempiere__c_projectissuema.md) | older versions of each C_PROJECTISSUE_ID, M_ATTRIBUTESETINSTANCE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-483 ADEMPIERE__C_PROJECTLINE](../target/transformations/TR-483-adempiere__c_projectline.md) | older versions of each C_PROJECTLINE_ID; rows deleted in the source (tombstones) | — | 28 | 0 |
| [TR-484 ADEMPIERE__C_PROJECTPHASE](../target/transformations/TR-484-adempiere__c_projectphase.md) | none | — | 20 | 1 |
| [TR-485 ADEMPIERE__C_PROJECTTASK](../target/transformations/TR-485-adempiere__c_projecttask.md) | none | — | 17 | 1 |
| [TR-486 ADEMPIERE__C_PROJECTTYPE](../target/transformations/TR-486-adempiere__c_projecttype.md) | older versions of each C_PROJECTTYPE_ID; rows deleted in the source (tombstones) | — | 11 | 1 |
| [TR-487 ADEMPIERE__C_PROJECT_ACCT](../target/transformations/TR-487-adempiere__c_project_acct.md) | none | — | 16 | 0 |
| [TR-488 ADEMPIERE__C_RECURRING](../target/transformations/TR-488-adempiere__c_recurring.md) | older versions of each C_RECURRING_ID; rows deleted in the source (tombstones) | — | 20 | 2 |
| [TR-489 ADEMPIERE__C_RECURRINGGROUP](../target/transformations/TR-489-adempiere__c_recurringgroup.md) | older versions of each C_RECURRINGGROUP_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-490 ADEMPIERE__C_RECURRING_RUN](../target/transformations/TR-490-adempiere__c_recurring_run.md) | older versions of each C_RECURRING_RUN_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-491 ADEMPIERE__C_REGION](../target/transformations/TR-491-adempiere__c_region.md) | older versions of each C_REGION_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-492 ADEMPIERE__C_REGION_TRL](../target/transformations/TR-492-adempiere__c_region_trl.md) | older versions of each AD_LANGUAGE, C_REGION_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-493 ADEMPIERE__C_REMUNERATION](../target/transformations/TR-493-adempiere__c_remuneration.md) | older versions of each C_REMUNERATION_ID; rows deleted in the source (tombstones) | — | 16 | 1 |
| [TR-494 ADEMPIERE__C_REVENUERECOGNITION](../target/transformations/TR-494-adempiere__c_revenuerecognition.md) | older versions of each C_REVENUERECOGNITION_ID; rows deleted in the source (tombstones) | — | 11 | 1 |
| [TR-495 ADEMPIERE__C_REVENUERECOGNITION_PLAN](../target/transformations/TR-495-adempiere__c_revenuerecognition_plan.md) | older versions of each C_REVENUERECOGNITION_PLAN_ID; rows deleted in the source (tombstones) | — | 23 | 0 |
| [TR-496 ADEMPIERE__C_REVENUERECOGNITION_RUN](../target/transformations/TR-496-adempiere__c_revenuerecognition_run.md) | older versions of each C_REVENUERECOGNITION_RUN_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-497 ADEMPIERE__C_REVENUERECOG_SERVICE](../target/transformations/TR-497-adempiere__c_revenuerecog_service.md) | older versions of each C_REVENUERECOG_SERVICE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-498 ADEMPIERE__C_RFQ](../target/transformations/TR-498-adempiere__c_rfq.md) | older versions of each C_RFQ_ID; rows deleted in the source (tombstones) | — | 29 | 1 |
| [TR-499 ADEMPIERE__C_RFQLINE](../target/transformations/TR-499-adempiere__c_rfqline.md) | older versions of each C_RFQLINE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-500 ADEMPIERE__C_RFQLINEQTY](../target/transformations/TR-500-adempiere__c_rfqlineqty.md) | older versions of each C_RFQLINEQTY_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-501 ADEMPIERE__C_RFQRESPONSE](../target/transformations/TR-501-adempiere__c_rfqresponse.md) | older versions of each C_RFQRESPONSE_ID; rows deleted in the source (tombstones) | — | 25 | 0 |
| [TR-502 ADEMPIERE__C_RFQRESPONSELINE](../target/transformations/TR-502-adempiere__c_rfqresponseline.md) | older versions of each C_RFQRESPONSELINE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-503 ADEMPIERE__C_RFQRESPONSELINEQTY](../target/transformations/TR-503-adempiere__c_rfqresponselineqty.md) | older versions of each C_RFQRESPONSELINEQTY_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-504 ADEMPIERE__C_RFQ_TOPIC](../target/transformations/TR-504-adempiere__c_rfq_topic.md) | older versions of each C_RFQ_TOPIC_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-505 ADEMPIERE__C_RFQ_TOPICSUBSCRIBER](../target/transformations/TR-505-adempiere__c_rfq_topicsubscriber.md) | older versions of each C_RFQ_TOPICSUBSCRIBER_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-506 ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY](../target/transformations/TR-506-adempiere__c_rfq_topicsubscriberonly.md) | older versions of each C_RFQ_TOPICSUBSCRIBERONLY_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-507 ADEMPIERE__C_SALESREGION](../target/transformations/TR-507-adempiere__c_salesregion.md) | older versions of each C_SALESREGION_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-508 ADEMPIERE__C_SALESREGION_TRL](../target/transformations/TR-508-adempiere__c_salesregion_trl.md) | older versions of each AD_LANGUAGE, C_SALESREGION_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-509 ADEMPIERE__C_SALESSTAGE](../target/transformations/TR-509-adempiere__c_salesstage.md) | older versions of each C_SALESSTAGE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-510 ADEMPIERE__C_SALESSTAGE_TRL](../target/transformations/TR-510-adempiere__c_salesstage_trl.md) | older versions of each AD_LANGUAGE, C_SALESSTAGE_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-511 ADEMPIERE__C_SERVICELEVEL](../target/transformations/TR-511-adempiere__c_servicelevel.md) | older versions of each C_SERVICELEVEL_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-512 ADEMPIERE__C_SERVICELEVELLINE](../target/transformations/TR-512-adempiere__c_servicelevelline.md) | older versions of each C_SERVICELEVELLINE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-513 ADEMPIERE__C_SUBACCT](../target/transformations/TR-513-adempiere__c_subacct.md) | older versions of each C_SUBACCT_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-514 ADEMPIERE__C_SUBSCRIPTION](../target/transformations/TR-514-adempiere__c_subscription.md) | older versions of each C_SUBSCRIPTION_ID; rows deleted in the source (tombstones) | — | 20 | 0 |
| [TR-515 ADEMPIERE__C_SUBSCRIPTIONTYPE](../target/transformations/TR-515-adempiere__c_subscriptiontype.md) | older versions of each C_SUBSCRIPTIONTYPE_ID; rows deleted in the source (tombstones) | — | 11 | 1 |
| [TR-516 ADEMPIERE__C_SUBSCRIPTION_DELIVERY](../target/transformations/TR-516-adempiere__c_subscription_delivery.md) | older versions of each C_SUBSCRIPTION_DELIVERY_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-517 ADEMPIERE__C_TASK](../target/transformations/TR-517-adempiere__c_task.md) | older versions of each C_TASK_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-518 ADEMPIERE__C_TAX](../target/transformations/TR-518-adempiere__c_tax.md) | older versions of each C_TAX_ID; rows deleted in the source (tombstones) | — | 30 | 2 |
| [TR-519 ADEMPIERE__C_TAXBASE](../target/transformations/TR-519-adempiere__c_taxbase.md) | older versions of each C_TAXBASE_ID; rows deleted in the source (tombstones) | — | 11 | 1 |
| [TR-520 ADEMPIERE__C_TAXCATEGORY](../target/transformations/TR-520-adempiere__c_taxcategory.md) | older versions of each C_TAXCATEGORY_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-521 ADEMPIERE__C_TAXCATEGORY_TRL](../target/transformations/TR-521-adempiere__c_taxcategory_trl.md) | older versions of each C_TAXCATEGORY_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-522 ADEMPIERE__C_TAXDECLARATION](../target/transformations/TR-522-adempiere__c_taxdeclaration.md) | older versions of each C_TAXDECLARATION_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-523 ADEMPIERE__C_TAXDECLARATIONACCT](../target/transformations/TR-523-adempiere__c_taxdeclarationacct.md) | older versions of each C_TAXDECLARATIONACCT_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-524 ADEMPIERE__C_TAXDECLARATIONLINE](../target/transformations/TR-524-adempiere__c_taxdeclarationline.md) | older versions of each C_TAXDECLARATIONLINE_ID; rows deleted in the source (tombstones) | — | 25 | 0 |
| [TR-525 ADEMPIERE__C_TAXDEFINITION](../target/transformations/TR-525-adempiere__c_taxdefinition.md) | older versions of each C_TAXDEFINITION_ID; rows deleted in the source (tombstones) | — | 21 | 0 |
| [TR-526 ADEMPIERE__C_TAXGROUP](../target/transformations/TR-526-adempiere__c_taxgroup.md) | older versions of each C_TAXGROUP_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-527 ADEMPIERE__C_TAXPOSTAL](../target/transformations/TR-527-adempiere__c_taxpostal.md) | older versions of each C_TAXPOSTAL_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-528 ADEMPIERE__C_TAXPROVIDER](../target/transformations/TR-528-adempiere__c_taxprovider.md) | older versions of each C_TAXPROVIDER_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-529 ADEMPIERE__C_TAXPROVIDERCFG](../target/transformations/TR-529-adempiere__c_taxprovidercfg.md) | older versions of each C_TAXPROVIDERCFG_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-530 ADEMPIERE__C_TAXTYPE](../target/transformations/TR-530-adempiere__c_taxtype.md) | older versions of each C_TAXTYPE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-531 ADEMPIERE__C_TAX_ACCT](../target/transformations/TR-531-adempiere__c_tax_acct.md) | none | — | 20 | 0 |
| [TR-532 ADEMPIERE__C_TAX_TRL](../target/transformations/TR-532-adempiere__c_tax_trl.md) | older versions of each C_TAX_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-533 ADEMPIERE__C_UOM](../target/transformations/TR-533-adempiere__c_uom.md) | older versions of each C_UOM_ID; rows deleted in the source (tombstones) | — | 16 | 1 |
| [TR-534 ADEMPIERE__C_UOM_CONVERSION](../target/transformations/TR-534-adempiere__c_uom_conversion.md) | older versions of each C_UOM_CONVERSION_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-535 ADEMPIERE__C_UOM_TRL](../target/transformations/TR-535-adempiere__c_uom_trl.md) | older versions of each C_UOM_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-536 ADEMPIERE__C_USERREMUNERATION](../target/transformations/TR-536-adempiere__c_userremuneration.md) | older versions of each C_USERREMUNERATION_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-537 ADEMPIERE__C_VALIDCOMBINATION](../target/transformations/TR-537-adempiere__c_validcombination.md) | none | — | 28 | 0 |
| [TR-538 ADEMPIERE__C_WITHHOLDING](../target/transformations/TR-538-adempiere__c_withholding.md) | older versions of each C_WITHHOLDING_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-539 ADEMPIERE__C_WITHHOLDING_ACCT](../target/transformations/TR-539-adempiere__c_withholding_acct.md) | older versions of each C_WITHHOLDING_ID, C_ACCTSCHEMA_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-540 ADEMPIERE__C_YEAR](../target/transformations/TR-540-adempiere__c_year.md) | older versions of each C_YEAR_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-541 ADEMPIERE__DBREPLICASYNCVERIFIER](../target/transformations/TR-541-adempiere__dbreplicasyncverifier.md) | none | — | 0 | 0 |
| [TR-542 ADEMPIERE__DD_NETWORKDISTRIBUTION](../target/transformations/TR-542-adempiere__dd_networkdistribution.md) | older versions of each DD_NETWORKDISTRIBUTION_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-543 ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE](../target/transformations/TR-543-adempiere__dd_networkdistributionline.md) | older versions of each DD_NETWORKDISTRIBUTIONLINE_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-544 ADEMPIERE__DD_ORDER](../target/transformations/TR-544-adempiere__dd_order.md) | older versions of each DD_ORDER_ID; rows deleted in the source (tombstones) | — | 47 | 6 |
| [TR-545 ADEMPIERE__DD_ORDERLINE](../target/transformations/TR-545-adempiere__dd_orderline.md) | none | — | 34 | 0 |
| [TR-546 ADEMPIERE__EXP_FORMAT](../target/transformations/TR-546-adempiere__exp_format.md) | older versions of each EXP_FORMAT_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-547 ADEMPIERE__EXP_FORMATLINE](../target/transformations/TR-547-adempiere__exp_formatline.md) | older versions of each EXP_FORMATLINE_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-548 ADEMPIERE__EXP_PROCESSOR](../target/transformations/TR-548-adempiere__exp_processor.md) | older versions of each EXP_PROCESSOR_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-549 ADEMPIERE__EXP_PROCESSORPARAMETER](../target/transformations/TR-549-adempiere__exp_processorparameter.md) | older versions of each EXP_PROCESSORPARAMETER_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-550 ADEMPIERE__EXP_PROCESSOR_TYPE](../target/transformations/TR-550-adempiere__exp_processor_type.md) | older versions of each EXP_PROCESSOR_TYPE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-551 ADEMPIERE__FACT_ACCT](../target/transformations/TR-551-adempiere__fact_acct.md) | none | — | 48 | 1 |
| [TR-552 ADEMPIERE__FACT_ACCT_SUMMARY](../target/transformations/TR-552-adempiere__fact_acct_summary.md) | none | — | 34 | 0 |
| [TR-553 ADEMPIERE__FACT_RECONCILIATION](../target/transformations/TR-553-adempiere__fact_reconciliation.md) | none | — | 11 | 0 |
| [TR-554 ADEMPIERE__GL_BUDGET](../target/transformations/TR-554-adempiere__gl_budget.md) | older versions of each GL_BUDGET_ID; rows deleted in the source (tombstones) | — | 11 | 1 |
| [TR-555 ADEMPIERE__GL_BUDGETCONTROL](../target/transformations/TR-555-adempiere__gl_budgetcontrol.md) | older versions of each GL_BUDGETCONTROL_ID; rows deleted in the source (tombstones) | — | 17 | 2 |
| [TR-556 ADEMPIERE__GL_CATEGORY](../target/transformations/TR-556-adempiere__gl_category.md) | older versions of each GL_CATEGORY_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-557 ADEMPIERE__GL_CATEGORY_TRL](../target/transformations/TR-557-adempiere__gl_category_trl.md) | older versions of each AD_LANGUAGE, GL_CATEGORY_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-558 ADEMPIERE__GL_DISTRIBUTION](../target/transformations/TR-558-adempiere__gl_distribution.md) | older versions of each GL_DISTRIBUTION_ID; rows deleted in the source (tombstones) | — | 44 | 1 |
| [TR-559 ADEMPIERE__GL_DISTRIBUTIONLINE](../target/transformations/TR-559-adempiere__gl_distributionline.md) | older versions of each GL_DISTRIBUTIONLINE_ID; rows deleted in the source (tombstones) | — | 40 | 0 |
| [TR-560 ADEMPIERE__GL_FUND](../target/transformations/TR-560-adempiere__gl_fund.md) | older versions of each GL_FUND_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-561 ADEMPIERE__GL_FUNDRESTRICTION](../target/transformations/TR-561-adempiere__gl_fundrestriction.md) | older versions of each GL_FUNDRESTRICTION_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-562 ADEMPIERE__GL_JOURNAL](../target/transformations/TR-562-adempiere__gl_journal.md) | none | — | 36 | 3 |
| [TR-563 ADEMPIERE__GL_JOURNALBATCH](../target/transformations/TR-563-adempiere__gl_journalbatch.md) | none | — | 24 | 3 |
| [TR-564 ADEMPIERE__GL_JOURNALGENERATOR](../target/transformations/TR-564-adempiere__gl_journalgenerator.md) | older versions of each GL_JOURNALGENERATOR_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-565 ADEMPIERE__GL_JOURNALGENERATORLINE](../target/transformations/TR-565-adempiere__gl_journalgeneratorline.md) | older versions of each GL_JOURNALGENERATORLINE_ID; rows deleted in the source (tombstones) | — | 17 | 1 |
| [TR-566 ADEMPIERE__GL_JOURNALGENERATORSOURCE](../target/transformations/TR-566-adempiere__gl_journalgeneratorsource.md) | older versions of each GL_JOURNALGENERATORSOURCE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-567 ADEMPIERE__GL_JOURNALLINE](../target/transformations/TR-567-adempiere__gl_journalline.md) | none | — | 44 | 0 |
| [TR-568 ADEMPIERE__HR_ATTRIBUTE](../target/transformations/TR-568-adempiere__hr_attribute.md) | older versions of each HR_ATTRIBUTE_ID; rows deleted in the source (tombstones) | — | 19 | 1 |
| [TR-569 ADEMPIERE__HR_CONCEPT](../target/transformations/TR-569-adempiere__hr_concept.md) | older versions of each HR_CONCEPT_ID; rows deleted in the source (tombstones) | — | 17 | 3 |
| [TR-570 ADEMPIERE__HR_CONCEPT_ACCT](../target/transformations/TR-570-adempiere__hr_concept_acct.md) | older versions of each HR_CONCEPT_ACCT_ID; rows deleted in the source (tombstones) | — | 20 | 0 |
| [TR-571 ADEMPIERE__HR_CONCEPT_CATEGORY](../target/transformations/TR-571-adempiere__hr_concept_category.md) | older versions of each HR_CONCEPT_CATEGORY_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-572 ADEMPIERE__HR_CONTRACT](../target/transformations/TR-572-adempiere__hr_contract.md) | older versions of each HR_CONTRACT_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-573 ADEMPIERE__HR_DEPARTMENT](../target/transformations/TR-573-adempiere__hr_department.md) | older versions of each HR_DEPARTMENT_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-574 ADEMPIERE__HR_EMPLOYEE](../target/transformations/TR-574-adempiere__hr_employee.md) | older versions of each HR_EMPLOYEE_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-575 ADEMPIERE__HR_JOB](../target/transformations/TR-575-adempiere__hr_job.md) | older versions of each HR_JOB_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-576 ADEMPIERE__HR_LIST](../target/transformations/TR-576-adempiere__hr_list.md) | older versions of each HR_LIST_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-577 ADEMPIERE__HR_LISTLINE](../target/transformations/TR-577-adempiere__hr_listline.md) | older versions of each HR_LISTLINE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-578 ADEMPIERE__HR_LISTTYPE](../target/transformations/TR-578-adempiere__hr_listtype.md) | older versions of each HR_LISTTYPE_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-579 ADEMPIERE__HR_LISTVERSION](../target/transformations/TR-579-adempiere__hr_listversion.md) | older versions of each HR_LISTVERSION_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-580 ADEMPIERE__HR_MOVEMENT](../target/transformations/TR-580-adempiere__hr_movement.md) | older versions of each HR_MOVEMENT_ID; rows deleted in the source (tombstones) | — | 30 | 2 |
| [TR-581 ADEMPIERE__HR_PAYROLL](../target/transformations/TR-581-adempiere__hr_payroll.md) | older versions of each HR_PAYROLL_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-582 ADEMPIERE__HR_PAYROLLCONCEPT](../target/transformations/TR-582-adempiere__hr_payrollconcept.md) | older versions of each HR_PAYROLLCONCEPT_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-583 ADEMPIERE__HR_PERIOD](../target/transformations/TR-583-adempiere__hr_period.md) | older versions of each HR_PERIOD_ID; rows deleted in the source (tombstones) | — | 20 | 0 |
| [TR-584 ADEMPIERE__HR_PROCESS](../target/transformations/TR-584-adempiere__hr_process.md) | older versions of each HR_PROCESS_ID; rows deleted in the source (tombstones) | — | 30 | 2 |
| [TR-585 ADEMPIERE__HR_YEAR](../target/transformations/TR-585-adempiere__hr_year.md) | older versions of each HR_YEAR_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-586 ADEMPIERE__IMP_PROCESSOR](../target/transformations/TR-586-adempiere__imp_processor.md) | older versions of each IMP_PROCESSOR_ID; rows deleted in the source (tombstones) | — | 16 | 1 |
| [TR-587 ADEMPIERE__IMP_PROCESSORPARAMETER](../target/transformations/TR-587-adempiere__imp_processorparameter.md) | older versions of each IMP_PROCESSORPARAMETER_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-588 ADEMPIERE__IMP_PROCESSOR_TYPE](../target/transformations/TR-588-adempiere__imp_processor_type.md) | older versions of each IMP_PROCESSOR_TYPE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-589 ADEMPIERE__JAVA_CLASS_MD5_TABLE_e0ebfb63](../target/transformations/TR-589-adempiere__java_class_md5_table_e0ebfb63.md) | none | — | 0 | 0 |
| [TR-590 ADEMPIERE__K_CATEGORY](../target/transformations/TR-590-adempiere__k_category.md) | older versions of each K_CATEGORY_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-591 ADEMPIERE__K_CATEGORYVALUE](../target/transformations/TR-591-adempiere__k_categoryvalue.md) | older versions of each K_CATEGORYVALUE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-592 ADEMPIERE__K_COMMENT](../target/transformations/TR-592-adempiere__k_comment.md) | older versions of each K_COMMENT_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-593 ADEMPIERE__K_ENTRY](../target/transformations/TR-593-adempiere__k_entry.md) | older versions of each K_ENTRY_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-594 ADEMPIERE__K_ENTRYCATEGORY](../target/transformations/TR-594-adempiere__k_entrycategory.md) | older versions of each K_CATEGORY_ID, K_ENTRY_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-595 ADEMPIERE__K_ENTRYRELATED](../target/transformations/TR-595-adempiere__k_entryrelated.md) | older versions of each K_ENTRY_ID, K_ENTRYRELATED_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-596 ADEMPIERE__K_INDEX](../target/transformations/TR-596-adempiere__k_index.md) | older versions of each K_INDEX_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-597 ADEMPIERE__K_INDEXSTOP](../target/transformations/TR-597-adempiere__k_indexstop.md) | older versions of each K_INDEXSTOP_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-598 ADEMPIERE__K_SOURCE](../target/transformations/TR-598-adempiere__k_source.md) | older versions of each K_SOURCE_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-599 ADEMPIERE__K_SYNONYM](../target/transformations/TR-599-adempiere__k_synonym.md) | older versions of each K_SYNONYM_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-600 ADEMPIERE__K_TOPIC](../target/transformations/TR-600-adempiere__k_topic.md) | older versions of each K_TOPIC_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-601 ADEMPIERE__K_TYPE](../target/transformations/TR-601-adempiere__k_type.md) | older versions of each K_TYPE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-602 ADEMPIERE__MFA_METHOD](../target/transformations/TR-602-adempiere__mfa_method.md) | older versions of each MFA_METHOD_ID; rows deleted in the source (tombstones) | — | 13 | 3 |
| [TR-603 ADEMPIERE__MFA_REGISTEREDDEVICE](../target/transformations/TR-603-adempiere__mfa_registereddevice.md) | older versions of each MFA_REGISTEREDDEVICE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-604 ADEMPIERE__MFA_REGISTRATION](../target/transformations/TR-604-adempiere__mfa_registration.md) | none | — | 15 | 0 |
| [TR-605 ADEMPIERE__MFA_RULE](../target/transformations/TR-605-adempiere__mfa_rule.md) | older versions of each MFA_RULE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-606 ADEMPIERE__M_ATTRIBUTE](../target/transformations/TR-606-adempiere__m_attribute.md) | older versions of each M_ATTRIBUTE_ID; rows deleted in the source (tombstones) | — | 17 | 1 |
| [TR-607 ADEMPIERE__M_ATTRIBUTEINSTANCE](../target/transformations/TR-607-adempiere__m_attributeinstance.md) | older versions of each M_ATTRIBUTESETINSTANCE_ID, M_ATTRIBUTE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-608 ADEMPIERE__M_ATTRIBUTEINSTANCELINE](../target/transformations/TR-608-adempiere__m_attributeinstanceline.md) | older versions of each M_ATTRIBUTEINSTANCELINE_ID; rows deleted in the source (tombstones) | — | 19 | 0 |
| [TR-609 ADEMPIERE__M_ATTRIBUTESEARCH](../target/transformations/TR-609-adempiere__m_attributesearch.md) | older versions of each M_ATTRIBUTESEARCH_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-610 ADEMPIERE__M_ATTRIBUTESET](../target/transformations/TR-610-adempiere__m_attributeset.md) | none | — | 20 | 2 |
| [TR-611 ADEMPIERE__M_ATTRIBUTESETEXCLUDE](../target/transformations/TR-611-adempiere__m_attributesetexclude.md) | older versions of each M_ATTRIBUTESETEXCLUDE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-612 ADEMPIERE__M_ATTRIBUTESETINSTANCE](../target/transformations/TR-612-adempiere__m_attributesetinstance.md) | none | — | 11 | 0 |
| [TR-613 ADEMPIERE__M_ATTRIBUTEUSE](../target/transformations/TR-613-adempiere__m_attributeuse.md) | older versions of each M_ATTRIBUTE_ID, M_ATTRIBUTESET_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-614 ADEMPIERE__M_ATTRIBUTEVALUE](../target/transformations/TR-614-adempiere__m_attributevalue.md) | older versions of each M_ATTRIBUTEVALUE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-615 ADEMPIERE__M_BOM](../target/transformations/TR-615-adempiere__m_bom.md) | older versions of each M_BOM_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-616 ADEMPIERE__M_BOMALTERNATIVE](../target/transformations/TR-616-adempiere__m_bomalternative.md) | older versions of each M_BOMALTERNATIVE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-617 ADEMPIERE__M_BOMPRODUCT](../target/transformations/TR-617-adempiere__m_bomproduct.md) | older versions of each M_BOMPRODUCT_ID; rows deleted in the source (tombstones) | — | 21 | 0 |
| [TR-618 ADEMPIERE__M_BP_PRICE](../target/transformations/TR-618-adempiere__m_bp_price.md) | older versions of each M_BP_PRICE_ID; rows deleted in the source (tombstones) | — | 19 | 1 |
| [TR-619 ADEMPIERE__M_CHANGENOTICE](../target/transformations/TR-619-adempiere__m_changenotice.md) | older versions of each M_CHANGENOTICE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-620 ADEMPIERE__M_CHANGEREQUEST](../target/transformations/TR-620-adempiere__m_changerequest.md) | older versions of each M_CHANGEREQUEST_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-621 ADEMPIERE__M_COMMODITYSHIPMENT](../target/transformations/TR-621-adempiere__m_commodityshipment.md) | older versions of each M_COMMODITYSHIPMENT_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-622 ADEMPIERE__M_COST](../target/transformations/TR-622-adempiere__m_cost.md) | older versions of each AD_CLIENT_ID, AD_ORG_ID, M_PRODUCT_ID, M_COSTTYPE_ID, C_ACCTSCHEMA_ID, M_COSTELEMENT_ID, M_ATTRIBUTESETINSTANCE_ID; rows deleted in the source (tombstones) | — | 22 | 0 |
| [TR-623 ADEMPIERE__M_COSTDETAIL](../target/transformations/TR-623-adempiere__m_costdetail.md) | older versions of each M_COSTDETAIL_ID; rows deleted in the source (tombstones) | — | 31 | 0 |
| [TR-624 ADEMPIERE__M_COSTELEMENT](../target/transformations/TR-624-adempiere__m_costelement.md) | none | — | 12 | 2 |
| [TR-625 ADEMPIERE__M_COSTHISTORY](../target/transformations/TR-625-adempiere__m_costhistory.md) | older versions of each M_COSTHISTORY_ID; rows deleted in the source (tombstones) | — | 23 | 0 |
| [TR-626 ADEMPIERE__M_COSTQUEUE](../target/transformations/TR-626-adempiere__m_costqueue.md) | older versions of each M_COSTQUEUE_ID; rows deleted in the source (tombstones) | — | 21 | 0 |
| [TR-627 ADEMPIERE__M_COSTTYPE](../target/transformations/TR-627-adempiere__m_costtype.md) | older versions of each M_COSTTYPE_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-628 ADEMPIERE__M_DEMAND](../target/transformations/TR-628-adempiere__m_demand.md) | older versions of each M_DEMAND_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-629 ADEMPIERE__M_DEMANDDETAIL](../target/transformations/TR-629-adempiere__m_demanddetail.md) | older versions of each M_DEMANDDETAIL_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-630 ADEMPIERE__M_DEMANDLINE](../target/transformations/TR-630-adempiere__m_demandline.md) | older versions of each M_DEMANDLINE_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-631 ADEMPIERE__M_DISCOUNTSCHEMA](../target/transformations/TR-631-adempiere__m_discountschema.md) | older versions of each M_DISCOUNTSCHEMA_ID; rows deleted in the source (tombstones) | — | 14 | 2 |
| [TR-632 ADEMPIERE__M_DISCOUNTSCHEMABREAK](../target/transformations/TR-632-adempiere__m_discountschemabreak.md) | older versions of each M_DISCOUNTSCHEMABREAK_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-633 ADEMPIERE__M_DISCOUNTSCHEMALINE](../target/transformations/TR-633-adempiere__m_discountschemaline.md) | older versions of each M_DISCOUNTSCHEMALINE_ID; rows deleted in the source (tombstones) | — | 37 | 6 |
| [TR-634 ADEMPIERE__M_DISTRIBUTIONLIST](../target/transformations/TR-634-adempiere__m_distributionlist.md) | none | — | 10 | 0 |
| [TR-635 ADEMPIERE__M_DISTRIBUTIONLISTLINE](../target/transformations/TR-635-adempiere__m_distributionlistline.md) | none | — | 16 | 0 |
| [TR-636 ADEMPIERE__M_DISTRIBUTIONRUN](../target/transformations/TR-636-adempiere__m_distributionrun.md) | older versions of each M_DISTRIBUTIONRUN_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-637 ADEMPIERE__M_DISTRIBUTIONRUNLINE](../target/transformations/TR-637-adempiere__m_distributionrunline.md) | none | — | 18 | 0 |
| [TR-638 ADEMPIERE__M_EDI](../target/transformations/TR-638-adempiere__m_edi.md) | older versions of each M_EDI_ID; rows deleted in the source (tombstones) | — | 23 | 0 |
| [TR-639 ADEMPIERE__M_EDI_INFO](../target/transformations/TR-639-adempiere__m_edi_info.md) | older versions of each M_EDI_INFO_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-640 ADEMPIERE__M_FORECAST](../target/transformations/TR-640-adempiere__m_forecast.md) | older versions of each M_FORECAST_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-641 ADEMPIERE__M_FORECASTLINE](../target/transformations/TR-641-adempiere__m_forecastline.md) | older versions of each M_FORECASTLINE_ID; rows deleted in the source (tombstones) | — | 21 | 0 |
| [TR-642 ADEMPIERE__M_FREIGHT](../target/transformations/TR-642-adempiere__m_freight.md) | older versions of each M_FREIGHT_ID; rows deleted in the source (tombstones) | — | 21 | 0 |
| [TR-643 ADEMPIERE__M_FREIGHTCATEGORY](../target/transformations/TR-643-adempiere__m_freightcategory.md) | older versions of each M_FREIGHTCATEGORY_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-644 ADEMPIERE__M_INOUT](../target/transformations/TR-644-adempiere__m_inout.md) | older versions of each M_INOUT_ID; rows deleted in the source (tombstones) | — | 58 | 10 |
| [TR-645 ADEMPIERE__M_INOUTCONFIRM](../target/transformations/TR-645-adempiere__m_inoutconfirm.md) | older versions of each M_INOUTCONFIRM_ID; rows deleted in the source (tombstones) | — | 21 | 3 |
| [TR-646 ADEMPIERE__M_INOUTLINE](../target/transformations/TR-646-adempiere__m_inoutline.md) | none | — | 36 | 0 |
| [TR-647 ADEMPIERE__M_INOUTLINECONFIRM](../target/transformations/TR-647-adempiere__m_inoutlineconfirm.md) | older versions of each M_INOUTLINECONFIRM_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-648 ADEMPIERE__M_INOUTLINEMA](../target/transformations/TR-648-adempiere__m_inoutlinema.md) | older versions of each M_INOUTLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-649 ADEMPIERE__M_INVENTORY](../target/transformations/TR-649-adempiere__m_inventory.md) | older versions of each M_INVENTORY_ID; rows deleted in the source (tombstones) | — | 30 | 3 |
| [TR-650 ADEMPIERE__M_INVENTORYLINE](../target/transformations/TR-650-adempiere__m_inventoryline.md) | none | — | 22 | 1 |
| [TR-651 ADEMPIERE__M_INVENTORYLINEMA](../target/transformations/TR-651-adempiere__m_inventorylinema.md) | older versions of each M_INVENTORYLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-652 ADEMPIERE__M_LOCATOR](../target/transformations/TR-652-adempiere__m_locator.md) | none | — | 17 | 0 |
| [TR-653 ADEMPIERE__M_LOCATORTYPE](../target/transformations/TR-653-adempiere__m_locatortype.md) | older versions of each M_LOCATORTYPE_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-654 ADEMPIERE__M_LOT](../target/transformations/TR-654-adempiere__m_lot.md) | older versions of each M_LOT_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-655 ADEMPIERE__M_LOTCTL](../target/transformations/TR-655-adempiere__m_lotctl.md) | older versions of each M_LOTCTL_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-656 ADEMPIERE__M_LOTCTLEXCLUDE](../target/transformations/TR-656-adempiere__m_lotctlexclude.md) | older versions of each M_LOTCTLEXCLUDE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-657 ADEMPIERE__M_MATCHINV](../target/transformations/TR-657-adempiere__m_matchinv.md) | older versions of each M_MATCHINV_ID; rows deleted in the source (tombstones) | — | 21 | 0 |
| [TR-658 ADEMPIERE__M_MATCHPO](../target/transformations/TR-658-adempiere__m_matchpo.md) | older versions of each M_MATCHPO_ID; rows deleted in the source (tombstones) | — | 22 | 0 |
| [TR-659 ADEMPIERE__M_MOVEMENT](../target/transformations/TR-659-adempiere__m_movement.md) | none | — | 36 | 6 |
| [TR-660 ADEMPIERE__M_MOVEMENTCONFIRM](../target/transformations/TR-660-adempiere__m_movementconfirm.md) | older versions of each M_MOVEMENTCONFIRM_ID; rows deleted in the source (tombstones) | — | 17 | 2 |
| [TR-661 ADEMPIERE__M_MOVEMENTLINE](../target/transformations/TR-661-adempiere__m_movementline.md) | none | — | 23 | 0 |
| [TR-662 ADEMPIERE__M_MOVEMENTLINECONFIRM](../target/transformations/TR-662-adempiere__m_movementlineconfirm.md) | older versions of each M_MOVEMENTLINECONFIRM_ID; rows deleted in the source (tombstones) | — | 19 | 0 |
| [TR-663 ADEMPIERE__M_MOVEMENTLINEMA](../target/transformations/TR-663-adempiere__m_movementlinema.md) | older versions of each M_MOVEMENTLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-664 ADEMPIERE__M_OPERATIONRESOURCE](../target/transformations/TR-664-adempiere__m_operationresource.md) | older versions of each M_OPERATIONRESOURCE_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-665 ADEMPIERE__M_PACKAGE](../target/transformations/TR-665-adempiere__m_package.md) | older versions of each M_PACKAGE_ID; rows deleted in the source (tombstones) | — | 40 | 5 |
| [TR-666 ADEMPIERE__M_PACKAGELINE](../target/transformations/TR-666-adempiere__m_packageline.md) | older versions of each M_PACKAGELINE_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-667 ADEMPIERE__M_PACKAGEMPS](../target/transformations/TR-667-adempiere__m_packagemps.md) | older versions of each M_PACKAGEMPS_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-668 ADEMPIERE__M_PARTTYPE](../target/transformations/TR-668-adempiere__m_parttype.md) | older versions of each M_PARTTYPE_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-669 ADEMPIERE__M_PERPETUALINV](../target/transformations/TR-669-adempiere__m_perpetualinv.md) | older versions of each M_PERPETUALINV_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-670 ADEMPIERE__M_PRICELIST](../target/transformations/TR-670-adempiere__m_pricelist.md) | older versions of each M_PRICELIST_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-671 ADEMPIERE__M_PRICELIST_TRL](../target/transformations/TR-671-adempiere__m_pricelist_trl.md) | older versions of each AD_LANGUAGE, M_PRICELIST_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-672 ADEMPIERE__M_PRICELIST_VERSION](../target/transformations/TR-672-adempiere__m_pricelist_version.md) | older versions of each M_PRICELIST_VERSION_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-673 ADEMPIERE__M_PRICELIST_VERSION_TRL](../target/transformations/TR-673-adempiere__m_pricelist_version_trl.md) | older versions of each AD_LANGUAGE, M_PRICELIST_VERSION_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-674 ADEMPIERE__M_PRODUCT](../target/transformations/TR-674-adempiere__m_product.md) | none | — | 49 | 1 |
| [TR-675 ADEMPIERE__M_PRODUCTDOWNLOAD](../target/transformations/TR-675-adempiere__m_productdownload.md) | older versions of each M_PRODUCTDOWNLOAD_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-676 ADEMPIERE__M_PRODUCTION](../target/transformations/TR-676-adempiere__m_production.md) | older versions of each M_PRODUCTION_ID; rows deleted in the source (tombstones) | — | 38 | 2 |
| [TR-677 ADEMPIERE__M_PRODUCTIONLINE](../target/transformations/TR-677-adempiere__m_productionline.md) | older versions of each M_PRODUCTIONLINE_ID; rows deleted in the source (tombstones) | — | 20 | 0 |
| [TR-678 ADEMPIERE__M_PRODUCTIONLINEMA](../target/transformations/TR-678-adempiere__m_productionlinema.md) | older versions of each M_PRODUCTIONLINE_ID, M_ATTRIBUTESETINSTANCE_ID, DATEMATERIALPOLICY; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-679 ADEMPIERE__M_PRODUCTIONPLAN](../target/transformations/TR-679-adempiere__m_productionplan.md) | older versions of each M_PRODUCTIONPLAN_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-680 ADEMPIERE__M_PRODUCTOPERATION](../target/transformations/TR-680-adempiere__m_productoperation.md) | older versions of each M_PRODUCTOPERATION_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-681 ADEMPIERE__M_PRODUCTPRICE](../target/transformations/TR-681-adempiere__m_productprice.md) | older versions of each M_PRODUCTPRICE_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-682 ADEMPIERE__M_PRODUCTPRICEVENDORBREAK](../target/transformations/TR-682-adempiere__m_productpricevendorbreak.md) | older versions of each M_PRODUCTPRICEVENDORBREAK_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-683 ADEMPIERE__M_PRODUCT_ACCT](../target/transformations/TR-683-adempiere__m_product_acct.md) | none | — | 44 | 0 |
| [TR-684 ADEMPIERE__M_PRODUCT_BOM_OLD](../target/transformations/TR-684-adempiere__m_product_bom_old.md) | older versions of each M_PRODUCT_BOM_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-685 ADEMPIERE__M_PRODUCT_CATEGORY](../target/transformations/TR-685-adempiere__m_product_category.md) | older versions of each M_PRODUCT_CATEGORY_ID; rows deleted in the source (tombstones) | — | 18 | 1 |
| [TR-686 ADEMPIERE__M_PRODUCT_CATEGORY_ACCT](../target/transformations/TR-686-adempiere__m_product_category_acct.md) | none | — | 44 | 2 |
| [TR-687 ADEMPIERE__M_PRODUCT_CATEGORY_TRL](../target/transformations/TR-687-adempiere__m_product_category_trl.md) | older versions of each AD_LANGUAGE, M_PRODUCT_CATEGORY_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-688 ADEMPIERE__M_PRODUCT_PO](../target/transformations/TR-688-adempiere__m_product_po.md) | none | — | 18 | 0 |
| [TR-689 ADEMPIERE__M_PRODUCT_QUALITYTEST](../target/transformations/TR-689-adempiere__m_product_qualitytest.md) | older versions of each M_PRODUCT_QUALITYTEST_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-690 ADEMPIERE__M_PRODUCT_TRL](../target/transformations/TR-690-adempiere__m_product_trl.md) | older versions of each M_PRODUCT_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-691 ADEMPIERE__M_PROMOTION](../target/transformations/TR-691-adempiere__m_promotion.md) | older versions of each M_PROMOTION_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-692 ADEMPIERE__M_PROMOTIONDISTRIBUTION](../target/transformations/TR-692-adempiere__m_promotiondistribution.md) | older versions of each M_PROMOTIONDISTRIBUTION_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-693 ADEMPIERE__M_PROMOTIONGROUP](../target/transformations/TR-693-adempiere__m_promotiongroup.md) | older versions of each M_PROMOTIONGROUP_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-694 ADEMPIERE__M_PROMOTIONGROUPLINE](../target/transformations/TR-694-adempiere__m_promotiongroupline.md) | older versions of each M_PROMOTIONGROUPLINE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-695 ADEMPIERE__M_PROMOTIONLINE](../target/transformations/TR-695-adempiere__m_promotionline.md) | older versions of each M_PROMOTIONLINE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-696 ADEMPIERE__M_PROMOTIONPRECONDITION](../target/transformations/TR-696-adempiere__m_promotionprecondition.md) | older versions of each M_PROMOTIONPRECONDITION_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-697 ADEMPIERE__M_PROMOTIONREWARD](../target/transformations/TR-697-adempiere__m_promotionreward.md) | older versions of each M_PROMOTIONREWARD_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-698 ADEMPIERE__M_QUALITYTEST](../target/transformations/TR-698-adempiere__m_qualitytest.md) | older versions of each M_QUALITYTEST_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-699 ADEMPIERE__M_QUALITYTESTRESULT](../target/transformations/TR-699-adempiere__m_qualitytestresult.md) | older versions of each M_QUALITYTESTRESULT_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-700 ADEMPIERE__M_RELATEDPRODUCT](../target/transformations/TR-700-adempiere__m_relatedproduct.md) | older versions of each M_PRODUCT_ID, RELATEDPRODUCT_ID, RELATEDPRODUCTTYPE; rows deleted in the source (tombstones) | — | 14 | 1 |
| [TR-701 ADEMPIERE__M_REPLENISH](../target/transformations/TR-701-adempiere__m_replenish.md) | none | — | 17 | 1 |
| [TR-702 ADEMPIERE__M_REQUISITION](../target/transformations/TR-702-adempiere__m_requisition.md) | none | — | 27 | 3 |
| [TR-703 ADEMPIERE__M_REQUISITIONLINE](../target/transformations/TR-703-adempiere__m_requisitionline.md) | older versions of each M_REQUISITIONLINE_ID; rows deleted in the source (tombstones) | — | 21 | 0 |
| [TR-704 ADEMPIERE__M_RMA](../target/transformations/TR-704-adempiere__m_rma.md) | none | — | 27 | 2 |
| [TR-705 ADEMPIERE__M_RMALINE](../target/transformations/TR-705-adempiere__m_rmaline.md) | none | — | 20 | 0 |
| [TR-706 ADEMPIERE__M_RMATAX](../target/transformations/TR-706-adempiere__m_rmatax.md) | older versions of each C_TAX_ID, M_RMA_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-707 ADEMPIERE__M_RMATYPE](../target/transformations/TR-707-adempiere__m_rmatype.md) | older versions of each M_RMATYPE_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-708 ADEMPIERE__M_SERNOCTL](../target/transformations/TR-708-adempiere__m_sernoctl.md) | older versions of each M_SERNOCTL_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-709 ADEMPIERE__M_SERNOCTLEXCLUDE](../target/transformations/TR-709-adempiere__m_sernoctlexclude.md) | older versions of each M_SERNOCTLEXCLUDE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-710 ADEMPIERE__M_SHIPPER](../target/transformations/TR-710-adempiere__m_shipper.md) | older versions of each M_SHIPPER_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-711 ADEMPIERE__M_SHIPPERCFG](../target/transformations/TR-711-adempiere__m_shippercfg.md) | older versions of each M_SHIPPERCFG_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-712 ADEMPIERE__M_SHIPPERLABELS](../target/transformations/TR-712-adempiere__m_shipperlabels.md) | older versions of each M_SHIPPERLABELS_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-713 ADEMPIERE__M_SHIPPERLABELSCFG](../target/transformations/TR-713-adempiere__m_shipperlabelscfg.md) | older versions of each M_SHIPPERLABELSCFG_ID; rows deleted in the source (tombstones) | — | 14 | 1 |
| [TR-714 ADEMPIERE__M_SHIPPERPACKAGING](../target/transformations/TR-714-adempiere__m_shipperpackaging.md) | older versions of each M_SHIPPERPACKAGING_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-715 ADEMPIERE__M_SHIPPERPACKAGINGCFG](../target/transformations/TR-715-adempiere__m_shipperpackagingcfg.md) | older versions of each M_SHIPPERPACKAGINGCFG_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-716 ADEMPIERE__M_SHIPPERPICKUPTYPES](../target/transformations/TR-716-adempiere__m_shipperpickuptypes.md) | older versions of each M_SHIPPERPICKUPTYPES_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-717 ADEMPIERE__M_SHIPPERPICKUPTYPESCFG](../target/transformations/TR-717-adempiere__m_shipperpickuptypescfg.md) | older versions of each M_SHIPPERPICKUPTYPESCFG_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-718 ADEMPIERE__M_SHIPPINGPROCESSOR](../target/transformations/TR-718-adempiere__m_shippingprocessor.md) | older versions of each M_SHIPPINGPROCESSOR_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-719 ADEMPIERE__M_SHIPPINGPROCESSORCFG](../target/transformations/TR-719-adempiere__m_shippingprocessorcfg.md) | older versions of each M_SHIPPINGPROCESSORCFG_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-720 ADEMPIERE__M_SHIPPINGTRANSACTION](../target/transformations/TR-720-adempiere__m_shippingtransaction.md) | older versions of each M_SHIPPINGTRANSACTION_ID; rows deleted in the source (tombstones) | — | 53 | 9 |
| [TR-721 ADEMPIERE__M_SHIPPINGTRANSACTIONLINE](../target/transformations/TR-721-adempiere__m_shippingtransactionline.md) | older versions of each M_SHIPPINGTRANSACTIONLINE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-722 ADEMPIERE__M_STORAGEONHAND](../target/transformations/TR-722-adempiere__m_storageonhand.md) | none | — | 16 | 0 |
| [TR-723 ADEMPIERE__M_STORAGERESERVATION](../target/transformations/TR-723-adempiere__m_storagereservation.md) | none | — | 16 | 0 |
| [TR-724 ADEMPIERE__M_SUBSTITUTE](../target/transformations/TR-724-adempiere__m_substitute.md) | older versions of each M_PRODUCT_ID, SUBSTITUTE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-725 ADEMPIERE__M_TRANSACTION](../target/transformations/TR-725-adempiere__m_transaction.md) | older versions of each M_TRANSACTION_ID; rows deleted in the source (tombstones) | — | 24 | 1 |
| [TR-726 ADEMPIERE__M_TRANSACTIONALLOCATION](../target/transformations/TR-726-adempiere__m_transactionallocation.md) | older versions of each M_TRANSACTION_ID, ALLOCATIONSTRATEGYTYPE; rows deleted in the source (tombstones) | — | 25 | 1 |
| [TR-727 ADEMPIERE__M_WAREHOUSE](../target/transformations/TR-727-adempiere__m_warehouse.md) | none | — | 19 | 0 |
| [TR-728 ADEMPIERE__M_WAREHOUSE_ACCT](../target/transformations/TR-728-adempiere__m_warehouse_acct.md) | none | — | 17 | 0 |
| [TR-729 ADEMPIERE__PA_ACHIEVEMENT](../target/transformations/TR-729-adempiere__pa_achievement.md) | older versions of each PA_ACHIEVEMENT_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-730 ADEMPIERE__PA_BENCHMARK](../target/transformations/TR-730-adempiere__pa_benchmark.md) | older versions of each PA_BENCHMARK_ID; rows deleted in the source (tombstones) | — | 11 | 1 |
| [TR-731 ADEMPIERE__PA_BENCHMARKDATA](../target/transformations/TR-731-adempiere__pa_benchmarkdata.md) | older versions of each PA_BENCHMARKDATA_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-732 ADEMPIERE__PA_COLORSCHEMA](../target/transformations/TR-732-adempiere__pa_colorschema.md) | older versions of each PA_COLORSCHEMA_ID; rows deleted in the source (tombstones) | — | 20 | 0 |
| [TR-733 ADEMPIERE__PA_DASHBOARDCONTENT](../target/transformations/TR-733-adempiere__pa_dashboardcontent.md) | older versions of each PA_DASHBOARDCONTENT_ID; rows deleted in the source (tombstones) | — | 24 | 1 |
| [TR-734 ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS](../target/transformations/TR-734-adempiere__pa_dashboardcontent_access.md) | older versions of each PA_DASHBOARDCONTENT_ACCESS_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-735 ADEMPIERE__PA_DASHBOARDCONTENT_TRL](../target/transformations/TR-735-adempiere__pa_dashboardcontent_trl.md) | older versions of each AD_LANGUAGE, PA_DASHBOARDCONTENT_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-736 ADEMPIERE__PA_DASHBOARDPREFERENCE](../target/transformations/TR-736-adempiere__pa_dashboardpreference.md) | older versions of each PA_DASHBOARDPREFERENCE_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-737 ADEMPIERE__PA_DOCUMENTSTATUS](../target/transformations/TR-737-adempiere__pa_documentstatus.md) | older versions of each PA_DOCUMENTSTATUS_ID; rows deleted in the source (tombstones) | — | 24 | 0 |
| [TR-738 ADEMPIERE__PA_DOCUMENTSTATUSACCESS](../target/transformations/TR-738-adempiere__pa_documentstatusaccess.md) | older versions of each PA_DOCUMENTSTATUSACCESS_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-739 ADEMPIERE__PA_DOCUMENTSTATUS_TRL](../target/transformations/TR-739-adempiere__pa_documentstatus_trl.md) | older versions of each PA_DOCUMENTSTATUS_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-740 ADEMPIERE__PA_GOAL](../target/transformations/TR-740-adempiere__pa_goal.md) | older versions of each PA_GOAL_ID; rows deleted in the source (tombstones) | — | 21 | 3 |
| [TR-741 ADEMPIERE__PA_GOALRESTRICTION](../target/transformations/TR-741-adempiere__pa_goalrestriction.md) | older versions of each PA_GOALRESTRICTION_ID; rows deleted in the source (tombstones) | — | 19 | 1 |
| [TR-742 ADEMPIERE__PA_HIERARCHY](../target/transformations/TR-742-adempiere__pa_hierarchy.md) | older versions of each PA_HIERARCHY_ID; rows deleted in the source (tombstones) | — | 26 | 0 |
| [TR-743 ADEMPIERE__PA_MEASURE](../target/transformations/TR-743-adempiere__pa_measure.md) | older versions of each PA_MEASURE_ID; rows deleted in the source (tombstones) | — | 18 | 2 |
| [TR-744 ADEMPIERE__PA_MEASURECALC](../target/transformations/TR-744-adempiere__pa_measurecalc.md) | older versions of each PA_MEASURECALC_ID; rows deleted in the source (tombstones) | — | 19 | 0 |
| [TR-745 ADEMPIERE__PA_RATIO](../target/transformations/TR-745-adempiere__pa_ratio.md) | older versions of each PA_RATIO_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-746 ADEMPIERE__PA_RATIOELEMENT](../target/transformations/TR-746-adempiere__pa_ratioelement.md) | older versions of each PA_RATIOELEMENT_ID; rows deleted in the source (tombstones) | — | 18 | 3 |
| [TR-747 ADEMPIERE__PA_REPORT](../target/transformations/TR-747-adempiere__pa_report.md) | older versions of each PA_REPORT_ID; rows deleted in the source (tombstones) | — | 25 | 1 |
| [TR-748 ADEMPIERE__PA_REPORTCOLUMN](../target/transformations/TR-748-adempiere__pa_reportcolumn.md) | older versions of each PA_REPORTCOLUMN_ID; rows deleted in the source (tombstones) | — | 42 | 8 |
| [TR-749 ADEMPIERE__PA_REPORTCOLUMNSET](../target/transformations/TR-749-adempiere__pa_reportcolumnset.md) | older versions of each PA_REPORTCOLUMNSET_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-750 ADEMPIERE__PA_REPORTCOLUMN_TRL](../target/transformations/TR-750-adempiere__pa_reportcolumn_trl.md) | older versions of each PA_REPORTCOLUMN_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-751 ADEMPIERE__PA_REPORTCUBE](../target/transformations/TR-751-adempiere__pa_reportcube.md) | none | — | 12 | 0 |
| [TR-752 ADEMPIERE__PA_REPORTLINE](../target/transformations/TR-752-adempiere__pa_reportline.md) | older versions of each PA_REPORTLINE_ID; rows deleted in the source (tombstones) | — | 21 | 7 |
| [TR-753 ADEMPIERE__PA_REPORTLINESET](../target/transformations/TR-753-adempiere__pa_reportlineset.md) | older versions of each PA_REPORTLINESET_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-754 ADEMPIERE__PA_REPORTLINE_TRL](../target/transformations/TR-754-adempiere__pa_reportline_trl.md) | older versions of each PA_REPORTLINE_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-755 ADEMPIERE__PA_REPORTSOURCE](../target/transformations/TR-755-adempiere__pa_reportsource.md) | older versions of each PA_REPORTSOURCE_ID; rows deleted in the source (tombstones) | — | 34 | 1 |
| [TR-756 ADEMPIERE__PA_SLA_CRITERIA](../target/transformations/TR-756-adempiere__pa_sla_criteria.md) | older versions of each PA_SLA_CRITERIA_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-757 ADEMPIERE__PA_SLA_GOAL](../target/transformations/TR-757-adempiere__pa_sla_goal.md) | older versions of each PA_SLA_GOAL_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-758 ADEMPIERE__PA_SLA_MEASURE](../target/transformations/TR-758-adempiere__pa_sla_measure.md) | older versions of each PA_SLA_MEASURE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-759 ADEMPIERE__PP_COST_COLLECTOR](../target/transformations/TR-759-adempiere__pp_cost_collector.md) | older versions of each PP_COST_COLLECTOR_ID; rows deleted in the source (tombstones) | — | 43 | 3 |
| [TR-760 ADEMPIERE__PP_COST_COLLECTORMA](../target/transformations/TR-760-adempiere__pp_cost_collectorma.md) | older versions of each PP_COST_COLLECTORMA_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-761 ADEMPIERE__PP_MRP](../target/transformations/TR-761-adempiere__pp_mrp.md) | older versions of each PP_MRP_ID; rows deleted in the source (tombstones) | — | 28 | 3 |
| [TR-762 ADEMPIERE__PP_ORDER](../target/transformations/TR-762-adempiere__pp_order.md) | older versions of each PP_ORDER_ID; rows deleted in the source (tombstones) | — | 51 | 3 |
| [TR-763 ADEMPIERE__PP_ORDER_BOM](../target/transformations/TR-763-adempiere__pp_order_bom.md) | older versions of each PP_ORDER_BOM_ID; rows deleted in the source (tombstones) | — | 20 | 2 |
| [TR-764 ADEMPIERE__PP_ORDER_BOMLINE](../target/transformations/TR-764-adempiere__pp_order_bomline.md) | older versions of each PP_ORDER_BOMLINE_ID; rows deleted in the source (tombstones) | — | 34 | 2 |
| [TR-765 ADEMPIERE__PP_ORDER_BOMLINE_TRL](../target/transformations/TR-765-adempiere__pp_order_bomline_trl.md) | older versions of each AD_LANGUAGE, PP_ORDER_BOMLINE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-766 ADEMPIERE__PP_ORDER_BOM_TRL](../target/transformations/TR-766-adempiere__pp_order_bom_trl.md) | older versions of each AD_LANGUAGE, PP_ORDER_BOM_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-767 ADEMPIERE__PP_ORDER_COST](../target/transformations/TR-767-adempiere__pp_order_cost.md) | older versions of each PP_ORDER_COST_ID; rows deleted in the source (tombstones) | — | 20 | 1 |
| [TR-768 ADEMPIERE__PP_ORDER_NODE](../target/transformations/TR-768-adempiere__pp_order_node.md) | older versions of each PP_ORDER_NODE_ID; rows deleted in the source (tombstones) | — | 43 | 8 |
| [TR-769 ADEMPIERE__PP_ORDER_NODENEXT](../target/transformations/TR-769-adempiere__pp_order_nodenext.md) | older versions of each PP_ORDER_NODENEXT_ID; rows deleted in the source (tombstones) | — | 19 | 0 |
| [TR-770 ADEMPIERE__PP_ORDER_NODE_ASSET](../target/transformations/TR-770-adempiere__pp_order_node_asset.md) | older versions of each PP_ORDER_NODE_ASSET_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-771 ADEMPIERE__PP_ORDER_NODE_PRODUCT](../target/transformations/TR-771-adempiere__pp_order_node_product.md) | older versions of each PP_ORDER_NODE_PRODUCT_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-772 ADEMPIERE__PP_ORDER_NODE_TRL](../target/transformations/TR-772-adempiere__pp_order_node_trl.md) | older versions of each AD_LANGUAGE, PP_ORDER_NODE_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-773 ADEMPIERE__PP_ORDER_WORKFLOW](../target/transformations/TR-773-adempiere__pp_order_workflow.md) | older versions of each PP_ORDER_WORKFLOW_ID; rows deleted in the source (tombstones) | — | 31 | 5 |
| [TR-774 ADEMPIERE__PP_ORDER_WORKFLOW_TRL](../target/transformations/TR-774-adempiere__pp_order_workflow_trl.md) | older versions of each AD_LANGUAGE, PP_ORDER_WORKFLOW_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-775 ADEMPIERE__PP_PRODUCT_BOM](../target/transformations/TR-775-adempiere__pp_product_bom.md) | older versions of each PP_PRODUCT_BOM_ID; rows deleted in the source (tombstones) | — | 16 | 2 |
| [TR-776 ADEMPIERE__PP_PRODUCT_BOMLINE](../target/transformations/TR-776-adempiere__pp_product_bomline.md) | older versions of each PP_PRODUCT_BOMLINE_ID; rows deleted in the source (tombstones) | — | 17 | 2 |
| [TR-777 ADEMPIERE__PP_PRODUCT_BOMLINE_TRL](../target/transformations/TR-777-adempiere__pp_product_bomline_trl.md) | older versions of each AD_LANGUAGE, PP_PRODUCT_BOMLINE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-778 ADEMPIERE__PP_PRODUCT_BOM_TRL](../target/transformations/TR-778-adempiere__pp_product_bom_trl.md) | older versions of each AD_LANGUAGE, PP_PRODUCT_BOM_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-779 ADEMPIERE__PP_PRODUCT_PLANNING](../target/transformations/TR-779-adempiere__pp_product_planning.md) | older versions of each PP_PRODUCT_PLANNING_ID; rows deleted in the source (tombstones) | — | 22 | 1 |
| [TR-780 ADEMPIERE__PP_WF_NODE_ASSET](../target/transformations/TR-780-adempiere__pp_wf_node_asset.md) | older versions of each PP_WF_NODE_ASSET_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-781 ADEMPIERE__PP_WF_NODE_PRODUCT](../target/transformations/TR-781-adempiere__pp_wf_node_product.md) | older versions of each PP_WF_NODE_PRODUCT_ID; rows deleted in the source (tombstones) | — | 15 | 1 |
| [TR-782 ADEMPIERE__QM_SPECIFICATION](../target/transformations/TR-782-adempiere__qm_specification.md) | older versions of each QM_SPECIFICATION_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-783 ADEMPIERE__QM_SPECIFICATIONLINE](../target/transformations/TR-783-adempiere__qm_specificationline.md) | older versions of each QM_SPECIFICATIONLINE_ID; rows deleted in the source (tombstones) | — | 14 | 2 |
| [TR-784 ADEMPIERE__R_CATEGORY](../target/transformations/TR-784-adempiere__r_category.md) | older versions of each R_CATEGORY_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-785 ADEMPIERE__R_CATEGORYUPDATES](../target/transformations/TR-785-adempiere__r_categoryupdates.md) | older versions of each AD_USER_ID, R_CATEGORY_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-786 ADEMPIERE__R_CONTACTINTEREST](../target/transformations/TR-786-adempiere__r_contactinterest.md) | none | — | 12 | 0 |
| [TR-787 ADEMPIERE__R_GROUP](../target/transformations/TR-787-adempiere__r_group.md) | older versions of each R_GROUP_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-788 ADEMPIERE__R_GROUPUPDATES](../target/transformations/TR-788-adempiere__r_groupupdates.md) | older versions of each AD_USER_ID, R_GROUP_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-789 ADEMPIERE__R_INTERESTAREA](../target/transformations/TR-789-adempiere__r_interestarea.md) | older versions of each R_INTERESTAREA_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-790 ADEMPIERE__R_ISSUEKNOWN](../target/transformations/TR-790-adempiere__r_issueknown.md) | older versions of each R_ISSUEKNOWN_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-791 ADEMPIERE__R_ISSUEPROJECT](../target/transformations/TR-791-adempiere__r_issueproject.md) | older versions of each R_ISSUEPROJECT_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-792 ADEMPIERE__R_ISSUERECOMMENDATION](../target/transformations/TR-792-adempiere__r_issuerecommendation.md) | older versions of each R_ISSUERECOMMENDATION_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-793 ADEMPIERE__R_ISSUESOURCE](../target/transformations/TR-793-adempiere__r_issuesource.md) | older versions of each R_ISSUESOURCE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-794 ADEMPIERE__R_ISSUESTATUS](../target/transformations/TR-794-adempiere__r_issuestatus.md) | older versions of each R_ISSUESTATUS_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-795 ADEMPIERE__R_ISSUESYSTEM](../target/transformations/TR-795-adempiere__r_issuesystem.md) | older versions of each R_ISSUESYSTEM_ID; rows deleted in the source (tombstones) | — | 12 | 1 |
| [TR-796 ADEMPIERE__R_ISSUEUSER](../target/transformations/TR-796-adempiere__r_issueuser.md) | older versions of each R_ISSUEUSER_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-797 ADEMPIERE__R_MAILTEXT](../target/transformations/TR-797-adempiere__r_mailtext.md) | older versions of each R_MAILTEXT_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-798 ADEMPIERE__R_MAILTEXT_TRL](../target/transformations/TR-798-adempiere__r_mailtext_trl.md) | older versions of each R_MAILTEXT_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-799 ADEMPIERE__R_REQUEST](../target/transformations/TR-799-adempiere__r_request.md) | older versions of each R_REQUEST_ID; rows deleted in the source (tombstones) | — | 49 | 7 |
| [TR-800 ADEMPIERE__R_REQUESTACTION](../target/transformations/TR-800-adempiere__r_requestaction.md) | older versions of each R_REQUESTACTION_ID; rows deleted in the source (tombstones) | — | 30 | 6 |
| [TR-801 ADEMPIERE__R_REQUESTPROCESSOR](../target/transformations/TR-801-adempiere__r_requestprocessor.md) | older versions of each R_REQUESTPROCESSOR_ID; rows deleted in the source (tombstones) | — | 20 | 0 |
| [TR-802 ADEMPIERE__R_REQUESTPROCESSOR_ROUTE](../target/transformations/TR-802-adempiere__r_requestprocessor_route.md) | older versions of each R_REQUESTPROCESSOR_ROUTE_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-803 ADEMPIERE__R_REQUESTTYPE](../target/transformations/TR-803-adempiere__r_requesttype.md) | older versions of each R_REQUESTTYPE_ID; rows deleted in the source (tombstones) | — | 21 | 1 |
| [TR-804 ADEMPIERE__R_REQUESTTYPEUPDATES](../target/transformations/TR-804-adempiere__r_requesttypeupdates.md) | older versions of each AD_USER_ID, R_REQUESTTYPE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-805 ADEMPIERE__R_REQUESTUPDATE](../target/transformations/TR-805-adempiere__r_requestupdate.md) | older versions of each R_REQUESTUPDATE_ID; rows deleted in the source (tombstones) | — | 13 | 1 |
| [TR-806 ADEMPIERE__R_REQUESTUPDATES](../target/transformations/TR-806-adempiere__r_requestupdates.md) | older versions of each AD_USER_ID, R_REQUEST_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-807 ADEMPIERE__R_RESOLUTION](../target/transformations/TR-807-adempiere__r_resolution.md) | older versions of each R_RESOLUTION_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-808 ADEMPIERE__R_STANDARDRESPONSE](../target/transformations/TR-808-adempiere__r_standardresponse.md) | older versions of each R_STANDARDRESPONSE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-809 ADEMPIERE__R_STATUS](../target/transformations/TR-809-adempiere__r_status.md) | none | — | 21 | 0 |
| [TR-810 ADEMPIERE__R_STATUSCATEGORY](../target/transformations/TR-810-adempiere__r_statuscategory.md) | older versions of each R_STATUSCATEGORY_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-811 ADEMPIERE__SSO_PRINCIPALCONFIG](../target/transformations/TR-811-adempiere__sso_principalconfig.md) | older versions of each SSO_PRINCIPALCONFIG_ID; rows deleted in the source (tombstones) | — | 3 | 1 |
| [TR-812 ADEMPIERE__S_EXPENSETYPE](../target/transformations/TR-812-adempiere__s_expensetype.md) | older versions of each S_EXPENSETYPE_ID; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-813 ADEMPIERE__S_RESOURCE](../target/transformations/TR-813-adempiere__s_resource.md) | older versions of each S_RESOURCE_ID; rows deleted in the source (tombstones) | — | 18 | 1 |
| [TR-814 ADEMPIERE__S_RESOURCEASSIGNMENT](../target/transformations/TR-814-adempiere__s_resourceassignment.md) | older versions of each S_RESOURCEASSIGNMENT_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-815 ADEMPIERE__S_RESOURCETYPE](../target/transformations/TR-815-adempiere__s_resourcetype.md) | older versions of each S_RESOURCETYPE_ID; rows deleted in the source (tombstones) | — | 28 | 0 |
| [TR-816 ADEMPIERE__S_RESOURCEUNAVAILABLE](../target/transformations/TR-816-adempiere__s_resourceunavailable.md) | older versions of each S_RESOURCEUNAVAILABLE_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-817 ADEMPIERE__S_TIMEEXPENSE](../target/transformations/TR-817-adempiere__s_timeexpense.md) | none | — | 21 | 2 |
| [TR-818 ADEMPIERE__S_TIMEEXPENSELINE](../target/transformations/TR-818-adempiere__s_timeexpenseline.md) | none | — | 28 | 0 |
| [TR-819 ADEMPIERE__S_TIMETYPE](../target/transformations/TR-819-adempiere__s_timetype.md) | older versions of each S_TIMETYPE_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-820 ADEMPIERE__S_TRAINING](../target/transformations/TR-820-adempiere__s_training.md) | older versions of each S_TRAINING_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-821 ADEMPIERE__S_TRAINING_CLASS](../target/transformations/TR-821-adempiere__s_training_class.md) | older versions of each S_TRAINING_CLASS_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-822 ADEMPIERE__TEST](../target/transformations/TR-822-adempiere__test.md) | none | — | 12 | 7 |
| [TR-823 ADEMPIERE__TESTUU](../target/transformations/TR-823-adempiere__testuu.md) | none | — | 14 | 0 |
| [TR-824 ADEMPIERE__TESTUUDET](../target/transformations/TR-824-adempiere__testuudet.md) | older versions of each TESTUUDET_UU; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-825 ADEMPIERE__TESTUU_TRL](../target/transformations/TR-825-adempiere__testuu_trl.md) | older versions of each AD_LANGUAGE, TESTUU_UU; rows deleted in the source (tombstones) | — | 18 | 0 |
| [TR-826 ADEMPIERE__T_REPORT](../target/transformations/TR-826-adempiere__t_report.md) | none | — | 7 | 0 |
| [TR-827 ADEMPIERE__U_BLACKLISTCHEQUE](../target/transformations/TR-827-adempiere__u_blacklistcheque.md) | older versions of each U_BLACKLISTCHEQUE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-828 ADEMPIERE__U_POSTERMINAL](../target/transformations/TR-828-adempiere__u_posterminal.md) | older versions of each U_POSTERMINAL_ID; rows deleted in the source (tombstones) | — | 26 | 3 |
| [TR-829 ADEMPIERE__U_ROLEMENU](../target/transformations/TR-829-adempiere__u_rolemenu.md) | older versions of each U_ROLEMENU_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-830 ADEMPIERE__U_WEBMENU](../target/transformations/TR-830-adempiere__u_webmenu.md) | older versions of each U_WEBMENU_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-831 ADEMPIERE__U_WEB_PROPERTIES](../target/transformations/TR-831-adempiere__u_web_properties.md) | older versions of each U_WEB_PROPERTIES_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-832 ADEMPIERE__WS_WEBSERVICE](../target/transformations/TR-832-adempiere__ws_webservice.md) | older versions of each WS_WEBSERVICE_ID; rows deleted in the source (tombstones) | — | 11 | 0 |
| [TR-833 ADEMPIERE__WS_WEBSERVICEFIELDINPUT](../target/transformations/TR-833-adempiere__ws_webservicefieldinput.md) | older versions of each WS_WEBSERVICEFIELDINPUT_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-834 ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT](../target/transformations/TR-834-adempiere__ws_webservicefieldoutput.md) | older versions of each WS_WEBSERVICEFIELDOUTPUT_ID; rows deleted in the source (tombstones) | — | 10 | 0 |
| [TR-835 ADEMPIERE__WS_WEBSERVICEMETHOD](../target/transformations/TR-835-adempiere__ws_webservicemethod.md) | older versions of each WS_WEBSERVICEMETHOD_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-836 ADEMPIERE__WS_WEBSERVICETYPE](../target/transformations/TR-836-adempiere__ws_webservicetype.md) | older versions of each WS_WEBSERVICETYPE_ID; rows deleted in the source (tombstones) | — | 16 | 0 |
| [TR-837 ADEMPIERE__WS_WEBSERVICETYPEACCESS](../target/transformations/TR-837-adempiere__ws_webservicetypeaccess.md) | older versions of each AD_ROLE_ID, WS_WEBSERVICETYPE_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-838 ADEMPIERE__WS_WEBSERVICE_PARA](../target/transformations/TR-838-adempiere__ws_webservice_para.md) | older versions of each WS_WEBSERVICE_PARA_ID; rows deleted in the source (tombstones) | — | 10 | 1 |
| [TR-839 ADEMPIERE__W_ADVERTISEMENT](../target/transformations/TR-839-adempiere__w_advertisement.md) | older versions of each W_ADVERTISEMENT_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-840 ADEMPIERE__W_BASKET](../target/transformations/TR-840-adempiere__w_basket.md) | older versions of each W_BASKET_ID; rows deleted in the source (tombstones) | — | 14 | 0 |
| [TR-841 ADEMPIERE__W_BASKETLINE](../target/transformations/TR-841-adempiere__w_basketline.md) | older versions of each W_BASKETLINE_ID; rows deleted in the source (tombstones) | — | 17 | 0 |
| [TR-842 ADEMPIERE__W_CLICK](../target/transformations/TR-842-adempiere__w_click.md) | older versions of each W_CLICK_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-843 ADEMPIERE__W_CLICKCOUNT](../target/transformations/TR-843-adempiere__w_clickcount.md) | older versions of each W_CLICKCOUNT_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-844 ADEMPIERE__W_COUNTER](../target/transformations/TR-844-adempiere__w_counter.md) | older versions of each W_COUNTER_ID; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-845 ADEMPIERE__W_COUNTERCOUNT](../target/transformations/TR-845-adempiere__w_countercount.md) | older versions of each W_COUNTERCOUNT_ID; rows deleted in the source (tombstones) | — | 12 | 0 |
| [TR-846 ADEMPIERE__W_MAILMSG](../target/transformations/TR-846-adempiere__w_mailmsg.md) | older versions of each W_MAILMSG_ID; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-847 ADEMPIERE__W_MAILMSG_TRL](../target/transformations/TR-847-adempiere__w_mailmsg_trl.md) | older versions of each W_MAILMSG_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 15 | 0 |
| [TR-848 ADEMPIERE__W_STORE](../target/transformations/TR-848-adempiere__w_store.md) | older versions of each W_STORE_ID; rows deleted in the source (tombstones) | — | 31 | 0 |
| [TR-849 ADEMPIERE__W_STORE_TRL](../target/transformations/TR-849-adempiere__w_store_trl.md) | older versions of each W_STORE_ID, AD_LANGUAGE; rows deleted in the source (tombstones) | — | 13 | 0 |
| [TR-850 gold__category_region_sales](../target/transformations/TR-850-gold__category_region_sales.md) | rows failing `"C_ORDER"."DOCSTATUS" = 'CO'`; rows failing `"C_ORDER"."ISSOTRX" = TRUE` | — | 1 | 0 |
| [TR-851 gold__invoices_by_month](../target/transformations/TR-851-gold__invoices_by_month.md) | rows failing `"C_INVOICE"."DOCSTATUS" = 'CO'`; rows failing `"C_INVOICE"."ISSOTRX" = TRUE` | — | 1 | 0 |
| [TR-852 gold__orders_per_customer](../target/transformations/TR-852-gold__orders_per_customer.md) | rows failing `"C_ORDER"."ISACTIVE" = TRUE`; rows failing `"C_ORDER"."DOCSTATUS" = 'CO'` | — | 1 | 0 |
| [TR-853 gold__sales_by_month](../target/transformations/TR-853-gold__sales_by_month.md) | rows failing `"C_ORDER"."ISSOTRX" = TRUE`; rows failing `"C_ORDER"."DOCSTATUS" = 'CO'` | — | 1 | 0 |

## On test failure

- A test with the default severity (`error`) fails `dbt build`: the models downstream of it are skipped in that run, the run is recorded with `lakehouse run-report`, and the table's health becomes `failing`.
- A test with `severity: warn` (claims from application code) is recorded and the build continues.

## Escalation

<!-- ekos:manual id="error-handling-escalation" -->
_Who is told when a load or a test fails, and how records are corrected at the source._
<!-- /ekos:manual -->
