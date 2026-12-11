---
title: "ADEMPIERE.SSO_PRINCIPALCONFIG"
order: 910
ekos_generated: true
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.d109f9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE.SSO_PRINCIPALCONFIG

<!-- ekos:manual id="source-adempiere.sso_principalconfig" -->
_Business meaning of this table, known quirks, data owner._
<!-- /ekos:manual -->

## Columns

| # | Column | Type | Null | Default | Key | References | Allowed values | PII candidate | Comment |
|---|---|---|---|---|---|---|---|---|---|
| 1 | `AD_CLIENT_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 2 | `AD_ORG_ID` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 3 | `CREATED` | `DATE` | null | yes |  |  |  |  |  |
| 4 | `CREATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 5 | `ISACTIVE` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 6 | `NAME` | `VARCHAR2(60 CHAR)` | null | yes |  |  |  |  |  |
| 7 | `SSO_APPLICATIONCLIENTID` | `VARCHAR2(100 CHAR)` | null | yes |  |  |  |  |  |
| 8 | `SSO_APPLICATIONLOGOUTURL` | `VARCHAR2(1000 CHAR)` | null | yes |  |  |  |  |  |
| 9 | `SSO_APPLICATIONREDIRECTURIS` | `VARCHAR2(1000 CHAR)` | null | yes |  |  |  |  |  |
| 10 | `SSO_APPLICATIONSECRETKEY` | `VARCHAR2(100 CHAR)` | null | yes |  |  |  | credential |  |
| 11 | `SSO_AUTHORIZATIONTENANTID` | `VARCHAR2(100 CHAR)` | null | yes |  |  |  |  |  |
| 12 | `SSO_PRINCIPALCONFIG_ID` | `NUMBER(10,0)` | NOT NULL | yes | PK |  |  |  |  |
| 13 | `SSO_PRINCIPALCONFIG_UU` | `VARCHAR2(36 CHAR)` | null | yes |  |  |  |  |  |
| 14 | `UPDATED` | `DATE` | null | yes |  |  |  |  |  |
| 15 | `UPDATEDBY` | `NUMBER(10,0)` | null | yes |  |  |  |  |  |
| 16 | `ISDEFAULT` | `CHAR(1)` | null | yes |  |  |  |  |  |
| 17 | `SSO_PROVIDER` | `VARCHAR2(22 CHAR)` | NOT NULL |  |  |  |  |  |  |
| 18 | `SSO_APPLICATIONDISCOVERYURI` | `VARCHAR2(4000 CHAR)` | null | yes |  |  |  |  |  |
| 19 | `SSO_IDEMPMONITORREDIRECTURIS` | `VARCHAR2(1000 CHAR)` | null | yes |  |  |  |  |  |
| 20 | `SSO_OSGIREDIRECTURIS` | `VARCHAR2(1000 CHAR)` | null | yes |  |  |  |  |  |

## Relations

_None._

## Load into bronze

|  |  |
|---|---|
| Bronze table | `bronze_idem_ADEMPIERE.SSO_PRINCIPALCONFIG` |
| Mode | incremental on watermark `UPDATED` |
| Hard deletes | not detected |
| Evidence | update class po_only: the application sets UPDATED on every write it makes (EKOS write behaviour, RFC 0212)<br>an update made outside the application does not set UPDATED: the load misses it and the next reconciliation shows it<br>deletes: every run (deleted_by_users) by bucketed key diff, recorded as delete |
| Notes |  |

## Downstream

Silver model: [ADEMPIERE__SSO_PRINCIPALCONFIG](../../target/silver/tables/adempiere__sso_principalconfig.md)

| Column | Silver | Gold | Other models |
|---|---|---|---|
| `AD_CLIENT_ID` | `ADEMPIERE__SSO_PRINCIPALCONFIG.AD_CLIENT_ID` |  |  |
| `AD_ORG_ID` | `ADEMPIERE__SSO_PRINCIPALCONFIG.AD_ORG_ID` |  |  |
| `CREATED` | `ADEMPIERE__SSO_PRINCIPALCONFIG.CREATED` |  |  |
| `CREATEDBY` | `ADEMPIERE__SSO_PRINCIPALCONFIG.CREATEDBY` |  |  |
| `ISACTIVE` | `ADEMPIERE__SSO_PRINCIPALCONFIG.ISACTIVE` |  |  |
| `NAME` | `ADEMPIERE__SSO_PRINCIPALCONFIG.NAME` |  |  |
| `SSO_APPLICATIONCLIENTID` | `ADEMPIERE__SSO_PRINCIPALCONFIG.SSO_APPLICATIONCLIENTID` |  |  |
| `SSO_APPLICATIONLOGOUTURL` | `ADEMPIERE__SSO_PRINCIPALCONFIG.SSO_APPLICATIONLOGOUTURL` |  |  |
| `SSO_APPLICATIONREDIRECTURIS` | `ADEMPIERE__SSO_PRINCIPALCONFIG.SSO_APPLICATIONREDIRECTURIS` |  |  |
| `SSO_APPLICATIONSECRETKEY` | `ADEMPIERE__SSO_PRINCIPALCONFIG.SSO_APPLICATIONSECRETKEY` |  |  |
| `SSO_AUTHORIZATIONTENANTID` | `ADEMPIERE__SSO_PRINCIPALCONFIG.SSO_AUTHORIZATIONTENANTID` |  |  |
| `SSO_PRINCIPALCONFIG_ID` | `ADEMPIERE__SSO_PRINCIPALCONFIG.SSO_PRINCIPALCONFIG_ID` |  |  |
| `SSO_PRINCIPALCONFIG_UU` | `ADEMPIERE__SSO_PRINCIPALCONFIG.SSO_PRINCIPALCONFIG_UU` |  |  |
| `UPDATED` | `ADEMPIERE__SSO_PRINCIPALCONFIG.UPDATED` |  |  |
| `UPDATEDBY` | `ADEMPIERE__SSO_PRINCIPALCONFIG.UPDATEDBY` |  |  |
| `ISDEFAULT` | `ADEMPIERE__SSO_PRINCIPALCONFIG.ISDEFAULT` |  |  |
| `SSO_PROVIDER` | `ADEMPIERE__SSO_PRINCIPALCONFIG.SSO_PROVIDER` |  |  |
| `SSO_APPLICATIONDISCOVERYURI` | `ADEMPIERE__SSO_PRINCIPALCONFIG.SSO_APPLICATIONDISCOVERYURI` |  |  |
| `SSO_IDEMPMONITORREDIRECTURIS` | `ADEMPIERE__SSO_PRINCIPALCONFIG.SSO_IDEMPMONITORREDIRECTURIS` |  |  |
| `SSO_OSGIREDIRECTURIS` | `ADEMPIERE__SSO_PRINCIPALCONFIG.SSO_OSGIREDIRECTURIS` |  |  |
