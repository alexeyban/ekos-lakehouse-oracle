---
title: "ADEMPIERE__AD_USER"
order: 395
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.9b9bc3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USER

The silver table `silver_ADEMPIERE.AD_USER` holds the source table `ADEMPIERE.AD_USER` cleaned and typed for use: 69 column(s) checked by 42 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USER](../../../source/data-model/ad/ad_user.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USER` |
| Relation | `silver_ADEMPIERE.AD_USER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USER.sql` |
| Materialized | table |
| Key | AD_USER_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_USER_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USER.AD_USER_ID](../../../source/data-model/ad/ad_user.md) | `bronze."ad_user_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_USER.AD_CLIENT_ID](../../../source/data-model/ad/ad_user.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_USER.AD_ORG_ID](../../../source/data-model/ad/ad_user.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISACTIVE](../../../source/data-model/ad/ad_user.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USER.CREATED](../../../source/data-model/ad/ad_user.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USER.CREATEDBY](../../../source/data-model/ad/ad_user.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USER.UPDATED](../../../source/data-model/ad/ad_user.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USER.UPDATEDBY](../../../source/data-model/ad/ad_user.md) | `bronze."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_USER.NAME](../../../source/data-model/ad/ad_user.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_USER.DESCRIPTION](../../../source/data-model/ad/ad_user.md) | `bronze."description"` |
| `PASSWORD` | `varchar` |  | [ADEMPIERE.AD_USER.PASSWORD](../../../source/data-model/ad/ad_user.md) | `bronze."password"` |
| `EMAIL` | `varchar` |  | [ADEMPIERE.AD_USER.EMAIL](../../../source/data-model/ad/ad_user.md) | `bronze."email"` |
| `SUPERVISOR_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USER.SUPERVISOR_ID](../../../source/data-model/ad/ad_user.md) | `bronze."supervisor_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.AD_USER.C_BPARTNER_ID](../../../source/data-model/ad/ad_user.md) | `bronze."c_bpartner_id"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_USER.PROCESSING](../../../source/data-model/ad/ad_user.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `EMAILUSER` | `varchar` |  | [ADEMPIERE.AD_USER.EMAILUSER](../../../source/data-model/ad/ad_user.md) | `bronze."emailuser"` |
| `EMAILUSERPW` | `varchar` |  | [ADEMPIERE.AD_USER.EMAILUSERPW](../../../source/data-model/ad/ad_user.md) | `bronze."emailuserpw"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.AD_USER.C_BPARTNER_LOCATION_ID](../../../source/data-model/ad/ad_user.md) | `bronze."c_bpartner_location_id"` |
| `C_GREETING_ID` | `bigint` | relationships → ADEMPIERE__C_GREETING."C_GREETING_ID" | [ADEMPIERE.AD_USER.C_GREETING_ID](../../../source/data-model/ad/ad_user.md) | `bronze."c_greeting_id"` |
| `TITLE` | `varchar` |  | [ADEMPIERE.AD_USER.TITLE](../../../source/data-model/ad/ad_user.md) | `bronze."title"` |
| `COMMENTS` | `varchar` |  | [ADEMPIERE.AD_USER.COMMENTS](../../../source/data-model/ad/ad_user.md) | `bronze."comments"` |
| `PHONE` | `varchar` |  | [ADEMPIERE.AD_USER.PHONE](../../../source/data-model/ad/ad_user.md) | `bronze."phone"` |
| `PHONE2` | `varchar` |  | [ADEMPIERE.AD_USER.PHONE2](../../../source/data-model/ad/ad_user.md) | `bronze."phone2"` |
| `FAX` | `varchar` |  | [ADEMPIERE.AD_USER.FAX](../../../source/data-model/ad/ad_user.md) | `bronze."fax"` |
| `LASTCONTACT` | `timestamp(6)` |  | [ADEMPIERE.AD_USER.LASTCONTACT](../../../source/data-model/ad/ad_user.md) | `bronze."lastcontact"` |
| `LASTRESULT` | `varchar` |  | [ADEMPIERE.AD_USER.LASTRESULT](../../../source/data-model/ad/ad_user.md) | `bronze."lastresult"` |
| `BIRTHDAY` | `timestamp(6)` |  | [ADEMPIERE.AD_USER.BIRTHDAY](../../../source/data-model/ad/ad_user.md) | `bronze."birthday"` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_USER.AD_ORGTRX_ID](../../../source/data-model/ad/ad_user.md) | `bronze."ad_orgtrx_id"` |
| `EMAILVERIFY` | `varchar` |  | [ADEMPIERE.AD_USER.EMAILVERIFY](../../../source/data-model/ad/ad_user.md) | `bronze."emailverify"` |
| `EMAILVERIFYDATE` | `timestamp(6)` |  | [ADEMPIERE.AD_USER.EMAILVERIFYDATE](../../../source/data-model/ad/ad_user.md) | `bronze."emailverifydate"` |
| `NOTIFICATIONTYPE` | `varchar` | not_null, accepted values `B` EMail+Notice, `E` EMail, `N` Notice, `X` None | [ADEMPIERE.AD_USER.NOTIFICATIONTYPE](../../../source/data-model/ad/ad_user.md) | `bronze."notificationtype"` |
| `ISFULLBPACCESS` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISFULLBPACCESS](../../../source/data-model/ad/ad_user.md) | `CASE bronze."isfullbpaccess" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_JOB_ID` | `bigint` | relationships → ADEMPIERE__C_JOB."C_JOB_ID" | [ADEMPIERE.AD_USER.C_JOB_ID](../../../source/data-model/ad/ad_user.md) | `bronze."c_job_id"` |
| `LDAPUSER` | `varchar` |  | [ADEMPIERE.AD_USER.LDAPUSER](../../../source/data-model/ad/ad_user.md) | `bronze."ldapuser"` |
| `CONNECTIONPROFILE` | `varchar` |  | [ADEMPIERE.AD_USER.CONNECTIONPROFILE](../../../source/data-model/ad/ad_user.md) | `bronze."connectionprofile"` |
| `VALUE` | `varchar` |  | [ADEMPIERE.AD_USER.VALUE](../../../source/data-model/ad/ad_user.md) | `bronze."value"` |
| `USERPIN` | `varchar` |  | [ADEMPIERE.AD_USER.USERPIN](../../../source/data-model/ad/ad_user.md) | `bronze."userpin"` |
| `ISINPAYROLL` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISINPAYROLL](../../../source/data-model/ad/ad_user.md) | `CASE bronze."isinpayroll" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USER_UU` | `varchar` |  | [ADEMPIERE.AD_USER.AD_USER_UU](../../../source/data-model/ad/ad_user.md) | `bronze."ad_user_uu"` |
| `ISMENUAUTOEXPAND` | `boolean` |  | [ADEMPIERE.AD_USER.ISMENUAUTOEXPAND](../../../source/data-model/ad/ad_user.md) | `CASE bronze."ismenuautoexpand" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SALT` | `varchar` |  | [ADEMPIERE.AD_USER.SALT](../../../source/data-model/ad/ad_user.md) | `bronze."salt"` |
| `ISLOCKED` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISLOCKED](../../../source/data-model/ad/ad_user.md) | `CASE bronze."islocked" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEACCOUNTLOCKED` | `timestamp(6)` |  | [ADEMPIERE.AD_USER.DATEACCOUNTLOCKED](../../../source/data-model/ad/ad_user.md) | `bronze."dateaccountlocked"` |
| `FAILEDLOGINCOUNT` | `bigint` | not_null | [ADEMPIERE.AD_USER.FAILEDLOGINCOUNT](../../../source/data-model/ad/ad_user.md) | `bronze."failedlogincount"` |
| `DATEPASSWORDCHANGED` | `timestamp(6)` |  | [ADEMPIERE.AD_USER.DATEPASSWORDCHANGED](../../../source/data-model/ad/ad_user.md) | `bronze."datepasswordchanged"` |
| `DATELASTLOGIN` | `timestamp(6)` |  | [ADEMPIERE.AD_USER.DATELASTLOGIN](../../../source/data-model/ad/ad_user.md) | `bronze."datelastlogin"` |
| `ISNOPASSWORDRESET` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISNOPASSWORDRESET](../../../source/data-model/ad/ad_user.md) | `CASE bronze."isnopasswordreset" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISEXPIRED` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISEXPIRED](../../../source/data-model/ad/ad_user.md) | `CASE bronze."isexpired" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SECURITYQUESTION` | `varchar` |  | [ADEMPIERE.AD_USER.SECURITYQUESTION](../../../source/data-model/ad/ad_user.md) | `bronze."securityquestion"` |
| `ANSWER` | `varchar` |  | [ADEMPIERE.AD_USER.ANSWER](../../../source/data-model/ad/ad_user.md) | `bronze."answer"` |
| `ISSALESLEAD` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISSALESLEAD](../../../source/data-model/ad/ad_user.md) | `CASE bronze."issaleslead" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.AD_USER.C_LOCATION_ID](../../../source/data-model/ad/ad_user.md) | `bronze."c_location_id"` |
| `LEADSOURCE` | `varchar` | accepted values `CC` Cold Call, `CN` Conference, `EC` Existing Customer, `EL` Email, `EM` Employee, `PT` Partner, `TS` Trade Show, `WM` Word of Mouth, `WS` Web Site | [ADEMPIERE.AD_USER.LEADSOURCE](../../../source/data-model/ad/ad_user.md) | `bronze."leadsource"` |
| `LEADSTATUS` | `varchar` | accepted values `C` Converted, `E` Expired, `N` New, `R` Recycled, `W` Working | [ADEMPIERE.AD_USER.LEADSTATUS](../../../source/data-model/ad/ad_user.md) | `bronze."leadstatus"` |
| `LEADSOURCEDESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_USER.LEADSOURCEDESCRIPTION](../../../source/data-model/ad/ad_user.md) | `bronze."leadsourcedescription"` |
| `LEADSTATUSDESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_USER.LEADSTATUSDESCRIPTION](../../../source/data-model/ad/ad_user.md) | `bronze."leadstatusdescription"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.AD_USER.C_CAMPAIGN_ID](../../../source/data-model/ad/ad_user.md) | `bronze."c_campaign_id"` |
| `SALESREP_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USER.SALESREP_ID](../../../source/data-model/ad/ad_user.md) | `bronze."salesrep_id"` |
| `BPNAME` | `varchar` |  | [ADEMPIERE.AD_USER.BPNAME](../../../source/data-model/ad/ad_user.md) | `bronze."bpname"` |
| `BP_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.AD_USER.BP_LOCATION_ID](../../../source/data-model/ad/ad_user.md) | `bronze."bp_location_id"` |
| `ISADDMAILTEXTAUTOMATICALLY` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISADDMAILTEXTAUTOMATICALLY](../../../source/data-model/ad/ad_user.md) | `CASE bronze."isaddmailtextautomatically" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `R_DEFAULTMAILTEXT_ID` | `bigint` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | [ADEMPIERE.AD_USER.R_DEFAULTMAILTEXT_ID](../../../source/data-model/ad/ad_user.md) | `bronze."r_defaultmailtext_id"` |
| `AD_IMAGE_ID` | `bigint` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.AD_USER.AD_IMAGE_ID](../../../source/data-model/ad/ad_user.md) | `bronze."ad_image_id"` |
| `ISNOEXPIRE` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISNOEXPIRE](../../../source/data-model/ad/ad_user.md) | `CASE bronze."isnoexpire" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSUPPORTUSER` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISSUPPORTUSER](../../../source/data-model/ad/ad_user.md) | `CASE bronze."issupportuser" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISBILLTO` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISBILLTO](../../../source/data-model/ad/ad_user.md) | `CASE bronze."isbillto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSHIPTO` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISSHIPTO](../../../source/data-model/ad/ad_user.md) | `CASE bronze."isshipto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISVENDORLEAD` | `boolean` | not_null | [ADEMPIERE.AD_USER.ISVENDORLEAD](../../../source/data-model/ad/ad_user.md) | `CASE bronze."isvendorlead" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AUTHENTICATIONTYPE` | `varchar` | accepted values `AAS` Application and SSO, `APO` Application Only, `SSO` SSO Only | [ADEMPIERE.AD_USER.AUTHENTICATIONTYPE](../../../source/data-model/ad/ad_user.md) | `bronze."authenticationtype"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_USER_ID` | unique | primary-key | the source's primary key |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key AD_USER_CLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key AD_USER_ORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `SUPERVISOR_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_SUPERVISOR |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_ADUSER |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPLOCATION_ADUSER |
| `C_GREETING_ID` | relationships → ADEMPIERE__C_GREETING."C_GREETING_ID" | foreign-key | foreign key CGREETING_ADUSER |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_ADUSER |
| `NOTIFICATIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `NOTIFICATIONTYPE` | accepted values `B` EMail+Notice, `E` EMail, `N` Notice, `X` None | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISFULLBPACCESS` | not_null | not-null | the source column is NOT NULL |
| `C_JOB_ID` | relationships → ADEMPIERE__C_JOB."C_JOB_ID" | foreign-key | foreign key CJOB_ADUSER |
| `ISINPAYROLL` | not_null | not-null | the source column is NOT NULL |
| `ISLOCKED` | not_null | not-null | the source column is NOT NULL |
| `FAILEDLOGINCOUNT` | not_null | not-null | the source column is NOT NULL |
| `ISNOPASSWORDRESET` | not_null | not-null | the source column is NOT NULL |
| `ISEXPIRED` | not_null | not-null | the source column is NOT NULL |
| `ISSALESLEAD` | not_null | not-null | the source column is NOT NULL |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCATION_ADUSER |
| `LEADSOURCE` | accepted values `CC` Cold Call, `CN` Conference, `EC` Existing Customer, `EL` Email, `EM` Employee, `PT` Partner, `TS` Trade Show, `WM` Word of Mouth, `WS` Web Site | code-list | the application model's list (code-declared; the dictionary can add values) |
| `LEADSTATUS` | accepted values `C` Converted, `E` Expired, `N` New, `R` Recycled, `W` Working | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_ADUSER |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_ADUSER |
| `BP_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key BPLOCATION_ADUSER |
| `ISADDMAILTEXTAUTOMATICALLY` | not_null | not-null | the source column is NOT NULL |
| `R_DEFAULTMAILTEXT_ID` | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID" | foreign-key | foreign key RDEFAULTMAILTEXT_ADUSER |
| `AD_IMAGE_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key ADIMAGE_ADUSER |
| `ISNOEXPIRE` | not_null | not-null | the source column is NOT NULL |
| `ISSUPPORTUSER` | not_null | not-null | the source column is NOT NULL |
| `ISBILLTO` | not_null | not-null | the source column is NOT NULL |
| `ISSHIPTO` | not_null | not-null | the source column is NOT NULL |
| `ISVENDORLEAD` | not_null | not-null | the source column is NOT NULL |
| `AUTHENTICATIONTYPE` | accepted values `AAS` Application and SSO, `APO` Application Only, `SSO` SSO Only | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USER') }}
)

select
    "AD_USER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "PASSWORD",
    "EMAIL",
    "SUPERVISOR_ID",
    "C_BPARTNER_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "EMAILUSER",
    "EMAILUSERPW",
    "C_BPARTNER_LOCATION_ID",
    "C_GREETING_ID",
    "TITLE",
    "COMMENTS",
    "PHONE",
    "PHONE2",
    "FAX",
    "LASTCONTACT",
    "LASTRESULT",
    "BIRTHDAY",
    "AD_ORGTRX_ID",
    "EMAILVERIFY",
    "EMAILVERIFYDATE",
    "NOTIFICATIONTYPE",
    case "ISFULLBPACCESS" when 'Y' then true when 'N' then false end as "ISFULLBPACCESS",
    "C_JOB_ID",
    "LDAPUSER",
    "CONNECTIONPROFILE",
    "VALUE",
    "USERPIN",
    case "ISINPAYROLL" when 'Y' then true when 'N' then false end as "ISINPAYROLL",
    "AD_USER_UU",
    case "ISMENUAUTOEXPAND" when 'Y' then true when 'N' then false end as "ISMENUAUTOEXPAND",
    "SALT",
    case "ISLOCKED" when 'Y' then true when 'N' then false end as "ISLOCKED",
    "DATEACCOUNTLOCKED",
    "FAILEDLOGINCOUNT",
    "DATEPASSWORDCHANGED",
    "DATELASTLOGIN",
    case "ISNOPASSWORDRESET" when 'Y' then true when 'N' then false end as "ISNOPASSWORDRESET",
    case "ISEXPIRED" when 'Y' then true when 'N' then false end as "ISEXPIRED",
    "SECURITYQUESTION",
    "ANSWER",
    case "ISSALESLEAD" when 'Y' then true when 'N' then false end as "ISSALESLEAD",
    "C_LOCATION_ID",
    "LEADSOURCE",
    "LEADSTATUS",
    "LEADSOURCEDESCRIPTION",
    "LEADSTATUSDESCRIPTION",
    "C_CAMPAIGN_ID",
    "SALESREP_ID",
    "BPNAME",
    "BP_LOCATION_ID",
    case "ISADDMAILTEXTAUTOMATICALLY" when 'Y' then true when 'N' then false end as "ISADDMAILTEXTAUTOMATICALLY",
    "R_DEFAULTMAILTEXT_ID",
    "AD_IMAGE_ID",
    case "ISNOEXPIRE" when 'Y' then true when 'N' then false end as "ISNOEXPIRE",
    case "ISSUPPORTUSER" when 'Y' then true when 'N' then false end as "ISSUPPORTUSER",
    case "ISBILLTO" when 'Y' then true when 'N' then false end as "ISBILLTO",
    case "ISSHIPTO" when 'Y' then true when 'N' then false end as "ISSHIPTO",
    case "ISVENDORLEAD" when 'Y' then true when 'N' then false end as "ISVENDORLEAD",
    "AUTHENTICATIONTYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
