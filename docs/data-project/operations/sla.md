---
title: "SLAs and data contracts"
order: 82
ekos_generated: true
doc_id: SA-NFR
purpose: "ISO/IEC 25010 characteristics with their target and what is measured."
owner: "Solution Architect"
status: generated
version: 1.cc2f16
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# SLAs and data contracts

## Service levels

<!-- ekos:manual id="sla" -->
_Freshness targets per layer, availability window, support hours, RPO/RTO (Iceberg snapshots retain history until expiry)._
<!-- /ekos:manual -->

## Data contracts (generated)

What each silver table guarantees to its consumers, derived from the source constraints it is tested against. A change that would break a contract arrives as a proposal, not as a silent change.

### [ADEMPIERE__AD_ALERT](../target/silver/tables/adempiere__ad_alert.md)

```yaml
relation: silver_ADEMPIERE.AD_ALERT
source: ADEMPIERE.AD_ALERT
grain: ['AD_ALERT_ID']
refresh: 0 * * * * (full)
not_null: ['AD_ALERT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ALERTMESSAGE', 'ENFORCECLIENTSECURITY', 'ENFORCEROLESECURITY', 'ISVALID', 'ALERTSUBJECT']
references: ['relationships → ADEMPIERE__AD_ALERTPROCESSOR."AD_ALERTPROCESSOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ALERTPROCESSOR](../target/silver/tables/adempiere__ad_alertprocessor.md)

```yaml
relation: silver_ADEMPIERE.AD_ALERTPROCESSOR
source: ADEMPIERE.AD_ALERTPROCESSOR
grain: ['AD_ALERTPROCESSOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ALERTPROCESSOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'SUPERVISOR_ID', 'KEEPLOGDAYS', 'AD_SCHEDULE_ID']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ALERTRECIPIENT](../target/silver/tables/adempiere__ad_alertrecipient.md)

```yaml
relation: silver_ADEMPIERE.AD_ALERTRECIPIENT
source: ADEMPIERE.AD_ALERTRECIPIENT
grain: ['AD_ALERTRECIPIENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ALERTRECIPIENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_ALERT_ID']
references: ['relationships → ADEMPIERE__AD_ALERT."AD_ALERT_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ALERTRULE](../target/silver/tables/adempiere__ad_alertrule.md)

```yaml
relation: silver_ADEMPIERE.AD_ALERTRULE
source: ADEMPIERE.AD_ALERTRULE
grain: ['AD_ALERTRULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ALERTRULE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_ALERT_ID', 'SELECTCLAUSE', 'FROMCLAUSE', 'ISVALID']
references: ['relationships → ADEMPIERE__AD_ALERT."AD_ALERT_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ARCHIVE](../target/silver/tables/adempiere__ad_archive.md)

```yaml
relation: silver_ADEMPIERE.AD_ARCHIVE
source: ADEMPIERE.AD_ARCHIVE
grain: ['AD_ARCHIVE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ARCHIVE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISREPORT']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ATTACHMENT](../target/silver/tables/adempiere__ad_attachment.md)

```yaml
relation: silver_ADEMPIERE.AD_ATTACHMENT
source: ADEMPIERE.AD_ATTACHMENT
grain: ['AD_ATTACHMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ATTACHMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_TABLE_ID', 'TITLE']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID"']
accepted_values: ["TITLE ∈ ['.', 'laf', 'xml', 'zip']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ATTACHMENTNOTE](../target/silver/tables/adempiere__ad_attachmentnote.md)

```yaml
relation: silver_ADEMPIERE.AD_ATTACHMENTNOTE
source: ADEMPIERE.AD_ATTACHMENTNOTE
grain: ['AD_ATTACHMENTNOTE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ATTACHMENTNOTE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_ATTACHMENT_ID', 'AD_USER_ID', 'TITLE', 'TEXTMSG']
references: ['relationships → ADEMPIERE__AD_ATTACHMENT."AD_ATTACHMENT_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ATTRIBUTE](../target/silver/tables/adempiere__ad_attribute.md)

```yaml
relation: silver_ADEMPIERE.AD_ATTRIBUTE
source: ADEMPIERE.AD_ATTRIBUTE
grain: ['AD_ATTRIBUTE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ATTRIBUTE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_TABLE_ID', 'AD_REFERENCE_ID', 'ISREADONLY', 'ISUPDATEABLE', 'ISMANDATORY', 'ISENCRYPTED', 'ISSAMELINE', 'ISHEADING', 'ISFIELDONLY']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ATTRIBUTE_VALUE](../target/silver/tables/adempiere__ad_attribute_value.md)

```yaml
relation: silver_ADEMPIERE.AD_ATTRIBUTE_VALUE
source: ADEMPIERE.AD_ATTRIBUTE_VALUE
grain: ['AD_ATTRIBUTE_ID', 'RECORD_ID']
refresh: 0 * * * * (full)
not_null: ['AD_ATTRIBUTE_ID', 'RECORD_ID']
references: ['relationships → ADEMPIERE__AD_ATTRIBUTE."AD_ATTRIBUTE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_AUTHORIZATIONACCOUNT](../target/silver/tables/adempiere__ad_authorizationaccount.md)

```yaml
relation: silver_ADEMPIERE.AD_AUTHORIZATIONACCOUNT
source: ADEMPIERE.AD_AUTHORIZATIONACCOUNT
grain: ['AD_AUTHORIZATIONACCOUNT_ID']
refresh: 0 * * * * (full)
not_null: ['AD_AUTHORIZATIONACCOUNT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ISAUTHORIZED', 'ISACCESSREVOKED']
references: ['relationships → ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL."AD_AUTHORIZATIONCREDENTIAL_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["AD_AUTHORIZATIONSCOPES ∈ ['Calendar', 'Document', 'EMail', 'Profile', 'Storage']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_AUTHORIZATIONCREDENTIAL](../target/silver/tables/adempiere__ad_authorizationcredential.md)

```yaml
relation: silver_ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL
source: ADEMPIERE.AD_AUTHORIZATIONCREDENTIAL
grain: ['AD_AUTHORIZATIONCREDENTIAL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_AUTHORIZATIONCREDENTIAL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'AUTHORIZATIONCLIENTID', 'AUTHORIZATIONCLIENTSECRET', 'AUTHORIZATIONREDIRECTURL', 'AD_AUTHORIZATIONPROVIDER_ID', 'AD_AUTHORIZATIONSCOPELIST']
references: ['relationships → ADEMPIERE__AD_AUTHORIZATIONPROVIDER."AD_AUTHORIZATIONPROVIDER_ID"']
accepted_values: ["AD_AUTHORIZATIONSCOPELIST ∈ ['Calendar', 'Document', 'EMail', 'Profile', 'Storage']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_AUTHORIZATIONPROVIDER](../target/silver/tables/adempiere__ad_authorizationprovider.md)

```yaml
relation: silver_ADEMPIERE.AD_AUTHORIZATIONPROVIDER
source: ADEMPIERE.AD_AUTHORIZATIONPROVIDER
grain: ['AD_AUTHORIZATIONPROVIDER_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_AUTHORIZATIONPROVIDER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'AUTHORIZATIONENDPOINT', 'TOKENENDPOINT', 'AD_AUTHORIZATIONTYPE']
accepted_values: ["AD_AUTHORIZATIONTYPE ∈ ['OAuth2', 'SAML']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_AUTHORIZATIONSCOPEPROV](../target/silver/tables/adempiere__ad_authorizationscopeprov.md)

```yaml
relation: silver_ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV
source: ADEMPIERE.AD_AUTHORIZATIONSCOPEPROV
grain: ['AD_AUTHORIZATIONSCOPEPROV_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_AUTHORIZATIONSCOPEPROV_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_AUTHORIZATIONSCOPE', 'SCOPEURL']
references: ['relationships → ADEMPIERE__AD_AUTHORIZATIONPROVIDER."AD_AUTHORIZATIONPROVIDER_ID"']
accepted_values: ["AD_AUTHORIZATIONSCOPE ∈ ['Calendar', 'Document', 'EMail', 'Profile', 'Storage']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_BROADCASTMESSAGE](../target/silver/tables/adempiere__ad_broadcastmessage.md)

```yaml
relation: silver_ADEMPIERE.AD_BROADCASTMESSAGE
source: ADEMPIERE.AD_BROADCASTMESSAGE
grain: ['AD_BROADCASTMESSAGE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'BROADCASTFREQUENCY', 'BROADCASTTYPE', 'LOGACKNOWLEDGE', 'TARGET', 'AD_BROADCASTMESSAGE_ID']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"']
accepted_values: ["BROADCASTFREQUENCY ∈ ['A', 'E', 'J', 'O']", "BROADCASTTYPE ∈ ['I', 'IL', 'L']", "TARGET ∈ ['C', 'E', 'R', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_BROADCASTMESSAGE_TRL](../target/silver/tables/adempiere__ad_broadcastmessage_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_BROADCASTMESSAGE_TRL
source: ADEMPIERE.AD_BROADCASTMESSAGE_TRL
grain: ['AD_BROADCASTMESSAGE_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_BROADCASTMESSAGE_ID', 'AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_CHART](../target/silver/tables/adempiere__ad_chart.md)

```yaml
relation: silver_ADEMPIERE.AD_CHART
source: ADEMPIERE.AD_CHART
grain: ['AD_CHART_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CHART_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CHARTTYPE', 'CREATED', 'CREATEDBY', 'NAME', 'UPDATED', 'UPDATEDBY', 'ISDISPLAYLEGEND', 'CHARTORIENTATION', 'ISTIMESERIES', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["CHARTTYPE ∈ ['AC', 'AS', 'B3', 'B4', 'BC', 'BS', 'L3', 'LC', 'P3', 'PC', 'RC', 'WC']", "CHARTORIENTATION ∈ ['H', 'V']", "TIMEUNIT ∈ ['D', 'M', 'Q', 'W', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_CHARTDATASOURCE](../target/silver/tables/adempiere__ad_chartdatasource.md)

```yaml
relation: silver_ADEMPIERE.AD_CHARTDATASOURCE
source: ADEMPIERE.AD_CHARTDATASOURCE
grain: ['AD_CHARTDATASOURCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CHARTDATASOURCE_ID', 'AD_CHART_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ENTITYTYPE', 'FROMCLAUSE', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUECOLUMN']
references: ['relationships → ADEMPIERE__AD_CHART."AD_CHART_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_CHARTDATASOURCE_TRL](../target/silver/tables/adempiere__ad_chartdatasource_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_CHARTDATASOURCE_TRL
source: ADEMPIERE.AD_CHARTDATASOURCE_TRL
grain: ['AD_CHARTDATASOURCE_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_CHARTDATASOURCE_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CHARTDATASOURCE."AD_CHARTDATASOURCE_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_CHART_TRL](../target/silver/tables/adempiere__ad_chart_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_CHART_TRL
source: ADEMPIERE.AD_CHART_TRL
grain: ['AD_CHART_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_CHART_ID', 'AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CHART."AD_CHART_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_CLIENT](../target/silver/tables/adempiere__ad_client.md)

```yaml
relation: silver_ADEMPIERE.AD_CLIENT
source: ADEMPIERE.AD_CLIENT
grain: ['AD_CLIENT_ID']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ISMULTILINGUALDOCUMENT', 'ISSMTPAUTHORIZATION', 'ISUSEBETAFUNCTIONS', 'AUTOARCHIVE', 'MMPOLICY', 'ISPOSTIMMEDIATE', 'ISCOSTIMMEDIATE', 'STOREATTACHMENTSONFILESYSTEM', 'STOREARCHIVEONFILESYSTEM', 'ISUSEASP', 'ISSECURESMTP', 'AUTHENTICATIONTYPE']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID"', 'relationships → ADEMPIERE__AD_PASSWORDRULE."AD_PASSWORDRULE_ID"']
accepted_values: ["AUTOARCHIVE ∈ ['1', '2', '3', 'N']", "MMPOLICY ∈ ['F', 'L']", "AUTHENTICATIONTYPE ∈ ['AAS', 'APO', 'SSO']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_CLIENTINFO](../target/silver/tables/adempiere__ad_clientinfo.md)

```yaml
relation: silver_ADEMPIERE.AD_CLIENTINFO
source: ADEMPIERE.AD_CLIENTINFO
grain: ['AD_CLIENT_ID']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISDISCOUNTLINEAMT', 'ISCONFIRMONDOCCLOSE', 'ISCONFIRMONDOCVOID']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"', 'relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID"', 'relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_CLIENTSHARE](../target/silver/tables/adempiere__ad_clientshare.md)

```yaml
relation: silver_ADEMPIERE.AD_CLIENTSHARE
source: ADEMPIERE.AD_CLIENTSHARE
grain: ['AD_CLIENTSHARE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENTSHARE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_TABLE_ID', 'SHARETYPE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
accepted_values: ["SHARETYPE ∈ ['C', 'O', 'x']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_COLOR](../target/silver/tables/adempiere__ad_color.md)

```yaml
relation: silver_ADEMPIERE.AD_COLOR
source: ADEMPIERE.AD_COLOR
grain: ['AD_COLOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_COLOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISDEFAULT', 'COLORTYPE', 'RED', 'GREEN', 'BLUE', 'ALPHA', 'IMAGEALPHA']
references: ['relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"']
accepted_values: ["COLORTYPE ∈ ['F', 'G', 'L', 'T']", "STARTPOINT ∈ ['1', '2', '3', '4', '5', '6', '7', '8']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_COLOR_TRL](../target/silver/tables/adempiere__ad_color_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_COLOR_TRL
source: ADEMPIERE.AD_COLOR_TRL
grain: ['AD_COLOR_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_COLOR_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_COLOR."AD_COLOR_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_COLUMN](../target/silver/tables/adempiere__ad_column.md)

```yaml
relation: silver_ADEMPIERE.AD_COLUMN
source: ADEMPIERE.AD_COLUMN
grain: ['AD_COLUMN_ID']
refresh: 0 * * * * (full)
not_null: ['AD_COLUMN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'UPDATED', 'CREATEDBY', 'UPDATEDBY', 'NAME', 'VERSION', 'ENTITYTYPE', 'COLUMNNAME', 'AD_TABLE_ID', 'AD_REFERENCE_ID', 'ISKEY', 'ISPARENT', 'ISMANDATORY', 'ISUPDATEABLE', 'ISIDENTIFIER', 'ISTRANSLATED', 'ISENCRYPTED', 'ISSELECTIONCOLUMN', 'ISALWAYSUPDATEABLE', 'ISAUTOCOMPLETE', 'ISALLOWCOPY', 'ISSECURE', 'ISPARTITIONKEY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_CHART."AD_CHART_ID"', 'relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"', 'relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID"']
accepted_values: ["FKCONSTRAINTTYPE ∈ ['C', 'D', 'M', 'N', 'O', 'S', 'T']", "ISTOOLBARBUTTON ∈ ['B', 'N', 'Y']", "PARTITIONINGMETHOD ∈ ['L', 'R']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_COLUMN_ACCESS](../target/silver/tables/adempiere__ad_column_access.md)

```yaml
relation: silver_ADEMPIERE.AD_COLUMN_ACCESS
source: ADEMPIERE.AD_COLUMN_ACCESS
grain: ['AD_ROLE_ID', 'AD_COLUMN_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ROLE_ID', 'AD_COLUMN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISREADONLY', 'ISEXCLUDE']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_COLUMN_TRL](../target/silver/tables/adempiere__ad_column_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_COLUMN_TRL
source: ADEMPIERE.AD_COLUMN_TRL
grain: ['AD_COLUMN_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (full)
not_null: ['AD_COLUMN_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_CTXHELP](../target/silver/tables/adempiere__ad_ctxhelp.md)

```yaml
relation: silver_ADEMPIERE.AD_CTXHELP
source: ADEMPIERE.AD_CTXHELP
grain: ['AD_CTXHELP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_CTXHELP_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY']
accepted_values: ["CTXTYPE ∈ ['A', 'F', 'H', 'I', 'K', 'N', 'P', 'T', 'W']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_CTXHELPMSG](../target/silver/tables/adempiere__ad_ctxhelpmsg.md)

```yaml
relation: silver_ADEMPIERE.AD_CTXHELPMSG
source: ADEMPIERE.AD_CTXHELPMSG
grain: ['AD_CTXHELPMSG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_CTXHELP_ID', 'AD_CTXHELPMSG_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'MSGTEXT', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_CTXHELPMSG_TRL](../target/silver/tables/adempiere__ad_ctxhelpmsg_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_CTXHELPMSG_TRL
source: ADEMPIERE.AD_CTXHELPMSG_TRL
grain: ['AD_CTXHELPMSG_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_CTXHELPMSG_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'MSGTEXT', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CTXHELPMSG."AD_CTXHELPMSG_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_CTXHELPSUGGESTION](../target/silver/tables/adempiere__ad_ctxhelpsuggestion.md)

```yaml
relation: silver_ADEMPIERE.AD_CTXHELPSUGGESTION
source: ADEMPIERE.AD_CTXHELPSUGGESTION
grain: ['AD_CTXHELPSUGGESTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CTXHELPSUGGESTION_ID', 'AD_CLIENT_ID', 'AD_CTXHELP_ID', 'AD_CTXHELPMSG_ID', 'AD_CTXHELPSUGGESTION_UU', 'AD_LANGUAGE', 'AD_ORG_ID', 'AD_USERCLIENT_ID', 'AD_USER_ID', 'CREATED', 'CREATEDBY', 'MSGTEXT', 'ISACTIVE', 'ISAPPROVED', 'PROCESSED', 'UPDATED', 'UPDATEDBY', 'ISSAVEASTENANTCUSTOMIZATION']
references: ['relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID"', 'relationships → ADEMPIERE__AD_CTXHELPMSG."AD_CTXHELPMSG_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_DESKTOP](../target/silver/tables/adempiere__ad_desktop.md)

```yaml
relation: silver_ADEMPIERE.AD_DESKTOP
source: ADEMPIERE.AD_DESKTOP
grain: ['AD_DESKTOP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_DESKTOP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"', 'relationships → ADEMPIERE__AD_COLOR."AD_COLOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_DESKTOPWORKBENCH](../target/silver/tables/adempiere__ad_desktopworkbench.md)

```yaml
relation: silver_ADEMPIERE.AD_DESKTOPWORKBENCH
source: ADEMPIERE.AD_DESKTOPWORKBENCH
grain: ['AD_DESKTOPWORKBENCH_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_DESKTOPWORKBENCH_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_WORKBENCH_ID', 'AD_DESKTOP_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID"', 'relationships → ADEMPIERE__AD_DESKTOP."AD_DESKTOP_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_DESKTOP_TRL](../target/silver/tables/adempiere__ad_desktop_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_DESKTOP_TRL
source: ADEMPIERE.AD_DESKTOP_TRL
grain: ['AD_DESKTOP_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_DESKTOP_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_DESKTOP."AD_DESKTOP_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_DOCUMENT_ACTION_ACCESS](../target/silver/tables/adempiere__ad_document_action_access.md)

```yaml
relation: silver_ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS
source: ADEMPIERE.AD_DOCUMENT_ACTION_ACCESS
grain: ['AD_ROLE_ID', 'C_DOCTYPE_ID', 'AD_REF_LIST_ID']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_DOCTYPE_ID', 'AD_ROLE_ID', 'AD_REF_LIST_ID']
references: ['relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_REF_LIST."AD_REF_LIST_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ELEMENT](../target/silver/tables/adempiere__ad_element.md)

```yaml
relation: silver_ADEMPIERE.AD_ELEMENT
source: ADEMPIERE.AD_ELEMENT
grain: ['AD_ELEMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ELEMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'COLUMNNAME', 'ENTITYTYPE', 'NAME', 'PRINTNAME']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ELEMENT_TRL](../target/silver/tables/adempiere__ad_element_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_ELEMENT_TRL
source: ADEMPIERE.AD_ELEMENT_TRL
grain: ['AD_ELEMENT_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (full)
not_null: ['AD_ELEMENT_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PRINTNAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ENTITYTYPE](../target/silver/tables/adempiere__ad_entitytype.md)

```yaml
relation: silver_ADEMPIERE.AD_ENTITYTYPE
source: ADEMPIERE.AD_ENTITYTYPE
grain: ['ENTITYTYPE']
refresh: 0 * * * * (incremental)
not_null: ['ENTITYTYPE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'AD_ENTITYTYPE_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ERROR](../target/silver/tables/adempiere__ad_error.md)

```yaml
relation: silver_ADEMPIERE.AD_ERROR
source: ADEMPIERE.AD_ERROR
grain: ['AD_ERROR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ERROR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_FIELD](../target/silver/tables/adempiere__ad_field.md)

```yaml
relation: silver_ADEMPIERE.AD_FIELD
source: ADEMPIERE.AD_FIELD
grain: ['AD_FIELD_ID']
refresh: 0 * * * * (full)
not_null: ['AD_FIELD_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISCENTRALLYMAINTAINED', 'AD_TAB_ID', 'ISDISPLAYED', 'ISREADONLY', 'ISSAMELINE', 'ISHEADING', 'ISFIELDONLY', 'ISENCRYPTED', 'ENTITYTYPE', 'ISQUICKENTRY', 'ISDEFAULTFOCUS', 'ISQUICKFORM']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"', 'relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_CHART."AD_CHART_ID"']
accepted_values: ["OBSCURETYPE ∈ ['904', '944', 'A04', 'A44']", "ISMANDATORY ∈ ['N', 'Y']", "ISALLOWCOPY ∈ ['N', 'Y']", "ISUPDATEABLE ∈ ['N', 'Y']", "ISALWAYSUPDATEABLE ∈ ['N', 'Y']", "ISTOOLBARBUTTON ∈ ['B', 'N', 'Y']", "ISSELECTIONCOLUMN ∈ ['N', 'Y']", "ISHTML ∈ ['N', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_FIELDGROUP](../target/silver/tables/adempiere__ad_fieldgroup.md)

```yaml
relation: silver_ADEMPIERE.AD_FIELDGROUP
source: ADEMPIERE.AD_FIELDGROUP
grain: ['AD_FIELDGROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_FIELDGROUP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["FIELDGROUPTYPE ∈ ['C', 'D', 'L', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_FIELDGROUP_TRL](../target/silver/tables/adempiere__ad_fieldgroup_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_FIELDGROUP_TRL
source: ADEMPIERE.AD_FIELDGROUP_TRL
grain: ['AD_FIELDGROUP_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_FIELDGROUP_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_FIELDSUGGESTION](../target/silver/tables/adempiere__ad_fieldsuggestion.md)

```yaml
relation: silver_ADEMPIERE.AD_FIELDSUGGESTION
source: ADEMPIERE.AD_FIELDSUGGESTION
grain: ['AD_FIELDSUGGESTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_FIELD_ID', 'AD_FIELDSUGGESTION_ID', 'AD_FIELDSUGGESTION_UU', 'AD_LANGUAGE', 'AD_ORG_ID', 'AD_USERCLIENT_ID', 'AD_USER_ID', 'CREATED', 'CREATEDBY', 'FIELDSUGGESTIONTARGET', 'ISACTIVE', 'ISAPPROVED', 'ISUPDATEBASELANGUAGE', 'PROCESSED', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["FIELDSUGGESTIONTARGET ∈ ['E', 'F']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_FIELD_TRL](../target/silver/tables/adempiere__ad_field_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_FIELD_TRL
source: ADEMPIERE.AD_FIELD_TRL
grain: ['AD_FIELD_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (full)
not_null: ['AD_FIELD_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_FIND](../target/silver/tables/adempiere__ad_find.md)

```yaml
relation: silver_ADEMPIERE.AD_FIND
source: ADEMPIERE.AD_FIND
grain: ['AD_FIND_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_FIND_ID', 'FIND_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ANDOR', 'AD_COLUMN_ID', 'OPERATION', 'VALUE']
references: ['relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"']
accepted_values: ["ANDOR ∈ ['A', 'O']", "OPERATION ∈ ['!=', '<<', '<=', '==', '>=', '>>', 'AB', 'SQ', '~~']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_FORM](../target/silver/tables/adempiere__ad_form.md)

```yaml
relation: silver_ADEMPIERE.AD_FORM
source: ADEMPIERE.AD_FORM
grain: ['AD_FORM_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_FORM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ACCESSLEVEL', 'ENTITYTYPE', 'ISBETAFUNCTIONALITY']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID"']
accepted_values: ["ACCESSLEVEL ∈ ['1', '2', '3', '4', '6', '7']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_FORM_ACCESS](../target/silver/tables/adempiere__ad_form_access.md)

```yaml
relation: silver_ADEMPIERE.AD_FORM_ACCESS
source: ADEMPIERE.AD_FORM_ACCESS
grain: ['AD_FORM_ID', 'AD_ROLE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_FORM_ID', 'AD_ROLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISREADWRITE']
references: ['relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_FORM_TRL](../target/silver/tables/adempiere__ad_form_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_FORM_TRL
source: ADEMPIERE.AD_FORM_TRL
grain: ['AD_FORM_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_FORM_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_HOUSEKEEPING](../target/silver/tables/adempiere__ad_housekeeping.md)

```yaml
relation: silver_ADEMPIERE.AD_HOUSEKEEPING
source: ADEMPIERE.AD_HOUSEKEEPING
grain: ['AD_HOUSEKEEPING_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_HOUSEKEEPING_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_IMAGE](../target/silver/tables/adempiere__ad_image.md)

```yaml
relation: silver_ADEMPIERE.AD_IMAGE
source: ADEMPIERE.AD_IMAGE
grain: ['AD_IMAGE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_IMAGE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_IMPFORMAT](../target/silver/tables/adempiere__ad_impformat.md)

```yaml
relation: silver_ADEMPIERE.AD_IMPFORMAT
source: ADEMPIERE.AD_IMPFORMAT
grain: ['AD_IMPFORMAT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_IMPFORMAT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_TABLE_ID', 'FORMATTYPE', 'PROCESSING']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
accepted_values: ["FORMATTYPE ∈ ['C', 'F', 'T', 'U', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_IMPFORMAT_ROW](../target/silver/tables/adempiere__ad_impformat_row.md)

```yaml
relation: silver_ADEMPIERE.AD_IMPFORMAT_ROW
source: ADEMPIERE.AD_IMPFORMAT_ROW
grain: ['AD_IMPFORMAT_ROW_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_IMPFORMAT_ROW_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_IMPFORMAT_ID', 'SEQNO', 'NAME', 'AD_COLUMN_ID', 'DATATYPE', 'DECIMALPOINT', 'DIVIDEBY100']
references: ['relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"']
accepted_values: ["DATATYPE ∈ ['C', 'D', 'N', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_IMPORTTEMPLATE](../target/silver/tables/adempiere__ad_importtemplate.md)

```yaml
relation: silver_ADEMPIERE.AD_IMPORTTEMPLATE
source: ADEMPIERE.AD_IMPORTTEMPLATE
grain: ['AD_IMPORTTEMPLATE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_IMPORTTEMPLATE_ID', 'AD_ORG_ID', 'AD_TAB_ID', 'AD_WINDOW_ID', 'CHARACTERSET', 'CREATED', 'CREATEDBY', 'CSVHEADER', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'SEPARATORCHAR', 'QUOTECHAR', 'IMPORTTEMPLATETYPE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["IMPORTTEMPLATETYPE ∈ ['CSV', 'XLS', 'XLSX']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_IMPORTTEMPLATEACCESS](../target/silver/tables/adempiere__ad_importtemplateaccess.md)

```yaml
relation: silver_ADEMPIERE.AD_IMPORTTEMPLATEACCESS
source: ADEMPIERE.AD_IMPORTTEMPLATEACCESS
grain: ['AD_IMPORTTEMPLATEACCESS_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_IMPORTTEMPLATEACCESS_ID', 'CREATED', 'UPDATED']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_IMPORTTEMPLATE."AD_IMPORTTEMPLATE_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_INDEXCOLUMN](../target/silver/tables/adempiere__ad_indexcolumn.md)

```yaml
relation: silver_ADEMPIERE.AD_INDEXCOLUMN
source: ADEMPIERE.AD_INDEXCOLUMN
grain: ['AD_INDEXCOLUMN_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_INDEXCOLUMN_ID', 'AD_ORG_ID', 'AD_TABLEINDEX_ID', 'CREATED', 'CREATEDBY', 'ENTITYTYPE', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_TABLEINDEX."AD_TABLEINDEX_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_INFOCOLUMN](../target/silver/tables/adempiere__ad_infocolumn.md)

```yaml
relation: silver_ADEMPIERE.AD_INFOCOLUMN
source: ADEMPIERE.AD_INFOCOLUMN
grain: ['AD_INFOCOLUMN_ID']
refresh: 0 * * * * (full)
not_null: ['AD_INFOCOLUMN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_INFOWINDOW_ID', 'ENTITYTYPE', 'SELECTCLAUSE', 'SEQNO', 'ISDISPLAYED', 'ISQUERYCRITERIA', 'AD_REFERENCE_ID', 'ISCENTRALLYMAINTAINED', 'COLUMNNAME', 'ISIDENTIFIER', 'ISMANDATORY', 'ISREADONLY', 'ISAUTOCOMPLETE', 'ISQUERYAFTERCHANGE', 'ISRANGE']
references: ['relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"']
accepted_values: ["QUERYOPERATOR ∈ ['!=', '<', '<=', '=', '>', '>=', 'LIKE', 'Like']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_INFOCOLUMN_TRL](../target/silver/tables/adempiere__ad_infocolumn_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_INFOCOLUMN_TRL
source: ADEMPIERE.AD_INFOCOLUMN_TRL
grain: ['AD_INFOCOLUMN_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_INFOCOLUMN_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'NAME']
references: ['relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_INFOPROCESS](../target/silver/tables/adempiere__ad_infoprocess.md)

```yaml
relation: silver_ADEMPIERE.AD_INFOPROCESS
source: ADEMPIERE.AD_INFOPROCESS
grain: ['AD_INFOPROCESS_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_INFOPROCESS_ID', 'AD_INFOPROCESS_UU', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'SEQNO', 'AD_PROCESS_ID', 'LAYOUTTYPE', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"', 'relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["LAYOUTTYPE ∈ ['B', 'L', 'M']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_INFORELATED](../target/silver/tables/adempiere__ad_inforelated.md)

```yaml
relation: silver_ADEMPIERE.AD_INFORELATED
source: ADEMPIERE.AD_INFORELATED
grain: ['AD_INFORELATED_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_INFORELATED_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_INFOWINDOW_ID', 'SEQNO', 'RELATEDINFO_ID', 'RELATEDCOLUMN_ID', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"', 'relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"', 'relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID"', 'relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_INFOWINDOW](../target/silver/tables/adempiere__ad_infowindow.md)

```yaml
relation: silver_ADEMPIERE.AD_INFOWINDOW
source: ADEMPIERE.AD_INFOWINDOW
grain: ['AD_INFOWINDOW_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_INFOWINDOW_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_TABLE_ID', 'ENTITYTYPE', 'FROMCLAUSE', 'ISDEFAULT', 'ISDISTINCT', 'ISVALID', 'ISSHOWINDASHBOARD', 'MAXQUERYRECORDS', 'PAGINGSIZE']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_INFOWINDOW_ACCESS](../target/silver/tables/adempiere__ad_infowindow_access.md)

```yaml
relation: silver_ADEMPIERE.AD_INFOWINDOW_ACCESS
source: ADEMPIERE.AD_INFOWINDOW_ACCESS
grain: ['AD_ROLE_ID', 'AD_INFOWINDOW_ID']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_INFOWINDOW_ID', 'AD_ORG_ID', 'AD_ROLE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_INFOWINDOW_TRL](../target/silver/tables/adempiere__ad_infowindow_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_INFOWINDOW_TRL
source: ADEMPIERE.AD_INFOWINDOW_TRL
grain: ['AD_INFOWINDOW_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_INFOWINDOW_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'NAME']
references: ['relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ISSUE](../target/silver/tables/adempiere__ad_issue.md)

```yaml
relation: silver_ADEMPIERE.AD_ISSUE
source: ADEMPIERE.AD_ISSUE
grain: ['AD_ISSUE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ISSUE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'RELEASENO', 'VERSION', 'NAME', 'USERNAME', 'ISSUESUMMARY', 'PROCESSED', 'SYSTEMSTATUS']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID"', 'relationships → ADEMPIERE__R_ISSUEKNOWN."R_ISSUEKNOWN_ID"', 'relationships → ADEMPIERE__R_ISSUEPROJECT."R_ISSUEPROJECT_ID"', 'relationships → ADEMPIERE__R_ISSUEUSER."R_ISSUEUSER_ID"', 'relationships → ADEMPIERE__R_ISSUESYSTEM."R_ISSUESYSTEM_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"']
accepted_values: ["SYSTEMSTATUS ∈ ['E', 'I', 'P']", "ISSUESOURCE ∈ ['B', 'D', 'F', 'I', 'P', 'R', 'T', 'W', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_LABEL](../target/silver/tables/adempiere__ad_label.md)

```yaml
relation: silver_ADEMPIERE.AD_LABEL
source: ADEMPIERE.AD_LABEL
grain: ['AD_LABEL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_LABEL_ID', 'NAME']
references: ['relationships → ADEMPIERE__AD_LABELCATEGORY."AD_LABELCATEGORY_ID"', 'relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_LABELASSIGNMENT](../target/silver/tables/adempiere__ad_labelassignment.md)

```yaml
relation: silver_ADEMPIERE.AD_LABELASSIGNMENT
source: ADEMPIERE.AD_LABELASSIGNMENT
grain: ['AD_LABELASSIGNMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_LABELASSIGNMENT_ID', 'AD_LABEL_ID', 'AD_TABLE_ID']
references: ['relationships → ADEMPIERE__AD_LABEL."AD_LABEL_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_LABELCATEGORY](../target/silver/tables/adempiere__ad_labelcategory.md)

```yaml
relation: silver_ADEMPIERE.AD_LABELCATEGORY
source: ADEMPIERE.AD_LABELCATEGORY
grain: ['AD_LABELCATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_LABELCATEGORY_ID', 'NAME']
references: ['relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_LABELCATEGORYTABLE](../target/silver/tables/adempiere__ad_labelcategorytable.md)

```yaml
relation: silver_ADEMPIERE.AD_LABELCATEGORYTABLE
source: ADEMPIERE.AD_LABELCATEGORYTABLE
grain: ['AD_LABELCATEGORYTABLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_LABELCATEGORYTABLE_ID', 'AD_LABELCATEGORY_ID', 'AD_TABLE_ID']
references: ['relationships → ADEMPIERE__AD_LABELCATEGORY."AD_LABELCATEGORY_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_LABELCATEGORY_TRL](../target/silver/tables/adempiere__ad_labelcategory_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_LABELCATEGORY_TRL
source: ADEMPIERE.AD_LABELCATEGORY_TRL
grain: ['AD_LANGUAGE', 'AD_LABELCATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LABELCATEGORY_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LABELCATEGORY."AD_LABELCATEGORY_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_LABELPRINTER](../target/silver/tables/adempiere__ad_labelprinter.md)

```yaml
relation: silver_ADEMPIERE.AD_LABELPRINTER
source: ADEMPIERE.AD_LABELPRINTER
grain: ['AD_LABELPRINTER_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_LABELPRINTER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_LABELPRINTERFUNCTION](../target/silver/tables/adempiere__ad_labelprinterfunction.md)

```yaml
relation: silver_ADEMPIERE.AD_LABELPRINTERFUNCTION
source: ADEMPIERE.AD_LABELPRINTERFUNCTION
grain: ['AD_LABELPRINTERFUNCTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_LABELPRINTERFUNCTION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_LABELPRINTER_ID', 'ISXYPOSITION']
references: ['relationships → ADEMPIERE__AD_LABELPRINTER."AD_LABELPRINTER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_LABEL_TRL](../target/silver/tables/adempiere__ad_label_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_LABEL_TRL
source: ADEMPIERE.AD_LABEL_TRL
grain: ['AD_LANGUAGE', 'AD_LABEL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LABEL_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LABEL."AD_LABEL_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_LANGUAGE](../target/silver/tables/adempiere__ad_language.md)

```yaml
relation: silver_ADEMPIERE.AD_LANGUAGE
source: ADEMPIERE.AD_LANGUAGE
grain: ['AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISBASELANGUAGE', 'ISSYSTEMLANGUAGE', 'AD_LANGUAGE_ID', 'PRINTNAME']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_PRINTPAPER."AD_PRINTPAPER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_LDAPACCESS](../target/silver/tables/adempiere__ad_ldapaccess.md)

```yaml
relation: silver_ADEMPIERE.AD_LDAPACCESS
source: ADEMPIERE.AD_LDAPACCESS
grain: ['AD_LDAPACCESS_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_LDAPACCESS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_LDAPPROCESSOR_ID', 'ISERROR']
references: ['relationships → ADEMPIERE__AD_LDAPPROCESSOR."AD_LDAPPROCESSOR_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__R_INTERESTAREA."R_INTERESTAREA_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_LDAPPROCESSOR](../target/silver/tables/adempiere__ad_ldapprocessor.md)

```yaml
relation: silver_ADEMPIERE.AD_LDAPPROCESSOR
source: ADEMPIERE.AD_LDAPPROCESSOR
grain: ['AD_LDAPPROCESSOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_LDAPPROCESSOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISACTIVE', 'NAME', 'LDAPPORT', 'SUPERVISOR_ID', 'KEEPLOGDAYS']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_MENU](../target/silver/tables/adempiere__ad_menu.md)

```yaml
relation: silver_ADEMPIERE.AD_MENU
source: ADEMPIERE.AD_MENU
grain: ['AD_MENU_ID']
refresh: 0 * * * * (full)
not_null: ['AD_MENU_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'NAME', 'UPDATEDBY', 'ISSUMMARY', 'ISSOTRX', 'ISREADONLY', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__AD_TASK."AD_TASK_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"']
accepted_values: ["ACTION ∈ ['B', 'D', 'F', 'I', 'P', 'R', 'T', 'W', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_MENU_TRL](../target/silver/tables/adempiere__ad_menu_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_MENU_TRL
source: ADEMPIERE.AD_MENU_TRL
grain: ['AD_MENU_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (full)
not_null: ['AD_MENU_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_MENU."AD_MENU_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_MESSAGE](../target/silver/tables/adempiere__ad_message.md)

```yaml
relation: silver_ADEMPIERE.AD_MESSAGE
source: ADEMPIERE.AD_MESSAGE
grain: ['AD_MESSAGE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_MESSAGE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'MSGTEXT', 'MSGTYPE', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["MSGTYPE ∈ ['E', 'I', 'M']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_MESSAGE_TRL](../target/silver/tables/adempiere__ad_message_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_MESSAGE_TRL
source: ADEMPIERE.AD_MESSAGE_TRL
grain: ['AD_MESSAGE_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_MESSAGE_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'MSGTEXT', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_MIGRATIONSCRIPT](../target/silver/tables/adempiere__ad_migrationscript.md)

```yaml
relation: silver_ADEMPIERE.AD_MIGRATIONSCRIPT
source: ADEMPIERE.AD_MIGRATIONSCRIPT
grain: ['AD_MIGRATIONSCRIPT_ID']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_MIGRATIONSCRIPT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'PROJECTNAME', 'RELEASENO', 'STATUS', 'UPDATED', 'UPDATEDBY', 'ISAPPLY', 'FILENAME']
accepted_values: ["STATUS ∈ ['CO', 'ER', 'IP']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_MODELGENERATORTEMPLATE](../target/silver/tables/adempiere__ad_modelgeneratortemplate.md)

```yaml
relation: silver_ADEMPIERE.AD_MODELGENERATORTEMPLATE
source: ADEMPIERE.AD_MODELGENERATORTEMPLATE
grain: ['AD_MODELGENERATORTEMPLATE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_MODELGENERATORTEMPLATE_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_MODELVALIDATOR](../target/silver/tables/adempiere__ad_modelvalidator.md)

```yaml
relation: silver_ADEMPIERE.AD_MODELVALIDATOR
source: ADEMPIERE.AD_MODELVALIDATOR
grain: ['AD_MODELVALIDATOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_MODELVALIDATOR_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISACTIVE', 'NAME', 'ENTITYTYPE', 'MODELVALIDATIONCLASS']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_MODIFICATION](../target/silver/tables/adempiere__ad_modification.md)

```yaml
relation: silver_ADEMPIERE.AD_MODIFICATION
source: ADEMPIERE.AD_MODIFICATION
grain: ['AD_MODIFICATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_MODIFICATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'SEQNO', 'NAME', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_NOTE](../target/silver/tables/adempiere__ad_note.md)

```yaml
relation: silver_ADEMPIERE.AD_NOTE
source: ADEMPIERE.AD_NOTE
grain: ['AD_NOTE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_NOTE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_MESSAGE_ID']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_WF_ACTIVITY."AD_WF_ACTIVITY_ID"', 'relationships → ADEMPIERE__AD_BROADCASTMESSAGE."AD_BROADCASTMESSAGE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ORG](../target/silver/tables/adempiere__ad_org.md)

```yaml
relation: silver_ADEMPIERE.AD_ORG
source: ADEMPIERE.AD_ORG
grain: ['AD_ORG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ORG_ID', 'AD_CLIENT_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ISSUMMARY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ORGINFO](../target/silver/tables/adempiere__ad_orginfo.md)

```yaml
relation: silver_ADEMPIERE.AD_ORGINFO
source: ADEMPIERE.AD_ORGINFO
grain: ['AD_ORG_ID']
refresh: 0 * * * * (full)
not_null: ['AD_ORG_ID', 'AD_CLIENT_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DUNS', 'TAXID']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__C_BANK."C_BANK_ID"', 'relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ORGTYPE](../target/silver/tables/adempiere__ad_orgtype.md)

```yaml
relation: silver_ADEMPIERE.AD_ORGTYPE
source: ADEMPIERE.AD_ORGTYPE
grain: ['AD_ORGTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ORGTYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PACKAGE_EXP](../target/silver/tables/adempiere__ad_package_exp.md)

```yaml
relation: silver_ADEMPIERE.AD_PACKAGE_EXP
source: ADEMPIERE.AD_PACKAGE_EXP
grain: ['AD_PACKAGE_EXP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PACKAGE_EXP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PROCESSING', 'PK_VERSION', 'ISEXPORTDICTIONARYENTITY']
accepted_values: ["AD_PACKAGE_TYPE ∈ ['L', 'R', 'X']", "RELEASENO ∈ ['Release 2.5.2a', 'Release 2.5.2b', 'Release 2.5.2c', 'Release 2.5.2d', 'Release 2.5.2e', 'Release 2.5.3a', 'Release 2.5.3b', 'Release 3.1.0', 'Release 3.2.0', 'Release 3.3.0', 'all']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PACKAGE_EXP_COMMON](../target/silver/tables/adempiere__ad_package_exp_common.md)

```yaml
relation: silver_ADEMPIERE.AD_PACKAGE_EXP_COMMON
source: ADEMPIERE.AD_PACKAGE_EXP_COMMON
grain: ['AD_PACKAGE_EXP_COMMON_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PACKAGE_EXP_COMMON_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID"', 'relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_MENU."AD_MENU_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PACKAGE_EXP_DETAIL](../target/silver/tables/adempiere__ad_package_exp_detail.md)

```yaml
relation: silver_ADEMPIERE.AD_PACKAGE_EXP_DETAIL
source: ADEMPIERE.AD_PACKAGE_EXP_DETAIL
grain: ['AD_PACKAGE_EXP_DETAIL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PACKAGE_EXP_DETAIL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'TYPE', 'PROCESSING', 'AD_PACKAGE_EXP_ID']
references: ['relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID"', 'relationships → ADEMPIERE__AD_MENU."AD_MENU_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID"', 'relationships → ADEMPIERE__AD_PACKAGE_EXP."AD_PACKAGE_EXP_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_MODELVALIDATOR."AD_MODELVALIDATOR_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."AD_ENTITYTYPE_ID"', 'relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"']
accepted_values: ["DBTYPE ∈ ['ALL', 'DB2', 'Firebird', 'MySQL', 'Oracle', 'Postgres', 'SQL', 'Sybase']", "TYPE ∈ ['B', 'C', 'D', 'DS', 'ET', 'F', 'IMP', 'IW', 'M', 'MSG', 'MV', 'P', 'PFT', 'R', 'REF', 'S', 'SCJ', 'SH', 'SNI', 'SQL', 'SQM', 'T', 'V', 'W', 'X']", "RELEASENO ∈ ['Release 2.5.2a', 'Release 2.5.2b', 'Release 2.5.2c', 'Release 2.5.2d', 'Release 2.5.2e', 'Release 2.5.3a', 'Release 2.5.3b', 'Release 3.1.0', 'Release 3.2.0', 'Release 3.3.0', 'all']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PACKAGE_IMP](../target/silver/tables/adempiere__ad_package_imp.md)

```yaml
relation: silver_ADEMPIERE.AD_PACKAGE_IMP
source: ADEMPIERE.AD_PACKAGE_IMP
grain: ['AD_PACKAGE_IMP_ID']
refresh: 0 * * * * (full)
not_null: ['AD_PACKAGE_IMP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PROCESSING']
references: ['relationships → ADEMPIERE__AD_PACKAGE_IMP_PROC."AD_PACKAGE_IMP_PROC_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PACKAGE_IMP_BACKUP](../target/silver/tables/adempiere__ad_package_imp_backup.md)

```yaml
relation: silver_ADEMPIERE.AD_PACKAGE_IMP_BACKUP
source: ADEMPIERE.AD_PACKAGE_IMP_BACKUP
grain: ['AD_PACKAGE_IMP_BACKUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PACKAGE_IMP_BACKUP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_PACKAGE_IMP_ID', 'AD_PACKAGE_IMP_DETAIL_ID']
references: ['relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PACKAGE_IMP_DETAIL](../target/silver/tables/adempiere__ad_package_imp_detail.md)

```yaml
relation: silver_ADEMPIERE.AD_PACKAGE_IMP_DETAIL
source: ADEMPIERE.AD_PACKAGE_IMP_DETAIL
grain: ['AD_PACKAGE_IMP_DETAIL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PACKAGE_IMP_DETAIL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_PACKAGE_IMP_ID', 'RECORD_ID']
references: ['relationships → ADEMPIERE__AD_PACKAGE_IMP."AD_PACKAGE_IMP_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PACKAGE_IMP_INST](../target/silver/tables/adempiere__ad_package_imp_inst.md)

```yaml
relation: silver_ADEMPIERE.AD_PACKAGE_IMP_INST
source: ADEMPIERE.AD_PACKAGE_IMP_INST
grain: ['AD_PACKAGE_IMP_INST_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PACKAGE_IMP_INST_ID', 'CREATED', 'UPDATED']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PACKAGE_IMP_PROC](../target/silver/tables/adempiere__ad_package_imp_proc.md)

```yaml
relation: silver_ADEMPIERE.AD_PACKAGE_IMP_PROC
source: ADEMPIERE.AD_PACKAGE_IMP_PROC
grain: ['AD_PACKAGE_IMP_PROC_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PACKAGE_IMP_PROC_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_PACKAGE_SOURCE_TYPE', 'NAME']
accepted_values: ["AD_PACKAGE_SOURCE_TYPE ∈ ['File', 'WS']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PACKAGE_UUID_MAP](../target/silver/tables/adempiere__ad_package_uuid_map.md)

```yaml
relation: silver_ADEMPIERE.AD_PACKAGE_UUID_MAP
source: ADEMPIERE.AD_PACKAGE_UUID_MAP
grain: ['AD_PACKAGE_UUID_MAP_ID']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_PACKAGE_UUID_MAP_ID', 'AD_PACKAGE_UUID_MAP_UU', 'AD_TABLE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'SOURCE_UUID', 'TARGET_UUID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PASSWORDRULE](../target/silver/tables/adempiere__ad_passwordrule.md)

```yaml
relation: silver_ADEMPIERE.AD_PASSWORDRULE
source: ADEMPIERE.AD_PASSWORDRULE
grain: ['AD_PASSWORDRULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_PASSWORDRULE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PASSWORD_HISTORY](../target/silver/tables/adempiere__ad_password_history.md)

```yaml
relation: silver_ADEMPIERE.AD_PASSWORD_HISTORY
source: ADEMPIERE.AD_PASSWORD_HISTORY
grain: ['AD_PASSWORD_HISTORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PASSWORD_HISTORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PINSTANCE](../target/silver/tables/adempiere__ad_pinstance.md)

```yaml
relation: silver_ADEMPIERE.AD_PINSTANCE
source: ADEMPIERE.AD_PINSTANCE
grain: ['AD_PINSTANCE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_PINSTANCE_ID', 'AD_PROCESS_ID', 'RECORD_ID', 'ISPROCESSING', 'CREATED', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE_ID"', 'relationships → ADEMPIERE__AD_SESSION."AD_SESSION_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
accepted_values: ["NOTIFICATIONTYPE ∈ ['B', 'E', 'N', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PINSTANCE_PARA](../target/silver/tables/adempiere__ad_pinstance_para.md)

```yaml
relation: silver_ADEMPIERE.AD_PINSTANCE_PARA
source: ADEMPIERE.AD_PINSTANCE_PARA
grain: ['AD_PINSTANCE_ID', 'SEQNO']
refresh: 0 * * * * (incremental)
not_null: ['AD_PINSTANCE_ID', 'SEQNO', 'CREATED', 'UPDATED', 'ISNOTCLAUSE']
references: ['relationships → ADEMPIERE__AD_PINSTANCE."AD_PINSTANCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_POSTIT](../target/silver/tables/adempiere__ad_postit.md)

```yaml
relation: silver_ADEMPIERE.AD_POSTIT
source: ADEMPIERE.AD_POSTIT
grain: ['AD_POSTIT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_POSTIT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PREFERENCE](../target/silver/tables/adempiere__ad_preference.md)

```yaml
relation: silver_ADEMPIERE.AD_PREFERENCE
source: ADEMPIERE.AD_PREFERENCE
grain: ['AD_PREFERENCE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_PREFERENCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ATTRIBUTE', 'VALUE', 'PREFERENCEFOR']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"', 'relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"']
accepted_values: ["PREFERENCEFOR ∈ ['I', 'P', 'W', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTCOLOR](../target/silver/tables/adempiere__ad_printcolor.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTCOLOR
source: ADEMPIERE.AD_PRINTCOLOR
grain: ['AD_PRINTCOLOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PRINTCOLOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISDEFAULT', 'CODE']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTCOLOR_TRL](../target/silver/tables/adempiere__ad_printcolor_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTCOLOR_TRL
source: ADEMPIERE.AD_PRINTCOLOR_TRL
grain: ['AD_LANGUAGE', 'AD_PRINTCOLOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'AD_PRINTCOLOR_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTFONT](../target/silver/tables/adempiere__ad_printfont.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTFONT
source: ADEMPIERE.AD_PRINTFONT
grain: ['AD_PRINTFONT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PRINTFONT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISDEFAULT', 'CODE']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTFORM](../target/silver/tables/adempiere__ad_printform.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTFORM
source: ADEMPIERE.AD_PRINTFORM
grain: ['AD_PRINTFORM_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PRINTFORM_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTFORMAT](../target/silver/tables/adempiere__ad_printformat.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTFORMAT
source: ADEMPIERE.AD_PRINTFORMAT
grain: ['AD_PRINTFORMAT_ID']
refresh: 0 * * * * (full)
not_null: ['AD_PRINTFORMAT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTABLEBASED', 'ISFORM', 'AD_TABLE_ID', 'AD_PRINTPAPER_ID', 'AD_PRINTCOLOR_ID', 'AD_PRINTFONT_ID', 'ISSTANDARDHEADERFOOTER', 'HEADERMARGIN', 'FOOTERMARGIN', 'ISDEFAULT', 'ISBREAKPAGEPERRECORD']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_PRINTPAPER."AD_PRINTPAPER_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID"', 'relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID"', 'relationships → ADEMPIERE__AD_PRINTTABLEFORMAT."AD_PRINTTABLEFORMAT_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_PRINTHEADERFOOTER."AD_PRINTHEADERFOOTER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTFORMATITEM](../target/silver/tables/adempiere__ad_printformatitem.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTFORMATITEM
source: ADEMPIERE.AD_PRINTFORMATITEM
grain: ['AD_PRINTFORMATITEM_ID']
refresh: 0 * * * * (full)
not_null: ['AD_PRINTFORMATITEM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_PRINTFORMAT_ID', 'NAME', 'ISPRINTED', 'PRINTAREATYPE', 'SEQNO', 'PRINTFORMATTYPE', 'ISRELATIVEPOSITION', 'ISNEXTLINE', 'XSPACE', 'YSPACE', 'XPOSITION', 'YPOSITION', 'MAXWIDTH', 'ISHEIGHTONELINE', 'MAXHEIGHT', 'FIELDALIGNMENTTYPE', 'LINEALIGNMENTTYPE', 'ISORDERBY', 'SORTNO', 'ISGROUPBY', 'ISPAGEBREAK', 'ISSUMMARIZED', 'IMAGEISATTACHED', 'ISAVERAGED', 'ISCOUNTED', 'ISSETNLPOSITION', 'ISSUPPRESSNULL', 'ISFIXEDWIDTH', 'ISNEXTPAGE', 'ISMINCALC', 'ISMAXCALC', 'ISRUNNINGTOTAL', 'ISVARIANCECALC', 'ISDEVIATIONCALC', 'ISFILLEDRECTANGLE', 'ISCENTRALLYMAINTAINED', 'ISIMAGEFIELD', 'ISSUPPRESSREPEATS', 'ISDESC', 'ISPRINTBARCODETEXT', 'ISPRINTINSTANCEATTRIBUTES']
references: ['relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID"', 'relationships → ADEMPIERE__AD_PRINTGRAPH."AD_PRINTGRAPH_ID"', 'relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"']
accepted_values: ["PRINTAREATYPE ∈ ['C', 'F', 'H']", "PRINTFORMATTYPE ∈ ['F', 'I', 'L', 'P', 'R', 'S', 'T']", "FIELDALIGNMENTTYPE ∈ ['B', 'C', 'D', 'L', 'T']", "LINEALIGNMENTTYPE ∈ ['C', 'L', 'T', 'X']", "SHAPETYPE ∈ ['3', 'N', 'O', 'R']", "BARCODETYPE ∈ ['28A', '28B', '28C', '2o9', '39C', '39c', '3O9', '3o9', '417', 'C14', 'C18', 'C28', 'C39', 'COD', 'E13', 'E28', 'GTN', 'MON', 'NW7', 'QRC', 'SID', 'U28', 'UPA', 'US3', 'US4', 'USP', 'c39', 'us3']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTFORMATITEM_TRL](../target/silver/tables/adempiere__ad_printformatitem_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTFORMATITEM_TRL
source: ADEMPIERE.AD_PRINTFORMATITEM_TRL
grain: ['AD_PRINTFORMATITEM_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (full)
not_null: ['AD_PRINTFORMATITEM_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'NAME']
references: ['relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTFORMAT_TRL](../target/silver/tables/adempiere__ad_printformat_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTFORMAT_TRL
source: ADEMPIERE.AD_PRINTFORMAT_TRL
grain: ['AD_PRINTFORMAT_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (full)
not_null: ['AD_PRINTFORMAT_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTGRAPH](../target/silver/tables/adempiere__ad_printgraph.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTGRAPH
source: ADEMPIERE.AD_PRINTGRAPH
grain: ['AD_PRINTGRAPH_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PRINTGRAPH_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'GRAPHTYPE', 'DESCRIPTION_PRINTFORMATITEM_ID', 'DATA_PRINTFORMATITEM_ID', 'AD_PRINTFORMAT_ID']
references: ['relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMATITEM."AD_PRINTFORMATITEM_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"']
accepted_values: ["GRAPHTYPE ∈ ['B', 'L', 'P']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTHEADERFOOTER](../target/silver/tables/adempiere__ad_printheaderfooter.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTHEADERFOOTER
source: ADEMPIERE.AD_PRINTHEADERFOOTER
grain: ['AD_PRINTHEADERFOOTER_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_PRINTHEADERFOOTER_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'SOURCECLASSNAME', 'UPDATED', 'UPDATEDBY']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTLABEL](../target/silver/tables/adempiere__ad_printlabel.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTLABEL
source: ADEMPIERE.AD_PRINTLABEL
grain: ['AD_PRINTLABEL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PRINTLABEL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_TABLE_ID', 'ISLANDSCAPE', 'LABELHEIGHT', 'LABELWIDTH', 'AD_LABELPRINTER_ID']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_LABELPRINTER."AD_LABELPRINTER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTLABELLINE](../target/silver/tables/adempiere__ad_printlabelline.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTLABELLINE
source: ADEMPIERE.AD_PRINTLABELLINE
grain: ['AD_PRINTLABELLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PRINTLABELLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_PRINTLABEL_ID', 'NAME', 'SEQNO', 'LABELFORMATTYPE', 'AD_LABELPRINTERFUNCTION_ID', 'XPOSITION', 'YPOSITION']
references: ['relationships → ADEMPIERE__AD_PRINTLABEL."AD_PRINTLABEL_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_LABELPRINTERFUNCTION."AD_LABELPRINTERFUNCTION_ID"']
accepted_values: ["LABELFORMATTYPE ∈ ['F', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTLABELLINE_TRL](../target/silver/tables/adempiere__ad_printlabelline_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTLABELLINE_TRL
source: ADEMPIERE.AD_PRINTLABELLINE_TRL
grain: ['AD_PRINTLABELLINE_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_PRINTLABELLINE_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_PRINTLABELLINE."AD_PRINTLABELLINE_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTPAPER](../target/silver/tables/adempiere__ad_printpaper.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTPAPER
source: ADEMPIERE.AD_PRINTPAPER
grain: ['AD_PRINTPAPER_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PRINTPAPER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISDEFAULT', 'ISLANDSCAPE', 'CODE', 'MARGINTOP', 'MARGINLEFT', 'MARGINRIGHT', 'MARGINBOTTOM']
accepted_values: ["DIMENSIONUNITS ∈ ['I', 'M']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRINTTABLEFORMAT](../target/silver/tables/adempiere__ad_printtableformat.md)

```yaml
relation: silver_ADEMPIERE.AD_PRINTTABLEFORMAT
source: ADEMPIERE.AD_PRINTTABLEFORMAT
grain: ['AD_PRINTTABLEFORMAT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PRINTTABLEFORMAT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISPAINTBOUNDARYLINES', 'ISPAINTHLINES', 'ISPAINTVLINES', 'ISPRINTFUNCTIONSYMBOLS', 'NAME', 'ISDEFAULT', 'ISPAINTHEADERLINES', 'ISMULTILINEHEADER']
references: ['relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"']
accepted_values: ["HDRSTROKETYPE ∈ ['2', 'D', 'S', 'd']", "LINESTROKETYPE ∈ ['2', 'D', 'S', 'd']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PRIVATE_ACCESS](../target/silver/tables/adempiere__ad_private_access.md)

```yaml
relation: silver_ADEMPIERE.AD_PRIVATE_ACCESS
source: ADEMPIERE.AD_PRIVATE_ACCESS
grain: ['AD_USER_ID', 'AD_TABLE_ID', 'RECORD_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USER_ID', 'AD_TABLE_ID', 'RECORD_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PROCESS](../target/silver/tables/adempiere__ad_process.md)

```yaml
relation: silver_ADEMPIERE.AD_PROCESS
source: ADEMPIERE.AD_PROCESS
grain: ['AD_PROCESS_ID']
refresh: 0 * * * * (full)
not_null: ['AD_PROCESS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ACCESSLEVEL', 'ENTITYTYPE', 'ISREPORT', 'ISBETAFUNCTIONALITY', 'ALLOWMULTIPLEEXECUTION']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID"']
accepted_values: ["ACCESSLEVEL ∈ ['1', '2', '3', '4', '6', '7']", "SHOWHELP ∈ ['A', 'N', 'S', 'Y']", "EXECUTIONTYPE ∈ ['B', 'F']", "ALLOWMULTIPLEEXECUTION ∈ ['N', 'NA', 'P', 'PA', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PROCESS_ACCESS](../target/silver/tables/adempiere__ad_process_access.md)

```yaml
relation: silver_ADEMPIERE.AD_PROCESS_ACCESS
source: ADEMPIERE.AD_PROCESS_ACCESS
grain: ['AD_PROCESS_ID', 'AD_ROLE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_PROCESS_ID', 'AD_ROLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISREADWRITE']
references: ['relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PROCESS_DRILLRULE](../target/silver/tables/adempiere__ad_process_drillrule.md)

```yaml
relation: silver_ADEMPIERE.AD_PROCESS_DRILLRULE
source: ADEMPIERE.AD_PROCESS_DRILLRULE
grain: ['AD_PROCESS_DRILLRULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PROCESS_DRILLRULE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_PROCESS_ID', 'AD_PROCESS_PARA_ID', 'ISVALID']
references: ['relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID"']
accepted_values: ["SHOWHELP ∈ ['A', 'N', 'S', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PROCESS_DRILLRULE_PARA](../target/silver/tables/adempiere__ad_process_drillrule_para.md)

```yaml
relation: silver_ADEMPIERE.AD_PROCESS_DRILLRULE_PARA
source: ADEMPIERE.AD_PROCESS_DRILLRULE_PARA
grain: ['AD_PROCESS_DRILLRULE_ID', 'AD_PROCESS_PARA_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_PROCESS_DRILLRULE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_PROCESS_PARA_ID']
references: ['relationships → ADEMPIERE__AD_PROCESS_DRILLRULE."AD_PROCESS_DRILLRULE_ID"', 'relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PROCESS_DRILLRULE_TRL](../target/silver/tables/adempiere__ad_process_drillrule_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_PROCESS_DRILLRULE_TRL
source: ADEMPIERE.AD_PROCESS_DRILLRULE_TRL
grain: ['AD_PROCESS_DRILLRULE_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY', 'AD_PROCESS_DRILLRULE_ID']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_PROCESS_DRILLRULE."AD_PROCESS_DRILLRULE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PROCESS_PARA](../target/silver/tables/adempiere__ad_process_para.md)

```yaml
relation: silver_ADEMPIERE.AD_PROCESS_PARA
source: ADEMPIERE.AD_PROCESS_PARA
grain: ['AD_PROCESS_PARA_ID']
refresh: 0 * * * * (full)
not_null: ['AD_PROCESS_PARA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_PROCESS_ID', 'SEQNO', 'AD_REFERENCE_ID', 'COLUMNNAME', 'ISCENTRALLYMAINTAINED', 'FIELDLENGTH', 'ISMANDATORY', 'ISRANGE', 'ENTITYTYPE', 'ISENCRYPTED', 'ISAUTOCOMPLETE', 'DATERANGEOPTION', 'ISSHOWNEGATEBUTTON']
references: ['relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID"']
accepted_values: ["DATERANGEOPTION ∈ ['D', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PROCESS_PARA_TRL](../target/silver/tables/adempiere__ad_process_para_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_PROCESS_PARA_TRL
source: ADEMPIERE.AD_PROCESS_PARA_TRL
grain: ['AD_PROCESS_PARA_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (full)
not_null: ['AD_PROCESS_PARA_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_PROCESS_TRL](../target/silver/tables/adempiere__ad_process_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_PROCESS_TRL
source: ADEMPIERE.AD_PROCESS_TRL
grain: ['AD_PROCESS_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_PROCESS_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_RECENTITEM](../target/silver/tables/adempiere__ad_recentitem.md)

```yaml
relation: silver_ADEMPIERE.AD_RECENTITEM
source: ADEMPIERE.AD_RECENTITEM
grain: ['AD_RECENTITEM_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_RECENTITEM_ID', 'AD_ROLE_ID', 'AD_TABLE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_RECORD_ACCESS](../target/silver/tables/adempiere__ad_record_access.md)

```yaml
relation: silver_ADEMPIERE.AD_RECORD_ACCESS
source: ADEMPIERE.AD_RECORD_ACCESS
grain: ['AD_ROLE_ID', 'AD_TABLE_ID', 'RECORD_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ROLE_ID', 'AD_TABLE_ID', 'RECORD_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISREADONLY', 'ISEXCLUDE', 'ISDEPENDENTENTITIES']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REFERENCE](../target/silver/tables/adempiere__ad_reference.md)

```yaml
relation: silver_ADEMPIERE.AD_REFERENCE
source: ADEMPIERE.AD_REFERENCE
grain: ['AD_REFERENCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_REFERENCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'VALIDATIONTYPE', 'ENTITYTYPE', 'SHOWINACTIVE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID"']
accepted_values: ["VALIDATIONTYPE ∈ ['D', 'L', 'T']", "SHOWINACTIVE ∈ ['N', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REFERENCE_TRL](../target/silver/tables/adempiere__ad_reference_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_REFERENCE_TRL
source: ADEMPIERE.AD_REFERENCE_TRL
grain: ['AD_REFERENCE_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_REFERENCE_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REF_LIST](../target/silver/tables/adempiere__ad_ref_list.md)

```yaml
relation: silver_ADEMPIERE.AD_REF_LIST
source: ADEMPIERE.AD_REF_LIST
grain: ['AD_REF_LIST_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_REF_LIST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'AD_REFERENCE_ID', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REF_LIST_TRL](../target/silver/tables/adempiere__ad_ref_list_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_REF_LIST_TRL
source: ADEMPIERE.AD_REF_LIST_TRL
grain: ['AD_REF_LIST_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_REF_LIST_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_REF_LIST."AD_REF_LIST_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REF_TABLE](../target/silver/tables/adempiere__ad_ref_table.md)

```yaml
relation: silver_ADEMPIERE.AD_REF_TABLE
source: ADEMPIERE.AD_REF_TABLE
grain: ['AD_REFERENCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_REFERENCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_TABLE_ID', 'AD_KEY', 'AD_DISPLAY', 'ISVALUEDISPLAYED', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REGISTRATION](../target/silver/tables/adempiere__ad_registration.md)

```yaml
relation: silver_ADEMPIERE.AD_REGISTRATION
source: ADEMPIERE.AD_REGISTRATION
grain: ['AD_REGISTRATION_ID', 'AD_CLIENT_ID', 'AD_SYSTEM_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_REGISTRATION_ID', 'AD_CLIENT_ID', 'AD_SYSTEM_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISREGISTERED', 'ISINPRODUCTION', 'ISALLOWPUBLISH', 'ISALLOWSTATISTICS']
references: ['relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_RELATIONTYPE](../target/silver/tables/adempiere__ad_relationtype.md)

```yaml
relation: silver_ADEMPIERE.AD_RELATIONTYPE
source: ADEMPIERE.AD_RELATIONTYPE
grain: ['AD_RELATIONTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_RELATIONTYPE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISDIRECTED', 'NAME', 'TYPE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["ROLE_SOURCE ∈ ['Invoice', 'Order']", "ROLE_TARGET ∈ ['Invoice', 'Order']", "TYPE ∈ ['E', 'I']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REPLICATION](../target/silver/tables/adempiere__ad_replication.md)

```yaml
relation: silver_ADEMPIERE.AD_REPLICATION
source: ADEMPIERE.AD_REPLICATION
grain: ['AD_REPLICATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_REPLICATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'HOSTADDRESS', 'HOSTPORT', 'AD_REPLICATIONSTRATEGY_ID', 'ISRMIOVERHTTP']
references: ['relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REPLICATIONDOCUMENT](../target/silver/tables/adempiere__ad_replicationdocument.md)

```yaml
relation: silver_ADEMPIERE.AD_REPLICATIONDOCUMENT
source: ADEMPIERE.AD_REPLICATIONDOCUMENT
grain: ['AD_REPLICATIONDOCUMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_REPLICATIONDOCUMENT_ID', 'AD_REPLICATIONSTRATEGY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_DOCTYPE_ID', 'REPLICATIONTYPE', 'AD_TABLE_ID']
references: ['relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
accepted_values: ["REPLICATIONTYPE ∈ ['B', 'L', 'M', 'R']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REPLICATIONSTRATEGY](../target/silver/tables/adempiere__ad_replicationstrategy.md)

```yaml
relation: silver_ADEMPIERE.AD_REPLICATIONSTRATEGY
source: ADEMPIERE.AD_REPLICATIONSTRATEGY
grain: ['AD_REPLICATIONSTRATEGY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_REPLICATIONSTRATEGY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__EXP_PROCESSOR."EXP_PROCESSOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REPLICATIONTABLE](../target/silver/tables/adempiere__ad_replicationtable.md)

```yaml
relation: silver_ADEMPIERE.AD_REPLICATIONTABLE
source: ADEMPIERE.AD_REPLICATIONTABLE
grain: ['AD_REPLICATIONTABLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_REPLICATIONTABLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_REPLICATIONSTRATEGY_ID', 'AD_TABLE_ID', 'REPLICATIONTYPE', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["REPLICATIONTYPE ∈ ['B', 'L', 'M', 'R']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REPLICATION_RUN](../target/silver/tables/adempiere__ad_replication_run.md)

```yaml
relation: silver_ADEMPIERE.AD_REPLICATION_RUN
source: ADEMPIERE.AD_REPLICATION_RUN
grain: ['AD_REPLICATION_RUN_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_REPLICATION_RUN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_REPLICATION_ID', 'ISREPLICATED']
references: ['relationships → ADEMPIERE__AD_REPLICATION."AD_REPLICATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REPORTVIEW](../target/silver/tables/adempiere__ad_reportview.md)

```yaml
relation: silver_ADEMPIERE.AD_REPORTVIEW
source: ADEMPIERE.AD_REPORTVIEW
grain: ['AD_REPORTVIEW_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_REPORTVIEW_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_TABLE_ID', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REPORTVIEW_COL](../target/silver/tables/adempiere__ad_reportview_col.md)

```yaml
relation: silver_ADEMPIERE.AD_REPORTVIEW_COL
source: ADEMPIERE.AD_REPORTVIEW_COL
grain: ['AD_REPORTVIEW_COL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_REPORTVIEW_COL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_REPORTVIEW_ID', 'FUNCTIONCOLUMN', 'ISGROUPFUNCTION']
references: ['relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_REPORTVIEW_COLUMN](../target/silver/tables/adempiere__ad_reportview_column.md)

```yaml
relation: silver_ADEMPIERE.AD_REPORTVIEW_COLUMN
source: ADEMPIERE.AD_REPORTVIEW_COLUMN
grain: ['AD_COLUMN_ID', 'AD_REPORTVIEW_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_COLUMN_ID', 'AD_ORG_ID', 'AD_REPORTVIEW_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ROLE](../target/silver/tables/adempiere__ad_role.md)

```yaml
relation: silver_ADEMPIERE.AD_ROLE
source: ADEMPIERE.AD_ROLE
grain: ['AD_ROLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ROLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'NAME', 'UPDATEDBY', 'USERLEVEL', 'ISMANUAL', 'ISSHOWACCT', 'ISPERSONALLOCK', 'ISPERSONALACCESS', 'ISCANEXPORT', 'ISCANREPORT', 'ISCANAPPROVEOWNDOC', 'ISACCESSALLORGS', 'ISCHANGELOG', 'PREFERENCETYPE', 'OVERWRITEPRICELIMIT', 'ISUSEUSERORGACCESS', 'CONFIRMQUERYRECORDS', 'MAXQUERYRECORDS', 'ALLOW_INFO_ACCOUNT', 'ALLOW_INFO_ASSET', 'ALLOW_INFO_BPARTNER', 'ALLOW_INFO_CASHJOURNAL', 'ALLOW_INFO_INOUT', 'ALLOW_INFO_INVOICE', 'ALLOW_INFO_ORDER', 'ALLOW_INFO_PAYMENT', 'ALLOW_INFO_PRODUCT', 'ALLOW_INFO_RESOURCE', 'ALLOW_INFO_SCHEDULE', 'ALLOW_INFO_MRP', 'ALLOW_INFO_CRP', 'ISDISCOUNTUPTOLIMITPRICE', 'ISDISCOUNTALLOWEDONTOTAL', 'ISMENUAUTOEXPAND', 'ISMASTERROLE', 'ISCLIENTADMINISTRATOR']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
accepted_values: ["USERLEVEL ∈ ['  O', ' C ', ' CO', 'S  ']", "PREFERENCETYPE ∈ ['C', 'N', 'O', 'U']", "ROLETYPE ∈ ['E1', 'E2', 'E3', 'E4', 'E5', 'MO', 'SS', 'SW', 'WS', 'ZK']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ROLE_INCLUDED](../target/silver/tables/adempiere__ad_role_included.md)

```yaml
relation: silver_ADEMPIERE.AD_ROLE_INCLUDED
source: ADEMPIERE.AD_ROLE_INCLUDED
grain: ['AD_ROLE_ID', 'INCLUDED_ROLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_ROLE_ID', 'CREATED', 'CREATEDBY', 'INCLUDED_ROLE_ID', 'ISACTIVE', 'SEQNO', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ROLE_ORGACCESS](../target/silver/tables/adempiere__ad_role_orgaccess.md)

```yaml
relation: silver_ADEMPIERE.AD_ROLE_ORGACCESS
source: ADEMPIERE.AD_ROLE_ORGACCESS
grain: ['AD_ROLE_ID', 'AD_ORG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ROLE_ID', 'AD_ORG_ID', 'AD_CLIENT_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISREADONLY']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_RULE](../target/silver/tables/adempiere__ad_rule.md)

```yaml
relation: silver_ADEMPIERE.AD_RULE
source: ADEMPIERE.AD_RULE
grain: ['AD_RULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_RULE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["ACCESSLEVEL ∈ ['1', '2', '3', '4', '6', '7']", "EVENTTYPE ∈ ['C', 'D', 'H', 'L', 'M', 'P', 'R', 'T']", "RULETYPE ∈ ['A', 'Q', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SCHEDULE](../target/silver/tables/adempiere__ad_schedule.md)

```yaml
relation: silver_ADEMPIERE.AD_SCHEDULE
source: ADEMPIERE.AD_SCHEDULE
grain: ['AD_SCHEDULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_SCHEDULE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISIGNOREPROCESSINGTIME', 'ISSYSTEMSCHEDULE']
accepted_values: ["FREQUENCYTYPE ∈ ['D', 'H', 'M']", "SCHEDULETYPE ∈ ['C', 'F', 'M', 'W']", "WEEKDAY ∈ ['1', '2', '3', '4', '5', '6', '7']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SCHEDULER](../target/silver/tables/adempiere__ad_scheduler.md)

```yaml
relation: silver_ADEMPIERE.AD_SCHEDULER
source: ADEMPIERE.AD_SCHEDULER
grain: ['AD_SCHEDULER_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_SCHEDULER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_PROCESS_ID', 'SUPERVISOR_ID', 'KEEPLOGDAYS', 'SCHEDULETYPE', 'AD_SCHEDULE_ID']
references: ['relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"']
accepted_values: ["REPORTOUTPUTTYPE ∈ ['CSV', 'HTML', 'PDF', 'XLS', 'XLSX']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SCHEDULERRECIPIENT](../target/silver/tables/adempiere__ad_schedulerrecipient.md)

```yaml
relation: silver_ADEMPIERE.AD_SCHEDULERRECIPIENT
source: ADEMPIERE.AD_SCHEDULERRECIPIENT
grain: ['AD_SCHEDULERRECIPIENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_SCHEDULERRECIPIENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_SCHEDULER_ID', 'ISUPLOAD']
references: ['relationships → ADEMPIERE__AD_SCHEDULER."AD_SCHEDULER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_AUTHORIZATIONACCOUNT."AD_AUTHORIZATIONACCOUNT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SCHEDULER_PARA](../target/silver/tables/adempiere__ad_scheduler_para.md)

```yaml
relation: silver_ADEMPIERE.AD_SCHEDULER_PARA
source: ADEMPIERE.AD_SCHEDULER_PARA
grain: ['AD_SCHEDULER_ID', 'AD_PROCESS_PARA_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_SCHEDULER_ID', 'AD_PROCESS_PARA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_SCHEDULER."AD_SCHEDULER_ID"', 'relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SEARCHDEFINITION](../target/silver/tables/adempiere__ad_searchdefinition.md)

```yaml
relation: silver_ADEMPIERE.AD_SEARCHDEFINITION
source: ADEMPIERE.AD_SEARCHDEFINITION
grain: ['AD_SEARCHDEFINITION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_SEARCHDEFINITION_ID', 'AD_TABLE_ID', 'AD_WINDOW_ID', 'CREATED', 'DATATYPE', 'ISACTIVE', 'SEARCHTYPE', 'UPDATED', 'UPDATEDBY', 'ISDEFAULT', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID"', 'relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"']
accepted_values: ["SEARCHTYPE ∈ ['Q', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SEQUENCE](../target/silver/tables/adempiere__ad_sequence.md)

```yaml
relation: silver_ADEMPIERE.AD_SEQUENCE
source: ADEMPIERE.AD_SEQUENCE
grain: ['AD_SEQUENCE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_SEQUENCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISAUTOSEQUENCE', 'INCREMENTNO', 'STARTNO', 'CURRENTNEXT', 'CURRENTNEXTSYS', 'STARTNEWMONTH', 'ISORGLEVELSEQUENCE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SEQUENCE_AUDIT](../target/silver/tables/adempiere__ad_sequence_audit.md)

```yaml
relation: silver_ADEMPIERE.AD_SEQUENCE_AUDIT
source: ADEMPIERE.AD_SEQUENCE_AUDIT
grain: ['AD_SEQUENCE_ID', 'DOCUMENTNO']
refresh: 0 * * * * (incremental)
not_null: ['AD_SEQUENCE_ID', 'DOCUMENTNO', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_TABLE_ID', 'RECORD_ID']
references: ['relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SEQUENCE_NO](../target/silver/tables/adempiere__ad_sequence_no.md)

```yaml
relation: silver_ADEMPIERE.AD_SEQUENCE_NO
source: ADEMPIERE.AD_SEQUENCE_NO
grain: ['AD_SEQUENCE_ID', 'CALENDARYEARMONTH', 'AD_ORG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_SEQUENCE_ID', 'CALENDARYEARMONTH', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'CURRENTNEXT']
references: ['relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SESSION](../target/silver/tables/adempiere__ad_session.md)

```yaml
relation: silver_ADEMPIERE.AD_SESSION
source: ADEMPIERE.AD_SESSION
grain: ['AD_SESSION_ID']
refresh: 0 * * * * (full)
not_null: ['AD_SESSION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'PROCESSED']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SMTP](../target/silver/tables/adempiere__ad_smtp.md)

```yaml
relation: silver_ADEMPIERE.AD_SMTP
source: ADEMPIERE.AD_SMTP
grain: ['AD_SMTP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_SMTP_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISSECURESMTP', 'ISSMTPAUTHORIZATION', 'NAME', 'UPDATED', 'UPDATEDBY']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_STATUSLINE](../target/silver/tables/adempiere__ad_statusline.md)

```yaml
relation: silver_ADEMPIERE.AD_STATUSLINE
source: ADEMPIERE.AD_STATUSLINE
grain: ['AD_STATUSLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_STATUSLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ENTITYTYPE', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'AD_MESSAGE_ID', 'SQLSTATEMENT']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID"', 'relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_STATUSLINEUSEDIN](../target/silver/tables/adempiere__ad_statuslineusedin.md)

```yaml
relation: silver_ADEMPIERE.AD_STATUSLINEUSEDIN
source: ADEMPIERE.AD_STATUSLINEUSEDIN
grain: ['AD_STATUSLINEUSEDIN_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_STATUSLINEUSEDIN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'AD_STATUSLINE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ISSTATUSLINE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_STATUSLINE."AD_STATUSLINE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_STORAGEPROVIDER](../target/silver/tables/adempiere__ad_storageprovider.md)

```yaml
relation: silver_ADEMPIERE.AD_STORAGEPROVIDER
source: ADEMPIERE.AD_STORAGEPROVIDER
grain: ['AD_STORAGEPROVIDER_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_STORAGEPROVIDER_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'ISDEFAULT']
accepted_values: ["METHOD ∈ ['DB', 'DB_LOB', 'FileSystem']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_STYLE](../target/silver/tables/adempiere__ad_style.md)

```yaml
relation: silver_ADEMPIERE.AD_STYLE
source: ADEMPIERE.AD_STYLE
grain: ['AD_STYLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_STYLE_ID', 'AD_STYLE_UU', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'ENTITYTYPE', 'ISWRAPWITHSPAN']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_STYLELINE](../target/silver/tables/adempiere__ad_styleline.md)

```yaml
relation: silver_ADEMPIERE.AD_STYLELINE
source: ADEMPIERE.AD_STYLELINE
grain: ['AD_STYLELINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_STYLE_ID', 'AD_STYLELINE_ID', 'AD_STYLELINE_UU', 'CREATED', 'CREATEDBY', 'INLINESTYLE', 'ISACTIVE', 'LINE', 'UPDATED', 'UPDATEDBY', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SYSCONFIG](../target/silver/tables/adempiere__ad_sysconfig.md)

```yaml
relation: silver_ADEMPIERE.AD_SYSCONFIG
source: ADEMPIERE.AD_SYSCONFIG
grain: ['AD_SYSCONFIG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_SYSCONFIG_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'UPDATED', 'CREATEDBY', 'UPDATEDBY', 'ISACTIVE', 'NAME', 'VALUE', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["CONFIGURATIONLEVEL ∈ ['C', 'O', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_SYSTEM](../target/silver/tables/adempiere__ad_system.md)

```yaml
relation: silver_ADEMPIERE.AD_SYSTEM
source: ADEMPIERE.AD_SYSTEM
grain: ['AD_SYSTEM_ID', 'AD_CLIENT_ID']
refresh: 0 * * * * (full)
not_null: ['AD_SYSTEM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'USERNAME', 'REPLICATIONTYPE', 'ISAUTOERRORREPORT', 'ISALLOWSTATISTICS', 'SYSTEMSTATUS', 'ISFAILONMISSINGMODELVALIDATOR', 'ISFAILONBUILDDIFFER']
accepted_values: ["REPLICATIONTYPE ∈ ['B', 'L', 'M', 'R']", "SYSTEMSTATUS ∈ ['E', 'I', 'P']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TAB](../target/silver/tables/adempiere__ad_tab.md)

```yaml
relation: silver_ADEMPIERE.AD_TAB
source: ADEMPIERE.AD_TAB
grain: ['AD_TAB_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TAB_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_TABLE_ID', 'AD_WINDOW_ID', 'SEQNO', 'TABLEVEL', 'ISSINGLEROW', 'ISTRANSLATIONTAB', 'ISREADONLY', 'HASTREE', 'ISSORTTAB', 'ENTITYTYPE', 'ISINSERTRECORD', 'ISADVANCEDTAB', 'TREEDISPLAYEDON']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID"']
accepted_values: ["TREEDISPLAYEDON ∈ ['B', 'D', 'M']", "AD_TABTYPE ∈ ['FORM', 'SORT']", "ISHIGHVOLUME ∈ ['N', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TABLE](../target/silver/tables/adempiere__ad_table.md)

```yaml
relation: silver_ADEMPIERE.AD_TABLE
source: ADEMPIERE.AD_TABLE
grain: ['AD_TABLE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_TABLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'TABLENAME', 'ISVIEW', 'ACCESSLEVEL', 'ENTITYTYPE', 'ISSECURITYENABLED', 'ISDELETEABLE', 'ISHIGHVOLUME', 'ISCHANGELOG', 'REPLICATIONTYPE', 'ISPARTITION']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"']
accepted_values: ["ACCESSLEVEL ∈ ['1', '2', '3', '4', '6', '7']", "REPLICATIONTYPE ∈ ['B', 'L', 'M', 'R']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TABLEINDEX](../target/silver/tables/adempiere__ad_tableindex.md)

```yaml
relation: silver_ADEMPIERE.AD_TABLEINDEX
source: ADEMPIERE.AD_TABLEINDEX
grain: ['AD_TABLEINDEX_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_TABLE_ID', 'AD_TABLEINDEX_ID', 'CREATED', 'CREATEDBY', 'ENTITYTYPE', 'ISACTIVE', 'ISCREATECONSTRAINT', 'ISUNIQUE', 'NAME', 'UPDATED', 'UPDATEDBY', 'ISKEY']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TABLEPARTITION](../target/silver/tables/adempiere__ad_tablepartition.md)

```yaml
relation: silver_ADEMPIERE.AD_TABLEPARTITION
source: ADEMPIERE.AD_TABLEPARTITION
grain: ['AD_TABLEPARTITION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TABLE_ID', 'AD_TABLEPARTITION_ID', 'EXPRESSIONPARTITION', 'NAME', 'AD_COLUMN_ID', 'ISPARTITIONATTACHED']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_TABLEPARTITION."AD_TABLEPARTITION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TABLEVALRULE](../target/silver/tables/adempiere__ad_tablevalrule.md)

```yaml
relation: silver_ADEMPIERE.AD_TABLEVALRULE
source: ADEMPIERE.AD_TABLEVALRULE
grain: every source row
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISACTIVE', 'AD_TABLE_ID', 'CODE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TABLE_ACCESS](../target/silver/tables/adempiere__ad_table_access.md)

```yaml
relation: silver_ADEMPIERE.AD_TABLE_ACCESS
source: ADEMPIERE.AD_TABLE_ACCESS
grain: ['AD_ROLE_ID', 'AD_TABLE_ID', 'ACCESSTYPERULE']
refresh: 0 * * * * (incremental)
not_null: ['AD_ROLE_ID', 'AD_TABLE_ID', 'ACCESSTYPERULE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'ISREADONLY', 'ISCANREPORT', 'ISCANEXPORT', 'ISEXCLUDE']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
accepted_values: ["ACCESSTYPERULE ∈ ['A', 'E', 'R']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TABLE_SCRIPTVALIDATOR](../target/silver/tables/adempiere__ad_table_scriptvalidator.md)

```yaml
relation: silver_ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR
source: ADEMPIERE.AD_TABLE_SCRIPTVALIDATOR
grain: ['AD_TABLE_SCRIPTVALIDATOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_RULE_ID', 'AD_TABLE_ID', 'AD_TABLE_SCRIPTVALIDATOR_ID', 'CREATED', 'CREATEDBY', 'EVENTMODELVALIDATOR', 'ISACTIVE', 'SEQNO', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_RULE."AD_RULE_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
accepted_values: ["EVENTMODELVALIDATOR ∈ ['DAAC', 'DACL', 'DACO', 'DAPO', 'DAPR', 'DARA', 'DARC', 'DAVO', 'DBAC', 'DBCL', 'DBCO', 'DBPO', 'DBPR', 'DBRA', 'DBRC', 'DBVO', 'TAC', 'TACR', 'TAD', 'TAN', 'TANR', 'TBC', 'TBD', 'TBDR', 'TBN']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TABLE_TRL](../target/silver/tables/adempiere__ad_table_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_TABLE_TRL
source: ADEMPIERE.AD_TABLE_TRL
grain: ['AD_TABLE_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (full)
not_null: ['AD_TABLE_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TAB_CUSTOMIZATION](../target/silver/tables/adempiere__ad_tab_customization.md)

```yaml
relation: silver_ADEMPIERE.AD_TAB_CUSTOMIZATION
source: ADEMPIERE.AD_TAB_CUSTOMIZATION
grain: ['AD_TAB_CUSTOMIZATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_TAB_CUSTOMIZATION_ID', 'AD_USER_ID', 'CREATED', 'CREATEDBY', 'CUSTOM', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["ISDISPLAYEDGRID ∈ ['N', 'Y']", "ISAUTOHIDEEMPTYCOLUMN ∈ ['N', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TAB_TRL](../target/silver/tables/adempiere__ad_tab_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_TAB_TRL
source: ADEMPIERE.AD_TAB_TRL
grain: ['AD_TAB_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (full)
not_null: ['AD_TAB_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TASK](../target/silver/tables/adempiere__ad_task.md)

```yaml
relation: silver_ADEMPIERE.AD_TASK
source: ADEMPIERE.AD_TASK
grain: ['AD_TASK_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TASK_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ACCESSLEVEL', 'OS_COMMAND', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID"']
accepted_values: ["ACCESSLEVEL ∈ ['1', '2', '3', '4', '6', '7']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TASKINSTANCE](../target/silver/tables/adempiere__ad_taskinstance.md)

```yaml
relation: silver_ADEMPIERE.AD_TASKINSTANCE
source: ADEMPIERE.AD_TASKINSTANCE
grain: ['AD_TASKINSTANCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TASKINSTANCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'UPDATED', 'AD_TASK_ID']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_TASK."AD_TASK_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TASK_ACCESS](../target/silver/tables/adempiere__ad_task_access.md)

```yaml
relation: silver_ADEMPIERE.AD_TASK_ACCESS
source: ADEMPIERE.AD_TASK_ACCESS
grain: ['AD_TASK_ID', 'AD_ROLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TASK_ID', 'AD_ROLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISREADWRITE']
references: ['relationships → ADEMPIERE__AD_TASK."AD_TASK_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TASK_TRL](../target/silver/tables/adempiere__ad_task_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_TASK_TRL
source: ADEMPIERE.AD_TASK_TRL
grain: ['AD_TASK_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_TASK_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_TASK."AD_TASK_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TOOLBARBUTTON](../target/silver/tables/adempiere__ad_toolbarbutton.md)

```yaml
relation: silver_ADEMPIERE.AD_TOOLBARBUTTON
source: ADEMPIERE.AD_TOOLBARBUTTON
grain: ['AD_TOOLBARBUTTON_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_TOOLBARBUTTON_ID', 'COMPONENTNAME', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISCUSTOMIZATION', 'NAME', 'UPDATED', 'UPDATEDBY', 'ACTION', 'ISADVANCEDBUTTON', 'ISADDSEPARATOR', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["ACTION ∈ ['B', 'D', 'F', 'I', 'P', 'R', 'T', 'W', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TOOLBARBUTTONRESTRICT](../target/silver/tables/adempiere__ad_toolbarbuttonrestrict.md)

```yaml
relation: silver_ADEMPIERE.AD_TOOLBARBUTTONRESTRICT
source: ADEMPIERE.AD_TOOLBARBUTTONRESTRICT
grain: ['AD_TOOLBARBUTTONRESTRICT_ID']
refresh: 0 * * * * (incremental)
not_null: ['ACTION', 'AD_CLIENT_ID', 'AD_ORG_ID', 'AD_TOOLBARBUTTONRESTRICT_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ISEXCLUDE']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_TOOLBARBUTTON."AD_TOOLBARBUTTON_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"']
accepted_values: ["ACTION ∈ ['B', 'D', 'F', 'I', 'P', 'R', 'T', 'W', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREE](../target/silver/tables/adempiere__ad_tree.md)

```yaml
relation: silver_ADEMPIERE.AD_TREE
source: ADEMPIERE.AD_TREE
grain: ['AD_TREE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISACTIVE', 'NAME', 'TREETYPE', 'ISALLNODES', 'ISDEFAULT', 'ISTREEDRIVENBYVALUE', 'ISLOADALLNODESIMMEDIATELY', 'ISVALUEDISPLAYED']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"']
accepted_values: ["TREETYPE ∈ ['AY', 'BB', 'BP', 'CC', 'CM', 'CS', 'CT', 'EV', 'MC', 'MM', 'OO', 'PC', 'PJ', 'PR', 'SR', 'TL', 'U1', 'U2', 'U3', 'U4']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREEBAR](../target/silver/tables/adempiere__ad_treebar.md)

```yaml
relation: silver_ADEMPIERE.AD_TREEBAR
source: ADEMPIERE.AD_TREEBAR
grain: ['AD_TREE_ID', 'AD_USER_ID', 'NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'AD_USER_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISFAVOURITE']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODE](../target/silver/tables/adempiere__ad_treenode.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODE
source: ADEMPIERE.AD_TREENODE
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODEBP](../target/silver/tables/adempiere__ad_treenodebp.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODEBP
source: ADEMPIERE.AD_TREENODEBP
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODECMC](../target/silver/tables/adempiere__ad_treenodecmc.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODECMC
source: ADEMPIERE.AD_TREENODECMC
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'PARENT_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODECMM](../target/silver/tables/adempiere__ad_treenodecmm.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODECMM
source: ADEMPIERE.AD_TREENODECMM
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'PARENT_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODECMS](../target/silver/tables/adempiere__ad_treenodecms.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODECMS
source: ADEMPIERE.AD_TREENODECMS
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'PARENT_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODECMT](../target/silver/tables/adempiere__ad_treenodecmt.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODECMT
source: ADEMPIERE.AD_TREENODECMT
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'PARENT_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODEMM](../target/silver/tables/adempiere__ad_treenodemm.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODEMM
source: ADEMPIERE.AD_TREENODEMM
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODEPR](../target/silver/tables/adempiere__ad_treenodepr.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODEPR
source: ADEMPIERE.AD_TREENODEPR
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODEU1](../target/silver/tables/adempiere__ad_treenodeu1.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODEU1
source: ADEMPIERE.AD_TREENODEU1
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'PARENT_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODEU2](../target/silver/tables/adempiere__ad_treenodeu2.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODEU2
source: ADEMPIERE.AD_TREENODEU2
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'PARENT_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODEU3](../target/silver/tables/adempiere__ad_treenodeu3.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODEU3
source: ADEMPIERE.AD_TREENODEU3
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'PARENT_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREENODEU4](../target/silver/tables/adempiere__ad_treenodeu4.md)

```yaml
relation: silver_ADEMPIERE.AD_TREENODEU4
source: ADEMPIERE.AD_TREENODEU4
grain: ['AD_TREE_ID', 'NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_TREE_ID', 'NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'PARENT_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREE_FAVORITE](../target/silver/tables/adempiere__ad_tree_favorite.md)

```yaml
relation: silver_ADEMPIERE.AD_TREE_FAVORITE
source: ADEMPIERE.AD_TREE_FAVORITE
grain: ['AD_TREE_FAVORITE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_TREE_FAVORITE_ID', 'AD_USER_ID', 'ISACTIVE', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_TREE_FAVORITE_NODE](../target/silver/tables/adempiere__ad_tree_favorite_node.md)

```yaml
relation: silver_ADEMPIERE.AD_TREE_FAVORITE_NODE
source: ADEMPIERE.AD_TREE_FAVORITE_NODE
grain: ['AD_TREE_FAVORITE_NODE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_TREE_FAVORITE_ID', 'AD_TREE_FAVORITE_NODE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISCOLLAPSIBLE', 'ISSUMMARY', 'SEQNO', 'UPDATED', 'UPDATEDBY', 'ISFAVOURITE']
references: ['relationships → ADEMPIERE__AD_MENU."AD_MENU_ID"', 'relationships → ADEMPIERE__AD_TREE_FAVORITE."AD_TREE_FAVORITE_ID"', 'relationships → ADEMPIERE__AD_TREE_FAVORITE_NODE."AD_TREE_FAVORITE_NODE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USER](../target/silver/tables/adempiere__ad_user.md)

```yaml
relation: silver_ADEMPIERE.AD_USER
source: ADEMPIERE.AD_USER
grain: ['AD_USER_ID']
refresh: 0 * * * * (full)
not_null: ['AD_USER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'NOTIFICATIONTYPE', 'ISFULLBPACCESS', 'ISINPAYROLL', 'ISLOCKED', 'FAILEDLOGINCOUNT', 'ISNOPASSWORDRESET', 'ISEXPIRED', 'ISSALESLEAD', 'ISADDMAILTEXTAUTOMATICALLY', 'ISNOEXPIRE', 'ISSUPPORTUSER', 'ISBILLTO', 'ISSHIPTO', 'ISVENDORLEAD']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_GREETING."C_GREETING_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_JOB."C_JOB_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"']
accepted_values: ["NOTIFICATIONTYPE ∈ ['B', 'E', 'N', 'X']", "LEADSOURCE ∈ ['CC', 'CN', 'EC', 'EL', 'EM', 'PT', 'TS', 'WM', 'WS']", "LEADSTATUS ∈ ['C', 'E', 'N', 'R', 'W']", "AUTHENTICATIONTYPE ∈ ['AAS', 'APO', 'SSO']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERBPACCESS](../target/silver/tables/adempiere__ad_userbpaccess.md)

```yaml
relation: silver_ADEMPIERE.AD_USERBPACCESS
source: ADEMPIERE.AD_USERBPACCESS
grain: ['AD_USERBPACCESS_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USERBPACCESS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USER_ID', 'BPACCESSTYPE']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID"']
accepted_values: ["BPACCESSTYPE ∈ ['A', 'B', 'R']", "DOCBASETYPE ∈ ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERDEF_FIELD](../target/silver/tables/adempiere__ad_userdef_field.md)

```yaml
relation: silver_ADEMPIERE.AD_USERDEF_FIELD
source: ADEMPIERE.AD_USERDEF_FIELD
grain: ['AD_USERDEF_FIELD_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USERDEF_FIELD_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USERDEF_TAB_ID', 'AD_FIELD_ID', 'DISPLAYLENGTH', 'SORTNO', 'SEQNO', 'SEQNOGRID']
references: ['relationships → ADEMPIERE__AD_USERDEF_TAB."AD_USERDEF_TAB_ID"', 'relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"', 'relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"', 'relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID"', 'relationships → ADEMPIERE__AD_CHART."AD_CHART_ID"']
accepted_values: ["ISALWAYSUPDATEABLE ∈ ['N', 'Y']", "ISMANDATORY ∈ ['N', 'Y']", "ISTOOLBARBUTTON ∈ ['B', 'N', 'Y']", "ISDISPLAYEDGRID ∈ ['N', 'Y']", "ISHTML ∈ ['N', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERDEF_INFO](../target/silver/tables/adempiere__ad_userdef_info.md)

```yaml
relation: silver_ADEMPIERE.AD_USERDEF_INFO
source: ADEMPIERE.AD_USERDEF_INFO
grain: ['AD_USERDEF_INFO_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USERDEF_INFO_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_INFOWINDOW_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERDEF_INFO_COLUMN](../target/silver/tables/adempiere__ad_userdef_info_column.md)

```yaml
relation: silver_ADEMPIERE.AD_USERDEF_INFO_COLUMN
source: ADEMPIERE.AD_USERDEF_INFO_COLUMN
grain: ['AD_USERDEF_INFO_COLUMN_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USERDEF_INFO_COLUMN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_INFOCOLUMN_ID', 'AD_USERDEF_INFO_ID']
references: ['relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID"', 'relationships → ADEMPIERE__AD_USERDEF_INFO."AD_USERDEF_INFO_ID"']
accepted_values: ["ISDISPLAYED ∈ ['N', 'Y']", "ISQUERYCRITERIA ∈ ['N', 'Y']", "QUERYOPERATOR ∈ ['!=', '<', '<=', '=', '>', '>=', 'LIKE', 'Like']", "ISMANDATORY ∈ ['N', 'Y']", "ISREADONLY ∈ ['N', 'Y']", "ISAUTOCOMPLETE ∈ ['N', 'Y']", "ISQUERYAFTERCHANGE ∈ ['N', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERDEF_INFO_RELATED](../target/silver/tables/adempiere__ad_userdef_info_related.md)

```yaml
relation: silver_ADEMPIERE.AD_USERDEF_INFO_RELATED
source: ADEMPIERE.AD_USERDEF_INFO_RELATED
grain: ['AD_USERDEF_INFO_RELATED_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USERDEF_INFO_RELATED_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USERDEF_INFO_ID', 'AD_INFORELATED_ID']
references: ['relationships → ADEMPIERE__AD_USERDEF_INFO."AD_USERDEF_INFO_ID"', 'relationships → ADEMPIERE__AD_INFORELATED."AD_INFORELATED_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERDEF_PROC](../target/silver/tables/adempiere__ad_userdef_proc.md)

```yaml
relation: silver_ADEMPIERE.AD_USERDEF_PROC
source: ADEMPIERE.AD_USERDEF_PROC
grain: ['AD_USERDEF_PROC_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USERDEF_PROC_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_PROCESS_ID']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERDEF_PROC_PARAMETER](../target/silver/tables/adempiere__ad_userdef_proc_parameter.md)

```yaml
relation: silver_ADEMPIERE.AD_USERDEF_PROC_PARAMETER
source: ADEMPIERE.AD_USERDEF_PROC_PARAMETER
grain: ['AD_USERDEF_PROC_PARAMETER_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USERDEF_PROC_PARAMETER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USERDEF_PROC_ID', 'AD_PROCESS_PARA_ID']
references: ['relationships → ADEMPIERE__AD_USERDEF_PROC."AD_USERDEF_PROC_ID"', 'relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"', 'relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID"']
accepted_values: ["ISMANDATORY ∈ ['N', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERDEF_TAB](../target/silver/tables/adempiere__ad_userdef_tab.md)

```yaml
relation: silver_ADEMPIERE.AD_USERDEF_TAB
source: ADEMPIERE.AD_USERDEF_TAB
grain: ['AD_USERDEF_TAB_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USERDEF_TAB_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USERDEF_WIN_ID', 'AD_TAB_ID', 'ISMULTIROWONLY']
references: ['relationships → ADEMPIERE__AD_USERDEF_WIN."AD_USERDEF_WIN_ID"', 'relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"']
accepted_values: ["ISLOOKUPONLYSELECTION ∈ ['N', 'Y']", "ISALLOWADVANCEDLOOKUP ∈ ['N', 'Y']", "ISHIGHVOLUME ∈ ['N', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERDEF_THEME](../target/silver/tables/adempiere__ad_userdef_theme.md)

```yaml
relation: silver_ADEMPIERE.AD_USERDEF_THEME
source: ADEMPIERE.AD_USERDEF_THEME
grain: ['AD_USERDEF_THEME_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_USERDEF_THEME_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'THEME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERDEF_THEME_DETAIL](../target/silver/tables/adempiere__ad_userdef_theme_detail.md)

```yaml
relation: silver_ADEMPIERE.AD_USERDEF_THEME_DETAIL
source: ADEMPIERE.AD_USERDEF_THEME_DETAIL
grain: ['AD_USERDEF_THEME_DETAIL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_USERDEF_THEME_DETAIL_ID', 'AD_USERDEF_THEME_ID', 'CREATED', 'CREATEDBY', 'CURRENTVALUE', 'ISACTIVE', 'NEWVALUE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USERDEF_THEME."AD_USERDEF_THEME_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERDEF_WIN](../target/silver/tables/adempiere__ad_userdef_win.md)

```yaml
relation: silver_ADEMPIERE.AD_USERDEF_WIN
source: ADEMPIERE.AD_USERDEF_WIN
grain: ['AD_USERDEF_WIN_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USERDEF_WIN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_WINDOW_ID', 'ISDEFAULT', 'ISREADONLY', 'ISUSERUPDATEABLE']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERMAIL](../target/silver/tables/adempiere__ad_usermail.md)

```yaml
relation: silver_ADEMPIERE.AD_USERMAIL
source: ADEMPIERE.AD_USERMAIL
grain: ['AD_USERMAIL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USERMAIL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USER_ID']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__W_MAILMSG."W_MAILMSG_ID"']
accepted_values: ["ISDELIVERED ∈ ['N', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERPREFERENCE](../target/silver/tables/adempiere__ad_userpreference.md)

```yaml
relation: silver_ADEMPIERE.AD_USERPREFERENCE
source: ADEMPIERE.AD_USERPREFERENCE
grain: ['AD_USERPREFERENCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_USER_ID', 'AD_USERPREFERENCE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'VIEWFINDRESULT', 'ISREADONLYSESSION', 'ISSHOWTECHNICALINFONHELP']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["VIEWFINDRESULT ∈ ['0', '1', '2']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USERQUERY](../target/silver/tables/adempiere__ad_userquery.md)

```yaml
relation: silver_ADEMPIERE.AD_USERQUERY
source: ADEMPIERE.AD_USERQUERY
grain: ['AD_USERQUERY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USERQUERY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_TABLE_ID']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USER_ORGACCESS](../target/silver/tables/adempiere__ad_user_orgaccess.md)

```yaml
relation: silver_ADEMPIERE.AD_USER_ORGACCESS
source: ADEMPIERE.AD_USER_ORGACCESS
grain: ['AD_USER_ID', 'AD_ORG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USER_ID', 'AD_ORG_ID', 'AD_CLIENT_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISREADONLY']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USER_ROLES](../target/silver/tables/adempiere__ad_user_roles.md)

```yaml
relation: silver_ADEMPIERE.AD_USER_ROLES
source: ADEMPIERE.AD_USER_ROLES
grain: ['AD_ROLE_ID', 'AD_USER_ID']
refresh: 0 * * * * (full)
not_null: ['AD_USER_ID', 'AD_ROLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_USER_SUBSTITUTE](../target/silver/tables/adempiere__ad_user_substitute.md)

```yaml
relation: silver_ADEMPIERE.AD_USER_SUBSTITUTE
source: ADEMPIERE.AD_USER_SUBSTITUTE
grain: ['AD_USER_SUBSTITUTE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USER_SUBSTITUTE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USER_ID', 'NAME', 'SUBSTITUTE_ID']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_VAL_RULE](../target/silver/tables/adempiere__ad_val_rule.md)

```yaml
relation: silver_ADEMPIERE.AD_VAL_RULE
source: ADEMPIERE.AD_VAL_RULE
grain: ['AD_VAL_RULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_VAL_RULE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["TYPE ∈ ['E', 'J', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_VERIFYMIGRATION](../target/silver/tables/adempiere__ad_verifymigration.md)

```yaml
relation: silver_ADEMPIERE.AD_VERIFYMIGRATION
source: ADEMPIERE.AD_VERIFYMIGRATION
grain: ['AD_VERIFYMIGRATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_VERIFYMIGRATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISACTIVE', 'AD_PINSTANCE_ID', 'AD_TABLE_ID', 'ISIGNORE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_PINSTANCE."AD_PINSTANCE_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"']
accepted_values: ["PRIORITYRULE ∈ ['1', '3', '5', '7', '9']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_VIEWCOLUMN](../target/silver/tables/adempiere__ad_viewcolumn.md)

```yaml
relation: silver_ADEMPIERE.AD_VIEWCOLUMN
source: ADEMPIERE.AD_VIEWCOLUMN
grain: ['AD_VIEWCOLUMN_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_VIEWCOLUMN_ID', 'AD_VIEWCOMPONENT_ID', 'COLUMNNAME', 'CREATED', 'CREATEDBY', 'ENTITYTYPE', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_VIEWCOMPONENT."AD_VIEWCOMPONENT_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["DBDATATYPE ∈ ['B', 'C', 'D', 'I', 'L', 'N', 'T', 'V']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_VIEWCOMPONENT](../target/silver/tables/adempiere__ad_viewcomponent.md)

```yaml
relation: silver_ADEMPIERE.AD_VIEWCOMPONENT
source: ADEMPIERE.AD_VIEWCOMPONENT
grain: ['AD_VIEWCOMPONENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_TABLE_ID', 'AD_VIEWCOMPONENT_ID', 'CREATED', 'CREATEDBY', 'ENTITYTYPE', 'FROMCLAUSE', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'ISUNIONALL', 'ISDISTINCT']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_ACTIVITY](../target/silver/tables/adempiere__ad_wf_activity.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_ACTIVITY
source: ADEMPIERE.AD_WF_ACTIVITY
grain: ['AD_WF_ACTIVITY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WF_ACTIVITY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_WF_PROCESS_ID', 'AD_WF_NODE_ID', 'WFSTATE', 'PROCESSED', 'AD_WORKFLOW_ID', 'AD_TABLE_ID', 'RECORD_ID']
references: ['relationships → ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID"', 'relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
accepted_values: ["WFSTATE ∈ ['CA', 'CC', 'CT', 'ON', 'OR', 'OS']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_ACTIVITYAPPROVER](../target/silver/tables/adempiere__ad_wf_activityapprover.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_ACTIVITYAPPROVER
source: ADEMPIERE.AD_WF_ACTIVITYAPPROVER
grain: ['AD_WF_ACTIVITYAPPROVER_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WF_ACTIVITYAPPROVER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_WF_ACTIVITY_ID', 'AD_USER_ID']
references: ['relationships → ADEMPIERE__AD_WF_ACTIVITY."AD_WF_ACTIVITY_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_ACTIVITYRESULT](../target/silver/tables/adempiere__ad_wf_activityresult.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_ACTIVITYRESULT
source: ADEMPIERE.AD_WF_ACTIVITYRESULT
grain: ['AD_WF_ACTIVITYRESULT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WF_ACTIVITYRESULT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_WF_ACTIVITY_ID', 'ATTRIBUTENAME']
references: ['relationships → ADEMPIERE__AD_WF_ACTIVITY."AD_WF_ACTIVITY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_BLOCK](../target/silver/tables/adempiere__ad_wf_block.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_BLOCK
source: ADEMPIERE.AD_WF_BLOCK
grain: ['AD_WF_BLOCK_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WF_BLOCK_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_WORKFLOW_ID']
references: ['relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_EVENTAUDIT](../target/silver/tables/adempiere__ad_wf_eventaudit.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_EVENTAUDIT
source: ADEMPIERE.AD_WF_EVENTAUDIT
grain: ['AD_WF_EVENTAUDIT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WF_EVENTAUDIT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'EVENTTYPE', 'WFSTATE', 'AD_WF_PROCESS_ID', 'AD_WF_NODE_ID', 'AD_TABLE_ID', 'RECORD_ID', 'AD_WF_RESPONSIBLE_ID', 'ELAPSEDTIMEMS']
references: ['relationships → ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID"', 'relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["EVENTTYPE ∈ ['PC', 'PX', 'SC']", "WFSTATE ∈ ['CA', 'CC', 'CT', 'ON', 'OR', 'OS']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_NEXTCONDITION](../target/silver/tables/adempiere__ad_wf_nextcondition.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_NEXTCONDITION
source: ADEMPIERE.AD_WF_NEXTCONDITION
grain: ['AD_WF_NEXTCONDITION_ID']
refresh: 0 * * * * (full)
not_null: ['AD_WF_NEXTCONDITION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_WF_NODENEXT_ID', 'SEQNO', 'ENTITYTYPE', 'ANDOR', 'OPERATION', 'VALUE']
references: ['relationships → ADEMPIERE__AD_WF_NODENEXT."AD_WF_NODENEXT_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"']
accepted_values: ["ANDOR ∈ ['A', 'O']", "OPERATION ∈ ['!=', '<<', '<=', '==', '>=', '>>', 'AB', 'SQ', '~~']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_NODE](../target/silver/tables/adempiere__ad_wf_node.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_NODE
source: ADEMPIERE.AD_WF_NODE
grain: ['AD_WF_NODE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_WF_NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_WORKFLOW_ID', 'ISCENTRALLYMAINTAINED', 'ACTION', 'ENTITYTYPE', 'XPOSITION', 'YPOSITION', 'LIMIT', 'DURATION', 'COST', 'WAITINGTIME', 'JOINELEMENT', 'SPLITELEMENT', 'VALUE', 'ISATTACHEDDOCUMENTTOEMAIL']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__AD_TASK."AD_TASK_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID"', 'relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID"', 'relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID"', 'relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID"']
accepted_values: ["ACTION ∈ ['B', 'C', 'D', 'F', 'I', 'M', 'P', 'R', 'T', 'V', 'W', 'X', 'Z']", "SUBFLOWEXECUTION ∈ ['A', 'S']", "STARTMODE ∈ ['A', 'M']", "FINISHMODE ∈ ['A', 'M']", "JOINELEMENT ∈ ['A', 'X']", "SPLITELEMENT ∈ ['A', 'X']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DYNPRIORITYUNIT ∈ ['D', 'H', 'M']", "EMAILRECIPIENT ∈ ['B', 'D', 'R']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_NODENEXT](../target/silver/tables/adempiere__ad_wf_nodenext.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_NODENEXT
source: ADEMPIERE.AD_WF_NODENEXT
grain: ['AD_WF_NODENEXT_ID']
refresh: 0 * * * * (full)
not_null: ['AD_WF_NODENEXT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_WF_NODE_ID', 'AD_WF_NEXT_ID', 'SEQNO', 'ENTITYTYPE', 'ISSTDUSERWORKFLOW']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_NODE_PARA](../target/silver/tables/adempiere__ad_wf_node_para.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_NODE_PARA
source: ADEMPIERE.AD_WF_NODE_PARA
grain: ['AD_WF_NODE_PARA_ID']
refresh: 0 * * * * (full)
not_null: ['AD_WF_NODE_PARA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_WF_NODE_ID', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_NODE_TRL](../target/silver/tables/adempiere__ad_wf_node_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_NODE_TRL
source: ADEMPIERE.AD_WF_NODE_TRL
grain: ['AD_LANGUAGE', 'AD_WF_NODE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_LANGUAGE', 'AD_WF_NODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_PROCESS](../target/silver/tables/adempiere__ad_wf_process.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_PROCESS
source: ADEMPIERE.AD_WF_PROCESS
grain: ['AD_WF_PROCESS_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WF_PROCESS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_WORKFLOW_ID', 'AD_WF_RESPONSIBLE_ID', 'WFSTATE', 'PROCESSED', 'AD_TABLE_ID', 'RECORD_ID']
references: ['relationships → ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
accepted_values: ["WFSTATE ∈ ['CA', 'CC', 'CT', 'ON', 'OR', 'OS']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_PROCESSDATA](../target/silver/tables/adempiere__ad_wf_processdata.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_PROCESSDATA
source: ADEMPIERE.AD_WF_PROCESSDATA
grain: ['AD_WF_PROCESSDATA_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WF_PROCESSDATA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_WF_PROCESS_ID', 'ATTRIBUTENAME']
references: ['relationships → ADEMPIERE__AD_WF_PROCESS."AD_WF_PROCESS_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WF_RESPONSIBLE](../target/silver/tables/adempiere__ad_wf_responsible.md)

```yaml
relation: silver_ADEMPIERE.AD_WF_RESPONSIBLE
source: ADEMPIERE.AD_WF_RESPONSIBLE
grain: ['AD_WF_RESPONSIBLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WF_RESPONSIBLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'RESPONSIBLETYPE', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
accepted_values: ["RESPONSIBLETYPE ∈ ['H', 'M', 'O', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WINDOW](../target/silver/tables/adempiere__ad_window.md)

```yaml
relation: silver_ADEMPIERE.AD_WINDOW
source: ADEMPIERE.AD_WINDOW
grain: ['AD_WINDOW_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WINDOW_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISSOTRX', 'ENTITYTYPE', 'ISDEFAULT', 'ISBETAFUNCTIONALITY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"', 'relationships → ADEMPIERE__AD_COLOR."AD_COLOR_ID"']
accepted_values: ["WINDOWTYPE ∈ ['M', 'Q', 'S', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WINDOW_ACCESS](../target/silver/tables/adempiere__ad_window_access.md)

```yaml
relation: silver_ADEMPIERE.AD_WINDOW_ACCESS
source: ADEMPIERE.AD_WINDOW_ACCESS
grain: ['AD_WINDOW_ID', 'AD_ROLE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_WINDOW_ID', 'AD_ROLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISREADWRITE']
references: ['relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WINDOW_TRL](../target/silver/tables/adempiere__ad_window_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_WINDOW_TRL
source: ADEMPIERE.AD_WINDOW_TRL
grain: ['AD_WINDOW_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (full)
not_null: ['AD_WINDOW_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WIZARDPROCESS](../target/silver/tables/adempiere__ad_wizardprocess.md)

```yaml
relation: silver_ADEMPIERE.AD_WIZARDPROCESS
source: ADEMPIERE.AD_WIZARDPROCESS
grain: ['AD_WIZARDPROCESS_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_WF_NODE_ID', 'AD_WIZARDPROCESS_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["WIZARDSTATUS ∈ ['D', 'F', 'I', 'N', 'P', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WLISTBOX_CUSTOMIZATION](../target/silver/tables/adempiere__ad_wlistbox_customization.md)

```yaml
relation: silver_ADEMPIERE.AD_WLISTBOX_CUSTOMIZATION
source: ADEMPIERE.AD_WLISTBOX_CUSTOMIZATION
grain: ['AD_WLISTBOX_CUSTOMIZATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_USER_ID', 'AD_WLISTBOX_CUSTOMIZATION_ID', 'CREATED', 'CREATEDBY', 'CUSTOM', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'WLISTBOXNAME']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WORKBENCH](../target/silver/tables/adempiere__ad_workbench.md)

```yaml
relation: silver_ADEMPIERE.AD_WORKBENCH
source: ADEMPIERE.AD_WORKBENCH
grain: ['AD_WORKBENCH_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WORKBENCH_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_COLUMN_ID', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"', 'relationships → ADEMPIERE__AD_COLOR."AD_COLOR_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WORKBENCHWINDOW](../target/silver/tables/adempiere__ad_workbenchwindow.md)

```yaml
relation: silver_ADEMPIERE.AD_WORKBENCHWINDOW
source: ADEMPIERE.AD_WORKBENCHWINDOW
grain: ['AD_WORKBENCHWINDOW_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WORKBENCHWINDOW_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_WORKBENCH_ID', 'SEQNO', 'ISPRIMARY', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_TASK."AD_TASK_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WORKBENCH_TRL](../target/silver/tables/adempiere__ad_workbench_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_WORKBENCH_TRL
source: ADEMPIERE.AD_WORKBENCH_TRL
grain: ['AD_WORKBENCH_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_WORKBENCH_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WORKFLOW](../target/silver/tables/adempiere__ad_workflow.md)

```yaml
relation: silver_ADEMPIERE.AD_WORKFLOW
source: ADEMPIERE.AD_WORKFLOW
grain: ['AD_WORKFLOW_ID']
refresh: 0 * * * * (full)
not_null: ['AD_WORKFLOW_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ACCESSLEVEL', 'ENTITYTYPE', 'AUTHOR', 'VERSION', 'DURATION', 'COST', 'WORKINGTIME', 'WAITINGTIME', 'PUBLISHSTATUS', 'VALUE', 'ISDEFAULT', 'WORKFLOWTYPE', 'ISVALID', 'ISBETAFUNCTIONALITY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID"', 'relationships → ADEMPIERE__AD_WORKFLOWPROCESSOR."AD_WORKFLOWPROCESSOR_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID"', 'relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID"']
accepted_values: ["ACCESSLEVEL ∈ ['1', '2', '3', '4', '6', '7']", "DURATIONUNIT ∈ ['D', 'M', 'Y', 'h', 'm', 's']", "PUBLISHSTATUS ∈ ['R', 'T', 'U', 'V']", "WORKFLOWTYPE ∈ ['G', 'M', 'P', 'Q', 'V', 'W']", "PROCESSTYPE ∈ ['BF', 'CF', 'DR', 'JS', 'MR', 'PL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WORKFLOWPROCESSOR](../target/silver/tables/adempiere__ad_workflowprocessor.md)

```yaml
relation: silver_ADEMPIERE.AD_WORKFLOWPROCESSOR
source: ADEMPIERE.AD_WORKFLOWPROCESSOR
grain: ['AD_WORKFLOWPROCESSOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_WORKFLOWPROCESSOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'SUPERVISOR_ID', 'KEEPLOGDAYS', 'AD_SCHEDULE_ID']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WORKFLOW_ACCESS](../target/silver/tables/adempiere__ad_workflow_access.md)

```yaml
relation: silver_ADEMPIERE.AD_WORKFLOW_ACCESS
source: ADEMPIERE.AD_WORKFLOW_ACCESS
grain: ['AD_WORKFLOW_ID', 'AD_ROLE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_WORKFLOW_ID', 'AD_ROLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISREADWRITE']
references: ['relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_WORKFLOW_TRL](../target/silver/tables/adempiere__ad_workflow_trl.md)

```yaml
relation: silver_ADEMPIERE.AD_WORKFLOW_TRL
source: ADEMPIERE.AD_WORKFLOW_TRL
grain: ['AD_WORKFLOW_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_WORKFLOW_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__AD_ZOOMCONDITION](../target/silver/tables/adempiere__ad_zoomcondition.md)

```yaml
relation: silver_ADEMPIERE.AD_ZOOMCONDITION
source: ADEMPIERE.AD_ZOOMCONDITION
grain: ['AD_ZOOMCONDITION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_TABLE_ID', 'AD_WINDOW_ID', 'AD_ZOOMCONDITION_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'NAME', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_CLIENTEXCEPTION](../target/silver/tables/adempiere__asp_clientexception.md)

```yaml
relation: silver_ADEMPIERE.ASP_CLIENTEXCEPTION
source: ADEMPIERE.ASP_CLIENTEXCEPTION
grain: ['ASP_CLIENTEXCEPTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'ASP_CLIENTEXCEPTION_ID', 'ASP_STATUS', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID"', 'relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID"', 'relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__AD_TASK."AD_TASK_ID"', 'relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"']
accepted_values: ["ASP_STATUS ∈ ['H', 'S', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_CLIENTLEVEL](../target/silver/tables/adempiere__asp_clientlevel.md)

```yaml
relation: silver_ADEMPIERE.ASP_CLIENTLEVEL
source: ADEMPIERE.ASP_CLIENTLEVEL
grain: ['ASP_CLIENTLEVEL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'ASP_CLIENTLEVEL_ID', 'ASP_LEVEL_ID', 'ASP_MODULE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID"', 'relationships → ADEMPIERE__ASP_MODULE."ASP_MODULE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_FIELD](../target/silver/tables/adempiere__asp_field.md)

```yaml
relation: silver_ADEMPIERE.ASP_FIELD
source: ADEMPIERE.ASP_FIELD
grain: ['ASP_FIELD_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_FIELD_ID', 'AD_ORG_ID', 'ASP_STATUS', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ASP_FIELD_ID']
references: ['relationships → ADEMPIERE__AD_FIELD."AD_FIELD_ID"', 'relationships → ADEMPIERE__ASP_TAB."ASP_TAB_ID"']
accepted_values: ["ASP_STATUS ∈ ['H', 'S', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_FORM](../target/silver/tables/adempiere__asp_form.md)

```yaml
relation: silver_ADEMPIERE.ASP_FORM
source: ADEMPIERE.ASP_FORM
grain: ['ASP_FORM_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_FORM_ID', 'AD_ORG_ID', 'ASP_LEVEL_ID', 'ASP_STATUS', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ASP_FORM_ID']
references: ['relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID"']
accepted_values: ["ASP_STATUS ∈ ['H', 'S', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_LEVEL](../target/silver/tables/adempiere__asp_level.md)

```yaml
relation: silver_ADEMPIERE.ASP_LEVEL
source: ADEMPIERE.ASP_LEVEL
grain: ['ASP_LEVEL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'ASP_LEVEL_ID', 'ASP_MODULE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE']
references: ['relationships → ADEMPIERE__ASP_MODULE."ASP_MODULE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_MODULE](../target/silver/tables/adempiere__asp_module.md)

```yaml
relation: silver_ADEMPIERE.ASP_MODULE
source: ADEMPIERE.ASP_MODULE
grain: ['ASP_MODULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'ASP_MODULE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_PROCESS](../target/silver/tables/adempiere__asp_process.md)

```yaml
relation: silver_ADEMPIERE.ASP_PROCESS
source: ADEMPIERE.ASP_PROCESS
grain: ['ASP_PROCESS_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_PROCESS_ID', 'ASP_LEVEL_ID', 'ASP_STATUS', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ASP_PROCESS_ID']
references: ['relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID"']
accepted_values: ["ASP_STATUS ∈ ['H', 'S', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_PROCESS_PARA](../target/silver/tables/adempiere__asp_process_para.md)

```yaml
relation: silver_ADEMPIERE.ASP_PROCESS_PARA
source: ADEMPIERE.ASP_PROCESS_PARA
grain: ['ASP_PROCESS_PARA_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_PROCESS_PARA_ID', 'ASP_STATUS', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ASP_PROCESS_PARA_ID']
references: ['relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID"', 'relationships → ADEMPIERE__ASP_PROCESS."ASP_PROCESS_ID"']
accepted_values: ["ASP_STATUS ∈ ['H', 'S', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_REF_LIST](../target/silver/tables/adempiere__asp_ref_list.md)

```yaml
relation: silver_ADEMPIERE.ASP_REF_LIST
source: ADEMPIERE.ASP_REF_LIST
grain: ['ASP_REF_LIST_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_REFERENCE_ID', 'AD_REF_LIST_ID', 'ASP_LEVEL_ID', 'ASP_REF_LIST_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REF_LIST."AD_REF_LIST_ID"', 'relationships → ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID"']
accepted_values: ["ASP_STATUS ∈ ['H', 'S', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_TAB](../target/silver/tables/adempiere__asp_tab.md)

```yaml
relation: silver_ADEMPIERE.ASP_TAB
source: ADEMPIERE.ASP_TAB
grain: ['ASP_TAB_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_TAB_ID', 'ASP_STATUS', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ASP_TAB_ID']
references: ['relationships → ADEMPIERE__AD_TAB."AD_TAB_ID"', 'relationships → ADEMPIERE__ASP_WINDOW."ASP_WINDOW_ID"']
accepted_values: ["ASP_STATUS ∈ ['H', 'S', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_TASK](../target/silver/tables/adempiere__asp_task.md)

```yaml
relation: silver_ADEMPIERE.ASP_TASK
source: ADEMPIERE.ASP_TASK
grain: ['ASP_TASK_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_TASK_ID', 'ASP_LEVEL_ID', 'ASP_STATUS', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ASP_TASK_ID']
references: ['relationships → ADEMPIERE__AD_TASK."AD_TASK_ID"', 'relationships → ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID"']
accepted_values: ["ASP_STATUS ∈ ['H', 'S', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_WINDOW](../target/silver/tables/adempiere__asp_window.md)

```yaml
relation: silver_ADEMPIERE.ASP_WINDOW
source: ADEMPIERE.ASP_WINDOW
grain: ['ASP_WINDOW_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_WINDOW_ID', 'ASP_LEVEL_ID', 'ASP_STATUS', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ASP_WINDOW_ID']
references: ['relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID"']
accepted_values: ["ASP_STATUS ∈ ['H', 'S', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__ASP_WORKFLOW](../target/silver/tables/adempiere__asp_workflow.md)

```yaml
relation: silver_ADEMPIERE.ASP_WORKFLOW
source: ADEMPIERE.ASP_WORKFLOW
grain: ['ASP_WORKFLOW_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_WORKFLOW_ID', 'ASP_LEVEL_ID', 'ASP_STATUS', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ASP_WORKFLOW_ID']
references: ['relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID"']
accepted_values: ["ASP_STATUS ∈ ['H', 'S', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET](../target/silver/tables/adempiere__a_asset.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET
source: ADEMPIERE.A_ASSET
grain: ['A_ASSET_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'A_ASSET_GROUP_ID', 'M_PRODUCT_ID', 'ISOWNED', 'ISDISPOSED', 'ISINPOSESSION', 'ISDEPRECIATED', 'ISFULLYDEPRECIATED', 'A_ASSET_STATUS', 'A_ASSET_ACTION', 'PROCESSED', 'A_ASSETTYPE']
references: ['relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__A_ASSET_CLASS."A_ASSET_CLASS_ID"', 'relationships → ADEMPIERE__A_ASSET_TYPE."A_ASSET_TYPE_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"']
accepted_values: ["A_ASSET_STATUS ∈ ['AC', 'DI', 'DP', 'NW', 'PR', 'RE', 'SO']", "A_ASSET_ACTION ∈ ['DI', 'IB', 'MD', 'OB', 'RE', 'RT', 'TR']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_ACCT](../target/silver/tables/adempiere__a_asset_acct.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_ACCT
source: ADEMPIERE.A_ASSET_ACCT
grain: ['A_ASSET_ACCT_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'A_DEPRECIATION_ID', 'A_DEPRECIATION_ACCT', 'A_ACCUMDEPRECIATION_ACCT', 'A_ASSET_ACCT', 'A_ASSET_ACCT_ID', 'A_PERIOD_START', 'A_PERIOD_END', 'POSTINGTYPE', 'A_SPLIT_PERCENT', 'A_DISPOSAL_REVENUE_ACCT', 'A_DISPOSAL_LOSS_ACCT', 'A_DEPRECIATION_F_ID']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID"', 'relationships → ADEMPIERE__A_ASSET_SPREAD."A_ASSET_SPREAD_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID"']
accepted_values: ["A_DEPRECIATION_MANUAL_PERIOD ∈ ['PR', 'YR']", "A_REVAL_CAL_METHOD ∈ ['DFT', 'IDF', 'YBF']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_ADDITION](../target/silver/tables/adempiere__a_asset_addition.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_ADDITION
source: ADEMPIERE.A_ASSET_ADDITION
grain: ['A_ASSET_ADDITION_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_ADDITION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'A_ASSET_ID', 'ASSETVALUEAMT', 'A_QTY_CURRENT', 'POSTINGTYPE', 'A_SOURCETYPE', 'A_CAPVSEXP', 'PROCESSED', 'DOCSTATUS', 'A_CREATEASSET', 'ISAPPROVED', 'C_CURRENCY_ID', 'C_CONVERSIONTYPE_ID', 'DELTAUSELIFEYEARS', 'DELTAUSELIFEYEARS_F', 'DATEDOC', 'A_ACCUMULATED_DEPR', 'A_ACCUMULATED_DEPR_F', 'A_ACCUMULATED_DEPR_ADJUST', 'ASSETAMTENTERED', 'POSTED', 'A_PERIOD_START']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"']
accepted_values: ["POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']", "A_SOURCETYPE ∈ ['IMP', 'INV', 'JRN', 'MAN', 'PRJ']", "A_CAPVSEXP ∈ ['Cap', 'Exp']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_CHANGE](../target/silver/tables/adempiere__a_asset_change.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_CHANGE
source: ADEMPIERE.A_ASSET_CHANGE
grain: ['A_ASSET_CHANGE_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_CHANGE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'A_ASSET_ID', 'CHANGETYPE', 'ASSETVALUEAMT', 'TEXTDETAILS']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__A_ASSET_RETIREMENT."A_ASSET_RETIREMENT_ID"', 'relationships → ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
accepted_values: ["CHANGETYPE ∈ ['ADD', 'BAL', 'CRT', 'DEP', 'DIS', 'EXP', 'FOR', 'IMP', 'RVL', 'SET', 'SPL', 'TRN', 'UPD', 'USE']", "A_DEPRECIATION_MANUAL_PERIOD ∈ ['PR', 'YR']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']", "A_REVAL_CAL_METHOD ∈ ['DFT', 'IDF', 'YBF']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_CHANGE_AMT](../target/silver/tables/adempiere__a_asset_change_amt.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_CHANGE_AMT
source: ADEMPIERE.A_ASSET_CHANGE_AMT
grain: ['A_ASSET_CHANGE_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_CHANGE_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ASSETVALUEAMT', 'ASSETMARKETVALUEAMT', 'ASSETBOOKVALUEAMT', 'ASSETACCUMDEPRECIATIONAMT']
references: ['relationships → ADEMPIERE__A_ASSET_CHANGE."A_ASSET_CHANGE_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_CLASS](../target/silver/tables/adempiere__a_asset_class.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_CLASS
source: ADEMPIERE.A_ASSET_CLASS
grain: ['A_ASSET_CLASS_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_CLASS_ID', 'AD_CLIENT_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'A_LIFE_PERIOD_MIN', 'A_LIFE_PERIOD_MAX']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_DELIVERY](../target/silver/tables/adempiere__a_asset_delivery.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_DELIVERY
source: ADEMPIERE.A_ASSET_DELIVERY
grain: ['A_ASSET_DELIVERY_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_DELIVERY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'A_ASSET_ID', 'MOVEMENTDATE']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_PRODUCTDOWNLOAD."M_PRODUCTDOWNLOAD_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_DISPOSED](../target/silver/tables/adempiere__a_asset_disposed.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_DISPOSED
source: ADEMPIERE.A_ASSET_DISPOSED
grain: ['A_ASSET_DISPOSED_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_DISPOSED_ID', 'AD_CLIENT_ID', 'A_ASSET_ID', 'A_DISPOSED_DATE', 'CREATEDBY', 'DATEDOC', 'PROCESSED', 'UPDATEDBY', 'UPDATED', 'PROCESSING', 'ISACTIVE', 'DATEACCT', 'CREATED', 'A_DISPOSED_METHOD', 'AD_ORG_ID', 'ISAPPROVED', 'DOCUMENTNO', 'A_ACTIVATION_METHOD', 'A_DISPOSAL_AMT', 'EXPENSE', 'A_ACCUMULATED_DEPR', 'POSTINGTYPE', 'POSTED', 'A_ACCUMULATED_DEPR_DELTA']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"']
accepted_values: ["A_DISPOSED_REASON ∈ ['C', 'D', 'S', 'S1', 'S2', 'T']", "A_DISPOSED_METHOD ∈ ['C', 'C_', 'PD', 'PR', 'S', 'S_', 'T1', 'T2']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "A_ACTIVATION_METHOD ∈ ['AA']", "A_ASSET_STATUS ∈ ['AC', 'DI', 'DP', 'NW', 'PR', 'RE', 'SO']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_GROUP](../target/silver/tables/adempiere__a_asset_group.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_GROUP
source: ADEMPIERE.A_ASSET_GROUP
grain: ['A_ASSET_GROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_GROUP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISOWNED', 'ISDEPRECIATED', 'ISONEASSETPERUOM', 'ISCREATEASACTIVE', 'ISTRACKISSUES', 'ISDEFAULT']
references: ['relationships → ADEMPIERE__A_ASSET_CLASS."A_ASSET_CLASS_ID"', 'relationships → ADEMPIERE__A_ASSET_TYPE."A_ASSET_TYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_GROUP_ACCT](../target/silver/tables/adempiere__a_asset_group_acct.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_GROUP_ACCT
source: ADEMPIERE.A_ASSET_GROUP_ACCT
grain: ['A_ASSET_GROUP_ACCT_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_GROUP_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'UPDATED', 'A_ASSET_ACCT', 'A_DEPRECIATION_ACCT', 'A_ACCUMDEPRECIATION_ACCT', 'A_DEPRECIATION_ID', 'A_ASSET_GROUP_ACCT_ID', 'A_SPLIT_PERCENT', 'POSTINGTYPE', 'A_DEPRECIATION_F_ID', 'USELIFEYEARS_F', 'USELIFEMONTHS_F']
references: ['relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
accepted_values: ["A_DEPRECIATION_MANUAL_PERIOD ∈ ['PR', 'YR']", "A_REVAL_CAL_METHOD ∈ ['DFT', 'IDF', 'YBF']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_GROUP_TRL](../target/silver/tables/adempiere__a_asset_group_trl.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_GROUP_TRL
source: ADEMPIERE.A_ASSET_GROUP_TRL
grain: ['A_ASSET_GROUP_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_GROUP_ID', 'AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_INFO_FIN](../target/silver/tables/adempiere__a_asset_info_fin.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_INFO_FIN
source: ADEMPIERE.A_ASSET_INFO_FIN
grain: ['A_ASSET_INFO_FIN_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_INFO_FIN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'ISACTIVE', 'CREATED', 'A_ASSET_ID']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"']
accepted_values: ["A_DUE_ON ∈ ['15T', '1st', 'BEG', 'YER']", "A_FINANCE_METH ∈ ['CL', 'NL', 'OW', 'RE']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_INFO_INS](../target/silver/tables/adempiere__a_asset_info_ins.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_INFO_INS
source: ADEMPIERE.A_ASSET_INFO_INS
grain: ['A_ASSET_INFO_INS_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_INFO_INS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'ISACTIVE', 'CREATED', 'A_ASSET_ID']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_INFO_LIC](../target/silver/tables/adempiere__a_asset_info_lic.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_INFO_LIC
source: ADEMPIERE.A_ASSET_INFO_LIC
grain: ['A_ASSET_INFO_LIC_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_INFO_LIC_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'CREATEDBY', 'A_ASSET_ID']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_INFO_OTH](../target/silver/tables/adempiere__a_asset_info_oth.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_INFO_OTH
source: ADEMPIERE.A_ASSET_INFO_OTH
grain: ['AD_CLIENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'A_ASSET_ID', 'A_ASSET_INFO_OTH_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_INFO_TAX](../target/silver/tables/adempiere__a_asset_info_tax.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_INFO_TAX
source: ADEMPIERE.A_ASSET_INFO_TAX
grain: ['A_ASSET_INFO_TAX_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_INFO_TAX_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'CREATEDBY', 'A_ASSET_ID']
accepted_values: ["A_FINANCE_METH ∈ ['CL', 'NL', 'OW', 'RE']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_PRODUCT](../target/silver/tables/adempiere__a_asset_product.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_PRODUCT
source: ADEMPIERE.A_ASSET_PRODUCT
grain: ['A_ASSET_PRODUCT_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_PRODUCT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'A_ASSET_ID', 'M_PRODUCT_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'A_QTY_CURRENT']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_RETIREMENT](../target/silver/tables/adempiere__a_asset_retirement.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_RETIREMENT
source: ADEMPIERE.A_ASSET_RETIREMENT
grain: ['A_ASSET_RETIREMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_RETIREMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'A_ASSET_ID', 'ASSETVALUEAMT', 'ASSETMARKETVALUEAMT']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_REVAL](../target/silver/tables/adempiere__a_asset_reval.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_REVAL
source: ADEMPIERE.A_ASSET_REVAL
grain: ['A_ASSET_REVAL_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_REVAL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'A_ASSET_ID', 'CREATED', 'CREATEDBY', 'DATEACCT', 'DOCSTATUS', 'ISACTIVE', 'POSTINGTYPE', 'PROCESSED', 'PROCESSING', 'UPDATED', 'UPDATEDBY', 'A_ASSET_COST_CHANGE', 'A_CHANGE_ACUMULATED_DEPR', 'DOCACTION']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"']
accepted_values: ["DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_REVAL_ENTRY](../target/silver/tables/adempiere__a_asset_reval_entry.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_REVAL_ENTRY
source: ADEMPIERE.A_ASSET_REVAL_ENTRY
grain: ['A_ASSET_REVAL_ENTRY_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_REVAL_ENTRY_ID', 'AD_CLIENT_ID', 'A_EFFECTIVE_DATE', 'A_REVAL_CAL_METHOD', 'A_REVAL_MULTIPLIER', 'C_CURRENCY_ID', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'PROCESSING', 'PROCESSED', 'POSTINGTYPE', 'ISACTIVE', 'DOCUMENTNO', 'DESCRIPTION', 'CREATED', 'A_REVAL_EFFECTIVE_DATE', 'A_REV_CODE', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"']
accepted_values: ["A_REVAL_CAL_METHOD ∈ ['DFT', 'IDF', 'YBF']", "A_REVAL_MULTIPLIER ∈ ['FAC', 'IND']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']", "A_REVAL_EFFECTIVE_DATE ∈ ['DA', 'RD', 'SD']", "A_REV_CODE ∈ ['R01', 'R02', 'R03']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_REVAL_INDEX](../target/silver/tables/adempiere__a_asset_reval_index.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_REVAL_INDEX
source: ADEMPIERE.A_ASSET_REVAL_INDEX
grain: ['A_ASSET_REVAL_INDEX_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_REVAL_INDEX_ID', 'AD_CLIENT_ID', 'A_EFFECTIVE_DATE', 'A_REVAL_MULTIPLIER', 'CREATED', 'ISACTIVE', 'UPDATEDBY', 'UPDATED', 'CREATEDBY', 'A_REVAL_RATE', 'A_REVAL_CODE', 'AD_ORG_ID']
accepted_values: ["A_REVAL_MULTIPLIER ∈ ['FAC', 'IND']", "A_REVAL_CODE ∈ ['R01', 'R02', 'R03']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_SPLIT](../target/silver/tables/adempiere__a_asset_split.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_SPLIT
source: ADEMPIERE.A_ASSET_SPLIT
grain: ['A_ASSET_SPLIT_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_SPLIT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'A_ASSET_ACCT_ID', 'A_QTY_CURRENT', 'A_SPLIT_TYPE', 'C_PERIOD_ID', 'UPDATEDBY', 'UPDATED', 'PROCESSING', 'PROCESSED', 'POSTINGTYPE', 'ISACTIVE', 'DATEACCT', 'CREATEDBY', 'CREATED', 'A_TRANSFER_BALANCE_IS', 'A_DEPRECIATION_WORKFILE_ID', 'A_ASSET_ID']
references: ['relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"']
accepted_values: ["A_SPLIT_TYPE ∈ ['AMT', 'PER', 'QTY']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_SPREAD](../target/silver/tables/adempiere__a_asset_spread.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_SPREAD
source: ADEMPIERE.A_ASSET_SPREAD
grain: ['A_ASSET_SPREAD_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_SPREAD_ID', 'AD_CLIENT_ID', 'A_PERIOD_10', 'A_PERIOD_12', 'A_PERIOD_14', 'A_PERIOD_3', 'A_PERIOD_5', 'A_PERIOD_7', 'UPDATEDBY', 'UPDATED', 'ISACTIVE', 'CREATEDBY', 'CREATED', 'A_PERIOD_9', 'A_PERIOD_8', 'A_PERIOD_6', 'A_PERIOD_4', 'A_PERIOD_2', 'A_PERIOD_13', 'A_PERIOD_11', 'A_PERIOD_1', 'AD_ORG_ID']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_TRANSFER](../target/silver/tables/adempiere__a_asset_transfer.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_TRANSFER
source: ADEMPIERE.A_ASSET_TRANSFER
grain: ['A_ASSET_TRANSFER_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_TRANSFER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'A_TRANSFER_BALANCE_IS', 'A_TRANSFER_BALANCE', 'A_SPLIT_PERCENT', 'A_PERIOD_START', 'A_PERIOD_END', 'UPDATEDBY', 'UPDATED', 'PROCESSING', 'PROCESSED', 'POSTINGTYPE', 'ISACTIVE', 'DATEACCT', 'CREATEDBY', 'CREATED', 'C_ACCTSCHEMA_ID', 'A_ASSET_ID', 'A_ACCUMDEPRECIATION_NEW_ACCT', 'A_DEPRECIATION_NEW_ACCT', 'A_DISPOSAL_REVENUE_NEW_ACCT', 'A_DISPOSAL_LOSS_NEW_ACCT', 'A_ASSET_NEW_ACCT', 'DOCACTION', 'DOCSTATUS', 'A_CAPVSEXP']
references: ['relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
accepted_values: ["POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "A_CAPVSEXP ∈ ['Cap', 'Exp']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_TYPE](../target/silver/tables/adempiere__a_asset_type.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_TYPE
source: ADEMPIERE.A_ASSET_TYPE
grain: ['A_ASSET_TYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_TYPE_ID', 'NAME', 'VALUE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISOWNED', 'ISINPOSESSION', 'ISDEPRECIABLE']
accepted_values: ["ISOWNED ∈ ['NX', 'XN', 'XX', 'XY', 'YX']", "ISINPOSESSION ∈ ['NX', 'XN', 'XX', 'XY', 'YX']", "ISDEPRECIABLE ∈ ['NX', 'XN', 'XX', 'XY', 'YX']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_ASSET_USE](../target/silver/tables/adempiere__a_asset_use.md)

```yaml
relation: silver_ADEMPIERE.A_ASSET_USE
source: ADEMPIERE.A_ASSET_USE
grain: ['A_ASSET_USE_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_ASSET_USE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'A_ASSET_ID', 'USEDATE', 'USEUNITS']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_DEPRECIATION](../target/silver/tables/adempiere__a_depreciation.md)

```yaml
relation: silver_ADEMPIERE.A_DEPRECIATION
source: ADEMPIERE.A_DEPRECIATION
grain: ['A_DEPRECIATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_DEPRECIATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'DEPRECIATIONTYPE', 'PROCESSED']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_DEPRECIATION_BUILD](../target/silver/tables/adempiere__a_depreciation_build.md)

```yaml
relation: silver_ADEMPIERE.A_DEPRECIATION_BUILD
source: ADEMPIERE.A_DEPRECIATION_BUILD
grain: ['A_DEPRECIATION_BUILD_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_DEPRECIATION_BUILD_ID', 'UPDATED', 'CREATED']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"']
accepted_values: ["POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_DEPRECIATION_CONVENTION](../target/silver/tables/adempiere__a_depreciation_convention.md)

```yaml
relation: silver_ADEMPIERE.A_DEPRECIATION_CONVENTION
source: ADEMPIERE.A_DEPRECIATION_CONVENTION
grain: ['A_DEPRECIATION_CONVENTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_DEPRECIATION_CONVENTION_ID', 'AD_CLIENT_ID', 'CREATEDBY', 'ISACTIVE', 'PROCESSED', 'UPDATED', 'UPDATEDBY', 'CREATED', 'AD_ORG_ID']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_DEPRECIATION_ENTRY](../target/silver/tables/adempiere__a_depreciation_entry.md)

```yaml
relation: silver_ADEMPIERE.A_DEPRECIATION_ENTRY
source: ADEMPIERE.A_DEPRECIATION_ENTRY
grain: ['A_DEPRECIATION_ENTRY_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_DEPRECIATION_ENTRY_ID', 'AD_CLIENT_ID', 'C_CURRENCY_ID', 'C_PERIOD_ID', 'CREATEDBY', 'DATEDOC', 'DOCUMENTNO', 'ISACTIVE', 'UPDATEDBY', 'UPDATED', 'PROCESSING', 'PROCESSED', 'POSTINGTYPE', 'DATEACCT', 'CREATED', 'C_DOCTYPE_ID', 'C_ACCTSCHEMA_ID', 'AD_ORG_ID', 'DOCSTATUS', 'DOCACTION', 'ISAPPROVED', 'POSTED']
references: ['relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"']
accepted_values: ["A_ENTRY_TYPE ∈ ['DEP', 'DIS', 'FOR', 'NEW', 'SPL', 'TRN']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_DEPRECIATION_EXP](../target/silver/tables/adempiere__a_depreciation_exp.md)

```yaml
relation: silver_ADEMPIERE.A_DEPRECIATION_EXP
source: ADEMPIERE.A_DEPRECIATION_EXP
grain: ['A_DEPRECIATION_EXP_ID']
refresh: 0 * * * * (full)
not_null: ['A_DEPRECIATION_EXP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'A_ENTRY_TYPE', 'CREATED', 'EXPENSE', 'ISDEPRECIATED', 'PROCESSED', 'UPDATEDBY', 'UPDATED', 'ISACTIVE', 'DESCRIPTION', 'CREATEDBY', 'A_PERIOD', 'A_ASSET_ID', 'EXPENSE_F', 'A_ASSET_COST_DELTA', 'A_ACCUMULATED_DEPR_DELTA', 'A_ACCUMULATED_DEPR_F_DELTA']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID"', 'relationships → ADEMPIERE__A_ASSET_DISPOSED."A_ASSET_DISPOSED_ID"', 'relationships → ADEMPIERE__A_DEPRECIATION_ENTRY."A_DEPRECIATION_ENTRY_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"']
accepted_values: ["A_ENTRY_TYPE ∈ ['DEP', 'DIS', 'FOR', 'NEW', 'SPL', 'TRN']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_DEPRECIATION_FORECAST](../target/silver/tables/adempiere__a_depreciation_forecast.md)

```yaml
relation: silver_ADEMPIERE.A_DEPRECIATION_FORECAST
source: ADEMPIERE.A_DEPRECIATION_FORECAST
grain: ['A_DEPRECIATION_FORECAST_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_DEPRECIATION_FORECAST_ID', 'AD_CLIENT_ID', 'A_END_ASSET_ID', 'CREATED', 'DATEDOC', 'POSTINGTYPE', 'UPDATEDBY', 'UPDATED', 'ISACTIVE', 'CREATEDBY', 'A_START_ASSET_ID', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"']
accepted_values: ["POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_DEPRECIATION_METHOD](../target/silver/tables/adempiere__a_depreciation_method.md)

```yaml
relation: silver_ADEMPIERE.A_DEPRECIATION_METHOD
source: ADEMPIERE.A_DEPRECIATION_METHOD
grain: ['A_DEPRECIATION_METHOD_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_DEPRECIATION_METHOD_ID', 'AD_CLIENT_ID', 'CREATED', 'ISACTIVE', 'PROCESSED', 'UPDATED', 'UPDATEDBY', 'CREATEDBY', 'AD_ORG_ID']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_DEPRECIATION_TABLE_DETAIL](../target/silver/tables/adempiere__a_depreciation_table_detail.md)

```yaml
relation: silver_ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL
source: ADEMPIERE.A_DEPRECIATION_TABLE_DETAIL
grain: ['A_DEPRECIATION_TABLE_DETAIL_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_DEPRECIATION_TABLE_DETAIL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'A_PERIOD', 'CREATED', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'PROCESSED', 'CREATEDBY', 'A_DEPRECIATION_RATE', 'A_DEPRECIATION_TABLE_CODE']
accepted_values: ["A_TABLE_RATE_TYPE ∈ ['AM', 'RT']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_DEPRECIATION_TABLE_HEADER](../target/silver/tables/adempiere__a_depreciation_table_header.md)

```yaml
relation: silver_ADEMPIERE.A_DEPRECIATION_TABLE_HEADER
source: ADEMPIERE.A_DEPRECIATION_TABLE_HEADER
grain: ['A_DEPRECIATION_TABLE_HEADER_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_DEPRECIATION_TABLE_HEADER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'A_TERM', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'PROCESSED', 'DESCRIPTION', 'CREATED', 'A_TABLE_RATE_TYPE', 'A_DEPRECIATION_TABLE_CODE']
accepted_values: ["A_TERM ∈ ['PR', 'YR']", "A_TABLE_RATE_TYPE ∈ ['AM', 'RT']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_DEPRECIATION_WORKFILE](../target/silver/tables/adempiere__a_depreciation_workfile.md)

```yaml
relation: silver_ADEMPIERE.A_DEPRECIATION_WORKFILE
source: ADEMPIERE.A_DEPRECIATION_WORKFILE
grain: ['A_DEPRECIATION_WORKFILE_ID']
refresh: 0 * * * * (full)
not_null: ['A_DEPRECIATION_WORKFILE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'A_ACCUMULATED_DEPR', 'A_ASSET_COST', 'A_ASSET_ID', 'A_ASSET_LIFE_CURRENT_YEAR', 'ISACTIVE', 'CREATEDBY', 'CREATED', 'A_SALVAGE_VALUE', 'A_QTY_CURRENT', 'UPDATEDBY', 'UPDATED', 'A_LIFE_PERIOD', 'A_ASSET_LIFE_YEARS', 'A_CURR_DEP_EXP', 'A_ACCUMULATED_DEPR_F', 'A_ASSET_LIFE_YEARS_F', 'A_LIFE_PERIOD_F', 'USELIFEYEARS', 'USELIFEMONTHS', 'USELIFEYEARS_F', 'USELIFEMONTHS_F', 'A_TIP_FINANTARE', 'PROCESSED']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__A_FUNDINGMODE."A_FUNDINGMODE_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"']
accepted_values: ["POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']", "A_TIP_FINANTARE ∈ ['C', 'P', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_FUNDINGMODE](../target/silver/tables/adempiere__a_fundingmode.md)

```yaml
relation: silver_ADEMPIERE.A_FUNDINGMODE
source: ADEMPIERE.A_FUNDINGMODE
grain: ['A_FUNDINGMODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_FUNDINGMODE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_FUNDINGMODE_ACCT](../target/silver/tables/adempiere__a_fundingmode_acct.md)

```yaml
relation: silver_ADEMPIERE.A_FUNDINGMODE_ACCT
source: ADEMPIERE.A_FUNDINGMODE_ACCT
grain: every source row
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'A_FUNDINGMODE_ID', 'C_ACCTSCHEMA_ID', 'A_FUNDINGMODE_ACCT']
references: ['relationships → ADEMPIERE__A_FUNDINGMODE."A_FUNDINGMODE_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_REGISTRATION](../target/silver/tables/adempiere__a_registration.md)

```yaml
relation: silver_ADEMPIERE.A_REGISTRATION
source: ADEMPIERE.A_REGISTRATION
grain: ['A_REGISTRATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_REGISTRATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISREGISTERED', 'ISINPRODUCTION', 'ISALLOWPUBLISH']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_REGISTRATIONATTRIBUTE](../target/silver/tables/adempiere__a_registrationattribute.md)

```yaml
relation: silver_ADEMPIERE.A_REGISTRATIONATTRIBUTE
source: ADEMPIERE.A_REGISTRATIONATTRIBUTE
grain: ['A_REGISTRATIONATTRIBUTE_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_REGISTRATIONATTRIBUTE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'SEQNO', 'AD_REFERENCE_ID', 'ISSELFSERVICE']
references: ['relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_REGISTRATIONPRODUCT](../target/silver/tables/adempiere__a_registrationproduct.md)

```yaml
relation: silver_ADEMPIERE.A_REGISTRATIONPRODUCT
source: ADEMPIERE.A_REGISTRATIONPRODUCT
grain: ['A_REGISTRATIONATTRIBUTE_ID', 'M_PRODUCT_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_REGISTRATIONATTRIBUTE_ID', 'M_PRODUCT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__A_REGISTRATIONATTRIBUTE."A_REGISTRATIONATTRIBUTE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__A_REGISTRATIONVALUE](../target/silver/tables/adempiere__a_registrationvalue.md)

```yaml
relation: silver_ADEMPIERE.A_REGISTRATIONVALUE
source: ADEMPIERE.A_REGISTRATIONVALUE
grain: ['A_REGISTRATION_ID', 'A_REGISTRATIONATTRIBUTE_ID']
refresh: 0 * * * * (incremental)
not_null: ['A_REGISTRATION_ID', 'A_REGISTRATIONATTRIBUTE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__A_REGISTRATION."A_REGISTRATION_ID"', 'relationships → ADEMPIERE__A_REGISTRATIONATTRIBUTE."A_REGISTRATIONATTRIBUTE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__B_BID](../target/silver/tables/adempiere__b_bid.md)

```yaml
relation: silver_ADEMPIERE.B_BID
source: ADEMPIERE.B_BID
grain: ['B_BID_ID']
refresh: 0 * * * * (incremental)
not_null: ['B_BID_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'B_TOPIC_ID', 'AD_USER_ID', 'ISWILLINGTOCOMMIT', 'B_BUYERFUNDS_ID']
references: ['relationships → ADEMPIERE__B_TOPIC."B_TOPIC_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__B_BUYER."AD_USER_ID"', 'relationships → ADEMPIERE__B_BUYERFUNDS."B_BUYERFUNDS_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__B_BIDCOMMENT](../target/silver/tables/adempiere__b_bidcomment.md)

```yaml
relation: silver_ADEMPIERE.B_BIDCOMMENT
source: ADEMPIERE.B_BIDCOMMENT
grain: ['B_TOPIC_ID', 'B_BIDCOMMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['B_TOPIC_ID', 'B_BIDCOMMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USER_ID', 'TEXTMSG']
references: ['relationships → ADEMPIERE__B_TOPIC."B_TOPIC_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__B_BUYER](../target/silver/tables/adempiere__b_buyer.md)

```yaml
relation: silver_ADEMPIERE.B_BUYER
source: ADEMPIERE.B_BUYER
grain: ['AD_USER_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'VALIDTO']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__B_BUYERFUNDS](../target/silver/tables/adempiere__b_buyerfunds.md)

```yaml
relation: silver_ADEMPIERE.B_BUYERFUNDS
source: ADEMPIERE.B_BUYERFUNDS
grain: ['B_BUYERFUNDS_ID']
refresh: 0 * * * * (incremental)
not_null: ['B_BUYERFUNDS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USER_ID', 'COMMITTEDAMT', 'NONCOMMITTEDAMT']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__B_BUYER."AD_USER_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__B_OFFER](../target/silver/tables/adempiere__b_offer.md)

```yaml
relation: silver_ADEMPIERE.B_OFFER
source: ADEMPIERE.B_OFFER
grain: ['B_OFFER_ID']
refresh: 0 * * * * (incremental)
not_null: ['B_OFFER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'B_TOPIC_ID', 'AD_USER_ID', 'ISWILLINGTOCOMMIT', 'B_SELLERFUNDS_ID']
references: ['relationships → ADEMPIERE__B_TOPIC."B_TOPIC_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__B_SELLER."AD_USER_ID"', 'relationships → ADEMPIERE__B_SELLERFUNDS."B_SELLERFUNDS_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__B_SELLER](../target/silver/tables/adempiere__b_seller.md)

```yaml
relation: silver_ADEMPIERE.B_SELLER
source: ADEMPIERE.B_SELLER
grain: ['AD_USER_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'VALIDTO', 'ISINTERNAL']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__B_SELLERFUNDS](../target/silver/tables/adempiere__b_sellerfunds.md)

```yaml
relation: silver_ADEMPIERE.B_SELLERFUNDS
source: ADEMPIERE.B_SELLERFUNDS
grain: ['B_SELLERFUNDS_ID']
refresh: 0 * * * * (incremental)
not_null: ['B_SELLERFUNDS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USER_ID', 'COMMITTEDAMT', 'NONCOMMITTEDAMT']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__B_SELLER."AD_USER_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__B_TOPIC](../target/silver/tables/adempiere__b_topic.md)

```yaml
relation: silver_ADEMPIERE.B_TOPIC
source: ADEMPIERE.B_TOPIC
grain: ['B_TOPIC_ID']
refresh: 0 * * * * (incremental)
not_null: ['B_TOPIC_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'NAME', 'TOPICSTATUS', 'TOPICACTION', 'ISPUBLISHED', 'PROCESSED', 'B_TOPICTYPE_ID', 'B_TOPICCATEGORY_ID', 'DECISIONDATE']
references: ['relationships → ADEMPIERE__B_TOPICTYPE."B_TOPICTYPE_ID"', 'relationships → ADEMPIERE__B_TOPICCATEGORY."B_TOPICCATEGORY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__B_TOPICCATEGORY](../target/silver/tables/adempiere__b_topiccategory.md)

```yaml
relation: silver_ADEMPIERE.B_TOPICCATEGORY
source: ADEMPIERE.B_TOPICCATEGORY
grain: ['B_TOPICCATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['B_TOPICCATEGORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'B_TOPICTYPE_ID']
references: ['relationships → ADEMPIERE__B_TOPICTYPE."B_TOPICTYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__B_TOPICTYPE](../target/silver/tables/adempiere__b_topictype.md)

```yaml
relation: silver_ADEMPIERE.B_TOPICTYPE
source: ADEMPIERE.B_TOPICTYPE
grain: ['B_TOPICTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['B_TOPICTYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'M_PRICELIST_ID', 'M_PRODUCT_ID', 'AUCTIONTYPE', 'M_PRODUCTMEMBER_ID']
references: ['relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_ACCESSCONTAINER](../target/silver/tables/adempiere__cm_accesscontainer.md)

```yaml
relation: silver_ADEMPIERE.CM_ACCESSCONTAINER
source: ADEMPIERE.CM_ACCESSCONTAINER
grain: ['CM_ACCESSPROFILE_ID', 'CM_CONTAINER_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_ACCESSPROFILE_ID', 'CM_CONTAINER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__CM_ACCESSPROFILE."CM_ACCESSPROFILE_ID"', 'relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_ACCESSLISTBPGROUP](../target/silver/tables/adempiere__cm_accesslistbpgroup.md)

```yaml
relation: silver_ADEMPIERE.CM_ACCESSLISTBPGROUP
source: ADEMPIERE.CM_ACCESSLISTBPGROUP
grain: ['CM_ACCESSPROFILE_ID', 'C_BP_GROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_ACCESSPROFILE_ID', 'C_BP_GROUP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__CM_ACCESSPROFILE."CM_ACCESSPROFILE_ID"', 'relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_ACCESSLISTROLE](../target/silver/tables/adempiere__cm_accesslistrole.md)

```yaml
relation: silver_ADEMPIERE.CM_ACCESSLISTROLE
source: ADEMPIERE.CM_ACCESSLISTROLE
grain: ['CM_ACCESSPROFILE_ID', 'AD_ROLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_ACCESSPROFILE_ID', 'AD_ROLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__CM_ACCESSPROFILE."CM_ACCESSPROFILE_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_ACCESSMEDIA](../target/silver/tables/adempiere__cm_accessmedia.md)

```yaml
relation: silver_ADEMPIERE.CM_ACCESSMEDIA
source: ADEMPIERE.CM_ACCESSMEDIA
grain: ['CM_MEDIA_ID', 'CM_ACCESSPROFILE_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_MEDIA_ID', 'CM_ACCESSPROFILE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__CM_MEDIA."CM_MEDIA_ID"', 'relationships → ADEMPIERE__CM_ACCESSPROFILE."CM_ACCESSPROFILE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_ACCESSNEWSCHANNEL](../target/silver/tables/adempiere__cm_accessnewschannel.md)

```yaml
relation: silver_ADEMPIERE.CM_ACCESSNEWSCHANNEL
source: ADEMPIERE.CM_ACCESSNEWSCHANNEL
grain: ['CM_ACCESSPROFILE_ID', 'CM_NEWSCHANNEL_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_ACCESSPROFILE_ID', 'CM_NEWSCHANNEL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__CM_ACCESSPROFILE."CM_ACCESSPROFILE_ID"', 'relationships → ADEMPIERE__CM_NEWSCHANNEL."CM_NEWSCHANNEL_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_ACCESSPROFILE](../target/silver/tables/adempiere__cm_accessprofile.md)

```yaml
relation: silver_ADEMPIERE.CM_ACCESSPROFILE
source: ADEMPIERE.CM_ACCESSPROFILE
grain: ['CM_ACCESSPROFILE_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_ACCESSPROFILE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISEXCLUDE']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_ACCESSSTAGE](../target/silver/tables/adempiere__cm_accessstage.md)

```yaml
relation: silver_ADEMPIERE.CM_ACCESSSTAGE
source: ADEMPIERE.CM_ACCESSSTAGE
grain: ['CM_ACCESSPROFILE_ID', 'CM_CSTAGE_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_ACCESSPROFILE_ID', 'CM_CSTAGE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__CM_ACCESSPROFILE."CM_ACCESSPROFILE_ID"', 'relationships → ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_AD](../target/silver/tables/adempiere__cm_ad.md)

```yaml
relation: silver_ADEMPIERE.CM_AD
source: ADEMPIERE.CM_AD
grain: ['CM_AD_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_AD_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CM_AD_CAT_ID', 'CM_MEDIA_ID', 'TARGET_FRAME', 'ACTUALCLICK', 'MAXCLICK', 'ACTUALIMPRESSION', 'MAXIMPRESSION', 'STARTIMPRESSION', 'STARTDATE', 'ISADFLAG', 'ISLOGGED']
references: ['relationships → ADEMPIERE__CM_AD_CAT."CM_AD_CAT_ID"', 'relationships → ADEMPIERE__CM_MEDIA."CM_MEDIA_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_AD_CAT](../target/silver/tables/adempiere__cm_ad_cat.md)

```yaml
relation: silver_ADEMPIERE.CM_AD_CAT
source: ADEMPIERE.CM_AD_CAT
grain: ['CM_AD_CAT_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_AD_CAT_ID', 'CM_WEBPROJECT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_BROADCASTSERVER](../target/silver/tables/adempiere__cm_broadcastserver.md)

```yaml
relation: silver_ADEMPIERE.CM_BROADCASTSERVER
source: ADEMPIERE.CM_BROADCASTSERVER
grain: ['CM_BROADCASTSERVER_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_BROADCASTSERVER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'IP_ADDRESS']
references: ['relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CHAT](../target/silver/tables/adempiere__cm_chat.md)

```yaml
relation: silver_ADEMPIERE.CM_CHAT
source: ADEMPIERE.CM_CHAT
grain: ['CM_CHAT_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CHAT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DESCRIPTION', 'AD_TABLE_ID', 'CONFIDENTIALTYPE']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__CM_CHATTYPE."CM_CHATTYPE_ID"']
accepted_values: ["CONFIDENTIALTYPE ∈ ['A', 'C', 'I', 'P']", "MODERATIONTYPE ∈ ['A', 'B', 'N']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CHATENTRY](../target/silver/tables/adempiere__cm_chatentry.md)

```yaml
relation: silver_ADEMPIERE.CM_CHATENTRY
source: ADEMPIERE.CM_CHATENTRY
grain: ['CM_CHATENTRY_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CHATENTRY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'CM_CHAT_ID', 'CONFIDENTIALTYPE', 'CHATENTRYTYPE']
references: ['relationships → ADEMPIERE__CM_CHAT."CM_CHAT_ID"', 'relationships → ADEMPIERE__CM_CHATENTRY."CM_CHATENTRY_ID"', 'relationships → ADEMPIERE__CM_CHATENTRY."CM_CHATENTRY_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["CONFIDENTIALTYPE ∈ ['A', 'C', 'I', 'P']", "CHATENTRYTYPE ∈ ['F', 'N', 'W']", "MODERATORSTATUS ∈ ['N', 'P', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CHATTYPE](../target/silver/tables/adempiere__cm_chattype.md)

```yaml
relation: silver_ADEMPIERE.CM_CHATTYPE
source: ADEMPIERE.CM_CHATTYPE
grain: ['CM_CHATTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CHATTYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_TABLE_ID']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
accepted_values: ["MODERATIONTYPE ∈ ['A', 'B', 'N']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CHATTYPEUPDATE](../target/silver/tables/adempiere__cm_chattypeupdate.md)

```yaml
relation: silver_ADEMPIERE.CM_CHATTYPEUPDATE
source: ADEMPIERE.CM_CHATTYPEUPDATE
grain: ['CM_CHATTYPE_ID', 'AD_USER_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CHATTYPE_ID', 'AD_USER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISSELFSERVICE']
references: ['relationships → ADEMPIERE__CM_CHATTYPE."CM_CHATTYPE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CHATUPDATE](../target/silver/tables/adempiere__cm_chatupdate.md)

```yaml
relation: silver_ADEMPIERE.CM_CHATUPDATE
source: ADEMPIERE.CM_CHATUPDATE
grain: ['CM_CHAT_ID', 'AD_USER_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CHAT_ID', 'AD_USER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISSELFSERVICE']
references: ['relationships → ADEMPIERE__CM_CHAT."CM_CHAT_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CONTAINER](../target/silver/tables/adempiere__cm_container.md)

```yaml
relation: silver_ADEMPIERE.CM_CONTAINER
source: ADEMPIERE.CM_CONTAINER
grain: ['CM_CONTAINER_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CONTAINER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CM_WEBPROJECT_ID', 'ISINDEXED', 'ISSECURE', 'ISSUMMARY', 'ISVALID']
references: ['relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID"', 'relationships → ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID"', 'relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CONTAINERTTABLE](../target/silver/tables/adempiere__cm_containerttable.md)

```yaml
relation: silver_ADEMPIERE.CM_CONTAINERTTABLE
source: ADEMPIERE.CM_CONTAINERTTABLE
grain: ['CM_CONTAINERTTABLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CONTAINERTTABLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CM_CONTAINER_ID', 'CM_TEMPLATETABLE_ID']
references: ['relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID"', 'relationships → ADEMPIERE__CM_TEMPLATETABLE."CM_TEMPLATETABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CONTAINER_ELEMENT](../target/silver/tables/adempiere__cm_container_element.md)

```yaml
relation: silver_ADEMPIERE.CM_CONTAINER_ELEMENT
source: ADEMPIERE.CM_CONTAINER_ELEMENT
grain: ['CM_CONTAINER_ELEMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CONTAINER_ELEMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CM_CONTAINER_ID', 'ISVALID']
references: ['relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CONTAINER_ELEMENT_TRL](../target/silver/tables/adempiere__cm_container_element_trl.md)

```yaml
relation: silver_ADEMPIERE.CM_CONTAINER_ELEMENT_TRL
source: ADEMPIERE.CM_CONTAINER_ELEMENT_TRL
grain: ['CM_CONTAINER_ELEMENT_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['CM_CONTAINER_ELEMENT_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'NAME']
references: ['relationships → ADEMPIERE__CM_CONTAINER_ELEMENT."CM_CONTAINER_ELEMENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CONTAINER_TRL](../target/silver/tables/adempiere__cm_container_trl.md)

```yaml
relation: silver_ADEMPIERE.CM_CONTAINER_TRL
source: ADEMPIERE.CM_CONTAINER_TRL
grain: ['CM_CONTAINER_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['CM_CONTAINER_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'NAME']
references: ['relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CONTAINER_URL](../target/silver/tables/adempiere__cm_container_url.md)

```yaml
relation: silver_ADEMPIERE.CM_CONTAINER_URL
source: ADEMPIERE.CM_CONTAINER_URL
grain: ['CM_CONTAINER_URL_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CONTAINER_URL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'CM_CONTAINER_ID', 'CHECKED', 'STATUS', 'LAST_RESULT']
references: ['relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CSTAGE](../target/silver/tables/adempiere__cm_cstage.md)

```yaml
relation: silver_ADEMPIERE.CM_CSTAGE
source: ADEMPIERE.CM_CSTAGE
grain: ['CM_CSTAGE_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CSTAGE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CM_WEBPROJECT_ID', 'ISINDEXED', 'ISSECURE', 'ISMODIFIED', 'ISSUMMARY']
references: ['relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID"', 'relationships → ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID"', 'relationships → ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CSTAGETTABLE](../target/silver/tables/adempiere__cm_cstagettable.md)

```yaml
relation: silver_ADEMPIERE.CM_CSTAGETTABLE
source: ADEMPIERE.CM_CSTAGETTABLE
grain: ['CM_CSTAGETTABLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CSTAGETTABLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CM_CSTAGE_ID', 'CM_TEMPLATETABLE_ID']
references: ['relationships → ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID"', 'relationships → ADEMPIERE__CM_TEMPLATETABLE."CM_TEMPLATETABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CSTAGE_ELEMENT](../target/silver/tables/adempiere__cm_cstage_element.md)

```yaml
relation: silver_ADEMPIERE.CM_CSTAGE_ELEMENT
source: ADEMPIERE.CM_CSTAGE_ELEMENT
grain: ['CM_CSTAGE_ELEMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_CSTAGE_ELEMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CM_CSTAGE_ID', 'ISVALID']
references: ['relationships → ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CSTAGE_ELEMENT_TRL](../target/silver/tables/adempiere__cm_cstage_element_trl.md)

```yaml
relation: silver_ADEMPIERE.CM_CSTAGE_ELEMENT_TRL
source: ADEMPIERE.CM_CSTAGE_ELEMENT_TRL
grain: ['CM_CSTAGE_ELEMENT_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['CM_CSTAGE_ELEMENT_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'NAME']
references: ['relationships → ADEMPIERE__CM_CSTAGE_ELEMENT."CM_CSTAGE_ELEMENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_CSTAGE_TRL](../target/silver/tables/adempiere__cm_cstage_trl.md)

```yaml
relation: silver_ADEMPIERE.CM_CSTAGE_TRL
source: ADEMPIERE.CM_CSTAGE_TRL
grain: ['CM_CSTAGE_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['CM_CSTAGE_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'NAME']
references: ['relationships → ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_MEDIA](../target/silver/tables/adempiere__cm_media.md)

```yaml
relation: silver_ADEMPIERE.CM_MEDIA
source: ADEMPIERE.CM_MEDIA
grain: ['CM_MEDIA_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_MEDIA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISSUMMARY', 'CM_WEBPROJECT_ID']
references: ['relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_MEDIADEPLOY](../target/silver/tables/adempiere__cm_mediadeploy.md)

```yaml
relation: silver_ADEMPIERE.CM_MEDIADEPLOY
source: ADEMPIERE.CM_MEDIADEPLOY
grain: ['CM_MEDIADEPLOY_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_MEDIADEPLOY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'CM_MEDIA_SERVER_ID', 'CM_MEDIA_ID', 'ISDEPLOYED']
references: ['relationships → ADEMPIERE__CM_MEDIA_SERVER."CM_MEDIA_SERVER_ID"', 'relationships → ADEMPIERE__CM_MEDIA."CM_MEDIA_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_MEDIA_SERVER](../target/silver/tables/adempiere__cm_media_server.md)

```yaml
relation: silver_ADEMPIERE.CM_MEDIA_SERVER
source: ADEMPIERE.CM_MEDIA_SERVER
grain: ['CM_MEDIA_SERVER_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_MEDIA_SERVER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISACTIVE', 'NAME', 'CM_WEBPROJECT_ID', 'ISPASSIVE']
references: ['relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_NEWSCHANNEL](../target/silver/tables/adempiere__cm_newschannel.md)

```yaml
relation: silver_ADEMPIERE.CM_NEWSCHANNEL
source: ADEMPIERE.CM_NEWSCHANNEL
grain: ['CM_NEWSCHANNEL_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_NEWSCHANNEL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'DESCRIPTION', 'CM_WEBPROJECT_ID']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_NEWSITEM](../target/silver/tables/adempiere__cm_newsitem.md)

```yaml
relation: silver_ADEMPIERE.CM_NEWSITEM
source: ADEMPIERE.CM_NEWSITEM
grain: ['CM_NEWSITEM_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_NEWSITEM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'CM_NEWSCHANNEL_ID']
references: ['relationships → ADEMPIERE__CM_NEWSCHANNEL."CM_NEWSCHANNEL_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_TEMPLATE](../target/silver/tables/adempiere__cm_template.md)

```yaml
relation: silver_ADEMPIERE.CM_TEMPLATE
source: ADEMPIERE.CM_TEMPLATE
grain: ['CM_TEMPLATE_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_TEMPLATE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'VALUE', 'ISINCLUDE', 'ISUSEAD', 'ISNEWS', 'ISSUMMARY', 'ISVALID']
references: ['relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_TEMPLATETABLE](../target/silver/tables/adempiere__cm_templatetable.md)

```yaml
relation: silver_ADEMPIERE.CM_TEMPLATETABLE
source: ADEMPIERE.CM_TEMPLATETABLE
grain: ['CM_TEMPLATETABLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_TEMPLATETABLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CM_TEMPLATE_ID', 'AD_TABLE_ID']
references: ['relationships → ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_TEMPLATE_AD_CAT](../target/silver/tables/adempiere__cm_template_ad_cat.md)

```yaml
relation: silver_ADEMPIERE.CM_TEMPLATE_AD_CAT
source: ADEMPIERE.CM_TEMPLATE_AD_CAT
grain: ['CM_AD_CAT_ID', 'CM_TEMPLATE_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_AD_CAT_ID', 'CM_TEMPLATE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__CM_AD_CAT."CM_AD_CAT_ID"', 'relationships → ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_WEBPROJECT](../target/silver/tables/adempiere__cm_webproject.md)

```yaml
relation: silver_ADEMPIERE.CM_WEBPROJECT
source: ADEMPIERE.CM_WEBPROJECT
grain: ['CM_WEBPROJECT_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_WEBPROJECT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'META_COPYRIGHT', 'META_PUBLISHER', 'META_ROBOTSTAG', 'META_AUTHOR', 'META_CONTENT', 'AD_TREECMC_ID', 'AD_TREECMS_ID', 'AD_TREECMM_ID', 'AD_TREECMT_ID']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_WEBPROJECT_DOMAIN](../target/silver/tables/adempiere__cm_webproject_domain.md)

```yaml
relation: silver_ADEMPIERE.CM_WEBPROJECT_DOMAIN
source: ADEMPIERE.CM_WEBPROJECT_DOMAIN
grain: ['CM_WEBPROJECT_DOMAIN_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_WEBPROJECT_DOMAIN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CM_WEBPROJECT_ID', 'FQDN']
references: ['relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID"', 'relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__CM_WIKITOKEN](../target/silver/tables/adempiere__cm_wikitoken.md)

```yaml
relation: silver_ADEMPIERE.CM_WIKITOKEN
source: ADEMPIERE.CM_WIKITOKEN
grain: ['CM_WIKITOKEN_ID']
refresh: 0 * * * * (incremental)
not_null: ['CM_WIKITOKEN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'TOKENTYPE']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_1099BOX](../target/silver/tables/adempiere__c_1099box.md)

```yaml
relation: silver_ADEMPIERE.C_1099BOX
source: ADEMPIERE.C_1099BOX
grain: ['C_1099BOX_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_1099BOX_ID', 'BUCKET', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ACCTPROCESSOR](../target/silver/tables/adempiere__c_acctprocessor.md)

```yaml
relation: silver_ADEMPIERE.C_ACCTPROCESSOR
source: ADEMPIERE.C_ACCTPROCESSOR
grain: ['C_ACCTPROCESSOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ACCTPROCESSOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'SUPERVISOR_ID', 'KEEPLOGDAYS', 'AD_SCHEDULE_ID']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ACCTSCHEMA](../target/silver/tables/adempiere__c_acctschema.md)

```yaml
relation: silver_ADEMPIERE.C_ACCTSCHEMA
source: ADEMPIERE.C_ACCTSCHEMA
grain: ['C_ACCTSCHEMA_ID']
refresh: 0 * * * * (full)
not_null: ['C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'GAAP', 'ISACCRUAL', 'COSTINGMETHOD', 'C_CURRENCY_ID', 'AUTOPERIODCONTROL', 'SEPARATOR', 'HASALIAS', 'HASCOMBINATION', 'ISTRADEDISCOUNTPOSTED', 'ISDISCOUNTCORRECTSTAX', 'COSTINGLEVEL', 'ISADJUSTCOGS', 'ISPOSTSERVICES', 'ISEXPLICITCOSTADJUSTMENT', 'COMMITMENTTYPE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
accepted_values: ["GAAP ∈ ['DE', 'FR', 'UN', 'US', 'XX']", "COSTINGMETHOD ∈ ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x']", "COSTINGLEVEL ∈ ['B', 'C', 'O']", "COMMITMENTTYPE ∈ ['A', 'B', 'C', 'N', 'O', 'S']", "TAXCORRECTIONTYPE ∈ ['B', 'D', 'N', 'W']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ACCTSCHEMA_DEFAULT](../target/silver/tables/adempiere__c_acctschema_default.md)

```yaml
relation: silver_ADEMPIERE.C_ACCTSCHEMA_DEFAULT
source: ADEMPIERE.C_ACCTSCHEMA_DEFAULT
grain: ['C_ACCTSCHEMA_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'W_DIFFERENCES_ACCT', 'P_REVENUE_ACCT', 'P_EXPENSE_ACCT', 'P_ASSET_ACCT', 'P_PURCHASEPRICEVARIANCE_ACCT', 'P_INVOICEPRICEVARIANCE_ACCT', 'P_TRADEDISCOUNTREC_ACCT', 'P_TRADEDISCOUNTGRANT_ACCT', 'P_COGS_ACCT', 'C_RECEIVABLE_ACCT', 'C_PREPAYMENT_ACCT', 'V_LIABILITY_ACCT', 'V_PREPAYMENT_ACCT', 'PAYDISCOUNT_EXP_ACCT', 'WRITEOFF_ACCT', 'PAYDISCOUNT_REV_ACCT', 'UNREALIZEDGAIN_ACCT', 'UNREALIZEDLOSS_ACCT', 'REALIZEDGAIN_ACCT', 'REALIZEDLOSS_ACCT', 'PJ_ASSET_ACCT', 'PJ_WIP_ACCT', 'T_EXPENSE_ACCT', 'T_DUE_ACCT', 'T_CREDIT_ACCT', 'B_INTRANSIT_ACCT', 'B_ASSET_ACCT', 'B_INTERESTREV_ACCT', 'B_INTERESTEXP_ACCT', 'B_UNALLOCATEDCASH_ACCT', 'B_PAYMENTSELECT_ACCT', 'CH_EXPENSE_ACCT', 'NOTINVOICEDRECEIPTS_ACCT', 'P_INVENTORYCLEARING_ACCT', 'P_COSTADJUSTMENT_ACCT']
references: ['relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ACCTSCHEMA_ELEMENT](../target/silver/tables/adempiere__c_acctschema_element.md)

```yaml
relation: silver_ADEMPIERE.C_ACCTSCHEMA_ELEMENT
source: ADEMPIERE.C_ACCTSCHEMA_ELEMENT
grain: ['C_ACCTSCHEMA_ELEMENT_ID']
refresh: 0 * * * * (full)
not_null: ['C_ACCTSCHEMA_ELEMENT_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'AD_ORG_ID', 'UPDATEDBY', 'C_ACCTSCHEMA_ID', 'ELEMENTTYPE', 'NAME', 'SEQNO', 'AD_CLIENT_ID', 'ISMANDATORY', 'ISBALANCED']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_ELEMENT."C_ELEMENT_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"']
accepted_values: ["ELEMENTTYPE ∈ ['AC', 'AI', 'AS', 'AY', 'BP', 'CC', 'CH', 'DP', 'EP', 'F1', 'F2', 'F3', 'F4', 'LF', 'LT', 'MC', 'OO', 'OT', 'PJ', 'PR', 'SA', 'SR', 'U1', 'U2', 'WH', 'X1', 'X2']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ACCTSCHEMA_GL](../target/silver/tables/adempiere__c_acctschema_gl.md)

```yaml
relation: silver_ADEMPIERE.C_ACCTSCHEMA_GL
source: ADEMPIERE.C_ACCTSCHEMA_GL
grain: ['C_ACCTSCHEMA_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'USESUSPENSEBALANCING', 'USESUSPENSEERROR', 'USECURRENCYBALANCING', 'INTERCOMPANYDUETO_ACCT', 'INTERCOMPANYDUEFROM_ACCT', 'PPVOFFSET_ACCT', 'COMMITMENTOFFSET_ACCT', 'COMMITMENTOFFSETSALES_ACCT']
references: ['relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ACTIVITY](../target/silver/tables/adempiere__c_activity.md)

```yaml
relation: silver_ADEMPIERE.C_ACTIVITY
source: ADEMPIERE.C_ACTIVITY
grain: ['C_ACTIVITY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ACTIVITY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ISSUMMARY']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ACTIVITY_TRL](../target/silver/tables/adempiere__c_activity_trl.md)

```yaml
relation: silver_ADEMPIERE.C_ACTIVITY_TRL
source: ADEMPIERE.C_ACTIVITY_TRL
grain: ['AD_LANGUAGE', 'C_ACTIVITY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'C_ACTIVITY_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ADDRESSTRANSACTION](../target/silver/tables/adempiere__c_addresstransaction.md)

```yaml
relation: silver_ADEMPIERE.C_ADDRESSTRANSACTION
source: ADEMPIERE.C_ADDRESSTRANSACTION
grain: ['C_ADDRESSTRANSACTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_ADDRESSTRANSACTION_ID', 'C_ADDRESSVALIDATION_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISVALID', 'PROCESSED', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ADDRESSVALIDATION."C_ADDRESSVALIDATION_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ADDRESSVALIDATION](../target/silver/tables/adempiere__c_addressvalidation.md)

```yaml
relation: silver_ADEMPIERE.C_ADDRESSVALIDATION
source: ADEMPIERE.C_ADDRESSVALIDATION
grain: ['C_ADDRESSVALIDATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_ADDRESSVALIDATION_ID', 'C_ADDRESSVALIDATIONCFG_ID', 'CONNECTIONPASSWORD', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'USERID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ADDRESSVALIDATIONCFG."C_ADDRESSVALIDATIONCFG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ADDRESSVALIDATIONCFG](../target/silver/tables/adempiere__c_addressvalidationcfg.md)

```yaml
relation: silver_ADEMPIERE.C_ADDRESSVALIDATIONCFG
source: ADEMPIERE.C_ADDRESSVALIDATIONCFG
grain: ['C_ADDRESSVALIDATIONCFG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_ADDRESSVALIDATIONCFG_ID', 'CREATED', 'CREATEDBY', 'HOSTADDRESS', 'HOSTPORT', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ALLOCATIONHDR](../target/silver/tables/adempiere__c_allocationhdr.md)

```yaml
relation: silver_ADEMPIERE.C_ALLOCATIONHDR
source: ADEMPIERE.C_ALLOCATIONHDR
grain: ['C_ALLOCATIONHDR_ID']
refresh: 0 * * * * (full)
not_null: ['C_ALLOCATIONHDR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'DATETRX', 'DATEACCT', 'C_CURRENCY_ID', 'APPROVALAMT', 'ISMANUAL', 'DOCSTATUS', 'DOCACTION', 'ISAPPROVED', 'PROCESSED', 'POSTED']
references: ['relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"']
accepted_values: ["DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ALLOCATIONLINE](../target/silver/tables/adempiere__c_allocationline.md)

```yaml
relation: silver_ADEMPIERE.C_ALLOCATIONLINE
source: ADEMPIERE.C_ALLOCATIONLINE
grain: ['C_ALLOCATIONLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ALLOCATIONLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AMOUNT', 'DISCOUNTAMT', 'WRITEOFFAMT', 'C_ALLOCATIONHDR_ID']
references: ['relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_CASHLINE."C_CASHLINE_ID"', 'relationships → ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_BANKTRANSFER."C_BANKTRANSFER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BANK](../target/silver/tables/adempiere__c_bank.md)

```yaml
relation: silver_ADEMPIERE.C_BANK
source: ADEMPIERE.C_BANK
grain: ['C_BANK_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BANK_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ROUTINGNO', 'ISOWNBANK']
references: ['relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BANKACCOUNT](../target/silver/tables/adempiere__c_bankaccount.md)

```yaml
relation: silver_ADEMPIERE.C_BANKACCOUNT
source: ADEMPIERE.C_BANKACCOUNT
grain: ['C_BANKACCOUNT_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BANKACCOUNT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_BANK_ID', 'C_CURRENCY_ID', 'BANKACCOUNTTYPE', 'ACCOUNTNO', 'CURRENTBALANCE', 'CREDITLIMIT', 'ISDEFAULT', 'NAME', 'VALUE']
references: ['relationships → ADEMPIERE__C_BANK."C_BANK_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
accepted_values: ["BANKACCOUNTTYPE ∈ ['B', 'C', 'D', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BANKACCOUNTDOC](../target/silver/tables/adempiere__c_bankaccountdoc.md)

```yaml
relation: silver_ADEMPIERE.C_BANKACCOUNTDOC
source: ADEMPIERE.C_BANKACCOUNTDOC
grain: ['C_BANKACCOUNTDOC_ID']
refresh: 0 * * * * (full)
not_null: ['C_BANKACCOUNTDOC_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_BANKACCOUNT_ID', 'NAME', 'PAYMENTRULE', 'CURRENTNEXT']
references: ['relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"']
accepted_values: ["PAYMENTRULE ∈ ['B', 'D', 'K', 'M', 'P', 'S', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BANKACCOUNT_ACCT](../target/silver/tables/adempiere__c_bankaccount_acct.md)

```yaml
relation: silver_ADEMPIERE.C_BANKACCOUNT_ACCT
source: ADEMPIERE.C_BANKACCOUNT_ACCT
grain: ['C_BANKACCOUNT_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (full)
not_null: ['C_BANKACCOUNT_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'B_INTRANSIT_ACCT', 'B_ASSET_ACCT', 'B_INTERESTREV_ACCT', 'B_INTERESTEXP_ACCT', 'B_UNALLOCATEDCASH_ACCT', 'B_PAYMENTSELECT_ACCT']
references: ['relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BANKACCOUNT_PROCESSOR](../target/silver/tables/adempiere__c_bankaccount_processor.md)

```yaml
relation: silver_ADEMPIERE.C_BANKACCOUNT_PROCESSOR
source: ADEMPIERE.C_BANKACCOUNT_PROCESSOR
grain: ['C_BANKACCOUNT_ID', 'C_PAYMENTPROCESSOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_BANKACCOUNT_ID', 'C_PAYMENTPROCESSOR_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'ACCEPTAMEX', 'ACCEPTATM', 'ACCEPTCHECK', 'ACCEPTCORPORATE', 'ACCEPTDINERS', 'ACCEPTDIRECTDEBIT', 'ACCEPTDIRECTDEPOSIT', 'ACCEPTDISCOVER', 'ACCEPTMC', 'ACCEPTVISA', 'USERID', 'PASSWORD', 'REQUIREVV']
references: ['relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BANKSTATEMENT](../target/silver/tables/adempiere__c_bankstatement.md)

```yaml
relation: silver_ADEMPIERE.C_BANKSTATEMENT
source: ADEMPIERE.C_BANKSTATEMENT
grain: ['C_BANKSTATEMENT_ID']
refresh: 0 * * * * (full)
not_null: ['C_BANKSTATEMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_BANKACCOUNT_ID', 'NAME', 'ISMANUAL', 'STATEMENTDATE', 'ENDINGBALANCE', 'PROCESSED', 'POSTED', 'ISAPPROVED', 'DOCSTATUS', 'DOCACTION', 'DATEACCT', 'C_DOCTYPE_ID', 'DOCUMENTNO']
references: ['relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"']
accepted_values: ["DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BANKSTATEMENTLINE](../target/silver/tables/adempiere__c_bankstatementline.md)

```yaml
relation: silver_ADEMPIERE.C_BANKSTATEMENTLINE
source: ADEMPIERE.C_BANKSTATEMENTLINE
grain: ['C_BANKSTATEMENTLINE_ID']
refresh: 0 * * * * (full)
not_null: ['C_BANKSTATEMENTLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_BANKSTATEMENT_ID', 'LINE', 'ISREVERSAL', 'VALUTADATE', 'DATEACCT', 'C_CURRENCY_ID', 'TRXAMT', 'STMTAMT', 'CHARGEAMT', 'INTERESTAMT', 'ISMANUAL', 'STATEMENTLINEDATE', 'PROCESSED']
references: ['relationships → ADEMPIERE__C_BANKSTATEMENT."C_BANKSTATEMENT_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BANKSTATEMENTLOADER](../target/silver/tables/adempiere__c_bankstatementloader.md)

```yaml
relation: silver_ADEMPIERE.C_BANKSTATEMENTLOADER
source: ADEMPIERE.C_BANKSTATEMENTLOADER
grain: ['C_BANKSTATEMENTLOADER_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BANKSTATEMENTLOADER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_BANKACCOUNT_ID']
references: ['relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BANKSTATEMENTMATCHER](../target/silver/tables/adempiere__c_bankstatementmatcher.md)

```yaml
relation: silver_ADEMPIERE.C_BANKSTATEMENTMATCHER
source: ADEMPIERE.C_BANKSTATEMENTMATCHER
grain: ['C_BANKSTATEMENTMATCHER_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BANKSTATEMENTMATCHER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CLASSNAME', 'SEQNO']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BANKTRANSFER](../target/silver/tables/adempiere__c_banktransfer.md)

```yaml
relation: silver_ADEMPIERE.C_BANKTRANSFER
source: ADEMPIERE.C_BANKTRANSFER
grain: ['C_BANKTRANSFER_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BANKTRANSFER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'DOCACTION', 'DOCSTATUS', 'DOCUMENTNO', 'ISACTIVE', 'PROCESSED', 'UPDATED', 'UPDATEDBY', 'PAYDATE', 'FROM_C_BANKACCOUNT_ID', 'FROM_AD_ORG_ID', 'FROM_C_CHARGE_ID', 'FROM_C_CURRENCY_ID', 'FROM_AMT', 'TO_C_BANKACCOUNT_ID', 'TO_AD_ORG_ID', 'TO_C_CHARGE_ID', 'TO_C_CURRENCY_ID', 'TO_AMT', 'RATE', 'FROM_TENDERTYPE', 'TO_TENDERTYPE', 'TO_C_BPARTNER_ID', 'FROM_C_BPARTNER_ID', 'DATEACCT', 'ISOVERRIDECURRENCYRATE']
references: ['relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID"']
accepted_values: ["DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "FROM_TENDERTYPE ∈ ['A', 'C', 'D', 'K', 'T', 'X']", "TO_TENDERTYPE ∈ ['A', 'C', 'D', 'K', 'T', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BPARTNER](../target/silver/tables/adempiere__c_bpartner.md)

```yaml
relation: silver_ADEMPIERE.C_BPARTNER
source: ADEMPIERE.C_BPARTNER
grain: ['C_BPARTNER_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BPARTNER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ISSUMMARY', 'C_BP_GROUP_ID', 'ISONETIME', 'ISPROSPECT', 'ISVENDOR', 'ISCUSTOMER', 'ISEMPLOYEE', 'ISSALESREP', 'SENDEMAIL', 'ISPOTAXEXEMPT', 'IS1099VENDOR']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__C_INVOICESCHEDULE."C_INVOICESCHEDULE_ID"', 'relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID"', 'relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID"', 'relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID"', 'relationships → ADEMPIERE__C_GREETING."C_GREETING_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_TAXGROUP."C_TAXGROUP_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"', 'relationships → ADEMPIERE__C_1099BOX."C_1099BOX_ID"']
accepted_values: ["PAYMENTRULE ∈ ['B', 'D', 'K', 'M', 'P', 'S', 'T']", "PAYMENTRULEPO ∈ ['B', 'D', 'K', 'M', 'P', 'S', 'T']", "INVOICERULE ∈ ['D', 'I', 'O', 'S']", "DELIVERYRULE ∈ ['A', 'F', 'L', 'M', 'O', 'R']", "FREIGHTCOSTRULE ∈ ['C', 'F', 'I', 'L', 'U']", "DELIVERYVIARULE ∈ ['D', 'P', 'S']", "SOCREDITSTATUS ∈ ['H', 'O', 'S', 'W', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BPARTNER_LOCATION](../target/silver/tables/adempiere__c_bpartner_location.md)

```yaml
relation: silver_ADEMPIERE.C_BPARTNER_LOCATION
source: ADEMPIERE.C_BPARTNER_LOCATION
grain: ['C_BPARTNER_LOCATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BPARTNER_LOCATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISBILLTO', 'ISSHIPTO', 'ISPAYFROM', 'ISREMITTO', 'C_BPARTNER_ID', 'ISPRESERVECUSTOMNAME']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BPARTNER_PRODUCT](../target/silver/tables/adempiere__c_bpartner_product.md)

```yaml
relation: silver_ADEMPIERE.C_BPARTNER_PRODUCT
source: ADEMPIERE.C_BPARTNER_PRODUCT
grain: ['C_BPARTNER_ID', 'M_PRODUCT_ID']
refresh: 0 * * * * (full)
not_null: ['C_BPARTNER_ID', 'M_PRODUCT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'SHELFLIFEMINPCT', 'SHELFLIFEMINDAYS', 'ISMANUFACTURER']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BP_BANKACCOUNT](../target/silver/tables/adempiere__c_bp_bankaccount.md)

```yaml
relation: silver_ADEMPIERE.C_BP_BANKACCOUNT
source: ADEMPIERE.C_BP_BANKACCOUNT
grain: ['C_BP_BANKACCOUNT_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BP_BANKACCOUNT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'UPDATED', 'ISACTIVE', 'CREATEDBY', 'UPDATEDBY', 'C_BPARTNER_ID', 'ISACH']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BANK."C_BANK_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID"']
accepted_values: ["BANKACCOUNTTYPE ∈ ['B', 'C', 'D', 'S']", "CREDITCARDTYPE ∈ ['A', 'C', 'D', 'M', 'N', 'P', 'V']", "R_AVSADDR ∈ ['N', 'X', 'Y']", "R_AVSZIP ∈ ['N', 'X', 'Y']", "BPBANKACCTUSE ∈ ['B', 'D', 'N', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BP_CUSTOMER_ACCT](../target/silver/tables/adempiere__c_bp_customer_acct.md)

```yaml
relation: silver_ADEMPIERE.C_BP_CUSTOMER_ACCT
source: ADEMPIERE.C_BP_CUSTOMER_ACCT
grain: ['C_BPARTNER_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (full)
not_null: ['C_BPARTNER_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BP_EDI](../target/silver/tables/adempiere__c_bp_edi.md)

```yaml
relation: silver_ADEMPIERE.C_BP_EDI
source: ADEMPIERE.C_BP_EDI
grain: ['C_BP_EDI_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BP_EDI_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_BPARTNER_ID', 'M_WAREHOUSE_ID', 'EDITYPE', 'ISAUDITED', 'CUSTOMERNO', 'AD_SEQUENCE_ID', 'EMAIL_ERROR_TO', 'ISINFOSENT', 'EMAIL_INFO_TO', 'SENDINQUIRY', 'RECEIVEINQUIRYREPLY', 'SENDORDER', 'RECEIVEORDERREPLY']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID"']
accepted_values: ["EDITYPE ∈ ['E', 'M', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BP_EMPLOYEE_ACCT](../target/silver/tables/adempiere__c_bp_employee_acct.md)

```yaml
relation: silver_ADEMPIERE.C_BP_EMPLOYEE_ACCT
source: ADEMPIERE.C_BP_EMPLOYEE_ACCT
grain: ['C_BPARTNER_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BPARTNER_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BP_GROUP](../target/silver/tables/adempiere__c_bp_group.md)

```yaml
relation: silver_ADEMPIERE.C_BP_GROUP
source: ADEMPIERE.C_BP_GROUP
grain: ['C_BP_GROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BP_GROUP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ISDEFAULT', 'ISCONFIDENTIALINFO']
references: ['relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID"', 'relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID"', 'relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID"']
accepted_values: ["PRIORITYBASE ∈ ['H', 'L', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BP_GROUP_ACCT](../target/silver/tables/adempiere__c_bp_group_acct.md)

```yaml
relation: silver_ADEMPIERE.C_BP_GROUP_ACCT
source: ADEMPIERE.C_BP_GROUP_ACCT
grain: ['C_ACCTSCHEMA_ID', 'C_BP_GROUP_ID']
refresh: 0 * * * * (full)
not_null: ['C_ACCTSCHEMA_ID', 'C_BP_GROUP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_RECEIVABLE_ACCT', 'C_PREPAYMENT_ACCT', 'V_LIABILITY_ACCT', 'V_PREPAYMENT_ACCT', 'PAYDISCOUNT_EXP_ACCT', 'PAYDISCOUNT_REV_ACCT', 'WRITEOFF_ACCT', 'NOTINVOICEDRECEIPTS_ACCT']
references: ['relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BP_RELATION](../target/silver/tables/adempiere__c_bp_relation.md)

```yaml
relation: silver_ADEMPIERE.C_BP_RELATION
source: ADEMPIERE.C_BP_RELATION
grain: ['C_BP_RELATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BP_RELATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_BPARTNER_ID', 'ISSHIPTO', 'ISBILLTO', 'ISPAYFROM', 'ISREMITTO', 'C_BPARTNERRELATION_ID', 'C_BPARTNERRELATION_LOCATION_ID']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BP_SHIPPINGACCT](../target/silver/tables/adempiere__c_bp_shippingacct.md)

```yaml
relation: silver_ADEMPIERE.C_BP_SHIPPINGACCT
source: ADEMPIERE.C_BP_SHIPPINGACCT
grain: ['C_BP_SHIPPINGACCT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_BP_SHIPPINGACCT_ID', 'C_BPARTNER_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BP_VENDOR_ACCT](../target/silver/tables/adempiere__c_bp_vendor_acct.md)

```yaml
relation: silver_ADEMPIERE.C_BP_VENDOR_ACCT
source: ADEMPIERE.C_BP_VENDOR_ACCT
grain: ['C_ACCTSCHEMA_ID', 'C_BPARTNER_ID']
refresh: 0 * * * * (full)
not_null: ['C_ACCTSCHEMA_ID', 'C_BPARTNER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_BP_WITHHOLDING](../target/silver/tables/adempiere__c_bp_withholding.md)

```yaml
relation: silver_ADEMPIERE.C_BP_WITHHOLDING
source: ADEMPIERE.C_BP_WITHHOLDING
grain: ['C_BPARTNER_ID', 'C_WITHHOLDING_ID']
refresh: 0 * * * * (full)
not_null: ['C_BPARTNER_ID', 'C_WITHHOLDING_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISMANDATORYWITHHOLDING', 'ISTEMPORARYEXEMPT']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_WITHHOLDING."C_WITHHOLDING_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CALENDAR](../target/silver/tables/adempiere__c_calendar.md)

```yaml
relation: silver_ADEMPIERE.C_CALENDAR
source: ADEMPIERE.C_CALENDAR
grain: ['C_CALENDAR_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CALENDAR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CAMPAIGN](../target/silver/tables/adempiere__c_campaign.md)

```yaml
relation: silver_ADEMPIERE.C_CAMPAIGN
source: ADEMPIERE.C_CAMPAIGN
grain: ['C_CAMPAIGN_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CAMPAIGN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'COSTS', 'ISSUMMARY']
references: ['relationships → ADEMPIERE__C_CHANNEL."C_CHANNEL_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CAMPAIGN_TRL](../target/silver/tables/adempiere__c_campaign_trl.md)

```yaml
relation: silver_ADEMPIERE.C_CAMPAIGN_TRL
source: ADEMPIERE.C_CAMPAIGN_TRL
grain: ['AD_LANGUAGE', 'C_CAMPAIGN_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'C_CAMPAIGN_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CASH](../target/silver/tables/adempiere__c_cash.md)

```yaml
relation: silver_ADEMPIERE.C_CASH
source: ADEMPIERE.C_CASH
grain: ['C_CASH_ID']
refresh: 0 * * * * (full)
not_null: ['C_CASH_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_CASHBOOK_ID', 'NAME', 'STATEMENTDATE', 'DATEACCT', 'BEGINNINGBALANCE', 'ENDINGBALANCE', 'PROCESSED', 'POSTED', 'ISAPPROVED', 'DOCSTATUS', 'DOCACTION']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"']
accepted_values: ["DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CASHBOOK](../target/silver/tables/adempiere__c_cashbook.md)

```yaml
relation: silver_ADEMPIERE.C_CASHBOOK
source: ADEMPIERE.C_CASHBOOK
grain: ['C_CASHBOOK_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CASHBOOK_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISDEFAULT', 'C_CURRENCY_ID']
references: ['relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CASHBOOK_ACCT](../target/silver/tables/adempiere__c_cashbook_acct.md)

```yaml
relation: silver_ADEMPIERE.C_CASHBOOK_ACCT
source: ADEMPIERE.C_CASHBOOK_ACCT
grain: ['C_CASHBOOK_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (full)
not_null: ['C_CASHBOOK_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CASHLINE](../target/silver/tables/adempiere__c_cashline.md)

```yaml
relation: silver_ADEMPIERE.C_CASHLINE
source: ADEMPIERE.C_CASHLINE
grain: ['C_CASHLINE_ID']
refresh: 0 * * * * (full)
not_null: ['C_CASHLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_CASH_ID', 'LINE', 'CASHTYPE', 'AMOUNT', 'PROCESSED']
references: ['relationships → ADEMPIERE__C_CASH."C_CASH_ID"', 'relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"']
accepted_values: ["CASHTYPE ∈ ['C', 'D', 'E', 'I', 'R', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CASHPLAN](../target/silver/tables/adempiere__c_cashplan.md)

```yaml
relation: silver_ADEMPIERE.C_CASHPLAN
source: ADEMPIERE.C_CASHPLAN
grain: ['C_CASHPLAN_ID']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_CASHPLAN_ID', 'CREATED', 'CREATEDBY', 'DATEDOC', 'DOCUMENTNO', 'GRANDTOTAL', 'ISACTIVE', 'ISAPPROVED', 'ISSOTRX', 'PROCESSED', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"']
accepted_values: ["CASHFLOWTYPE ∈ ['F', 'I', 'O']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CASHPLANLINE](../target/silver/tables/adempiere__c_cashplanline.md)

```yaml
relation: silver_ADEMPIERE.C_CASHPLANLINE
source: ADEMPIERE.C_CASHPLANLINE
grain: ['C_CASHPLANLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_CASHPLAN_ID', 'C_CASHPLANLINE_ID', 'CREATED', 'CREATEDBY', 'DATETRX', 'ISACTIVE', 'LINE', 'PROCESSED', 'QTYENTERED', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_CASHPLAN."C_CASHPLAN_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID"', 'relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CHANNEL](../target/silver/tables/adempiere__c_channel.md)

```yaml
relation: silver_ADEMPIERE.C_CHANNEL
source: ADEMPIERE.C_CHANNEL
grain: ['C_CHANNEL_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CHANNEL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CHARGE](../target/silver/tables/adempiere__c_charge.md)

```yaml
relation: silver_ADEMPIERE.C_CHARGE
source: ADEMPIERE.C_CHARGE
grain: ['C_CHARGE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CHARGE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CHARGEAMT', 'ISSAMETAX', 'ISSAMECURRENCY', 'ISTAXINCLUDED']
references: ['relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_CHARGETYPE."C_CHARGETYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CHARGETYPE](../target/silver/tables/adempiere__c_chargetype.md)

```yaml
relation: silver_ADEMPIERE.C_CHARGETYPE
source: ADEMPIERE.C_CHARGETYPE
grain: ['C_CHARGETYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_CHARGETYPE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CHARGETYPE_DOCTYPE](../target/silver/tables/adempiere__c_chargetype_doctype.md)

```yaml
relation: silver_ADEMPIERE.C_CHARGETYPE_DOCTYPE
source: ADEMPIERE.C_CHARGETYPE_DOCTYPE
grain: ['C_CHARGETYPE_ID', 'C_DOCTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_CHARGETYPE_ID', 'C_DOCTYPE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISALLOWNEGATIVE', 'ISALLOWPOSITIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_CHARGETYPE."C_CHARGETYPE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CHARGE_ACCT](../target/silver/tables/adempiere__c_charge_acct.md)

```yaml
relation: silver_ADEMPIERE.C_CHARGE_ACCT
source: ADEMPIERE.C_CHARGE_ACCT
grain: ['C_CHARGE_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (full)
not_null: ['C_CHARGE_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'CH_EXPENSE_ACCT']
references: ['relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CHARGE_TRL](../target/silver/tables/adempiere__c_charge_trl.md)

```yaml
relation: silver_ADEMPIERE.C_CHARGE_TRL
source: ADEMPIERE.C_CHARGE_TRL
grain: ['AD_LANGUAGE', 'C_CHARGE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'C_CHARGE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CITY](../target/silver/tables/adempiere__c_city.md)

```yaml
relation: silver_ADEMPIERE.C_CITY
source: ADEMPIERE.C_CITY
grain: ['C_CITY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CITY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"', 'relationships → ADEMPIERE__C_REGION."C_REGION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_COMMISSION](../target/silver/tables/adempiere__c_commission.md)

```yaml
relation: silver_ADEMPIERE.C_COMMISSION
source: ADEMPIERE.C_COMMISSION
grain: ['C_COMMISSION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_COMMISSION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_BPARTNER_ID', 'C_CURRENCY_ID', 'FREQUENCYTYPE', 'DOCBASISTYPE', 'LISTDETAILS']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
accepted_values: ["FREQUENCYTYPE ∈ ['M', 'Q', 'W', 'Y']", "DOCBASISTYPE ∈ ['I', 'O', 'R']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_COMMISSIONAMT](../target/silver/tables/adempiere__c_commissionamt.md)

```yaml
relation: silver_ADEMPIERE.C_COMMISSIONAMT
source: ADEMPIERE.C_COMMISSIONAMT
grain: ['C_COMMISSIONAMT_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_COMMISSIONAMT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_COMMISSIONRUN_ID', 'C_COMMISSIONLINE_ID', 'CONVERTEDAMT', 'ACTUALQTY', 'COMMISSIONAMT']
references: ['relationships → ADEMPIERE__C_COMMISSIONRUN."C_COMMISSIONRUN_ID"', 'relationships → ADEMPIERE__C_COMMISSIONLINE."C_COMMISSIONLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_COMMISSIONDETAIL](../target/silver/tables/adempiere__c_commissiondetail.md)

```yaml
relation: silver_ADEMPIERE.C_COMMISSIONDETAIL
source: ADEMPIERE.C_COMMISSIONDETAIL
grain: ['C_COMMISSIONDETAIL_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_COMMISSIONDETAIL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_COMMISSIONAMT_ID', 'C_CURRENCY_ID', 'ACTUALAMT', 'CONVERTEDAMT', 'ACTUALQTY']
references: ['relationships → ADEMPIERE__C_COMMISSIONAMT."C_COMMISSIONAMT_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_COMMISSIONLINE](../target/silver/tables/adempiere__c_commissionline.md)

```yaml
relation: silver_ADEMPIERE.C_COMMISSIONLINE
source: ADEMPIERE.C_COMMISSIONLINE
grain: ['C_COMMISSIONLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_COMMISSIONLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_COMMISSION_ID', 'LINE', 'AMTSUBTRACT', 'AMTMULTIPLIER', 'QTYSUBTRACT', 'QTYMULTIPLIER', 'ISPOSITIVEONLY', 'COMMISSIONORDERS']
references: ['relationships → ADEMPIERE__C_COMMISSION."C_COMMISSION_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"']
accepted_values: ["PAYMENTRULE ∈ ['B', 'D', 'K', 'M', 'P', 'S', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_COMMISSIONRUN](../target/silver/tables/adempiere__c_commissionrun.md)

```yaml
relation: silver_ADEMPIERE.C_COMMISSIONRUN
source: ADEMPIERE.C_COMMISSIONRUN
grain: ['C_COMMISSIONRUN_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_COMMISSIONRUN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'C_COMMISSION_ID', 'STARTDATE', 'GRANDTOTAL', 'PROCESSED']
references: ['relationships → ADEMPIERE__C_COMMISSION."C_COMMISSION_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CONTACTACTIVITY](../target/silver/tables/adempiere__c_contactactivity.md)

```yaml
relation: silver_ADEMPIERE.C_CONTACTACTIVITY
source: ADEMPIERE.C_CONTACTACTIVITY
grain: ['C_CONTACTACTIVITY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CONTACTACTIVITY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'DESCRIPTION', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'STARTDATE', 'CONTACTACTIVITYTYPE']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID"']
accepted_values: ["CONTACTACTIVITYTYPE ∈ ['EM', 'ME', 'PC', 'TA']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CONVERSIONTYPE](../target/silver/tables/adempiere__c_conversiontype.md)

```yaml
relation: silver_ADEMPIERE.C_CONVERSIONTYPE
source: ADEMPIERE.C_CONVERSIONTYPE
grain: ['C_CONVERSIONTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CONVERSIONTYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ISDEFAULT']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_COUNTRY](../target/silver/tables/adempiere__c_country.md)

```yaml
relation: silver_ADEMPIERE.C_COUNTRY
source: ADEMPIERE.C_COUNTRY
grain: ['C_COUNTRY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_COUNTRY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'COUNTRYCODE', 'HASREGION', 'DISPLAYSEQUENCE', 'HASPOSTAL_ADD', 'ISADDRESSLINESREVERSE', 'ISADDRESSLINESLOCALREVERSE', 'ISPOSTCODELOOKUP']
references: ['relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_COUNTRYGROUP](../target/silver/tables/adempiere__c_countrygroup.md)

```yaml
relation: silver_ADEMPIERE.C_COUNTRYGROUP
source: ADEMPIERE.C_COUNTRYGROUP
grain: ['C_COUNTRYGROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_COUNTRYGROUP_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_COUNTRYGROUPCOUNTRY](../target/silver/tables/adempiere__c_countrygroupcountry.md)

```yaml
relation: silver_ADEMPIERE.C_COUNTRYGROUPCOUNTRY
source: ADEMPIERE.C_COUNTRYGROUPCOUNTRY
grain: ['C_COUNTRYGROUPCOUNTRY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_COUNTRYGROUPCOUNTRY_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID"', 'relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_COUNTRYGROUP_TRL](../target/silver/tables/adempiere__c_countrygroup_trl.md)

```yaml
relation: silver_ADEMPIERE.C_COUNTRYGROUP_TRL
source: ADEMPIERE.C_COUNTRYGROUP_TRL
grain: ['AD_LANGUAGE', 'C_COUNTRYGROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'C_COUNTRYGROUP_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_COUNTRY_TRL](../target/silver/tables/adempiere__c_country_trl.md)

```yaml
relation: silver_ADEMPIERE.C_COUNTRY_TRL
source: ADEMPIERE.C_COUNTRY_TRL
grain: ['C_COUNTRY_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['C_COUNTRY_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'NAME']
references: ['relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CURRENCY](../target/silver/tables/adempiere__c_currency.md)

```yaml
relation: silver_ADEMPIERE.C_CURRENCY
source: ADEMPIERE.C_CURRENCY
grain: ['C_CURRENCY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CURRENCY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISO_CODE', 'DESCRIPTION', 'STDPRECISION', 'COSTINGPRECISION', 'ISEURO', 'ISEMUMEMBER']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CURRENCY_ACCT](../target/silver/tables/adempiere__c_currency_acct.md)

```yaml
relation: silver_ADEMPIERE.C_CURRENCY_ACCT
source: ADEMPIERE.C_CURRENCY_ACCT
grain: ['C_ACCTSCHEMA_ID', 'C_CURRENCY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ACCTSCHEMA_ID', 'C_CURRENCY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CURRENCY_TRL](../target/silver/tables/adempiere__c_currency_trl.md)

```yaml
relation: silver_ADEMPIERE.C_CURRENCY_TRL
source: ADEMPIERE.C_CURRENCY_TRL
grain: ['C_CURRENCY_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['C_CURRENCY_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'DESCRIPTION']
references: ['relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CYCLE](../target/silver/tables/adempiere__c_cycle.md)

```yaml
relation: silver_ADEMPIERE.C_CYCLE
source: ADEMPIERE.C_CYCLE
grain: ['C_CYCLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CYCLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_CURRENCY_ID']
references: ['relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CYCLEPHASE](../target/silver/tables/adempiere__c_cyclephase.md)

```yaml
relation: silver_ADEMPIERE.C_CYCLEPHASE
source: ADEMPIERE.C_CYCLEPHASE
grain: ['C_CYCLESTEP_ID', 'C_PHASE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CYCLESTEP_ID', 'C_PHASE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_CYCLESTEP."C_CYCLESTEP_ID"', 'relationships → ADEMPIERE__C_PHASE."C_PHASE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_CYCLESTEP](../target/silver/tables/adempiere__c_cyclestep.md)

```yaml
relation: silver_ADEMPIERE.C_CYCLESTEP
source: ADEMPIERE.C_CYCLESTEP
grain: ['C_CYCLESTEP_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_CYCLESTEP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_CYCLE_ID', 'SEQNO', 'RELATIVEWEIGHT', 'NAME']
references: ['relationships → ADEMPIERE__C_CYCLE."C_CYCLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DEPOSITBATCH](../target/silver/tables/adempiere__c_depositbatch.md)

```yaml
relation: silver_ADEMPIERE.C_DEPOSITBATCH
source: ADEMPIERE.C_DEPOSITBATCH
grain: ['C_DEPOSITBATCH_ID']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_BANKACCOUNT_ID', 'C_DOCTYPE_ID', 'CREATED', 'CREATEDBY', 'DATEDEPOSIT', 'DATEDOC', 'DEPOSITAMT', 'DOCSTATUS', 'DOCUMENTNO', 'ISACTIVE', 'PROCESSED', 'UPDATED', 'UPDATEDBY', 'C_DEPOSITBATCH_ID', 'C_CURRENCY_ID']
references: ['relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
accepted_values: ["DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DEPOSITBATCHLINE](../target/silver/tables/adempiere__c_depositbatchline.md)

```yaml
relation: silver_ADEMPIERE.C_DEPOSITBATCHLINE
source: ADEMPIERE.C_DEPOSITBATCHLINE
grain: ['C_DEPOSITBATCHLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_PAYMENT_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'LINE', 'PAYAMT', 'PROCESSED', 'PROCESSING', 'UPDATED', 'UPDATEDBY', 'C_DEPOSITBATCH_ID', 'C_DEPOSITBATCHLINE_ID']
references: ['relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DOCBASEGROUP](../target/silver/tables/adempiere__c_docbasegroup.md)

```yaml
relation: silver_ADEMPIERE.C_DOCBASEGROUP
source: ADEMPIERE.C_DOCBASEGROUP
grain: ['C_DOCBASEGROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_DOCBASEGROUP_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DOCBASEGROUPLINE](../target/silver/tables/adempiere__c_docbasegroupline.md)

```yaml
relation: silver_ADEMPIERE.C_DOCBASEGROUPLINE
source: ADEMPIERE.C_DOCBASEGROUPLINE
grain: ['C_DOCBASEGROUPLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_DOCBASEGROUPLINE_ID', 'C_DOCBASEGROUP_ID', 'CREATED', 'CREATEDBY', 'DOCBASETYPE', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_DOCBASEGROUP."C_DOCBASEGROUP_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["DOCBASETYPE ∈ ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DOCTYPE](../target/silver/tables/adempiere__c_doctype.md)

```yaml
relation: silver_ADEMPIERE.C_DOCTYPE
source: ADEMPIERE.C_DOCTYPE
grain: ['C_DOCTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_DOCTYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PRINTNAME', 'DOCBASETYPE', 'ISSOTRX', 'ISDOCNOCONTROLLED', 'GL_CATEGORY_ID', 'HASCHARGES', 'ISDEFAULT', 'DOCUMENTCOPIES', 'ISDEFAULTCOUNTERDOC', 'ISSHIPCONFIRM', 'ISPICKQACONFIRM', 'ISINTRANSIT', 'ISSPLITWHENDIFFERENCE', 'ISCREATECOUNTER', 'ISINDEXED', 'ISPREPARESPLITDOCUMENT', 'ISAUTOGENERATEINOUT', 'ISAUTOGENERATEINVOICE']
references: ['relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID"', 'relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID"']
accepted_values: ["DOCBASETYPE ∈ ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO']", "DOCSUBTYPESO ∈ ['OB', 'ON', 'PR', 'RM', 'SO', 'WI', 'WP', 'WR']", "DOCSUBTYPEINV ∈ ['CA', 'IU', 'PI']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DOCTYPECOUNTER](../target/silver/tables/adempiere__c_doctypecounter.md)

```yaml
relation: silver_ADEMPIERE.C_DOCTYPECOUNTER
source: ADEMPIERE.C_DOCTYPECOUNTER
grain: ['C_DOCTYPECOUNTER_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_DOCTYPECOUNTER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_DOCTYPE_ID', 'ISVALID', 'ISCREATECOUNTER']
references: ['relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"']
accepted_values: ["DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DOCTYPE_TRL](../target/silver/tables/adempiere__c_doctype_trl.md)

```yaml
relation: silver_ADEMPIERE.C_DOCTYPE_TRL
source: ADEMPIERE.C_DOCTYPE_TRL
grain: ['C_DOCTYPE_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['C_DOCTYPE_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PRINTNAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DUNNING](../target/silver/tables/adempiere__c_dunning.md)

```yaml
relation: silver_ADEMPIERE.C_DUNNING
source: ADEMPIERE.C_DUNNING
grain: ['C_DUNNING_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_DUNNING_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'SENDDUNNINGLETTER', 'ISDEFAULT', 'CREATELEVELSSEQUENTIALLY']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DUNNINGLEVEL](../target/silver/tables/adempiere__c_dunninglevel.md)

```yaml
relation: silver_ADEMPIERE.C_DUNNINGLEVEL
source: ADEMPIERE.C_DUNNINGLEVEL
grain: ['C_DUNNINGLEVEL_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_DUNNINGLEVEL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_DUNNING_ID', 'PRINTNAME', 'DAYSAFTERDUE', 'DAYSBETWEENDUNNING', 'CHARGEINTEREST', 'CHARGEFEE', 'NAME', 'ISSHOWALLDUE', 'ISSHOWNOTDUE', 'ISSETCREDITSTOP', 'ISSETPAYMENTTERM', 'ISSTATEMENT']
references: ['relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID"']
accepted_values: ["INVOICECOLLECTIONTYPE ∈ ['C', 'D', 'L', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DUNNINGLEVEL_TRL](../target/silver/tables/adempiere__c_dunninglevel_trl.md)

```yaml
relation: silver_ADEMPIERE.C_DUNNINGLEVEL_TRL
source: ADEMPIERE.C_DUNNINGLEVEL_TRL
grain: ['AD_LANGUAGE', 'C_DUNNINGLEVEL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_LANGUAGE', 'C_DUNNINGLEVEL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'PRINTNAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DUNNINGRUN](../target/silver/tables/adempiere__c_dunningrun.md)

```yaml
relation: silver_ADEMPIERE.C_DUNNINGRUN
source: ADEMPIERE.C_DUNNINGRUN
grain: ['C_DUNNINGRUN_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_DUNNINGRUN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DUNNINGDATE', 'PROCESSED', 'C_DUNNING_ID']
references: ['relationships → ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID"', 'relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DUNNINGRUNENTRY](../target/silver/tables/adempiere__c_dunningrunentry.md)

```yaml
relation: silver_ADEMPIERE.C_DUNNINGRUNENTRY
source: ADEMPIERE.C_DUNNINGRUNENTRY
grain: ['C_DUNNINGRUNENTRY_ID']
refresh: 0 * * * * (full)
not_null: ['C_DUNNINGRUNENTRY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_BPARTNER_ID', 'C_BPARTNER_LOCATION_ID', 'C_DUNNINGRUN_ID', 'C_CURRENCY_ID', 'SALESREP_ID', 'AMT', 'QTY', 'PROCESSED', 'C_DUNNINGLEVEL_ID']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_DUNNINGRUN."C_DUNNINGRUN_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_DUNNINGRUNLINE](../target/silver/tables/adempiere__c_dunningrunline.md)

```yaml
relation: silver_ADEMPIERE.C_DUNNINGRUNLINE
source: ADEMPIERE.C_DUNNINGRUNLINE
grain: ['C_DUNNINGRUNLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_DUNNINGRUNLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_DUNNINGRUNENTRY_ID', 'AMT', 'CONVERTEDAMT', 'DAYSDUE', 'TIMESDUNNED', 'INTERESTAMT', 'FEEAMT', 'TOTALAMT', 'PROCESSED', 'ISINDISPUTE', 'OPENAMT']
references: ['relationships → ADEMPIERE__C_DUNNINGRUNENTRY."C_DUNNINGRUNENTRY_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_INVOICEPAYSCHEDULE."C_INVOICEPAYSCHEDULE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ELEMENT](../target/silver/tables/adempiere__c_element.md)

```yaml
relation: silver_ADEMPIERE.C_ELEMENT
source: ADEMPIERE.C_ELEMENT
grain: ['C_ELEMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ELEMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ELEMENTTYPE', 'ISBALANCING', 'ISNATURALACCOUNT']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
accepted_values: ["ELEMENTTYPE ∈ ['A', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ELEMENTVALUE](../target/silver/tables/adempiere__c_elementvalue.md)

```yaml
relation: silver_ADEMPIERE.C_ELEMENTVALUE
source: ADEMPIERE.C_ELEMENTVALUE
grain: ['C_ELEMENTVALUE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ELEMENTVALUE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ACCOUNTTYPE', 'ACCOUNTSIGN', 'C_ELEMENT_ID', 'ISSUMMARY', 'POSTACTUAL', 'POSTBUDGET', 'POSTENCUMBRANCE', 'POSTSTATISTICAL', 'ISDETAILBPARTNER', 'ISDETAILPRODUCT']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ELEMENT."C_ELEMENT_ID"', 'relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
accepted_values: ["ACCOUNTTYPE ∈ ['A', 'E', 'L', 'M', 'O', 'R']", "ACCOUNTSIGN ∈ ['C', 'D', 'N']", "BPARTNERTYPE ∈ ['C', 'E', 'V']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ELEMENTVALUE_TRL](../target/silver/tables/adempiere__c_elementvalue_trl.md)

```yaml
relation: silver_ADEMPIERE.C_ELEMENTVALUE_TRL
source: ADEMPIERE.C_ELEMENTVALUE_TRL
grain: ['C_ELEMENTVALUE_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['C_ELEMENTVALUE_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_GREETING](../target/silver/tables/adempiere__c_greeting.md)

```yaml
relation: silver_ADEMPIERE.C_GREETING
source: ADEMPIERE.C_GREETING
grain: ['C_GREETING_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_GREETING_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISFIRSTNAMEONLY', 'ISDEFAULT']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_GREETING_TRL](../target/silver/tables/adempiere__c_greeting_trl.md)

```yaml
relation: silver_ADEMPIERE.C_GREETING_TRL
source: ADEMPIERE.C_GREETING_TRL
grain: ['AD_LANGUAGE', 'C_GREETING_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_LANGUAGE', 'C_GREETING_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__C_GREETING."C_GREETING_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_INTERORG_ACCT](../target/silver/tables/adempiere__c_interorg_acct.md)

```yaml
relation: silver_ADEMPIERE.C_INTERORG_ACCT
source: ADEMPIERE.C_INTERORG_ACCT
grain: ['C_ACCTSCHEMA_ID', 'AD_ORG_ID', 'AD_ORGTO_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ACCTSCHEMA_ID', 'AD_ORG_ID', 'AD_ORGTO_ID', 'AD_CLIENT_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'INTERCOMPANYDUETO_ACCT', 'INTERCOMPANYDUEFROM_ACCT']
references: ['relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_INVOICE](../target/silver/tables/adempiere__c_invoice.md)

```yaml
relation: silver_ADEMPIERE.C_INVOICE
source: ADEMPIERE.C_INVOICE
grain: ['C_INVOICE_ID']
refresh: 0 * * * * (full)
not_null: ['C_INVOICE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISSOTRX', 'DOCUMENTNO', 'DOCSTATUS', 'DOCACTION', 'PROCESSED', 'POSTED', 'C_DOCTYPE_ID', 'C_DOCTYPETARGET_ID', 'ISAPPROVED', 'ISTRANSFERRED', 'ISPRINTED', 'DATEINVOICED', 'DATEACCT', 'C_BPARTNER_ID', 'C_BPARTNER_LOCATION_ID', 'ISDISCOUNTPRINTED', 'C_CURRENCY_ID', 'PAYMENTRULE', 'C_PAYMENTTERM_ID', 'TOTALLINES', 'GRANDTOTAL', 'M_PRICELIST_ID', 'ISTAXINCLUDED', 'ISPAID', 'SENDEMAIL', 'ISSELFSERVICE', 'ISPAYSCHEDULEVALID', 'ISINDISPUTE', 'ISOVERRIDECURRENCYRATE']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_CASHLINE."C_CASHLINE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__M_RMA."M_RMA_ID"', 'relationships → ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_CASHPLANLINE."C_CASHPLANLINE_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"']
accepted_values: ["DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "PAYMENTRULE ∈ ['B', 'D', 'K', 'M', 'P', 'S', 'T']", "INVOICECOLLECTIONTYPE ∈ ['C', 'D', 'L', 'U']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_INVOICEBATCH](../target/silver/tables/adempiere__c_invoicebatch.md)

```yaml
relation: silver_ADEMPIERE.C_INVOICEBATCH
source: ADEMPIERE.C_INVOICEBATCH
grain: ['C_INVOICEBATCH_ID']
refresh: 0 * * * * (full)
not_null: ['C_INVOICEBATCH_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'DATEDOC', 'ISSOTRX', 'SALESREP_ID', 'C_CURRENCY_ID', 'CONTROLAMT', 'DOCUMENTAMT', 'PROCESSED']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_INVOICEBATCHLINE](../target/silver/tables/adempiere__c_invoicebatchline.md)

```yaml
relation: silver_ADEMPIERE.C_INVOICEBATCHLINE
source: ADEMPIERE.C_INVOICEBATCHLINE
grain: ['C_INVOICEBATCHLINE_ID']
refresh: 0 * * * * (full)
not_null: ['C_INVOICEBATCHLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_INVOICEBATCH_ID', 'LINE', 'C_DOCTYPE_ID', 'DOCUMENTNO', 'DATEINVOICED', 'DATEACCT', 'C_BPARTNER_ID', 'C_BPARTNER_LOCATION_ID', 'C_CHARGE_ID', 'QTYENTERED', 'PRICEENTERED', 'ISTAXINCLUDED', 'LINENETAMT', 'C_TAX_ID', 'TAXAMT', 'LINETOTALAMT', 'PROCESSED']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_INVOICEBATCH."C_INVOICEBATCH_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_INVOICELINE](../target/silver/tables/adempiere__c_invoiceline.md)

```yaml
relation: silver_ADEMPIERE.C_INVOICELINE
source: ADEMPIERE.C_INVOICELINE
grain: ['C_INVOICELINE_ID']
refresh: 0 * * * * (full)
not_null: ['C_INVOICELINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_INVOICE_ID', 'LINE', 'QTYINVOICED', 'PRICELIST', 'PRICEACTUAL', 'PRICELIMIT', 'LINENETAMT', 'ISDESCRIPTION', 'ISPRINTED', 'PROCESSED', 'QTYENTERED', 'PRICEENTERED']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID"', 'relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID"', 'relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID"', 'relationships → ADEMPIERE__C_1099BOX."C_1099BOX_ID"']
accepted_values: ["A_CAPVSEXP ∈ ['Cap', 'Exp']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_INVOICEPAYSCHEDULE](../target/silver/tables/adempiere__c_invoicepayschedule.md)

```yaml
relation: silver_ADEMPIERE.C_INVOICEPAYSCHEDULE
source: ADEMPIERE.C_INVOICEPAYSCHEDULE
grain: ['C_INVOICEPAYSCHEDULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_INVOICEPAYSCHEDULE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_INVOICE_ID', 'DUEDATE', 'DUEAMT', 'DISCOUNTDATE', 'DISCOUNTAMT', 'ISVALID', 'PROCESSED']
references: ['relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_PAYSCHEDULE."C_PAYSCHEDULE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_INVOICESCHEDULE](../target/silver/tables/adempiere__c_invoiceschedule.md)

```yaml
relation: silver_ADEMPIERE.C_INVOICESCHEDULE
source: ADEMPIERE.C_INVOICESCHEDULE
grain: ['C_INVOICESCHEDULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_INVOICESCHEDULE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISAMOUNT', 'INVOICEFREQUENCY', 'ISDEFAULT']
accepted_values: ["INVOICEFREQUENCY ∈ ['D', 'M', 'T', 'W']", "INVOICEWEEKDAY ∈ ['1', '2', '3', '4', '5', '6', '7']", "INVOICEWEEKDAYCUTOFF ∈ ['1', '2', '3', '4', '5', '6', '7']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_INVOICETAX](../target/silver/tables/adempiere__c_invoicetax.md)

```yaml
relation: silver_ADEMPIERE.C_INVOICETAX
source: ADEMPIERE.C_INVOICETAX
grain: ['C_TAX_ID', 'C_INVOICE_ID']
refresh: 0 * * * * (full)
not_null: ['C_TAX_ID', 'C_INVOICE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'TAXBASEAMT', 'TAXAMT', 'PROCESSED', 'ISTAXINCLUDED']
references: ['relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_JOB](../target/silver/tables/adempiere__c_job.md)

```yaml
relation: silver_ADEMPIERE.C_JOB
source: ADEMPIERE.C_JOB
grain: ['C_JOB_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_JOB_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_JOBCATEGORY_ID', 'ISEMPLOYEE']
references: ['relationships → ADEMPIERE__C_JOBCATEGORY."C_JOBCATEGORY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_JOBASSIGNMENT](../target/silver/tables/adempiere__c_jobassignment.md)

```yaml
relation: silver_ADEMPIERE.C_JOBASSIGNMENT
source: ADEMPIERE.C_JOBASSIGNMENT
grain: ['C_JOBASSIGNMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_JOBASSIGNMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USER_ID', 'C_JOB_ID', 'VALIDFROM']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_JOB."C_JOB_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_JOBCATEGORY](../target/silver/tables/adempiere__c_jobcategory.md)

```yaml
relation: silver_ADEMPIERE.C_JOBCATEGORY
source: ADEMPIERE.C_JOBCATEGORY
grain: ['C_JOBCATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_JOBCATEGORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_JOBREMUNERATION](../target/silver/tables/adempiere__c_jobremuneration.md)

```yaml
relation: silver_ADEMPIERE.C_JOBREMUNERATION
source: ADEMPIERE.C_JOBREMUNERATION
grain: ['C_JOBREMUNERATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_JOBREMUNERATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_JOB_ID', 'C_REMUNERATION_ID', 'VALIDFROM']
references: ['relationships → ADEMPIERE__C_JOB."C_JOB_ID"', 'relationships → ADEMPIERE__C_REMUNERATION."C_REMUNERATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_LANDEDCOST](../target/silver/tables/adempiere__c_landedcost.md)

```yaml
relation: silver_ADEMPIERE.C_LANDEDCOST
source: ADEMPIERE.C_LANDEDCOST
grain: ['C_LANDEDCOST_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_LANDEDCOST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_INVOICELINE_ID', 'M_COSTELEMENT_ID', 'LANDEDCOSTDISTRIBUTION']
references: ['relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__M_INOUT."M_INOUT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
accepted_values: ["LANDEDCOSTDISTRIBUTION ∈ ['C', 'L', 'Q', 'V', 'W']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_LANDEDCOSTALLOCATION](../target/silver/tables/adempiere__c_landedcostallocation.md)

```yaml
relation: silver_ADEMPIERE.C_LANDEDCOSTALLOCATION
source: ADEMPIERE.C_LANDEDCOSTALLOCATION
grain: ['C_LANDEDCOSTALLOCATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_LANDEDCOSTALLOCATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_INVOICELINE_ID', 'M_PRODUCT_ID', 'M_COSTELEMENT_ID', 'AMT', 'QTY', 'BASE']
references: ['relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_LOCATION](../target/silver/tables/adempiere__c_location.md)

```yaml
relation: silver_ADEMPIERE.C_LOCATION
source: ADEMPIERE.C_LOCATION
grain: ['C_LOCATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_LOCATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_COUNTRY_ID']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"', 'relationships → ADEMPIERE__C_REGION."C_REGION_ID"', 'relationships → ADEMPIERE__C_CITY."C_CITY_ID"', 'relationships → ADEMPIERE__C_ADDRESSVALIDATION."C_ADDRESSVALIDATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_NONBUSINESSDAY](../target/silver/tables/adempiere__c_nonbusinessday.md)

```yaml
relation: silver_ADEMPIERE.C_NONBUSINESSDAY
source: ADEMPIERE.C_NONBUSINESSDAY
grain: ['C_NONBUSINESSDAY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_NONBUSINESSDAY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DATE1', 'C_CALENDAR_ID']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID"', 'relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ONLINETRXHISTORY](../target/silver/tables/adempiere__c_onlinetrxhistory.md)

```yaml
relation: silver_ADEMPIERE.C_ONLINETRXHISTORY
source: ADEMPIERE.C_ONLINETRXHISTORY
grain: ['C_ONLINETRXHISTORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_TABLE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISERROR', 'RECORD_ID', 'UPDATED', 'UPDATEDBY', 'C_ONLINETRXHISTORY_ID', 'PROCESSED']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_OPPORTUNITY](../target/silver/tables/adempiere__c_opportunity.md)

```yaml
relation: silver_ADEMPIERE.C_OPPORTUNITY
source: ADEMPIERE.C_OPPORTUNITY
grain: ['C_OPPORTUNITY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_OPPORTUNITY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'C_BPARTNER_ID', 'EXPECTEDCLOSEDATE', 'OPPORTUNITYAMT', 'C_CURRENCY_ID', 'C_SALESSTAGE_ID', 'PROBABILITY']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_SALESSTAGE."C_SALESSTAGE_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ORDER](../target/silver/tables/adempiere__c_order.md)

```yaml
relation: silver_ADEMPIERE.C_ORDER
source: ADEMPIERE.C_ORDER
grain: ['C_ORDER_ID']
refresh: 0 * * * * (full)
not_null: ['C_ORDER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISSOTRX', 'DOCUMENTNO', 'DOCSTATUS', 'DOCACTION', 'PROCESSED', 'C_DOCTYPE_ID', 'C_DOCTYPETARGET_ID', 'ISAPPROVED', 'ISCREDITAPPROVED', 'ISDELIVERED', 'ISINVOICED', 'ISPRINTED', 'ISTRANSFERRED', 'ISSELECTED', 'DATEORDERED', 'DATEACCT', 'C_BPARTNER_ID', 'C_BPARTNER_LOCATION_ID', 'ISDISCOUNTPRINTED', 'C_CURRENCY_ID', 'PAYMENTRULE', 'C_PAYMENTTERM_ID', 'INVOICERULE', 'DELIVERYRULE', 'FREIGHTCOSTRULE', 'DELIVERYVIARULE', 'PRIORITYRULE', 'TOTALLINES', 'GRANDTOTAL', 'M_WAREHOUSE_ID', 'M_PRICELIST_ID', 'ISTAXINCLUDED', 'POSTED', 'SENDEMAIL', 'ISSELFSERVICE', 'ISDROPSHIP', 'ISPAYSCHEDULEVALID', 'ISPRIVILEDGEDRATE']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID"', 'relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_CASHLINE."C_CASHLINE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_POS."C_POS_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_ORDERSOURCE."C_ORDERSOURCE_ID"', 'relationships → ADEMPIERE__C_CASHPLANLINE."C_CASHPLANLINE_ID"', 'relationships → ADEMPIERE__C_OPPORTUNITY."C_OPPORTUNITY_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"']
accepted_values: ["DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "PAYMENTRULE ∈ ['B', 'D', 'K', 'M', 'P', 'S', 'T']", "INVOICERULE ∈ ['D', 'I', 'O', 'S']", "DELIVERYRULE ∈ ['A', 'F', 'L', 'M', 'O', 'R']", "FREIGHTCOSTRULE ∈ ['C', 'F', 'I', 'L', 'U']", "DELIVERYVIARULE ∈ ['D', 'P', 'S']", "PRIORITYRULE ∈ ['1', '3', '5', '7', '9']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ORDERLANDEDCOST](../target/silver/tables/adempiere__c_orderlandedcost.md)

```yaml
relation: silver_ADEMPIERE.C_ORDERLANDEDCOST
source: ADEMPIERE.C_ORDERLANDEDCOST
grain: ['C_ORDERLANDEDCOST_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ORDERLANDEDCOST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'LANDEDCOSTDISTRIBUTION', 'M_COSTELEMENT_ID', 'UPDATED', 'UPDATEDBY', 'C_ORDER_ID', 'AMT', 'ISACTIVE', 'PROCESSED']
references: ['relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"']
accepted_values: ["LANDEDCOSTDISTRIBUTION ∈ ['C', 'L', 'Q', 'V', 'W']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION](../target/silver/tables/adempiere__c_orderlandedcostallocation.md)

```yaml
relation: silver_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION
source: ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION
grain: ['C_ORDERLANDEDCOSTALLOCATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ORDERLANDEDCOSTALLOCATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'AMT', 'BASE', 'CREATED', 'CREATEDBY', 'QTY', 'UPDATED', 'UPDATEDBY', 'C_ORDERLANDEDCOST_ID', 'C_ORDERLINE_ID', 'ISACTIVE', 'PROCESSED']
references: ['relationships → ADEMPIERE__C_ORDERLANDEDCOST."C_ORDERLANDEDCOST_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ORDERLINE](../target/silver/tables/adempiere__c_orderline.md)

```yaml
relation: silver_ADEMPIERE.C_ORDERLINE
source: ADEMPIERE.C_ORDERLINE
grain: ['C_ORDERLINE_ID']
refresh: 0 * * * * (full)
not_null: ['C_ORDERLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_ORDER_ID', 'LINE', 'DATEORDERED', 'M_WAREHOUSE_ID', 'C_UOM_ID', 'QTYORDERED', 'QTYRESERVED', 'QTYDELIVERED', 'QTYINVOICED', 'C_CURRENCY_ID', 'PRICELIST', 'PRICEACTUAL', 'PRICELIMIT', 'LINENETAMT', 'FREIGHTAMT', 'C_TAX_ID', 'ISDESCRIPTION', 'PROCESSED', 'QTYENTERED', 'PRICEENTERED', 'QTYLOSTSALES']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID"', 'relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID"', 'relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ORDERPAYSCHEDULE](../target/silver/tables/adempiere__c_orderpayschedule.md)

```yaml
relation: silver_ADEMPIERE.C_ORDERPAYSCHEDULE
source: ADEMPIERE.C_ORDERPAYSCHEDULE
grain: ['C_ORDERPAYSCHEDULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_ORDER_ID', 'C_ORDERPAYSCHEDULE_ID', 'CREATED', 'CREATEDBY', 'DISCOUNTAMT', 'DISCOUNTDATE', 'DUEAMT', 'DUEDATE', 'ISACTIVE', 'ISVALID', 'PROCESSED', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_PAYSCHEDULE."C_PAYSCHEDULE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ORDERSOURCE](../target/silver/tables/adempiere__c_ordersource.md)

```yaml
relation: silver_ADEMPIERE.C_ORDERSOURCE
source: ADEMPIERE.C_ORDERSOURCE
grain: ['C_ORDERSOURCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ORDERSOURCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ORDERTAX](../target/silver/tables/adempiere__c_ordertax.md)

```yaml
relation: silver_ADEMPIERE.C_ORDERTAX
source: ADEMPIERE.C_ORDERTAX
grain: ['C_ORDER_ID', 'C_TAX_ID']
refresh: 0 * * * * (full)
not_null: ['C_ORDER_ID', 'C_TAX_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'TAXBASEAMT', 'TAXAMT', 'PROCESSED', 'ISTAXINCLUDED']
references: ['relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_ORGASSIGNMENT](../target/silver/tables/adempiere__c_orgassignment.md)

```yaml
relation: silver_ADEMPIERE.C_ORGASSIGNMENT
source: ADEMPIERE.C_ORGASSIGNMENT
grain: ['C_ORGASSIGNMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_ORGASSIGNMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USER_ID', 'VALIDFROM', 'VALIDTO']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PAYMENT](../target/silver/tables/adempiere__c_payment.md)

```yaml
relation: silver_ADEMPIERE.C_PAYMENT
source: ADEMPIERE.C_PAYMENT
grain: ['C_PAYMENT_ID']
refresh: 0 * * * * (full)
not_null: ['C_PAYMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'DATETRX', 'ISRECEIPT', 'C_DOCTYPE_ID', 'TRXTYPE', 'TENDERTYPE', 'C_CURRENCY_ID', 'PAYAMT', 'ISAPPROVED', 'DOCSTATUS', 'DOCACTION', 'ISRECONCILED', 'ISALLOCATED', 'ISONLINE', 'PROCESSED', 'POSTED', 'ISOVERUNDERPAYMENT', 'ISSELFSERVICE', 'ISDELAYEDCAPTURE', 'DATEACCT', 'ISPREPAYMENT', 'ISVOIDED', 'ISOVERRIDECURRENCYRATE']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_PAYMENTBATCH."C_PAYMENTBATCH_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID"', 'relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID"', 'relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID"', 'relationships → ADEMPIERE__C_DEPOSITBATCH."C_DEPOSITBATCH_ID"', 'relationships → ADEMPIERE__C_BANKTRANSFER."C_BANKTRANSFER_ID"']
accepted_values: ["TRXTYPE ∈ ['A', 'C', 'D', 'F', 'S', 'V']", "TENDERTYPE ∈ ['A', 'C', 'D', 'K', 'T', 'X']", "CREDITCARDTYPE ∈ ['A', 'C', 'D', 'M', 'N', 'P', 'V']", "R_AVSADDR ∈ ['N', 'X', 'Y']", "R_AVSZIP ∈ ['N', 'X', 'Y']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PAYMENTALLOCATE](../target/silver/tables/adempiere__c_paymentallocate.md)

```yaml
relation: silver_ADEMPIERE.C_PAYMENTALLOCATE
source: ADEMPIERE.C_PAYMENTALLOCATE
grain: ['C_PAYMENTALLOCATE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PAYMENTALLOCATE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_PAYMENT_ID', 'C_INVOICE_ID', 'AMOUNT', 'DISCOUNTAMT', 'WRITEOFFAMT', 'OVERUNDERAMT']
references: ['relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_ALLOCATIONLINE."C_ALLOCATIONLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PAYMENTBATCH](../target/silver/tables/adempiere__c_paymentbatch.md)

```yaml
relation: silver_ADEMPIERE.C_PAYMENTBATCH
source: ADEMPIERE.C_PAYMENTBATCH
grain: ['C_PAYMENTBATCH_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PAYMENTBATCH_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PROCESSING', 'PROCESSED']
references: ['relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PAYMENTPROCESSOR](../target/silver/tables/adempiere__c_paymentprocessor.md)

```yaml
relation: silver_ADEMPIERE.C_PAYMENTPROCESSOR
source: ADEMPIERE.C_PAYMENTPROCESSOR
grain: ['C_PAYMENTPROCESSOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PAYMENTPROCESSOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ACCEPTVISA', 'ACCEPTMC', 'ACCEPTAMEX', 'ACCEPTDINERS', 'ACCEPTDISCOVER', 'ACCEPTCORPORATE', 'ACCEPTCHECK', 'ACCEPTATM', 'REQUIREVV', 'COSTPERTRX', 'COMMISSION', 'ACCEPTDIRECTDEBIT', 'ACCEPTDIRECTDEPOSIT']
references: ['relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__AD_SEQUENCE."AD_SEQUENCE_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
accepted_values: ["TRXTYPE ∈ ['A', 'C', 'D', 'F', 'S', 'V']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PAYMENTTERM](../target/silver/tables/adempiere__c_paymentterm.md)

```yaml
relation: silver_ADEMPIERE.C_PAYMENTTERM
source: ADEMPIERE.C_PAYMENTTERM
grain: ['C_PAYMENTTERM_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PAYMENTTERM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AFTERDELIVERY', 'ISDUEFIXED', 'NETDAYS', 'GRACEDAYS', 'DISCOUNTDAYS', 'DISCOUNT', 'DISCOUNTDAYS2', 'DISCOUNT2', 'VALUE', 'ISVALID', 'PAYMENTTERMUSAGE']
accepted_values: ["NETDAY ∈ ['1', '2', '3', '4', '5', '6', '7']", "PAYMENTTERMUSAGE ∈ ['B', 'P', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PAYMENTTERM_TRL](../target/silver/tables/adempiere__c_paymentterm_trl.md)

```yaml
relation: silver_ADEMPIERE.C_PAYMENTTERM_TRL
source: ADEMPIERE.C_PAYMENTTERM_TRL
grain: ['C_PAYMENTTERM_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['C_PAYMENTTERM_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PAYMENTTRANSACTION](../target/silver/tables/adempiere__c_paymenttransaction.md)

```yaml
relation: silver_ADEMPIERE.C_PAYMENTTRANSACTION
source: ADEMPIERE.C_PAYMENTTRANSACTION
grain: ['C_PAYMENTTRANSACTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_BPARTNER_ID', 'C_CURRENCY_ID', 'C_PAYMENTTRANSACTION_ID', 'CREATED', 'CREATEDBY', 'DATETRX', 'ISACTIVE', 'ISAPPROVED', 'ISDELAYEDCAPTURE', 'ISONLINE', 'ISRECEIPT', 'ISSELFSERVICE', 'ISVOIDED', 'PAYAMT', 'TENDERTYPE', 'TRXTYPE', 'UPDATED', 'UPDATEDBY', 'PROCESSED']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_PAYMENTBATCH."C_PAYMENTBATCH_ID"', 'relationships → ADEMPIERE__C_PAYMENTPROCESSOR."C_PAYMENTPROCESSOR_ID"', 'relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_PAYMENTTRANSACTION."C_PAYMENTTRANSACTION_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"']
accepted_values: ["CREDITCARDTYPE ∈ ['A', 'C', 'D', 'M', 'N', 'P', 'V']", "R_AVSADDR ∈ ['N', 'X', 'Y']", "R_AVSZIP ∈ ['N', 'X', 'Y']", "TENDERTYPE ∈ ['A', 'C', 'D', 'K', 'T', 'X']", "TRXTYPE ∈ ['A', 'C', 'D', 'F', 'S', 'V']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PAYSCHEDULE](../target/silver/tables/adempiere__c_payschedule.md)

```yaml
relation: silver_ADEMPIERE.C_PAYSCHEDULE
source: ADEMPIERE.C_PAYSCHEDULE
grain: ['C_PAYSCHEDULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PAYSCHEDULE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_PAYMENTTERM_ID', 'PERCENTAGE', 'NETDAYS', 'DISCOUNTDAYS', 'DISCOUNT', 'ISVALID', 'GRACEDAYS']
references: ['relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID"']
accepted_values: ["NETDAY ∈ ['1', '2', '3', '4', '5', '6', '7']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PAYSELECTION](../target/silver/tables/adempiere__c_payselection.md)

```yaml
relation: silver_ADEMPIERE.C_PAYSELECTION
source: ADEMPIERE.C_PAYSELECTION
grain: ['C_PAYSELECTION_ID']
refresh: 0 * * * * (full)
not_null: ['C_PAYSELECTION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_BANKACCOUNT_ID', 'PAYDATE', 'ISAPPROVED', 'TOTALAMT', 'PROCESSED']
references: ['relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PAYSELECTIONCHECK](../target/silver/tables/adempiere__c_payselectioncheck.md)

```yaml
relation: silver_ADEMPIERE.C_PAYSELECTIONCHECK
source: ADEMPIERE.C_PAYSELECTIONCHECK
grain: ['C_PAYSELECTIONCHECK_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PAYSELECTIONCHECK_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_PAYSELECTION_ID', 'C_BPARTNER_ID', 'PAYAMT', 'QTY', 'ISPRINTED', 'PAYMENTRULE', 'PROCESSED', 'DISCOUNTAMT', 'ISRECEIPT', 'ISGENERATEDDRAFT', 'WRITEOFFAMT']
references: ['relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID"']
accepted_values: ["PAYMENTRULE ∈ ['B', 'D', 'K', 'M', 'P', 'S', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PAYSELECTIONLINE](../target/silver/tables/adempiere__c_payselectionline.md)

```yaml
relation: silver_ADEMPIERE.C_PAYSELECTIONLINE
source: ADEMPIERE.C_PAYSELECTIONLINE
grain: ['C_PAYSELECTIONLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PAYSELECTIONLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_PAYSELECTION_ID', 'LINE', 'PAYMENTRULE', 'ISMANUAL', 'C_INVOICE_ID', 'PAYAMT', 'DIFFERENCEAMT', 'PROCESSED', 'DISCOUNTAMT', 'OPENAMT', 'ISSOTRX', 'WRITEOFFAMT']
references: ['relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_PAYSELECTIONCHECK."C_PAYSELECTIONCHECK_ID"']
accepted_values: ["PAYMENTRULE ∈ ['B', 'D', 'K', 'M', 'P', 'S', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PERIOD](../target/silver/tables/adempiere__c_period.md)

```yaml
relation: silver_ADEMPIERE.C_PERIOD
source: ADEMPIERE.C_PERIOD
grain: ['C_PERIOD_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PERIOD_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PERIODNO', 'C_YEAR_ID', 'STARTDATE', 'PERIODTYPE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_YEAR."C_YEAR_ID"']
accepted_values: ["PERIODTYPE ∈ ['A', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PERIODCONTROL](../target/silver/tables/adempiere__c_periodcontrol.md)

```yaml
relation: silver_ADEMPIERE.C_PERIODCONTROL
source: ADEMPIERE.C_PERIODCONTROL
grain: ['C_PERIODCONTROL_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PERIODCONTROL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_PERIOD_ID', 'DOCBASETYPE', 'PERIODACTION']
references: ['relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"']
accepted_values: ["DOCBASETYPE ∈ ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO']", "PERIODSTATUS ∈ ['C', 'D', 'N', 'O', 'P']", "PERIODACTION ∈ ['C', 'D', 'N', 'O', 'P']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PHASE](../target/silver/tables/adempiere__c_phase.md)

```yaml
relation: silver_ADEMPIERE.C_PHASE
source: ADEMPIERE.C_PHASE
grain: ['C_PHASE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'SEQNO', 'NAME', 'C_PROJECTTYPE_ID', 'STANDARDQTY', 'C_PHASE_ID']
references: ['relationships → ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_POS](../target/silver/tables/adempiere__c_pos.md)

```yaml
relation: silver_ADEMPIERE.C_POS
source: ADEMPIERE.C_POS
grain: ['C_POS_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_POS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'SALESREP_ID', 'M_PRICELIST_ID', 'M_WAREHOUSE_ID', 'ISMODIFYPRICE']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID"', 'relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_POSKEY](../target/silver/tables/adempiere__c_poskey.md)

```yaml
relation: silver_ADEMPIERE.C_POSKEY
source: ADEMPIERE.C_POSKEY
grain: ['C_POSKEY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_POSKEY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_POSKEYLAYOUT_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__C_POSKEYLAYOUT."C_POSKEYLAYOUT_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"', 'relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_POSKEYLAYOUT](../target/silver/tables/adempiere__c_poskeylayout.md)

```yaml
relation: silver_ADEMPIERE.C_POSKEYLAYOUT
source: ADEMPIERE.C_POSKEYLAYOUT
grain: ['C_POSKEYLAYOUT_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_POSKEYLAYOUT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID"']
accepted_values: ["POSKEYLAYOUTTYPE ∈ ['K', 'N', 'P']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_POSPAYMENT](../target/silver/tables/adempiere__c_pospayment.md)

```yaml
relation: silver_ADEMPIERE.C_POSPAYMENT
source: ADEMPIERE.C_POSPAYMENT
grain: ['C_POSPAYMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_ORDER_ID', 'C_POSPAYMENT_ID', 'C_POSTENDERTYPE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISPOSTDATED', 'PAYAMT', 'PROCESSED', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_POSTENDERTYPE."C_POSTENDERTYPE_ID"']
accepted_values: ["CHECKSTATUS ∈ ['C', 'D', 'P', 'R', 'T']", "CREDITCARDTYPE ∈ ['A', 'C', 'D', 'M', 'N', 'P', 'V']", "TENDERTYPE ∈ ['A', 'C', 'D', 'K', 'T', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_POSTENDERTYPE](../target/silver/tables/adempiere__c_postendertype.md)

```yaml
relation: silver_ADEMPIERE.C_POSTENDERTYPE
source: ADEMPIERE.C_POSTENDERTYPE
grain: ['C_POSTENDERTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_POSTENDERTYPE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISGUARANTEE', 'ISPOSTDATED', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE']
accepted_values: ["TENDERTYPE ∈ ['A', 'C', 'D', 'K', 'T', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PROJECT](../target/silver/tables/adempiere__c_project.md)

```yaml
relation: silver_ADEMPIERE.C_PROJECT
source: ADEMPIERE.C_PROJECT
grain: ['C_PROJECT_ID']
refresh: 0 * * * * (full)
not_null: ['C_PROJECT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ISSUMMARY', 'C_CURRENCY_ID', 'ISCOMMITMENT', 'PLANNEDAMT', 'PLANNEDQTY', 'PLANNEDMARGINAMT', 'COMMITTEDAMT', 'PROCESSED', 'COMMITTEDQTY', 'INVOICEDAMT', 'INVOICEDQTY', 'PROJECTBALANCEAMT', 'ISCOMMITCEILING', 'PROJINVOICERULE', 'PROJECTLINELEVEL']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID"', 'relationships → ADEMPIERE__C_PHASE."C_PHASE_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"']
accepted_values: ["PROJECTCATEGORY ∈ ['A', 'N', 'S', 'W']", "PROJINVOICERULE ∈ ['-', 'C', 'P', 'T', 'c']", "PROJECTLINELEVEL ∈ ['A', 'P', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PROJECTISSUE](../target/silver/tables/adempiere__c_projectissue.md)

```yaml
relation: silver_ADEMPIERE.C_PROJECTISSUE
source: ADEMPIERE.C_PROJECTISSUE
grain: ['C_PROJECTISSUE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PROJECTISSUE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_PROJECT_ID', 'LINE', 'M_PRODUCT_ID', 'M_LOCATOR_ID', 'MOVEMENTQTY', 'PROCESSED', 'POSTED', 'MOVEMENTDATE', 'ISAPPROVED', 'DOCACTION', 'DOCSTATUS']
references: ['relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__S_TIMEEXPENSELINE."S_TIMEEXPENSELINE_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID"']
accepted_values: ["DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PROJECTISSUEMA](../target/silver/tables/adempiere__c_projectissuema.md)

```yaml
relation: silver_ADEMPIERE.C_PROJECTISSUEMA
source: ADEMPIERE.C_PROJECTISSUEMA
grain: ['C_PROJECTISSUE_ID', 'M_ATTRIBUTESETINSTANCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PROJECTISSUE_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'MOVEMENTQTY']
references: ['relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PROJECTLINE](../target/silver/tables/adempiere__c_projectline.md)

```yaml
relation: silver_ADEMPIERE.C_PROJECTLINE
source: ADEMPIERE.C_PROJECTLINE
grain: ['C_PROJECTLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PROJECTLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_PROJECT_ID', 'LINE', 'PLANNEDQTY', 'PLANNEDPRICE', 'PLANNEDAMT', 'PLANNEDMARGINAMT', 'INVOICEDAMT', 'INVOICEDQTY', 'ISPRINTED', 'PROCESSED']
references: ['relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID"', 'relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID"', 'relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PROJECTPHASE](../target/silver/tables/adempiere__c_projectphase.md)

```yaml
relation: silver_ADEMPIERE.C_PROJECTPHASE
source: ADEMPIERE.C_PROJECTPHASE
grain: ['C_PROJECTPHASE_ID']
refresh: 0 * * * * (full)
not_null: ['C_PROJECT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISCOMPLETE', 'C_PROJECTPHASE_ID', 'NAME', 'SEQNO', 'COMMITTEDAMT', 'ISCOMMITCEILING', 'PLANNEDAMT']
references: ['relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_PHASE."C_PHASE_ID"']
accepted_values: ["PROJINVOICERULE ∈ ['-', 'C', 'P', 'T', 'c']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PROJECTTASK](../target/silver/tables/adempiere__c_projecttask.md)

```yaml
relation: silver_ADEMPIERE.C_PROJECTTASK
source: ADEMPIERE.C_PROJECTTASK
grain: ['C_PROJECTTASK_ID']
refresh: 0 * * * * (full)
not_null: ['C_PROJECTTASK_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'SEQNO', 'NAME', 'C_PROJECTPHASE_ID', 'PLANNEDAMT', 'COMMITTEDAMT']
references: ['relationships → ADEMPIERE__C_TASK."C_TASK_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID"']
accepted_values: ["PROJINVOICERULE ∈ ['-', 'C', 'P', 'T', 'c']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PROJECTTYPE](../target/silver/tables/adempiere__c_projecttype.md)

```yaml
relation: silver_ADEMPIERE.C_PROJECTTYPE
source: ADEMPIERE.C_PROJECTTYPE
grain: ['C_PROJECTTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_PROJECTTYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PROJECTCATEGORY']
accepted_values: ["PROJECTCATEGORY ∈ ['A', 'N', 'S', 'W']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_PROJECT_ACCT](../target/silver/tables/adempiere__c_project_acct.md)

```yaml
relation: silver_ADEMPIERE.C_PROJECT_ACCT
source: ADEMPIERE.C_PROJECT_ACCT
grain: ['C_PROJECT_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (full)
not_null: ['C_PROJECT_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'PJ_ASSET_ACCT', 'PJ_WIP_ACCT']
references: ['relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RECURRING](../target/silver/tables/adempiere__c_recurring.md)

```yaml
relation: silver_ADEMPIERE.C_RECURRING
source: ADEMPIERE.C_RECURRING
grain: ['C_RECURRING_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_RECURRING_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'RECURRINGTYPE', 'FREQUENCYTYPE', 'RUNSMAX', 'RUNSREMAINING']
references: ['relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID"', 'relationships → ADEMPIERE__C_RECURRINGGROUP."C_RECURRINGGROUP_ID"']
accepted_values: ["RECURRINGTYPE ∈ ['G', 'I', 'J', 'O', 'P']", "FREQUENCYTYPE ∈ ['D', 'M', 'Q', 'W']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RECURRINGGROUP](../target/silver/tables/adempiere__c_recurringgroup.md)

```yaml
relation: silver_ADEMPIERE.C_RECURRINGGROUP
source: ADEMPIERE.C_RECURRINGGROUP
grain: ['C_RECURRINGGROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'C_RECURRINGGROUP_ID', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RECURRING_RUN](../target/silver/tables/adempiere__c_recurring_run.md)

```yaml
relation: silver_ADEMPIERE.C_RECURRING_RUN
source: ADEMPIERE.C_RECURRING_RUN
grain: ['C_RECURRING_RUN_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_RECURRING_RUN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_RECURRING_ID']
references: ['relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID"', 'relationships → ADEMPIERE__C_RECURRING."C_RECURRING_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_REGION](../target/silver/tables/adempiere__c_region.md)

```yaml
relation: silver_ADEMPIERE.C_REGION
source: ADEMPIERE.C_REGION
grain: ['C_REGION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_REGION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_COUNTRY_ID']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_REGION_TRL](../target/silver/tables/adempiere__c_region_trl.md)

```yaml
relation: silver_ADEMPIERE.C_REGION_TRL
source: ADEMPIERE.C_REGION_TRL
grain: ['AD_LANGUAGE', 'C_REGION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'C_REGION_ID', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_REGION."C_REGION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_REMUNERATION](../target/silver/tables/adempiere__c_remuneration.md)

```yaml
relation: silver_ADEMPIERE.C_REMUNERATION
source: ADEMPIERE.C_REMUNERATION
grain: ['C_REMUNERATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_REMUNERATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'REMUNERATIONTYPE', 'STANDARDHOURS', 'GROSSRAMT', 'GROSSRCOST', 'OVERTIMEAMT', 'OVERTIMECOST']
accepted_values: ["REMUNERATIONTYPE ∈ ['B', 'D', 'H', 'M', 'T', 'W']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_REVENUERECOGNITION](../target/silver/tables/adempiere__c_revenuerecognition.md)

```yaml
relation: silver_ADEMPIERE.C_REVENUERECOGNITION
source: ADEMPIERE.C_REVENUERECOGNITION
grain: ['C_REVENUERECOGNITION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_REVENUERECOGNITION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTIMEBASED']
accepted_values: ["RECOGNITIONFREQUENCY ∈ ['M', 'Q', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_REVENUERECOGNITION_PLAN](../target/silver/tables/adempiere__c_revenuerecognition_plan.md)

```yaml
relation: silver_ADEMPIERE.C_REVENUERECOGNITION_PLAN
source: ADEMPIERE.C_REVENUERECOGNITION_PLAN
grain: ['C_REVENUERECOGNITION_PLAN_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_REVENUERECOGNITION_PLAN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_ACCTSCHEMA_ID', 'C_REVENUERECOGNITION_ID', 'C_INVOICELINE_ID', 'UNEARNEDREVENUE_ACCT', 'P_REVENUE_ACCT', 'C_CURRENCY_ID', 'TOTALAMT', 'RECOGNIZEDAMT']
references: ['relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_REVENUERECOGNITION_RUN](../target/silver/tables/adempiere__c_revenuerecognition_run.md)

```yaml
relation: silver_ADEMPIERE.C_REVENUERECOGNITION_RUN
source: ADEMPIERE.C_REVENUERECOGNITION_RUN
grain: ['C_REVENUERECOGNITION_RUN_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_REVENUERECOGNITION_RUN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_REVENUERECOGNITION_PLAN_ID', 'RECOGNIZEDAMT']
references: ['relationships → ADEMPIERE__C_REVENUERECOGNITION_PLAN."C_REVENUERECOGNITION_PLAN_ID"', 'relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID"', 'relationships → ADEMPIERE__C_REVENUERECOG_SERVICE."C_REVENUERECOG_SERVICE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_REVENUERECOG_SERVICE](../target/silver/tables/adempiere__c_revenuerecog_service.md)

```yaml
relation: silver_ADEMPIERE.C_REVENUERECOG_SERVICE
source: ADEMPIERE.C_REVENUERECOG_SERVICE
grain: ['C_REVENUERECOG_SERVICE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'C_REVENUERECOGNITION_ID', 'C_REVENUERECOG_SERVICE_ID', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RFQ](../target/silver/tables/adempiere__c_rfq.md)

```yaml
relation: silver_ADEMPIERE.C_RFQ
source: ADEMPIERE.C_RFQ
grain: ['C_RFQ_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_RFQ_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_RFQ_TOPIC_ID', 'C_CURRENCY_ID', 'DATERESPONSE', 'ISRFQRESPONSEACCEPTED', 'QUOTETYPE', 'ISQUOTETOTALAMT', 'ISQUOTEALLQTY', 'ISSELFSERVICE', 'ISINVITEDVENDORSONLY', 'SALESREP_ID', 'PROCESSED', 'DOCUMENTNO']
references: ['relationships → ADEMPIERE__C_RFQ_TOPIC."C_RFQ_TOPIC_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"']
accepted_values: ["QUOTETYPE ∈ ['A', 'S', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RFQLINE](../target/silver/tables/adempiere__c_rfqline.md)

```yaml
relation: silver_ADEMPIERE.C_RFQLINE
source: ADEMPIERE.C_RFQLINE
grain: ['C_RFQLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_RFQLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_RFQ_ID', 'LINE']
references: ['relationships → ADEMPIERE__C_RFQ."C_RFQ_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RFQLINEQTY](../target/silver/tables/adempiere__c_rfqlineqty.md)

```yaml
relation: silver_ADEMPIERE.C_RFQLINEQTY
source: ADEMPIERE.C_RFQLINEQTY
grain: ['C_RFQLINEQTY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_RFQLINEQTY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_RFQLINE_ID', 'C_UOM_ID', 'QTY', 'ISPURCHASEQTY', 'ISOFFERQTY', 'BENCHMARKPRICE', 'ISRFQQTY']
references: ['relationships → ADEMPIERE__C_RFQLINE."C_RFQLINE_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RFQRESPONSE](../target/silver/tables/adempiere__c_rfqresponse.md)

```yaml
relation: silver_ADEMPIERE.C_RFQRESPONSE
source: ADEMPIERE.C_RFQRESPONSE
grain: ['C_RFQRESPONSE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_RFQRESPONSE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_RFQ_ID', 'NAME', 'C_BPARTNER_ID', 'C_BPARTNER_LOCATION_ID', 'C_CURRENCY_ID', 'PRICE', 'ISSELFSERVICE', 'ISCOMPLETE', 'ISSELECTEDWINNER', 'PROCESSED']
references: ['relationships → ADEMPIERE__C_RFQ."C_RFQ_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RFQRESPONSELINE](../target/silver/tables/adempiere__c_rfqresponseline.md)

```yaml
relation: silver_ADEMPIERE.C_RFQRESPONSELINE
source: ADEMPIERE.C_RFQRESPONSELINE
grain: ['C_RFQRESPONSELINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_RFQRESPONSELINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_RFQLINE_ID', 'C_RFQRESPONSE_ID', 'ISSELFSERVICE', 'ISSELECTEDWINNER']
references: ['relationships → ADEMPIERE__C_RFQLINE."C_RFQLINE_ID"', 'relationships → ADEMPIERE__C_RFQRESPONSE."C_RFQRESPONSE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RFQRESPONSELINEQTY](../target/silver/tables/adempiere__c_rfqresponselineqty.md)

```yaml
relation: silver_ADEMPIERE.C_RFQRESPONSELINEQTY
source: ADEMPIERE.C_RFQRESPONSELINEQTY
grain: ['C_RFQRESPONSELINEQTY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_RFQRESPONSELINEQTY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_RFQRESPONSELINE_ID', 'C_RFQLINEQTY_ID', 'PRICE']
references: ['relationships → ADEMPIERE__C_RFQRESPONSELINE."C_RFQRESPONSELINE_ID"', 'relationships → ADEMPIERE__C_RFQLINEQTY."C_RFQLINEQTY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RFQ_TOPIC](../target/silver/tables/adempiere__c_rfq_topic.md)

```yaml
relation: silver_ADEMPIERE.C_RFQ_TOPIC
source: ADEMPIERE.C_RFQ_TOPIC
grain: ['C_RFQ_TOPIC_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_RFQ_TOPIC_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISSELFSERVICE']
references: ['relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RFQ_TOPICSUBSCRIBER](../target/silver/tables/adempiere__c_rfq_topicsubscriber.md)

```yaml
relation: silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBER
source: ADEMPIERE.C_RFQ_TOPICSUBSCRIBER
grain: ['C_RFQ_TOPICSUBSCRIBER_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_RFQ_TOPICSUBSCRIBER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_RFQ_TOPIC_ID', 'C_BPARTNER_ID', 'C_BPARTNER_LOCATION_ID']
references: ['relationships → ADEMPIERE__C_RFQ_TOPIC."C_RFQ_TOPIC_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_RFQ_TOPICSUBSCRIBERONLY](../target/silver/tables/adempiere__c_rfq_topicsubscriberonly.md)

```yaml
relation: silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY
source: ADEMPIERE.C_RFQ_TOPICSUBSCRIBERONLY
grain: ['C_RFQ_TOPICSUBSCRIBERONLY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_RFQ_TOPICSUBSCRIBERONLY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_RFQ_TOPICSUBSCRIBER_ID']
references: ['relationships → ADEMPIERE__C_RFQ_TOPICSUBSCRIBER."C_RFQ_TOPICSUBSCRIBER_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_SALESREGION](../target/silver/tables/adempiere__c_salesregion.md)

```yaml
relation: silver_ADEMPIERE.C_SALESREGION
source: ADEMPIERE.C_SALESREGION
grain: ['C_SALESREGION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_SALESREGION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ISSUMMARY', 'ISDEFAULT']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_SALESREGION_TRL](../target/silver/tables/adempiere__c_salesregion_trl.md)

```yaml
relation: silver_ADEMPIERE.C_SALESREGION_TRL
source: ADEMPIERE.C_SALESREGION_TRL
grain: ['AD_LANGUAGE', 'C_SALESREGION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'C_SALESREGION_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_SALESSTAGE](../target/silver/tables/adempiere__c_salesstage.md)

```yaml
relation: silver_ADEMPIERE.C_SALESSTAGE
source: ADEMPIERE.C_SALESSTAGE
grain: ['C_SALESSTAGE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_SALESSTAGE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'NAME', 'PROBABILITY', 'VALUE', 'ISCLOSED']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_SALESSTAGE_TRL](../target/silver/tables/adempiere__c_salesstage_trl.md)

```yaml
relation: silver_ADEMPIERE.C_SALESSTAGE_TRL
source: ADEMPIERE.C_SALESSTAGE_TRL
grain: ['AD_LANGUAGE', 'C_SALESSTAGE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'C_SALESSTAGE_ID', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_SALESSTAGE."C_SALESSTAGE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_SERVICELEVEL](../target/silver/tables/adempiere__c_servicelevel.md)

```yaml
relation: silver_ADEMPIERE.C_SERVICELEVEL
source: ADEMPIERE.C_SERVICELEVEL
grain: ['C_SERVICELEVEL_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_SERVICELEVEL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_PRODUCT_ID', 'SERVICELEVELPROVIDED', 'SERVICELEVELINVOICED', 'C_REVENUERECOGNITION_PLAN_ID']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_REVENUERECOGNITION_PLAN."C_REVENUERECOGNITION_PLAN_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_SERVICELEVELLINE](../target/silver/tables/adempiere__c_servicelevelline.md)

```yaml
relation: silver_ADEMPIERE.C_SERVICELEVELLINE
source: ADEMPIERE.C_SERVICELEVELLINE
grain: ['C_SERVICELEVELLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_SERVICELEVELLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_SERVICELEVEL_ID', 'SERVICELEVELPROVIDED', 'SERVICEDATE']
references: ['relationships → ADEMPIERE__C_SERVICELEVEL."C_SERVICELEVEL_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_SUBACCT](../target/silver/tables/adempiere__c_subacct.md)

```yaml
relation: silver_ADEMPIERE.C_SUBACCT
source: ADEMPIERE.C_SUBACCT
grain: ['C_SUBACCT_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_SUBACCT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'C_ELEMENTVALUE_ID']
references: ['relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_SUBSCRIPTION](../target/silver/tables/adempiere__c_subscription.md)

```yaml
relation: silver_ADEMPIERE.C_SUBSCRIPTION
source: ADEMPIERE.C_SUBSCRIPTION
grain: ['C_SUBSCRIPTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_SUBSCRIPTION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_BPARTNER_ID', 'M_PRODUCT_ID', 'C_SUBSCRIPTIONTYPE_ID', 'STARTDATE', 'PAIDUNTILDATE', 'ISDUE', 'RENEWALDATE']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_SUBSCRIPTIONTYPE."C_SUBSCRIPTIONTYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_SUBSCRIPTIONTYPE](../target/silver/tables/adempiere__c_subscriptiontype.md)

```yaml
relation: silver_ADEMPIERE.C_SUBSCRIPTIONTYPE
source: ADEMPIERE.C_SUBSCRIPTIONTYPE
grain: ['C_SUBSCRIPTIONTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_SUBSCRIPTIONTYPE_ID', 'AD_CLIENT_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'FREQUENCYTYPE', 'FREQUENCY']
accepted_values: ["FREQUENCYTYPE ∈ ['D', 'H', 'M']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_SUBSCRIPTION_DELIVERY](../target/silver/tables/adempiere__c_subscription_delivery.md)

```yaml
relation: silver_ADEMPIERE.C_SUBSCRIPTION_DELIVERY
source: ADEMPIERE.C_SUBSCRIPTION_DELIVERY
grain: ['C_SUBSCRIPTION_DELIVERY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_SUBSCRIPTION_DELIVERY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_SUBSCRIPTION_ID']
references: ['relationships → ADEMPIERE__C_SUBSCRIPTION."C_SUBSCRIPTION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TASK](../target/silver/tables/adempiere__c_task.md)

```yaml
relation: silver_ADEMPIERE.C_TASK
source: ADEMPIERE.C_TASK
grain: ['C_TASK_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_TASK_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'SEQNO', 'NAME', 'C_PHASE_ID', 'STANDARDQTY']
references: ['relationships → ADEMPIERE__C_PHASE."C_PHASE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAX](../target/silver/tables/adempiere__c_tax.md)

```yaml
relation: silver_ADEMPIERE.C_TAX
source: ADEMPIERE.C_TAX
grain: ['C_TAX_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_TAX_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'NAME', 'UPDATEDBY', 'ISDOCUMENTLEVEL', 'VALIDFROM', 'ISSUMMARY', 'REQUIRESTAXCERTIFICATE', 'RATE', 'C_TAXCATEGORY_ID', 'ISDEFAULT', 'ISTAXEXEMPT', 'SOPOTYPE', 'ISSALESTAX']
references: ['relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"', 'relationships → ADEMPIERE__C_REGION."C_REGION_ID"', 'relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"', 'relationships → ADEMPIERE__C_REGION."C_REGION_ID"', 'relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID"', 'relationships → ADEMPIERE__AD_RULE."AD_RULE_ID"', 'relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID"', 'relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID"', 'relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID"']
accepted_values: ["SOPOTYPE ∈ ['B', 'P', 'S']", "TAXPOSTINGINDICATOR ∈ ['0', '1']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXBASE](../target/silver/tables/adempiere__c_taxbase.md)

```yaml
relation: silver_ADEMPIERE.C_TAXBASE
source: ADEMPIERE.C_TAXBASE
grain: ['C_TAXBASE_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'C_TAXBASE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID', 'VALUE']
accepted_values: ["BASE ∈ ['C', 'P', 'Q', 'W']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXCATEGORY](../target/silver/tables/adempiere__c_taxcategory.md)

```yaml
relation: silver_ADEMPIERE.C_TAXCATEGORY
source: ADEMPIERE.C_TAXCATEGORY
grain: ['C_TAXCATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_TAXCATEGORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISDEFAULT']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXCATEGORY_TRL](../target/silver/tables/adempiere__c_taxcategory_trl.md)

```yaml
relation: silver_ADEMPIERE.C_TAXCATEGORY_TRL
source: ADEMPIERE.C_TAXCATEGORY_TRL
grain: ['C_TAXCATEGORY_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['C_TAXCATEGORY_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXDECLARATION](../target/silver/tables/adempiere__c_taxdeclaration.md)

```yaml
relation: silver_ADEMPIERE.C_TAXDECLARATION
source: ADEMPIERE.C_TAXDECLARATION
grain: ['C_TAXDECLARATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_TAXDECLARATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'DATETRX', 'DATEFROM', 'DATETO', 'PROCESSED']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXDECLARATIONACCT](../target/silver/tables/adempiere__c_taxdeclarationacct.md)

```yaml
relation: silver_ADEMPIERE.C_TAXDECLARATIONACCT
source: ADEMPIERE.C_TAXDECLARATIONACCT
grain: ['C_TAXDECLARATIONACCT_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_TAXDECLARATIONACCT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_TAXDECLARATION_ID', 'FACT_ACCT_ID', 'C_ACCTSCHEMA_ID']
references: ['relationships → ADEMPIERE__C_TAXDECLARATION."C_TAXDECLARATION_ID"', 'relationships → ADEMPIERE__FACT_ACCT."FACT_ACCT_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXDECLARATIONLINE](../target/silver/tables/adempiere__c_taxdeclarationline.md)

```yaml
relation: silver_ADEMPIERE.C_TAXDECLARATIONLINE
source: ADEMPIERE.C_TAXDECLARATIONLINE
grain: ['C_TAXDECLARATIONLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_TAXDECLARATIONLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'LINE', 'ISMANUAL', 'C_TAXDECLARATION_ID', 'C_BPARTNER_ID', 'C_TAX_ID', 'C_CURRENCY_ID', 'TAXBASEAMT', 'TAXAMT', 'DATEACCT']
references: ['relationships → ADEMPIERE__C_TAXDECLARATION."C_TAXDECLARATION_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__C_ALLOCATIONLINE."C_ALLOCATIONLINE_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXDEFINITION](../target/silver/tables/adempiere__c_taxdefinition.md)

```yaml
relation: silver_ADEMPIERE.C_TAXDEFINITION
source: ADEMPIERE.C_TAXDEFINITION
grain: ['C_TAXDEFINITION_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'C_TAXDEFINITION_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID', 'VALUE', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_TAXBASE."C_TAXBASE_ID"', 'relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID"', 'relationships → ADEMPIERE__C_TAXGROUP."C_TAXGROUP_ID"', 'relationships → ADEMPIERE__C_TAXTYPE."C_TAXTYPE_ID"', 'relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXGROUP](../target/silver/tables/adempiere__c_taxgroup.md)

```yaml
relation: silver_ADEMPIERE.C_TAXGROUP
source: ADEMPIERE.C_TAXGROUP
grain: ['C_TAXGROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'C_TAXGROUP_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID', 'VALUE']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXPOSTAL](../target/silver/tables/adempiere__c_taxpostal.md)

```yaml
relation: silver_ADEMPIERE.C_TAXPOSTAL
source: ADEMPIERE.C_TAXPOSTAL
grain: ['C_TAXPOSTAL_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_TAXPOSTAL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_TAX_ID', 'POSTAL']
references: ['relationships → ADEMPIERE__C_TAX."C_TAX_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXPROVIDER](../target/silver/tables/adempiere__c_taxprovider.md)

```yaml
relation: silver_ADEMPIERE.C_TAXPROVIDER
source: ADEMPIERE.C_TAXPROVIDER
grain: ['C_TAXPROVIDER_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_TAXPROVIDER_ID', 'C_TAXPROVIDERCFG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_TAXPROVIDERCFG."C_TAXPROVIDERCFG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXPROVIDERCFG](../target/silver/tables/adempiere__c_taxprovidercfg.md)

```yaml
relation: silver_ADEMPIERE.C_TAXPROVIDERCFG
source: ADEMPIERE.C_TAXPROVIDERCFG
grain: ['C_TAXPROVIDERCFG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_TAXPROVIDERCFG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAXTYPE](../target/silver/tables/adempiere__c_taxtype.md)

```yaml
relation: silver_ADEMPIERE.C_TAXTYPE
source: ADEMPIERE.C_TAXTYPE
grain: ['C_TAXTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'C_TAXTYPE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID', 'VALUE']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAX_ACCT](../target/silver/tables/adempiere__c_tax_acct.md)

```yaml
relation: silver_ADEMPIERE.C_TAX_ACCT
source: ADEMPIERE.C_TAX_ACCT
grain: ['C_TAX_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (full)
not_null: ['C_TAX_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'T_DUE_ACCT', 'T_CREDIT_ACCT', 'T_EXPENSE_ACCT']
references: ['relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_TAX_TRL](../target/silver/tables/adempiere__c_tax_trl.md)

```yaml
relation: silver_ADEMPIERE.C_TAX_TRL
source: ADEMPIERE.C_TAX_TRL
grain: ['C_TAX_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['C_TAX_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'NAME']
references: ['relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_UOM](../target/silver/tables/adempiere__c_uom.md)

```yaml
relation: silver_ADEMPIERE.C_UOM
source: ADEMPIERE.C_UOM
grain: ['C_UOM_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_UOM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'UPDATED', 'CREATEDBY', 'UPDATEDBY', 'X12DE355', 'NAME', 'STDPRECISION', 'COSTINGPRECISION', 'ISDEFAULT']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
accepted_values: ["UOMTYPE ∈ ['AN', 'AR', 'CU', 'DE', 'DS', 'DV', 'EN', 'FO', 'FR', 'KI', 'LE', 'OT', 'PO', 'PR', 'TE', 'TM', 'TO', 'VD', 'VE', 'VL', 'WE']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_UOM_CONVERSION](../target/silver/tables/adempiere__c_uom_conversion.md)

```yaml
relation: silver_ADEMPIERE.C_UOM_CONVERSION
source: ADEMPIERE.C_UOM_CONVERSION
grain: ['C_UOM_CONVERSION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_UOM_CONVERSION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_UOM_ID', 'C_UOM_TO_ID', 'MULTIPLYRATE', 'DIVIDERATE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_UOM_TRL](../target/silver/tables/adempiere__c_uom_trl.md)

```yaml
relation: silver_ADEMPIERE.C_UOM_TRL
source: ADEMPIERE.C_UOM_TRL
grain: ['C_UOM_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['C_UOM_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_USERREMUNERATION](../target/silver/tables/adempiere__c_userremuneration.md)

```yaml
relation: silver_ADEMPIERE.C_USERREMUNERATION
source: ADEMPIERE.C_USERREMUNERATION
grain: ['C_USERREMUNERATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_USERREMUNERATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USER_ID', 'C_REMUNERATION_ID', 'VALIDFROM', 'GROSSRAMT', 'GROSSRCOST', 'OVERTIMEAMT', 'OVERTIMECOST']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_REMUNERATION."C_REMUNERATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_VALIDCOMBINATION](../target/silver/tables/adempiere__c_validcombination.md)

```yaml
relation: silver_ADEMPIERE.C_VALIDCOMBINATION
source: ADEMPIERE.C_VALIDCOMBINATION
grain: ['C_VALIDCOMBINATION_ID']
refresh: 0 * * * * (full)
not_null: ['C_VALIDCOMBINATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISFULLYQUALIFIED', 'C_ACCTSCHEMA_ID', 'ACCOUNT_ID']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_WITHHOLDING](../target/silver/tables/adempiere__c_withholding.md)

```yaml
relation: silver_ADEMPIERE.C_WITHHOLDING
source: ADEMPIERE.C_WITHHOLDING
grain: ['C_WITHHOLDING_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_WITHHOLDING_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_PAYMENTTERM_ID', 'ISTAXWITHHOLDING', 'ISTAXPRORATED', 'ISPAIDTO3PARTY', 'ISPERCENTWITHHOLDING']
references: ['relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_WITHHOLDING_ACCT](../target/silver/tables/adempiere__c_withholding_acct.md)

```yaml
relation: silver_ADEMPIERE.C_WITHHOLDING_ACCT
source: ADEMPIERE.C_WITHHOLDING_ACCT
grain: ['C_WITHHOLDING_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_WITHHOLDING_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'WITHHOLDING_ACCT']
references: ['relationships → ADEMPIERE__C_WITHHOLDING."C_WITHHOLDING_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__C_YEAR](../target/silver/tables/adempiere__c_year.md)

```yaml
relation: silver_ADEMPIERE.C_YEAR
source: ADEMPIERE.C_YEAR
grain: ['C_YEAR_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_YEAR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'FISCALYEAR', 'C_CALENDAR_ID']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__DBREPLICASYNCVERIFIER](../target/silver/tables/adempiere__dbreplicasyncverifier.md)

```yaml
relation: silver_ADEMPIERE.DBREPLICASYNCVERIFIER
source: ADEMPIERE.DBREPLICASYNCVERIFIER
grain: every source row
refresh: 0 * * * * (full)
not_null: []
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__DD_NETWORKDISTRIBUTION](../target/silver/tables/adempiere__dd_networkdistribution.md)

```yaml
relation: silver_ADEMPIERE.DD_NETWORKDISTRIBUTION
source: ADEMPIERE.DD_NETWORKDISTRIBUTION
grain: ['DD_NETWORKDISTRIBUTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DD_NETWORKDISTRIBUTION_ID', 'AD_CLIENT_ID', 'ISACTIVE', 'VALUE', 'NAME']
references: ['relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__DD_NETWORKDISTRIBUTIONLINE](../target/silver/tables/adempiere__dd_networkdistributionline.md)

```yaml
relation: silver_ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE
source: ADEMPIERE.DD_NETWORKDISTRIBUTIONLINE
grain: ['DD_NETWORKDISTRIBUTIONLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'DD_NETWORKDISTRIBUTIONLINE_ID', 'ISACTIVE', 'M_SHIPPER_ID', 'M_WAREHOUSESOURCE_ID', 'UPDATED', 'UPDATEDBY', 'DD_NETWORKDISTRIBUTION_ID', 'M_WAREHOUSE_ID']
references: ['relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__DD_NETWORKDISTRIBUTION."DD_NETWORKDISTRIBUTION_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__DD_ORDER](../target/silver/tables/adempiere__dd_order.md)

```yaml
relation: silver_ADEMPIERE.DD_ORDER
source: ADEMPIERE.DD_ORDER
grain: ['DD_ORDER_ID']
refresh: 0 * * * * (incremental)
not_null: ['DOCUMENTNO', 'AD_ORG_ID', 'C_BPARTNER_ID', 'C_BPARTNER_LOCATION_ID', 'C_DOCTYPE_ID', 'CREATED', 'CREATEDBY', 'DD_ORDER_ID', 'DATEORDERED', 'DATEPROMISED', 'DELIVERYRULE', 'DELIVERYVIARULE', 'DOCACTION', 'DOCSTATUS', 'FREIGHTCOSTRULE', 'ISACTIVE', 'ISAPPROVED', 'ISINDISPUTE', 'ISINTRANSIT', 'ISPRINTED', 'ISSOTRX', 'M_WAREHOUSE_ID', 'POSTED', 'PRIORITYRULE', 'PROCESSED', 'SENDEMAIL', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"']
accepted_values: ["DELIVERYRULE ∈ ['A', 'F', 'L', 'M', 'O', 'R']", "DELIVERYVIARULE ∈ ['D', 'P', 'S']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "FREIGHTCOSTRULE ∈ ['C', 'F', 'I', 'L', 'U']", "PRIORITYRULE ∈ ['1', '3', '5', '7', '9']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__DD_ORDERLINE](../target/silver/tables/adempiere__dd_orderline.md)

```yaml
relation: silver_ADEMPIERE.DD_ORDERLINE
source: ADEMPIERE.DD_ORDERLINE
grain: ['DD_ORDERLINE_ID']
refresh: 0 * * * * (full)
not_null: ['LINE', 'QTYORDERED', 'DD_ORDER_ID', 'C_UOM_ID', 'CREATED', 'CREATEDBY', 'DD_ORDERLINE_ID', 'ISACTIVE', 'ISDESCRIPTION', 'ISINVOICED', 'M_LOCATORTO_ID', 'M_LOCATOR_ID', 'PROCESSED', 'QTYENTERED', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__EXP_FORMAT](../target/silver/tables/adempiere__exp_format.md)

```yaml
relation: silver_ADEMPIERE.EXP_FORMAT
source: ADEMPIERE.EXP_FORMAT
grain: ['EXP_FORMAT_ID']
refresh: 0 * * * * (incremental)
not_null: ['EXP_FORMAT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'AD_TABLE_ID', 'VERSION']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__EXP_FORMATLINE](../target/silver/tables/adempiere__exp_formatline.md)

```yaml
relation: silver_ADEMPIERE.EXP_FORMATLINE
source: ADEMPIERE.EXP_FORMATLINE
grain: ['EXP_FORMATLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['EXP_FORMATLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'TYPE']
references: ['relationships → ADEMPIERE__EXP_FORMAT."EXP_FORMAT_ID"', 'relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__EXP_FORMAT."EXP_FORMAT_ID"']
accepted_values: ["TYPE ∈ ['A', 'E', 'M', 'R']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__EXP_PROCESSOR](../target/silver/tables/adempiere__exp_processor.md)

```yaml
relation: silver_ADEMPIERE.EXP_PROCESSOR
source: ADEMPIERE.EXP_PROCESSOR
grain: ['EXP_PROCESSOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['EXP_PROCESSOR_ID', 'EXP_PROCESSOR_TYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME']
references: ['relationships → ADEMPIERE__EXP_PROCESSOR_TYPE."EXP_PROCESSOR_TYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__EXP_PROCESSORPARAMETER](../target/silver/tables/adempiere__exp_processorparameter.md)

```yaml
relation: silver_ADEMPIERE.EXP_PROCESSORPARAMETER
source: ADEMPIERE.EXP_PROCESSORPARAMETER
grain: ['EXP_PROCESSORPARAMETER_ID']
refresh: 0 * * * * (incremental)
not_null: ['EXP_PROCESSORPARAMETER_ID', 'EXP_PROCESSOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME']
references: ['relationships → ADEMPIERE__EXP_PROCESSOR."EXP_PROCESSOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__EXP_PROCESSOR_TYPE](../target/silver/tables/adempiere__exp_processor_type.md)

```yaml
relation: silver_ADEMPIERE.EXP_PROCESSOR_TYPE
source: ADEMPIERE.EXP_PROCESSOR_TYPE
grain: ['EXP_PROCESSOR_TYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['EXP_PROCESSOR_TYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'JAVACLASS']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__FACT_ACCT](../target/silver/tables/adempiere__fact_acct.md)

```yaml
relation: silver_ADEMPIERE.FACT_ACCT
source: ADEMPIERE.FACT_ACCT
grain: ['FACT_ACCT_ID']
refresh: 0 * * * * (full)
not_null: ['FACT_ACCT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_ACCTSCHEMA_ID', 'ACCOUNT_ID', 'DATETRX', 'DATEACCT', 'AD_TABLE_ID', 'RECORD_ID', 'POSTINGTYPE', 'C_CURRENCY_ID', 'AMTSOURCEDR', 'AMTSOURCECR', 'AMTACCTDR', 'AMTACCTCR']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID"', 'relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID"', 'relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID"', 'relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID"', 'relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID"']
accepted_values: ["POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__FACT_ACCT_SUMMARY](../target/silver/tables/adempiere__fact_acct_summary.md)

```yaml
relation: silver_ADEMPIERE.FACT_ACCT_SUMMARY
source: ADEMPIERE.FACT_ACCT_SUMMARY
grain: every source row
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'ACCOUNT_ID', 'AMTACCTCR', 'AMTACCTDR', 'C_ACCTSCHEMA_ID', 'C_PERIOD_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'PA_REPORTCUBE_ID', 'POSTINGTYPE', 'QTY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID"', 'relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"', 'relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID"', 'relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__PA_REPORTCUBE."PA_REPORTCUBE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__FACT_RECONCILIATION](../target/silver/tables/adempiere__fact_reconciliation.md)

```yaml
relation: silver_ADEMPIERE.FACT_RECONCILIATION
source: ADEMPIERE.FACT_RECONCILIATION
grain: ['FACT_RECONCILIATION_ID']
refresh: 0 * * * * (full)
not_null: ['UPDATEDBY', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'FACT_ACCT_ID', 'FACT_RECONCILIATION_ID']
references: ['relationships → ADEMPIERE__FACT_ACCT."FACT_ACCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_BUDGET](../target/silver/tables/adempiere__gl_budget.md)

```yaml
relation: silver_ADEMPIERE.GL_BUDGET
source: ADEMPIERE.GL_BUDGET
grain: ['GL_BUDGET_ID']
refresh: 0 * * * * (incremental)
not_null: ['GL_BUDGET_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISPRIMARY']
accepted_values: ["BUDGETSTATUS ∈ ['A', 'D']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_BUDGETCONTROL](../target/silver/tables/adempiere__gl_budgetcontrol.md)

```yaml
relation: silver_ADEMPIERE.GL_BUDGETCONTROL
source: ADEMPIERE.GL_BUDGETCONTROL
grain: ['GL_BUDGETCONTROL_ID']
refresh: 0 * * * * (incremental)
not_null: ['GL_BUDGETCONTROL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_ACCTSCHEMA_ID', 'GL_BUDGET_ID', 'COMMITMENTTYPE', 'ISBEFOREAPPROVAL', 'BUDGETCONTROLSCOPE']
references: ['relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID"']
accepted_values: ["COMMITMENTTYPE ∈ ['A', 'B', 'C', 'N', 'O', 'S']", "BUDGETCONTROLSCOPE ∈ ['P', 'T', 'Y']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_CATEGORY](../target/silver/tables/adempiere__gl_category.md)

```yaml
relation: silver_ADEMPIERE.GL_CATEGORY
source: ADEMPIERE.GL_CATEGORY
grain: ['GL_CATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['GL_CATEGORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'CATEGORYTYPE', 'ISDEFAULT', 'VALUE']
accepted_values: ["CATEGORYTYPE ∈ ['D', 'I', 'M', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_CATEGORY_TRL](../target/silver/tables/adempiere__gl_category_trl.md)

```yaml
relation: silver_ADEMPIERE.GL_CATEGORY_TRL
source: ADEMPIERE.GL_CATEGORY_TRL
grain: ['AD_LANGUAGE', 'GL_CATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'GL_CATEGORY_ID', 'ISACTIVE', 'ISTRANSLATED', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_DISTRIBUTION](../target/silver/tables/adempiere__gl_distribution.md)

```yaml
relation: silver_ADEMPIERE.GL_DISTRIBUTION
source: ADEMPIERE.GL_DISTRIBUTION
grain: ['GL_DISTRIBUTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['GL_DISTRIBUTION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_ACCTSCHEMA_ID', 'ANYORG', 'ANYACCT', 'ANYPRODUCT', 'ANYBPARTNER', 'ANYPROJECT', 'ANYCAMPAIGN', 'ANYACTIVITY', 'ANYSALESREGION', 'ANYORGTRX', 'ANYLOCTO', 'ANYLOCFROM', 'ANYUSER1', 'ANYUSER2', 'PERCENTTOTAL', 'ISVALID', 'ISCREATEREVERSAL', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"']
accepted_values: ["POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_DISTRIBUTIONLINE](../target/silver/tables/adempiere__gl_distributionline.md)

```yaml
relation: silver_ADEMPIERE.GL_DISTRIBUTIONLINE
source: ADEMPIERE.GL_DISTRIBUTIONLINE
grain: ['GL_DISTRIBUTIONLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['GL_DISTRIBUTIONLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'GL_DISTRIBUTION_ID', 'LINE', 'PERCENT', 'OVERWRITEORG', 'OVERWRITEACCT', 'OVERWRITEPRODUCT', 'OVERWRITEBPARTNER', 'OVERWRITEPROJECT', 'OVERWRITECAMPAIGN', 'OVERWRITEACTIVITY', 'OVERWRITESALESREGION', 'OVERWRITEORGTRX', 'OVERWRITELOCTO', 'OVERWRITELOCFROM', 'OVERWRITEUSER1', 'OVERWRITEUSER2']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__GL_DISTRIBUTION."GL_DISTRIBUTION_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_FUND](../target/silver/tables/adempiere__gl_fund.md)

```yaml
relation: silver_ADEMPIERE.GL_FUND
source: ADEMPIERE.GL_FUND
grain: ['GL_FUND_ID']
refresh: 0 * * * * (incremental)
not_null: ['GL_FUND_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_ACCTSCHEMA_ID', 'AMT']
references: ['relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_FUNDRESTRICTION](../target/silver/tables/adempiere__gl_fundrestriction.md)

```yaml
relation: silver_ADEMPIERE.GL_FUNDRESTRICTION
source: ADEMPIERE.GL_FUNDRESTRICTION
grain: ['GL_FUNDRESTRICTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['GL_FUNDRESTRICTION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'GL_FUND_ID', 'C_ELEMENTVALUE_ID']
references: ['relationships → ADEMPIERE__GL_FUND."GL_FUND_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_JOURNAL](../target/silver/tables/adempiere__gl_journal.md)

```yaml
relation: silver_ADEMPIERE.GL_JOURNAL
source: ADEMPIERE.GL_JOURNAL
grain: ['GL_JOURNAL_ID']
refresh: 0 * * * * (full)
not_null: ['GL_JOURNAL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_ACCTSCHEMA_ID', 'C_DOCTYPE_ID', 'DOCUMENTNO', 'DOCSTATUS', 'DOCACTION', 'ISAPPROVED', 'ISPRINTED', 'DESCRIPTION', 'POSTINGTYPE', 'GL_CATEGORY_ID', 'DATEDOC', 'DATEACCT', 'C_PERIOD_ID', 'CURRENCYRATE', 'TOTALDR', 'TOTALCR', 'POSTED', 'C_CONVERSIONTYPE_ID']
references: ['relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID"', 'relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID"', 'relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID"', 'relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID"']
accepted_values: ["DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_JOURNALBATCH](../target/silver/tables/adempiere__gl_journalbatch.md)

```yaml
relation: silver_ADEMPIERE.GL_JOURNALBATCH
source: ADEMPIERE.GL_JOURNALBATCH
grain: ['GL_JOURNALBATCH_ID']
refresh: 0 * * * * (full)
not_null: ['GL_JOURNALBATCH_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'DESCRIPTION', 'POSTINGTYPE', 'TOTALDR', 'TOTALCR', 'PROCESSING', 'PROCESSED', 'C_DOCTYPE_ID', 'DOCSTATUS', 'DOCACTION']
references: ['relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID"']
accepted_values: ["POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_JOURNALGENERATOR](../target/silver/tables/adempiere__gl_journalgenerator.md)

```yaml
relation: silver_ADEMPIERE.GL_JOURNALGENERATOR
source: ADEMPIERE.GL_JOURNALGENERATOR
grain: ['GL_JOURNALGENERATOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['GL_JOURNALGENERATOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"']
accepted_values: ["POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_JOURNALGENERATORLINE](../target/silver/tables/adempiere__gl_journalgeneratorline.md)

```yaml
relation: silver_ADEMPIERE.GL_JOURNALGENERATORLINE
source: ADEMPIERE.GL_JOURNALGENERATORLINE
grain: ['GL_JOURNALGENERATORLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['GL_JOURNALGENERATORLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'GL_JOURNALGENERATOR_ID', 'UPDATED', 'UPDATEDBY', 'SEQNO', 'ISCOPYALLDIMENSIONS', 'ISSAMEPRODUCT']
references: ['relationships → ADEMPIERE__GL_JOURNALGENERATOR."GL_JOURNALGENERATOR_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"']
accepted_values: ["BPDIMENSIONTYPE ∈ ['C', 'F', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_JOURNALGENERATORSOURCE](../target/silver/tables/adempiere__gl_journalgeneratorsource.md)

```yaml
relation: silver_ADEMPIERE.GL_JOURNALGENERATORSOURCE
source: ADEMPIERE.GL_JOURNALGENERATORSOURCE
grain: ['GL_JOURNALGENERATORSOURCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['GL_JOURNALGENERATORSOURCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'GL_JOURNALGENERATORLINE_ID', 'C_ELEMENTVALUE_ID', 'AMTMULTIPLIER']
references: ['relationships → ADEMPIERE__GL_JOURNALGENERATORLINE."GL_JOURNALGENERATORLINE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__GL_JOURNALLINE](../target/silver/tables/adempiere__gl_journalline.md)

```yaml
relation: silver_ADEMPIERE.GL_JOURNALLINE
source: ADEMPIERE.GL_JOURNALLINE
grain: ['GL_JOURNALLINE_ID']
refresh: 0 * * * * (full)
not_null: ['GL_JOURNALLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'GL_JOURNAL_ID', 'LINE', 'ISGENERATED', 'AMTSOURCEDR', 'AMTSOURCECR', 'C_CURRENCY_ID', 'CURRENCYRATE', 'DATEACCT', 'AMTACCTDR', 'AMTACCTCR', 'C_CONVERSIONTYPE_ID', 'PROCESSED']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID"', 'relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"', 'relationships → ADEMPIERE__C_SUBACCT."C_SUBACCT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_ATTRIBUTE](../target/silver/tables/adempiere__hr_attribute.md)

```yaml
relation: silver_ADEMPIERE.HR_ATTRIBUTE
source: ADEMPIERE.HR_ATTRIBUTE
grain: ['HR_ATTRIBUTE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HR_ATTRIBUTE_ID', 'HR_CONCEPT_ID', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'VALIDFROM']
references: ['relationships → ADEMPIERE__AD_RULE."AD_RULE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID"', 'relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID"', 'relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID"', 'relationships → ADEMPIERE__HR_JOB."HR_JOB_ID"', 'relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID"']
accepted_values: ["COLUMNTYPE ∈ ['A', 'D', 'Q', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_CONCEPT](../target/silver/tables/adempiere__hr_concept.md)

```yaml
relation: silver_ADEMPIERE.HR_CONCEPT
source: ADEMPIERE.HR_CONCEPT
grain: ['HR_CONCEPT_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'HR_CONCEPT_ID', 'ISACTIVE', 'AD_CLIENT_ID', 'TYPE', 'UPDATED', 'UPDATEDBY', 'AD_ORG_ID', 'COLUMNTYPE', 'CREATED', 'CREATEDBY']
references: ['relationships → ADEMPIERE__HR_CONCEPT_CATEGORY."HR_CONCEPT_CATEGORY_ID"', 'relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID"', 'relationships → ADEMPIERE__HR_JOB."HR_JOB_ID"', 'relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"']
accepted_values: ["ACCOUNTSIGN ∈ ['C', 'D', 'N']", "TYPE ∈ ['C', 'E', 'I', 'R']", "COLUMNTYPE ∈ ['A', 'D', 'Q', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_CONCEPT_ACCT](../target/silver/tables/adempiere__hr_concept_acct.md)

```yaml
relation: silver_ADEMPIERE.HR_CONCEPT_ACCT
source: ADEMPIERE.HR_CONCEPT_ACCT
grain: ['HR_CONCEPT_ACCT_ID']
refresh: 0 * * * * (incremental)
not_null: ['CREATEDBY', 'HR_CONCEPT_ACCT_ID', 'HR_CONCEPT_ID', 'AD_CLIENT_ID', 'HR_REVENUE_ACCT', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'HR_EXPENSE_ACCT', 'AD_ORG_ID', 'C_ACCTSCHEMA_ID', 'CREATED']
references: ['relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_CONCEPT_CATEGORY](../target/silver/tables/adempiere__hr_concept_category.md)

```yaml
relation: silver_ADEMPIERE.HR_CONCEPT_CATEGORY
source: ADEMPIERE.HR_CONCEPT_CATEGORY
grain: ['HR_CONCEPT_CATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HR_CONCEPT_CATEGORY_ID', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID']
references: ['relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_CONTRACT](../target/silver/tables/adempiere__hr_contract.md)

```yaml
relation: silver_ADEMPIERE.HR_CONTRACT
source: ADEMPIERE.HR_CONTRACT
grain: ['HR_CONTRACT_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HR_CONTRACT_ID', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_DEPARTMENT](../target/silver/tables/adempiere__hr_department.md)

```yaml
relation: silver_ADEMPIERE.HR_DEPARTMENT
source: ADEMPIERE.HR_DEPARTMENT
grain: ['HR_DEPARTMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HR_DEPARTMENT_ID', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID']
references: ['relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_EMPLOYEE](../target/silver/tables/adempiere__hr_employee.md)

```yaml
relation: silver_ADEMPIERE.HR_EMPLOYEE
source: ADEMPIERE.HR_EMPLOYEE
grain: ['HR_EMPLOYEE_ID']
refresh: 0 * * * * (incremental)
not_null: ['C_BPARTNER_ID', 'CREATED', 'CREATEDBY', 'HR_DEPARTMENT_ID', 'HR_EMPLOYEE_ID', 'HR_JOB_ID', 'ISACTIVE', 'STARTDATE', 'UPDATED', 'AD_CLIENT_ID', 'UPDATEDBY', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID"', 'relationships → ADEMPIERE__HR_JOB."HR_JOB_ID"', 'relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_JOB](../target/silver/tables/adempiere__hr_job.md)

```yaml
relation: silver_ADEMPIERE.HR_JOB
source: ADEMPIERE.HR_JOB
grain: ['HR_JOB_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HR_JOB_ID', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID']
references: ['relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID"', 'relationships → ADEMPIERE__HR_JOB."HR_JOB_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_LIST](../target/silver/tables/adempiere__hr_list.md)

```yaml
relation: silver_ADEMPIERE.HR_LIST
source: ADEMPIERE.HR_LIST
grain: ['HR_LIST_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HR_LIST_ID', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID']
references: ['relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID"', 'relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID"', 'relationships → ADEMPIERE__HR_LISTTYPE."HR_LISTTYPE_ID"', 'relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_LISTLINE](../target/silver/tables/adempiere__hr_listline.md)

```yaml
relation: silver_ADEMPIERE.HR_LISTLINE
source: ADEMPIERE.HR_LISTLINE
grain: ['HR_LISTLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HR_LISTLINE_ID', 'ISACTIVE', 'MAXVALUE', 'MINVALUE', 'UPDATED', 'AD_CLIENT_ID', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__HR_LISTVERSION."HR_LISTVERSION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_LISTTYPE](../target/silver/tables/adempiere__hr_listtype.md)

```yaml
relation: silver_ADEMPIERE.HR_LISTTYPE
source: ADEMPIERE.HR_LISTTYPE
grain: ['HR_LISTTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HR_LISTTYPE_ID', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_LISTVERSION](../target/silver/tables/adempiere__hr_listversion.md)

```yaml
relation: silver_ADEMPIERE.HR_LISTVERSION
source: ADEMPIERE.HR_LISTVERSION
grain: ['HR_LISTVERSION_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HR_LISTVERSION_ID', 'HR_LIST_ID', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'VALIDFROM', 'AD_CLIENT_ID', 'VALIDTO']
references: ['relationships → ADEMPIERE__HR_LIST."HR_LIST_ID"', 'relationships → ADEMPIERE__HR_LIST."HR_LIST_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_MOVEMENT](../target/silver/tables/adempiere__hr_movement.md)

```yaml
relation: silver_ADEMPIERE.HR_MOVEMENT
source: ADEMPIERE.HR_MOVEMENT
grain: ['HR_MOVEMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['HR_CONCEPT_ID', 'CREATED', 'CREATEDBY', 'HR_MOVEMENT_ID', 'ISACTIVE', 'PROCESSED', 'UPDATED', 'UPDATEDBY', 'VALIDFROM', 'AD_CLIENT_ID', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__HR_CONCEPT_CATEGORY."HR_CONCEPT_CATEGORY_ID"', 'relationships → ADEMPIERE__HR_PROCESS."HR_PROCESS_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID"', 'relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID"', 'relationships → ADEMPIERE__HR_JOB."HR_JOB_ID"', 'relationships → ADEMPIERE__AD_RULE."AD_RULE_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID"', 'relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID"', 'relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID"', 'relationships → ADEMPIERE__C_BP_BANKACCOUNT."C_BP_BANKACCOUNT_ID"']
accepted_values: ["COLUMNTYPE ∈ ['A', 'D', 'Q', 'T']", "ACCOUNTSIGN ∈ ['C', 'D', 'N']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_PAYROLL](../target/silver/tables/adempiere__hr_payroll.md)

```yaml
relation: silver_ADEMPIERE.HR_PAYROLL
source: ADEMPIERE.HR_PAYROLL
grain: ['HR_PAYROLL_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'CREATED', 'CREATEDBY', 'HR_CONTRACT_ID', 'AD_CLIENT_ID', 'ISACTIVE', 'PAYMENTRULE', 'UPDATED', 'UPDATEDBY', 'HR_PAYROLL_ID', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__HR_CONTRACT."HR_CONTRACT_ID"']
accepted_values: ["PAYMENTRULE ∈ ['A', 'C', 'D', 'K', 'T', 'X']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_PAYROLLCONCEPT](../target/silver/tables/adempiere__hr_payrollconcept.md)

```yaml
relation: silver_ADEMPIERE.HR_PAYROLLCONCEPT
source: ADEMPIERE.HR_PAYROLLCONCEPT
grain: ['HR_PAYROLLCONCEPT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HR_CONCEPT_ID', 'HR_PAYROLLCONCEPT_ID', 'HR_PAYROLL_ID', 'ISACTIVE', 'ISPRINTED', 'UPDATED', 'AD_CLIENT_ID', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_RULE."AD_RULE_ID"', 'relationships → ADEMPIERE__HR_CONCEPT."HR_CONCEPT_ID"', 'relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_PERIOD](../target/silver/tables/adempiere__hr_period.md)

```yaml
relation: silver_ADEMPIERE.HR_PERIOD
source: ADEMPIERE.HR_PERIOD
grain: ['HR_PERIOD_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'C_PERIOD_ID', 'C_YEAR_ID', 'CREATED', 'CREATEDBY', 'DATEACCT', 'HR_PAYROLL_ID', 'HR_PERIOD_ID', 'ISACTIVE', 'PERIODNO', 'STARTDATE', 'UPDATED', 'AD_CLIENT_ID', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__C_YEAR."C_YEAR_ID"', 'relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID"', 'relationships → ADEMPIERE__HR_YEAR."HR_YEAR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_PROCESS](../target/silver/tables/adempiere__hr_process.md)

```yaml
relation: silver_ADEMPIERE.HR_PROCESS
source: ADEMPIERE.HR_PROCESS
grain: ['HR_PROCESS_ID']
refresh: 0 * * * * (incremental)
not_null: ['HR_PROCESS_ID', 'NAME', 'C_DOCTYPETARGET_ID', 'CREATED', 'CREATEDBY', 'DATEACCT', 'DOCACTION', 'DOCSTATUS', 'HR_PAYROLL_ID', 'ISACTIVE', 'POSTED', 'PROCESSED', 'UPDATED', 'AD_CLIENT_ID', 'UPDATEDBY', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__HR_JOB."HR_JOB_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_PAYSELECTION."C_PAYSELECTION_ID"', 'relationships → ADEMPIERE__HR_EMPLOYEE."HR_EMPLOYEE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__HR_DEPARTMENT."HR_DEPARTMENT_ID"', 'relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID"', 'relationships → ADEMPIERE__HR_PERIOD."HR_PERIOD_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__HR_PROCESS."HR_PROCESS_ID"']
accepted_values: ["DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__HR_YEAR](../target/silver/tables/adempiere__hr_year.md)

```yaml
relation: silver_ADEMPIERE.HR_YEAR
source: ADEMPIERE.HR_YEAR
grain: ['HR_YEAR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_YEAR_ID', 'CREATED', 'CREATEDBY', 'HR_PAYROLL_ID', 'HR_YEAR_ID', 'ISACTIVE', 'NETDAYS', 'QTY', 'STARTDATE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_YEAR."C_YEAR_ID"', 'relationships → ADEMPIERE__HR_PAYROLL."HR_PAYROLL_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__IMP_PROCESSOR](../target/silver/tables/adempiere__imp_processor.md)

```yaml
relation: silver_ADEMPIERE.IMP_PROCESSOR
source: ADEMPIERE.IMP_PROCESSOR
grain: ['IMP_PROCESSOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['IMP_PROCESSOR_ID', 'IMP_PROCESSOR_TYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'FREQUENCYTYPE', 'FREQUENCY', 'KEEPLOGDAYS']
references: ['relationships → ADEMPIERE__IMP_PROCESSOR_TYPE."IMP_PROCESSOR_TYPE_ID"']
accepted_values: ["FREQUENCYTYPE ∈ ['D', 'H', 'M']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__IMP_PROCESSORPARAMETER](../target/silver/tables/adempiere__imp_processorparameter.md)

```yaml
relation: silver_ADEMPIERE.IMP_PROCESSORPARAMETER
source: ADEMPIERE.IMP_PROCESSORPARAMETER
grain: ['IMP_PROCESSORPARAMETER_ID']
refresh: 0 * * * * (incremental)
not_null: ['IMP_PROCESSORPARAMETER_ID', 'IMP_PROCESSOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME']
references: ['relationships → ADEMPIERE__IMP_PROCESSOR."IMP_PROCESSOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__IMP_PROCESSOR_TYPE](../target/silver/tables/adempiere__imp_processor_type.md)

```yaml
relation: silver_ADEMPIERE.IMP_PROCESSOR_TYPE
source: ADEMPIERE.IMP_PROCESSOR_TYPE
grain: ['IMP_PROCESSOR_TYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['IMP_PROCESSOR_TYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'JAVACLASS']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_CATEGORY](../target/silver/tables/adempiere__k_category.md)

```yaml
relation: silver_ADEMPIERE.K_CATEGORY
source: ADEMPIERE.K_CATEGORY
grain: ['K_CATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_CATEGORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_CATEGORYVALUE](../target/silver/tables/adempiere__k_categoryvalue.md)

```yaml
relation: silver_ADEMPIERE.K_CATEGORYVALUE
source: ADEMPIERE.K_CATEGORYVALUE
grain: ['K_CATEGORYVALUE_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_CATEGORYVALUE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'K_CATEGORY_ID']
references: ['relationships → ADEMPIERE__K_CATEGORY."K_CATEGORY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_COMMENT](../target/silver/tables/adempiere__k_comment.md)

```yaml
relation: silver_ADEMPIERE.K_COMMENT
source: ADEMPIERE.K_COMMENT
grain: ['K_COMMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_COMMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'K_ENTRY_ID', 'RATING', 'ISPUBLIC', 'TEXTMSG']
references: ['relationships → ADEMPIERE__K_ENTRY."K_ENTRY_ID"', 'relationships → ADEMPIERE__AD_SESSION."AD_SESSION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_ENTRY](../target/silver/tables/adempiere__k_entry.md)

```yaml
relation: silver_ADEMPIERE.K_ENTRY
source: ADEMPIERE.K_ENTRY
grain: ['K_ENTRY_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_ENTRY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'K_TOPIC_ID', 'RATING', 'ISPUBLIC', 'TEXTMSG']
references: ['relationships → ADEMPIERE__K_TOPIC."K_TOPIC_ID"', 'relationships → ADEMPIERE__K_SOURCE."K_SOURCE_ID"', 'relationships → ADEMPIERE__AD_SESSION."AD_SESSION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_ENTRYCATEGORY](../target/silver/tables/adempiere__k_entrycategory.md)

```yaml
relation: silver_ADEMPIERE.K_ENTRYCATEGORY
source: ADEMPIERE.K_ENTRYCATEGORY
grain: ['K_CATEGORY_ID', 'K_ENTRY_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_CATEGORY_ID', 'K_ENTRY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'K_CATEGORYVALUE_ID']
references: ['relationships → ADEMPIERE__K_CATEGORY."K_CATEGORY_ID"', 'relationships → ADEMPIERE__K_ENTRY."K_ENTRY_ID"', 'relationships → ADEMPIERE__K_CATEGORYVALUE."K_CATEGORYVALUE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_ENTRYRELATED](../target/silver/tables/adempiere__k_entryrelated.md)

```yaml
relation: silver_ADEMPIERE.K_ENTRYRELATED
source: ADEMPIERE.K_ENTRYRELATED
grain: ['K_ENTRY_ID', 'K_ENTRYRELATED_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_ENTRY_ID', 'K_ENTRYRELATED_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__K_ENTRY."K_ENTRY_ID"', 'relationships → ADEMPIERE__K_ENTRY."K_ENTRY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_INDEX](../target/silver/tables/adempiere__k_index.md)

```yaml
relation: silver_ADEMPIERE.K_INDEX
source: ADEMPIERE.K_INDEX
grain: ['K_INDEX_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_INDEX_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'KEYWORD', 'AD_TABLE_ID', 'RECORD_ID', 'SOURCEUPDATED']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID"', 'relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_INDEXSTOP](../target/silver/tables/adempiere__k_indexstop.md)

```yaml
relation: silver_ADEMPIERE.K_INDEXSTOP
source: ADEMPIERE.K_INDEXSTOP
grain: ['K_INDEXSTOP_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_INDEXSTOP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'KEYWORD', 'ISMANUAL']
references: ['relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID"', 'relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_SOURCE](../target/silver/tables/adempiere__k_source.md)

```yaml
relation: silver_ADEMPIERE.K_SOURCE
source: ADEMPIERE.K_SOURCE
grain: ['K_SOURCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_SOURCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_SYNONYM](../target/silver/tables/adempiere__k_synonym.md)

```yaml
relation: silver_ADEMPIERE.K_SYNONYM
source: ADEMPIERE.K_SYNONYM
grain: ['K_SYNONYM_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_SYNONYM_ID', 'AD_CLIENT_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'SYNONYMNAME', 'AD_LANGUAGE', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_TOPIC](../target/silver/tables/adempiere__k_topic.md)

```yaml
relation: silver_ADEMPIERE.K_TOPIC
source: ADEMPIERE.K_TOPIC
grain: ['K_TOPIC_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_TOPIC_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'K_TYPE_ID', 'ISPUBLIC', 'ISPUBLICWRITE']
references: ['relationships → ADEMPIERE__K_TYPE."K_TYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__K_TYPE](../target/silver/tables/adempiere__k_type.md)

```yaml
relation: silver_ADEMPIERE.K_TYPE
source: ADEMPIERE.K_TYPE
grain: ['K_TYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['K_TYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISPUBLIC', 'ISPUBLICWRITE']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__MFA_METHOD](../target/silver/tables/adempiere__mfa_method.md)

```yaml
relation: silver_ADEMPIERE.MFA_METHOD
source: ADEMPIERE.MFA_METHOD
grain: ['MFA_METHOD_ID']
refresh: 0 * * * * (incremental)
not_null: ['MFA_METHOD_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'METHOD']
references: ['relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__AD_ELEMENT."AD_ELEMENT_ID"']
accepted_values: ["METHOD ∈ ['EMail', 'TOTP']", "MFATYPE ∈ ['A', 'H', 'K', 'L']", "MFATIMEPROVIDER ∈ ['N', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__MFA_REGISTEREDDEVICE](../target/silver/tables/adempiere__mfa_registereddevice.md)

```yaml
relation: silver_ADEMPIERE.MFA_REGISTEREDDEVICE
source: ADEMPIERE.MFA_REGISTEREDDEVICE
grain: ['MFA_REGISTEREDDEVICE_ID']
refresh: 0 * * * * (incremental)
not_null: ['MFA_REGISTEREDDEVICE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'AD_USER_ID', 'MFADEVICEIDENTIFIER']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__MFA_REGISTRATION](../target/silver/tables/adempiere__mfa_registration.md)

```yaml
relation: silver_ADEMPIERE.MFA_REGISTRATION
source: ADEMPIERE.MFA_REGISTRATION
grain: ['MFA_REGISTRATION_ID']
refresh: 0 * * * * (full)
not_null: ['MFA_REGISTRATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'MFA_METHOD_ID', 'AD_USER_ID', 'ISVALID', 'ISUSERMFAPREFERRED']
references: ['relationships → ADEMPIERE__MFA_METHOD."MFA_METHOD_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__MFA_RULE](../target/silver/tables/adempiere__mfa_rule.md)

```yaml
relation: silver_ADEMPIERE.MFA_RULE
source: ADEMPIERE.MFA_RULE
grain: ['MFA_RULE_ID']
refresh: 0 * * * * (incremental)
not_null: ['MFA_RULE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'MFA_METHOD_ID']
references: ['relationships → ADEMPIERE__MFA_METHOD."MFA_METHOD_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_ATTRIBUTE](../target/silver/tables/adempiere__m_attribute.md)

```yaml
relation: silver_ADEMPIERE.M_ATTRIBUTE
source: ADEMPIERE.M_ATTRIBUTE
grain: ['M_ATTRIBUTE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_ATTRIBUTE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISMANDATORY', 'ISINSTANCEATTRIBUTE', 'ATTRIBUTEVALUETYPE']
references: ['relationships → ADEMPIERE__M_ATTRIBUTESEARCH."M_ATTRIBUTESEARCH_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID"']
accepted_values: ["ATTRIBUTEVALUETYPE ∈ ['C', 'D', 'L', 'N', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_ATTRIBUTEINSTANCE](../target/silver/tables/adempiere__m_attributeinstance.md)

```yaml
relation: silver_ADEMPIERE.M_ATTRIBUTEINSTANCE
source: ADEMPIERE.M_ATTRIBUTEINSTANCE
grain: ['M_ATTRIBUTESETINSTANCE_ID', 'M_ATTRIBUTE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_ATTRIBUTESETINSTANCE_ID', 'M_ATTRIBUTE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTEVALUE."M_ATTRIBUTEVALUE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_ATTRIBUTEINSTANCELINE](../target/silver/tables/adempiere__m_attributeinstanceline.md)

```yaml
relation: silver_ADEMPIERE.M_ATTRIBUTEINSTANCELINE
source: ADEMPIERE.M_ATTRIBUTEINSTANCELINE
grain: ['M_ATTRIBUTEINSTANCELINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'LINE', 'M_ATTRIBUTEINSTANCELINE_ID', 'M_ATTRIBUTEINSTANCELINE_UU', 'M_ATTRIBUTEINSTANCE_UU', 'M_ATTRIBUTEVALUE_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTEINSTANCE."M_ATTRIBUTEINSTANCE_UU"', 'relationships → ADEMPIERE__M_ATTRIBUTEVALUE."M_ATTRIBUTEVALUE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_ATTRIBUTESEARCH](../target/silver/tables/adempiere__m_attributesearch.md)

```yaml
relation: silver_ADEMPIERE.M_ATTRIBUTESEARCH
source: ADEMPIERE.M_ATTRIBUTESEARCH
grain: ['M_ATTRIBUTESEARCH_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_ATTRIBUTESEARCH_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_ATTRIBUTESET](../target/silver/tables/adempiere__m_attributeset.md)

```yaml
relation: silver_ADEMPIERE.M_ATTRIBUTESET
source: ADEMPIERE.M_ATTRIBUTESET
grain: ['M_ATTRIBUTESET_ID']
refresh: 0 * * * * (full)
not_null: ['M_ATTRIBUTESET_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISSERNO', 'ISLOT', 'ISGUARANTEEDATE', 'ISINSTANCEATTRIBUTE', 'MANDATORYTYPE', 'ISGUARANTEEDATEMANDATORY', 'ISLOTMANDATORY', 'ISSERNOMANDATORY']
references: ['relationships → ADEMPIERE__M_SERNOCTL."M_SERNOCTL_ID"', 'relationships → ADEMPIERE__M_LOTCTL."M_LOTCTL_ID"']
accepted_values: ["MANDATORYTYPE ∈ ['N', 'S', 'Y']", "M_ATTRIBUTESET_TYPE ∈ ['MMS', 'TA']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_ATTRIBUTESETEXCLUDE](../target/silver/tables/adempiere__m_attributesetexclude.md)

```yaml
relation: silver_ADEMPIERE.M_ATTRIBUTESETEXCLUDE
source: ADEMPIERE.M_ATTRIBUTESETEXCLUDE
grain: ['M_ATTRIBUTESETEXCLUDE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_ATTRIBUTESETEXCLUDE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_ATTRIBUTESET_ID', 'AD_TABLE_ID', 'ISSOTRX']
references: ['relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_ATTRIBUTESETINSTANCE](../target/silver/tables/adempiere__m_attributesetinstance.md)

```yaml
relation: silver_ADEMPIERE.M_ATTRIBUTESETINSTANCE
source: ADEMPIERE.M_ATTRIBUTESETINSTANCE
grain: ['M_ATTRIBUTESETINSTANCE_ID']
refresh: 0 * * * * (full)
not_null: ['M_ATTRIBUTESETINSTANCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID"', 'relationships → ADEMPIERE__M_LOT."M_LOT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_ATTRIBUTEUSE](../target/silver/tables/adempiere__m_attributeuse.md)

```yaml
relation: silver_ADEMPIERE.M_ATTRIBUTEUSE
source: ADEMPIERE.M_ATTRIBUTEUSE
grain: ['M_ATTRIBUTE_ID', 'M_ATTRIBUTESET_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_ATTRIBUTE_ID', 'M_ATTRIBUTESET_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'SEQNO']
references: ['relationships → ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_ATTRIBUTEVALUE](../target/silver/tables/adempiere__m_attributevalue.md)

```yaml
relation: silver_ADEMPIERE.M_ATTRIBUTEVALUE
source: ADEMPIERE.M_ATTRIBUTEVALUE
grain: ['M_ATTRIBUTEVALUE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_ATTRIBUTEVALUE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_ATTRIBUTE_ID', 'VALUE', 'NAME']
references: ['relationships → ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_BOM](../target/silver/tables/adempiere__m_bom.md)

```yaml
relation: silver_ADEMPIERE.M_BOM
source: ADEMPIERE.M_BOM
grain: ['M_BOM_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_BOM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_PRODUCT_ID', 'BOMTYPE', 'BOMUSE', 'NAME']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_BOMALTERNATIVE](../target/silver/tables/adempiere__m_bomalternative.md)

```yaml
relation: silver_ADEMPIERE.M_BOMALTERNATIVE
source: ADEMPIERE.M_BOMALTERNATIVE
grain: ['M_BOMALTERNATIVE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_BOMALTERNATIVE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'M_PRODUCT_ID']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_BOMPRODUCT](../target/silver/tables/adempiere__m_bomproduct.md)

```yaml
relation: silver_ADEMPIERE.M_BOMPRODUCT
source: ADEMPIERE.M_BOMPRODUCT
grain: ['M_BOMPRODUCT_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_BOMPRODUCT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'LINE', 'M_BOM_ID', 'BOMPRODUCTTYPE', 'ISPHANTOM', 'BOMQTY', 'LEADTIMEOFFSET']
references: ['relationships → ADEMPIERE__M_BOM."M_BOM_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_BOMALTERNATIVE."M_BOMALTERNATIVE_ID"', 'relationships → ADEMPIERE__M_PRODUCTOPERATION."M_PRODUCTOPERATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_BP_PRICE](../target/silver/tables/adempiere__m_bp_price.md)

```yaml
relation: silver_ADEMPIERE.M_BP_PRICE
source: ADEMPIERE.M_BP_PRICE
grain: ['M_BP_PRICE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_BP_PRICE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'BREAKVALUE', 'C_BPARTNER_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_PRODUCT_ID', 'PRICELIMIT', 'PRICELIST', 'PRICESTD', 'UPDATED', 'UPDATEDBY', 'C_CURRENCY_ID']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
accepted_values: ["PRICEOVERRIDETYPE ∈ ['D', 'P']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_CHANGENOTICE](../target/silver/tables/adempiere__m_changenotice.md)

```yaml
relation: silver_ADEMPIERE.M_CHANGENOTICE
source: ADEMPIERE.M_CHANGENOTICE
grain: ['M_CHANGENOTICE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_CHANGENOTICE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PROCESSED', 'ISAPPROVED']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_CHANGEREQUEST](../target/silver/tables/adempiere__m_changerequest.md)

```yaml
relation: silver_ADEMPIERE.M_CHANGEREQUEST
source: ADEMPIERE.M_CHANGEREQUEST
grain: ['M_CHANGEREQUEST_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_CHANGEREQUEST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'NAME', 'PROCESSED', 'ISAPPROVED']
references: ['relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID"', 'relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID"', 'relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_COMMODITYSHIPMENT](../target/silver/tables/adempiere__m_commodityshipment.md)

```yaml
relation: silver_ADEMPIERE.M_COMMODITYSHIPMENT
source: ADEMPIERE.M_COMMODITYSHIPMENT
grain: ['M_COMMODITYSHIPMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HARMONIZEDCODE', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'M_COMMODITYSHIPMENT_ID', 'COUNTRYOFMANUFACTURE_ID']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_COST](../target/silver/tables/adempiere__m_cost.md)

```yaml
relation: silver_ADEMPIERE.M_COST
source: ADEMPIERE.M_COST
grain: ['AD_CLIENT_ID', 'AD_ORG_ID', 'M_PRODUCT_ID', 'M_COSTTYPE_ID', 'C_ACCTSCHEMA_ID', 'M_COSTELEMENT_ID', 'M_ATTRIBUTESETINSTANCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'M_PRODUCT_ID', 'M_COSTTYPE_ID', 'C_ACCTSCHEMA_ID', 'M_COSTELEMENT_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'CURRENTCOSTPRICE', 'CURRENTQTY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_COSTDETAIL](../target/silver/tables/adempiere__m_costdetail.md)

```yaml
relation: silver_ADEMPIERE.M_COSTDETAIL
source: ADEMPIERE.M_COSTDETAIL
grain: ['M_COSTDETAIL_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_COSTDETAIL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'C_ACCTSCHEMA_ID', 'M_PRODUCT_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISSOTRX', 'AMT', 'QTY', 'PROCESSED']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID"', 'relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID"', 'relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID"', 'relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID"', 'relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID"', 'relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_COSTELEMENT](../target/silver/tables/adempiere__m_costelement.md)

```yaml
relation: silver_ADEMPIERE.M_COSTELEMENT
source: ADEMPIERE.M_COSTELEMENT
grain: ['M_COSTELEMENT_ID']
refresh: 0 * * * * (full)
not_null: ['M_COSTELEMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'COSTELEMENTTYPE', 'ISCALCULATED']
accepted_values: ["COSTELEMENTTYPE ∈ ['B', 'M', 'O', 'R', 'X']", "COSTINGMETHOD ∈ ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_COSTHISTORY](../target/silver/tables/adempiere__m_costhistory.md)

```yaml
relation: silver_ADEMPIERE.M_COSTHISTORY
source: ADEMPIERE.M_COSTHISTORY
grain: ['M_COSTHISTORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_ATTRIBUTESETINSTANCE_ID', 'M_COSTDETAIL_ID', 'M_COSTELEMENT_ID', 'M_COSTHISTORY_ID', 'M_COSTHISTORY_UU', 'M_COSTTYPE_ID', 'NEWCOSTPRICE', 'NEWQTY', 'OLDCOSTPRICE', 'OLDQTY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_COSTDETAIL."M_COSTDETAIL_ID"', 'relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID"', 'relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_COSTQUEUE](../target/silver/tables/adempiere__m_costqueue.md)

```yaml
relation: silver_ADEMPIERE.M_COSTQUEUE
source: ADEMPIERE.M_COSTQUEUE
grain: ['M_COSTQUEUE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_COSTQUEUE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_COSTTYPE_ID', 'C_ACCTSCHEMA_ID', 'M_PRODUCT_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'M_COSTELEMENT_ID', 'CURRENTCOSTPRICE', 'CURRENTQTY']
references: ['relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_COSTTYPE](../target/silver/tables/adempiere__m_costtype.md)

```yaml
relation: silver_ADEMPIERE.M_COSTTYPE
source: ADEMPIERE.M_COSTTYPE
grain: ['M_COSTTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_COSTTYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_DEMAND](../target/silver/tables/adempiere__m_demand.md)

```yaml
relation: silver_ADEMPIERE.M_DEMAND
source: ADEMPIERE.M_DEMAND
grain: ['M_DEMAND_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_DEMAND_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISDEFAULT', 'C_CALENDAR_ID', 'C_YEAR_ID']
references: ['relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID"', 'relationships → ADEMPIERE__C_YEAR."C_YEAR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_DEMANDDETAIL](../target/silver/tables/adempiere__m_demanddetail.md)

```yaml
relation: silver_ADEMPIERE.M_DEMANDDETAIL
source: ADEMPIERE.M_DEMANDDETAIL
grain: ['M_DEMANDDETAIL_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_DEMANDDETAIL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_DEMANDLINE_ID']
references: ['relationships → ADEMPIERE__M_DEMANDLINE."M_DEMANDLINE_ID"', 'relationships → ADEMPIERE__M_FORECASTLINE."M_FORECASTLINE_ID"', 'relationships → ADEMPIERE__M_REQUISITIONLINE."M_REQUISITIONLINE_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_DEMANDLINE](../target/silver/tables/adempiere__m_demandline.md)

```yaml
relation: silver_ADEMPIERE.M_DEMANDLINE
source: ADEMPIERE.M_DEMANDLINE
grain: ['M_DEMANDLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_DEMANDLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_DEMAND_ID', 'C_PERIOD_ID', 'QTY', 'M_PRODUCT_ID', 'QTYCALCULATED']
references: ['relationships → ADEMPIERE__M_DEMAND."M_DEMAND_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_DISCOUNTSCHEMA](../target/silver/tables/adempiere__m_discountschema.md)

```yaml
relation: silver_ADEMPIERE.M_DISCOUNTSCHEMA
source: ADEMPIERE.M_DISCOUNTSCHEMA
grain: ['M_DISCOUNTSCHEMA_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_DISCOUNTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'VALIDFROM', 'DISCOUNTTYPE', 'ISQUANTITYBASED', 'ISBPARTNERFLATDISCOUNT']
accepted_values: ["DISCOUNTTYPE ∈ ['B', 'F', 'P', 'S']", "CUMULATIVELEVEL ∈ ['L']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_DISCOUNTSCHEMABREAK](../target/silver/tables/adempiere__m_discountschemabreak.md)

```yaml
relation: silver_ADEMPIERE.M_DISCOUNTSCHEMABREAK
source: ADEMPIERE.M_DISCOUNTSCHEMABREAK
grain: ['M_DISCOUNTSCHEMABREAK_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_DISCOUNTSCHEMABREAK_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_DISCOUNTSCHEMA_ID', 'SEQNO', 'BREAKVALUE', 'BREAKDISCOUNT', 'ISBPARTNERFLATDISCOUNT']
references: ['relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_DISCOUNTSCHEMALINE](../target/silver/tables/adempiere__m_discountschemaline.md)

```yaml
relation: silver_ADEMPIERE.M_DISCOUNTSCHEMALINE
source: ADEMPIERE.M_DISCOUNTSCHEMALINE
grain: ['M_DISCOUNTSCHEMALINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_DISCOUNTSCHEMALINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_DISCOUNTSCHEMA_ID', 'SEQNO', 'CONVERSIONDATE', 'LIST_BASE', 'LIST_ADDAMT', 'LIST_DISCOUNT', 'LIST_ROUNDING', 'LIST_MINAMT', 'LIST_MAXAMT', 'STD_BASE', 'STD_ADDAMT', 'STD_DISCOUNT', 'STD_ROUNDING', 'STD_MINAMT', 'STD_MAXAMT', 'LIMIT_BASE', 'LIMIT_ADDAMT', 'LIMIT_DISCOUNT', 'LIMIT_ROUNDING', 'LIMIT_MINAMT', 'LIMIT_MAXAMT', 'C_CONVERSIONTYPE_ID', 'ISIGNOREISCURRENTVENDOR']
references: ['relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID"']
accepted_values: ["LIST_BASE ∈ ['F', 'L', 'P', 'S', 'X']", "LIST_ROUNDING ∈ ['0', '5', '9', 'C', 'D', 'N', 'Q', 'T', 'h', 't']", "STD_BASE ∈ ['F', 'L', 'P', 'S', 'X']", "STD_ROUNDING ∈ ['0', '5', '9', 'C', 'D', 'N', 'Q', 'T', 'h', 't']", "LIMIT_BASE ∈ ['F', 'L', 'P', 'S', 'X']", "LIMIT_ROUNDING ∈ ['0', '5', '9', 'C', 'D', 'N', 'Q', 'T', 'h', 't']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_DISTRIBUTIONLIST](../target/silver/tables/adempiere__m_distributionlist.md)

```yaml
relation: silver_ADEMPIERE.M_DISTRIBUTIONLIST
source: ADEMPIERE.M_DISTRIBUTIONLIST
grain: ['M_DISTRIBUTIONLIST_ID']
refresh: 0 * * * * (full)
not_null: ['M_DISTRIBUTIONLIST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_DISTRIBUTIONLISTLINE](../target/silver/tables/adempiere__m_distributionlistline.md)

```yaml
relation: silver_ADEMPIERE.M_DISTRIBUTIONLISTLINE
source: ADEMPIERE.M_DISTRIBUTIONLISTLINE
grain: ['M_DISTRIBUTIONLISTLINE_ID']
refresh: 0 * * * * (full)
not_null: ['M_DISTRIBUTIONLISTLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_DISTRIBUTIONLIST_ID', 'C_BPARTNER_ID', 'C_BPARTNER_LOCATION_ID', 'MINQTY']
references: ['relationships → ADEMPIERE__M_DISTRIBUTIONLIST."M_DISTRIBUTIONLIST_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_DISTRIBUTIONRUN](../target/silver/tables/adempiere__m_distributionrun.md)

```yaml
relation: silver_ADEMPIERE.M_DISTRIBUTIONRUN
source: ADEMPIERE.M_DISTRIBUTIONRUN
grain: ['M_DISTRIBUTIONRUN_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_DISTRIBUTIONRUN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISCREATESINGLEORDER']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_DISTRIBUTIONRUNLINE](../target/silver/tables/adempiere__m_distributionrunline.md)

```yaml
relation: silver_ADEMPIERE.M_DISTRIBUTIONRUNLINE
source: ADEMPIERE.M_DISTRIBUTIONRUNLINE
grain: ['M_DISTRIBUTIONRUNLINE_ID']
refresh: 0 * * * * (full)
not_null: ['M_DISTRIBUTIONRUNLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_DISTRIBUTIONRUN_ID', 'LINE', 'M_DISTRIBUTIONLIST_ID', 'M_PRODUCT_ID', 'TOTALQTY', 'MINQTY']
references: ['relationships → ADEMPIERE__M_DISTRIBUTIONRUN."M_DISTRIBUTIONRUN_ID"', 'relationships → ADEMPIERE__M_DISTRIBUTIONLIST."M_DISTRIBUTIONLIST_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_EDI](../target/silver/tables/adempiere__m_edi.md)

```yaml
relation: silver_ADEMPIERE.M_EDI
source: ADEMPIERE.M_EDI
grain: ['M_EDI_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_EDI_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_BP_EDI_ID', 'DOCUMENTNO', 'LINE', 'TRXTYPE', 'EDISTATUS', 'M_WAREHOUSE_ID', 'M_PRODUCT_ID', 'REQUEST_QTY', 'REQUEST_SHIPDATE', 'TRXSENT', 'PROCESSED']
references: ['relationships → ADEMPIERE__C_BP_EDI."C_BP_EDI_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_EDI_INFO](../target/silver/tables/adempiere__m_edi_info.md)

```yaml
relation: silver_ADEMPIERE.M_EDI_INFO
source: ADEMPIERE.M_EDI_INFO
grain: ['M_EDI_INFO_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_EDI_INFO_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_EDI_ID', 'INFO']
references: ['relationships → ADEMPIERE__M_EDI."M_EDI_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_FORECAST](../target/silver/tables/adempiere__m_forecast.md)

```yaml
relation: silver_ADEMPIERE.M_FORECAST
source: ADEMPIERE.M_FORECAST
grain: ['M_FORECAST_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_FORECAST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISDEFAULT', 'C_CALENDAR_ID', 'C_YEAR_ID']
references: ['relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID"', 'relationships → ADEMPIERE__C_YEAR."C_YEAR_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_FORECASTLINE](../target/silver/tables/adempiere__m_forecastline.md)

```yaml
relation: silver_ADEMPIERE.M_FORECASTLINE
source: ADEMPIERE.M_FORECASTLINE
grain: ['M_FORECASTLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_FORECASTLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_FORECAST_ID', 'C_PERIOD_ID', 'QTY', 'M_PRODUCT_ID', 'QTYCALCULATED', 'M_WAREHOUSE_ID', 'DATEPROMISED']
references: ['relationships → ADEMPIERE__M_FORECAST."M_FORECAST_ID"', 'relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_FREIGHT](../target/silver/tables/adempiere__m_freight.md)

```yaml
relation: silver_ADEMPIERE.M_FREIGHT
source: ADEMPIERE.M_FREIGHT
grain: ['M_FREIGHT_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_FREIGHT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_SHIPPER_ID', 'M_FREIGHTCATEGORY_ID', 'VALIDFROM', 'C_CURRENCY_ID', 'FREIGHTAMT']
references: ['relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID"', 'relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"', 'relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID"', 'relationships → ADEMPIERE__C_REGION."C_REGION_ID"', 'relationships → ADEMPIERE__C_REGION."C_REGION_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_FREIGHTCATEGORY](../target/silver/tables/adempiere__m_freightcategory.md)

```yaml
relation: silver_ADEMPIERE.M_FREIGHTCATEGORY
source: ADEMPIERE.M_FREIGHTCATEGORY
grain: ['M_FREIGHTCATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_FREIGHTCATEGORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_INOUT](../target/silver/tables/adempiere__m_inout.md)

```yaml
relation: silver_ADEMPIERE.M_INOUT
source: ADEMPIERE.M_INOUT
grain: ['M_INOUT_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_INOUT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISSOTRX', 'DOCUMENTNO', 'DOCACTION', 'DOCSTATUS', 'POSTED', 'PROCESSED', 'C_DOCTYPE_ID', 'ISPRINTED', 'MOVEMENTTYPE', 'MOVEMENTDATE', 'DATEACCT', 'C_BPARTNER_ID', 'C_BPARTNER_LOCATION_ID', 'M_WAREHOUSE_ID', 'DELIVERYRULE', 'FREIGHTCOSTRULE', 'DELIVERYVIARULE', 'PRIORITYRULE', 'SENDEMAIL', 'ISINTRANSIT', 'ISAPPROVED', 'ISINDISPUTE', 'ISALTERNATERETURNADDRESS']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__M_INOUT."M_INOUT_ID"', 'relationships → ADEMPIERE__M_RMA."M_RMA_ID"', 'relationships → ADEMPIERE__M_INOUT."M_INOUT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "MOVEMENTTYPE ∈ ['C+', 'C-', 'I+', 'I-', 'M+', 'M-', 'P+', 'P-', 'V+', 'V-', 'W+', 'W-']", "DELIVERYRULE ∈ ['A', 'F', 'L', 'M', 'O', 'R']", "FREIGHTCOSTRULE ∈ ['C', 'F', 'I', 'L', 'U']", "DELIVERYVIARULE ∈ ['D', 'P', 'S']", "PRIORITYRULE ∈ ['1', '3', '5', '7', '9']", "FREIGHTCHARGES ∈ ['A_Col', 'B_3P', 'C_Con', 'D_PP', 'E_PPB']", "INSURANCE ∈ ['1', '2']", "FOB ∈ ['A_DFOBO', 'B_EXW', 'CFR', 'CIF', 'CIP', 'CPT', 'DAF', 'DDP', 'DDU', 'DEQ', 'DES', 'DFOBD', 'EXW', 'FAS', 'FCA', 'FOB']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_INOUTCONFIRM](../target/silver/tables/adempiere__m_inoutconfirm.md)

```yaml
relation: silver_ADEMPIERE.M_INOUTCONFIRM
source: ADEMPIERE.M_INOUTCONFIRM
grain: ['M_INOUTCONFIRM_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_INOUTCONFIRM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'M_INOUT_ID', 'CONFIRMTYPE', 'ISAPPROVED', 'PROCESSED', 'ISCANCELLED', 'DOCSTATUS', 'DOCACTION', 'ISINDISPUTE']
references: ['relationships → ADEMPIERE__M_INOUT."M_INOUT_ID"', 'relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"']
accepted_values: ["CONFIRMTYPE ∈ ['DS', 'PC', 'SC', 'XC', 'XV']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_INOUTLINE](../target/silver/tables/adempiere__m_inoutline.md)

```yaml
relation: silver_ADEMPIERE.M_INOUTLINE
source: ADEMPIERE.M_INOUTLINE
grain: ['M_INOUTLINE_ID']
refresh: 0 * * * * (full)
not_null: ['M_INOUTLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'LINE', 'M_INOUT_ID', 'C_UOM_ID', 'MOVEMENTQTY', 'ISINVOICED', 'ISDESCRIPTION', 'PROCESSED', 'QTYENTERED']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__M_INOUT."M_INOUT_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID"', 'relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_INOUTLINECONFIRM](../target/silver/tables/adempiere__m_inoutlineconfirm.md)

```yaml
relation: silver_ADEMPIERE.M_INOUTLINECONFIRM
source: ADEMPIERE.M_INOUTLINECONFIRM
grain: ['M_INOUTLINECONFIRM_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_INOUTLINECONFIRM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_INOUTCONFIRM_ID', 'M_INOUTLINE_ID', 'TARGETQTY', 'CONFIRMEDQTY', 'PROCESSED']
references: ['relationships → ADEMPIERE__M_INOUTCONFIRM."M_INOUTCONFIRM_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_INOUTLINEMA](../target/silver/tables/adempiere__m_inoutlinema.md)

```yaml
relation: silver_ADEMPIERE.M_INOUTLINEMA
source: ADEMPIERE.M_INOUTLINEMA
grain: ['M_INOUTLINE_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'DATEMATERIALPOLICY']
refresh: 0 * * * * (incremental)
not_null: ['M_INOUTLINE_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'MOVEMENTQTY', 'DATEMATERIALPOLICY']
references: ['relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_INVENTORY](../target/silver/tables/adempiere__m_inventory.md)

```yaml
relation: silver_ADEMPIERE.M_INVENTORY
source: ADEMPIERE.M_INVENTORY
grain: ['M_INVENTORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_INVENTORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'MOVEMENTDATE', 'POSTED', 'PROCESSED', 'ISAPPROVED', 'DOCSTATUS', 'DOCACTION', 'C_DOCTYPE_ID']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__M_PERPETUALINV."M_PERPETUALINV_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID"', 'relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
accepted_values: ["DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "COSTINGMETHOD ∈ ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_INVENTORYLINE](../target/silver/tables/adempiere__m_inventoryline.md)

```yaml
relation: silver_ADEMPIERE.M_INVENTORYLINE
source: ADEMPIERE.M_INVENTORYLINE
grain: ['M_INVENTORYLINE_ID']
refresh: 0 * * * * (full)
not_null: ['M_INVENTORYLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_INVENTORY_ID', 'M_PRODUCT_ID', 'QTYBOOK', 'QTYCOUNT', 'INVENTORYTYPE', 'PROCESSED', 'QTYCSV']
references: ['relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID"']
accepted_values: ["INVENTORYTYPE ∈ ['C', 'D']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_INVENTORYLINEMA](../target/silver/tables/adempiere__m_inventorylinema.md)

```yaml
relation: silver_ADEMPIERE.M_INVENTORYLINEMA
source: ADEMPIERE.M_INVENTORYLINEMA
grain: ['M_INVENTORYLINE_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'DATEMATERIALPOLICY']
refresh: 0 * * * * (incremental)
not_null: ['M_INVENTORYLINE_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'MOVEMENTQTY', 'DATEMATERIALPOLICY']
references: ['relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_LOCATOR](../target/silver/tables/adempiere__m_locator.md)

```yaml
relation: silver_ADEMPIERE.M_LOCATOR
source: ADEMPIERE.M_LOCATOR
grain: ['M_LOCATOR_ID']
refresh: 0 * * * * (full)
not_null: ['M_LOCATOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'M_WAREHOUSE_ID', 'PRIORITYNO', 'ISDEFAULT']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__M_LOCATORTYPE."M_LOCATORTYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_LOCATORTYPE](../target/silver/tables/adempiere__m_locatortype.md)

```yaml
relation: silver_ADEMPIERE.M_LOCATORTYPE
source: ADEMPIERE.M_LOCATORTYPE
grain: ['M_LOCATORTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISAVAILABLEFORREPLENISHMENT', 'ISAVAILABLEFORRESERVATION', 'ISAVAILABLEFORSHIPPING', 'M_LOCATORTYPE_ID', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_LOT](../target/silver/tables/adempiere__m_lot.md)

```yaml
relation: silver_ADEMPIERE.M_LOT
source: ADEMPIERE.M_LOT
grain: ['M_LOT_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_LOT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'M_PRODUCT_ID']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_LOTCTL."M_LOTCTL_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_LOTCTL](../target/silver/tables/adempiere__m_lotctl.md)

```yaml
relation: silver_ADEMPIERE.M_LOTCTL
source: ADEMPIERE.M_LOTCTL
grain: ['M_LOTCTL_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_LOTCTL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'STARTNO', 'INCREMENTNO', 'CURRENTNEXT']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_LOTCTLEXCLUDE](../target/silver/tables/adempiere__m_lotctlexclude.md)

```yaml
relation: silver_ADEMPIERE.M_LOTCTLEXCLUDE
source: ADEMPIERE.M_LOTCTLEXCLUDE
grain: ['M_LOTCTLEXCLUDE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_LOTCTLEXCLUDE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_LOTCTL_ID', 'AD_TABLE_ID', 'ISSOTRX']
references: ['relationships → ADEMPIERE__M_LOTCTL."M_LOTCTL_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_MATCHINV](../target/silver/tables/adempiere__m_matchinv.md)

```yaml
relation: silver_ADEMPIERE.M_MATCHINV
source: ADEMPIERE.M_MATCHINV
grain: ['M_MATCHINV_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_MATCHINV_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_INVOICELINE_ID', 'DATETRX', 'QTY', 'PROCESSING', 'PROCESSED', 'POSTED']
references: ['relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID"', 'relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_MATCHPO](../target/silver/tables/adempiere__m_matchpo.md)

```yaml
relation: silver_ADEMPIERE.M_MATCHPO
source: ADEMPIERE.M_MATCHPO
grain: ['M_MATCHPO_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_MATCHPO_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'C_ORDERLINE_ID', 'DATETRX', 'QTY', 'PROCESSING', 'PROCESSED', 'POSTED']
references: ['relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_MATCHPO."M_MATCHPO_ID"', 'relationships → ADEMPIERE__M_MATCHPO."M_MATCHPO_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_MOVEMENT](../target/silver/tables/adempiere__m_movement.md)

```yaml
relation: silver_ADEMPIERE.M_MOVEMENT
source: ADEMPIERE.M_MOVEMENT
grain: ['M_MOVEMENT_ID']
refresh: 0 * * * * (full)
not_null: ['M_MOVEMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'DOCUMENTNO', 'MOVEMENTDATE', 'POSTED', 'PROCESSED', 'DOCACTION', 'DOCSTATUS', 'ISINTRANSIT', 'C_DOCTYPE_ID', 'ISAPPROVED']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID"', 'relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"']
accepted_values: ["DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "FREIGHTCOSTRULE ∈ ['C', 'F', 'I', 'L', 'U']", "PRIORITYRULE ∈ ['1', '3', '5', '7', '9']", "DELIVERYRULE ∈ ['A', 'F', 'L', 'M', 'O', 'R']", "DELIVERYVIARULE ∈ ['D', 'P', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_MOVEMENTCONFIRM](../target/silver/tables/adempiere__m_movementconfirm.md)

```yaml
relation: silver_ADEMPIERE.M_MOVEMENTCONFIRM
source: ADEMPIERE.M_MOVEMENTCONFIRM
grain: ['M_MOVEMENTCONFIRM_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_MOVEMENTCONFIRM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_MOVEMENT_ID', 'ISAPPROVED', 'DOCACTION', 'DOCSTATUS', 'PROCESSED', 'DOCUMENTNO']
references: ['relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID"', 'relationships → ADEMPIERE__M_INVENTORY."M_INVENTORY_ID"']
accepted_values: ["DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_MOVEMENTLINE](../target/silver/tables/adempiere__m_movementline.md)

```yaml
relation: silver_ADEMPIERE.M_MOVEMENTLINE
source: ADEMPIERE.M_MOVEMENTLINE
grain: ['M_MOVEMENTLINE_ID']
refresh: 0 * * * * (full)
not_null: ['M_MOVEMENTLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_MOVEMENT_ID', 'M_LOCATOR_ID', 'M_LOCATORTO_ID', 'M_PRODUCT_ID', 'MOVEMENTQTY', 'PROCESSED']
references: ['relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__DD_ORDERLINE."DD_ORDERLINE_ID"', 'relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_MOVEMENTLINECONFIRM](../target/silver/tables/adempiere__m_movementlineconfirm.md)

```yaml
relation: silver_ADEMPIERE.M_MOVEMENTLINECONFIRM
source: ADEMPIERE.M_MOVEMENTLINECONFIRM
grain: ['M_MOVEMENTLINECONFIRM_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_MOVEMENTLINECONFIRM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_MOVEMENTCONFIRM_ID', 'M_MOVEMENTLINE_ID', 'TARGETQTY', 'CONFIRMEDQTY', 'DIFFERENCEQTY', 'SCRAPPEDQTY', 'PROCESSED']
references: ['relationships → ADEMPIERE__M_MOVEMENTCONFIRM."M_MOVEMENTCONFIRM_ID"', 'relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID"', 'relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_MOVEMENTLINEMA](../target/silver/tables/adempiere__m_movementlinema.md)

```yaml
relation: silver_ADEMPIERE.M_MOVEMENTLINEMA
source: ADEMPIERE.M_MOVEMENTLINEMA
grain: ['M_MOVEMENTLINE_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'DATEMATERIALPOLICY']
refresh: 0 * * * * (incremental)
not_null: ['M_MOVEMENTLINE_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DATEMATERIALPOLICY']
references: ['relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_OPERATIONRESOURCE](../target/silver/tables/adempiere__m_operationresource.md)

```yaml
relation: silver_ADEMPIERE.M_OPERATIONRESOURCE
source: ADEMPIERE.M_OPERATIONRESOURCE
grain: ['M_OPERATIONRESOURCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_OPERATIONRESOURCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_PRODUCTOPERATION_ID', 'NAME', 'SETUPTIME', 'UNITRUNTIME', 'TEARDOWNTIME']
references: ['relationships → ADEMPIERE__M_PRODUCTOPERATION."M_PRODUCTOPERATION_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__C_JOB."C_JOB_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PACKAGE](../target/silver/tables/adempiere__m_package.md)

```yaml
relation: silver_ADEMPIERE.M_PACKAGE
source: ADEMPIERE.M_PACKAGE
grain: ['M_PACKAGE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PACKAGE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'M_INOUT_ID', 'M_SHIPPER_ID', 'CASHONDELIVERY', 'DELIVERYCONFIRMATION', 'ISACCESSIBLE', 'ISCARGOAIRCRAFTONLY', 'ISDRYICE', 'ISDUTIABLE', 'ISFUTUREDAYSHIPMENT', 'ISHAZMAT', 'ISHOLDATLOCATION', 'ISIGNOREZIPNOTFOUND', 'ISIGNOREZIPSTATENOTMATCH', 'ISRESIDENTIAL', 'PROCESSED', 'ISSATURDAYDELIVERY', 'ISSATURDAYPICKUP', 'ISVERBALCONFIRMATION', 'ISADDEDHANDLING']
references: ['relationships → ADEMPIERE__M_INOUT."M_INOUT_ID"', 'relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID"', 'relationships → ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID"', 'relationships → ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID"', 'relationships → ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"']
accepted_values: ["DOTHAZARDCLASSORDIVISION ∈ ['1', '2', '2.1', '2.2', '3', '4', '4.1', '4.2', '4.3', '5', '5.1', '5.2', '6', '6.1', '6.2', '7', '8', '9']", "HOMEDELIVERYPREMIUMTYPE ∈ ['APPOINTMENT', 'DATE_CERTAIN', 'EVENING']", "NOTIFICATIONTYPE ∈ ['RE', 'RS', 'SE']", "PAYMENTRULE ∈ ['B', 'D', 'K', 'M', 'P', 'S', 'T']", "DELIVERYCONFIRMATIONTYPE ∈ ['ADULT', 'DIRECT', 'INDIRECT', 'SERVICE_DEFAULT']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PACKAGELINE](../target/silver/tables/adempiere__m_packageline.md)

```yaml
relation: silver_ADEMPIERE.M_PACKAGELINE
source: ADEMPIERE.M_PACKAGELINE
grain: ['M_PACKAGELINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PACKAGELINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_PACKAGE_ID', 'M_INOUTLINE_ID', 'QTY']
references: ['relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_PACKAGEMPS."M_PACKAGEMPS_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PACKAGEMPS](../target/silver/tables/adempiere__m_packagemps.md)

```yaml
relation: silver_ADEMPIERE.M_PACKAGEMPS
source: ADEMPIERE.M_PACKAGEMPS
grain: ['M_PACKAGEMPS_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_PACKAGE_ID', 'M_PACKAGEMPS_ID', 'PROCESSED', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PARTTYPE](../target/silver/tables/adempiere__m_parttype.md)

```yaml
relation: silver_ADEMPIERE.M_PARTTYPE
source: ADEMPIERE.M_PARTTYPE
grain: ['M_PARTTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PARTTYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PERPETUALINV](../target/silver/tables/adempiere__m_perpetualinv.md)

```yaml
relation: silver_ADEMPIERE.M_PERPETUALINV
source: ADEMPIERE.M_PERPETUALINV
grain: ['M_PERPETUALINV_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PERPETUALINV_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'NOINVENTORYCOUNT', 'NOPRODUCTCOUNT', 'COUNTHIGHMOVEMENT', 'DATENEXTRUN', 'NUMBEROFRUNS']
references: ['relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRICELIST](../target/silver/tables/adempiere__m_pricelist.md)

```yaml
relation: silver_ADEMPIERE.M_PRICELIST
source: ADEMPIERE.M_PRICELIST
grain: ['M_PRICELIST_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRICELIST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTAXINCLUDED', 'ISSOPRICELIST', 'ISDEFAULT', 'C_CURRENCY_ID', 'ENFORCEPRICELIMIT', 'PRICEPRECISION']
references: ['relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRICELIST_TRL](../target/silver/tables/adempiere__m_pricelist_trl.md)

```yaml
relation: silver_ADEMPIERE.M_PRICELIST_TRL
source: ADEMPIERE.M_PRICELIST_TRL
grain: ['AD_LANGUAGE', 'M_PRICELIST_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'M_PRICELIST_ID', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRICELIST_VERSION](../target/silver/tables/adempiere__m_pricelist_version.md)

```yaml
relation: silver_ADEMPIERE.M_PRICELIST_VERSION
source: ADEMPIERE.M_PRICELIST_VERSION
grain: ['M_PRICELIST_VERSION_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRICELIST_VERSION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'M_PRICELIST_ID', 'M_DISCOUNTSCHEMA_ID', 'VALIDFROM']
references: ['relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID"', 'relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRICELIST_VERSION_TRL](../target/silver/tables/adempiere__m_pricelist_version_trl.md)

```yaml
relation: silver_ADEMPIERE.M_PRICELIST_VERSION_TRL
source: ADEMPIERE.M_PRICELIST_VERSION_TRL
grain: ['AD_LANGUAGE', 'M_PRICELIST_VERSION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'M_PRICELIST_VERSION_ID', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCT](../target/silver/tables/adempiere__m_product.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCT
source: ADEMPIERE.M_PRODUCT
grain: ['M_PRODUCT_ID']
refresh: 0 * * * * (full)
not_null: ['M_PRODUCT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'C_UOM_ID', 'ISSUMMARY', 'ISSTOCKED', 'ISPURCHASED', 'ISSOLD', 'ISBOM', 'ISINVOICEPRINTDETAILS', 'ISPICKLISTPRINTDETAILS', 'ISVERIFIED', 'M_PRODUCT_CATEGORY_ID', 'C_TAXCATEGORY_ID', 'PRODUCTTYPE', 'ISWEBSTOREFEATURED', 'ISSELFSERVICE', 'ISDROPSHIP', 'ISEXCLUDEAUTODELIVERY', 'LOWLEVEL', 'UNITSPERPACK', 'ISKANBAN', 'ISMANUFACTURED', 'ISOWNBOX', 'ISAUTOPRODUCE']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID"', 'relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID"', 'relationships → ADEMPIERE__S_EXPENSETYPE."S_EXPENSETYPE_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__C_SUBSCRIPTIONTYPE."C_SUBSCRIPTIONTYPE_ID"', 'relationships → ADEMPIERE__M_PARTTYPE."M_PARTTYPE_ID"']
accepted_values: ["PRODUCTTYPE ∈ ['A', 'E', 'I', 'O', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCTDOWNLOAD](../target/silver/tables/adempiere__m_productdownload.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCTDOWNLOAD
source: ADEMPIERE.M_PRODUCTDOWNLOAD
grain: ['M_PRODUCTDOWNLOAD_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCTDOWNLOAD_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_PRODUCT_ID', 'NAME', 'DOWNLOADURL']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCTION](../target/silver/tables/adempiere__m_production.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCTION
source: ADEMPIERE.M_PRODUCTION
grain: ['M_PRODUCTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCTION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'MOVEMENTDATE', 'ISCREATED', 'POSTED', 'PROCESSED', 'DOCUMENTNO', 'M_PRODUCT_ID', 'M_LOCATOR_ID', 'PRODUCTIONQTY', 'ISUSEPRODUCTIONPLAN', 'DOCACTION', 'DOCSTATUS', 'C_DOCTYPE_ID']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID"', 'relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID"', 'relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID"', 'relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"']
accepted_values: ["DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCTIONLINE](../target/silver/tables/adempiere__m_productionline.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCTIONLINE
source: ADEMPIERE.M_PRODUCTIONLINE
grain: ['M_PRODUCTIONLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCTIONLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'LINE', 'M_PRODUCT_ID', 'MOVEMENTQTY', 'M_LOCATOR_ID', 'PROCESSED', 'M_PRODUCTION_ID']
references: ['relationships → ADEMPIERE__M_PRODUCTIONPLAN."M_PRODUCTIONPLAN_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCTIONLINEMA](../target/silver/tables/adempiere__m_productionlinema.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCTIONLINEMA
source: ADEMPIERE.M_PRODUCTIONLINEMA
grain: ['M_PRODUCTIONLINE_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'DATEMATERIALPOLICY']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCTIONLINE_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'MOVEMENTQTY', 'DATEMATERIALPOLICY']
references: ['relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCTIONPLAN](../target/silver/tables/adempiere__m_productionplan.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCTIONPLAN
source: ADEMPIERE.M_PRODUCTIONPLAN
grain: ['M_PRODUCTIONPLAN_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCTIONPLAN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_PRODUCTION_ID', 'LINE', 'M_PRODUCT_ID', 'PRODUCTIONQTY', 'M_LOCATOR_ID', 'PROCESSED']
references: ['relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCTOPERATION](../target/silver/tables/adempiere__m_productoperation.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCTOPERATION
source: ADEMPIERE.M_PRODUCTOPERATION
grain: ['M_PRODUCTOPERATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCTOPERATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'M_PRODUCT_ID']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCTPRICE](../target/silver/tables/adempiere__m_productprice.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCTPRICE
source: ADEMPIERE.M_PRODUCTPRICE
grain: ['M_PRODUCTPRICE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRICELIST_VERSION_ID', 'M_PRODUCT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'PRICELIST', 'PRICESTD', 'PRICELIMIT', 'M_PRODUCTPRICE_ID']
references: ['relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCTPRICEVENDORBREAK](../target/silver/tables/adempiere__m_productpricevendorbreak.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCTPRICEVENDORBREAK
source: ADEMPIERE.M_PRODUCTPRICEVENDORBREAK
grain: ['M_PRODUCTPRICEVENDORBREAK_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'BREAKVALUE', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_PRICELIST_VERSION_ID', 'M_PRODUCT_ID', 'PRICELIMIT', 'PRICELIST', 'PRICESTD', 'UPDATED', 'UPDATEDBY', 'M_PRODUCTPRICEVENDORBREAK_ID']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCT_ACCT](../target/silver/tables/adempiere__m_product_acct.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCT_ACCT
source: ADEMPIERE.M_PRODUCT_ACCT
grain: ['M_PRODUCT_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (full)
not_null: ['M_PRODUCT_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'P_REVENUE_ACCT', 'P_EXPENSE_ACCT', 'P_ASSET_ACCT', 'P_PURCHASEPRICEVARIANCE_ACCT', 'P_INVOICEPRICEVARIANCE_ACCT', 'P_COGS_ACCT', 'P_TRADEDISCOUNTREC_ACCT', 'P_TRADEDISCOUNTGRANT_ACCT']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCT_BOM_OLD](../target/silver/tables/adempiere__m_product_bom_old.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCT_BOM_OLD
source: ADEMPIERE.M_PRODUCT_BOM_OLD
grain: ['M_PRODUCT_BOM_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCT_BOM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'LINE', 'M_PRODUCT_ID', 'M_PRODUCTBOM_ID', 'BOMQTY']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCT_CATEGORY](../target/silver/tables/adempiere__m_product_category.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCT_CATEGORY
source: ADEMPIERE.M_PRODUCT_CATEGORY
grain: ['M_PRODUCT_CATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCT_CATEGORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ISDEFAULT', 'PLANNEDMARGIN', 'ISSELFSERVICE', 'MMPOLICY']
references: ['relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"']
accepted_values: ["MMPOLICY ∈ ['F', 'L']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCT_CATEGORY_ACCT](../target/silver/tables/adempiere__m_product_category_acct.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCT_CATEGORY_ACCT
source: ADEMPIERE.M_PRODUCT_CATEGORY_ACCT
grain: ['M_PRODUCT_CATEGORY_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (full)
not_null: ['M_PRODUCT_CATEGORY_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'P_REVENUE_ACCT', 'P_EXPENSE_ACCT', 'P_ASSET_ACCT', 'P_COGS_ACCT', 'P_PURCHASEPRICEVARIANCE_ACCT', 'P_INVOICEPRICEVARIANCE_ACCT', 'P_TRADEDISCOUNTREC_ACCT', 'P_TRADEDISCOUNTGRANT_ACCT']
references: ['relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
accepted_values: ["COSTINGMETHOD ∈ ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x']", "COSTINGLEVEL ∈ ['B', 'C', 'O']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCT_CATEGORY_TRL](../target/silver/tables/adempiere__m_product_category_trl.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCT_CATEGORY_TRL
source: ADEMPIERE.M_PRODUCT_CATEGORY_TRL
grain: ['AD_LANGUAGE', 'M_PRODUCT_CATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'M_PRODUCT_CATEGORY_ID', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCT_PO](../target/silver/tables/adempiere__m_product_po.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCT_PO
source: ADEMPIERE.M_PRODUCT_PO
grain: ['M_PRODUCT_ID', 'C_BPARTNER_ID']
refresh: 0 * * * * (full)
not_null: ['M_PRODUCT_ID', 'C_BPARTNER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISCURRENTVENDOR', 'VENDORPRODUCTNO']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCT_QUALITYTEST](../target/silver/tables/adempiere__m_product_qualitytest.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCT_QUALITYTEST
source: ADEMPIERE.M_PRODUCT_QUALITYTEST
grain: ['M_PRODUCT_QUALITYTEST_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCT_QUALITYTEST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'M_PRODUCT_ID', 'M_QUALITYTEST_ID', 'EXPECTEDRESULT']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_QUALITYTEST."M_QUALITYTEST_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PRODUCT_TRL](../target/silver/tables/adempiere__m_product_trl.md)

```yaml
relation: silver_ADEMPIERE.M_PRODUCT_TRL
source: ADEMPIERE.M_PRODUCT_TRL
grain: ['M_PRODUCT_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCT_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PROMOTION](../target/silver/tables/adempiere__m_promotion.md)

```yaml
relation: silver_ADEMPIERE.M_PROMOTION
source: ADEMPIERE.M_PROMOTION
grain: ['M_PROMOTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_PROMOTION_ID', 'NAME', 'PROMOTIONPRIORITY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PROMOTIONDISTRIBUTION](../target/silver/tables/adempiere__m_promotiondistribution.md)

```yaml
relation: silver_ADEMPIERE.M_PROMOTIONDISTRIBUTION
source: ADEMPIERE.M_PROMOTIONDISTRIBUTION
grain: ['M_PROMOTIONDISTRIBUTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'DISTRIBUTIONTYPE', 'ISACTIVE', 'M_PROMOTIONDISTRIBUTION_ID', 'M_PROMOTIONLINE_ID', 'M_PROMOTION_ID', 'OPERATION', 'QTY', 'SEQNO', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__M_PROMOTIONLINE."M_PROMOTIONLINE_ID"', 'relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PROMOTIONGROUP](../target/silver/tables/adempiere__m_promotiongroup.md)

```yaml
relation: silver_ADEMPIERE.M_PROMOTIONGROUP
source: ADEMPIERE.M_PROMOTIONGROUP
grain: ['M_PROMOTIONGROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_PROMOTIONGROUP_ID', 'NAME', 'UPDATED', 'UPDATEDBY']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PROMOTIONGROUPLINE](../target/silver/tables/adempiere__m_promotiongroupline.md)

```yaml
relation: silver_ADEMPIERE.M_PROMOTIONGROUPLINE
source: ADEMPIERE.M_PROMOTIONGROUPLINE
grain: ['M_PROMOTIONGROUPLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_PRODUCT_ID', 'M_PROMOTIONGROUPLINE_ID', 'M_PROMOTIONGROUP_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_PROMOTIONGROUP."M_PROMOTIONGROUP_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PROMOTIONLINE](../target/silver/tables/adempiere__m_promotionline.md)

```yaml
relation: silver_ADEMPIERE.M_PROMOTIONLINE
source: ADEMPIERE.M_PROMOTIONLINE
grain: ['M_PROMOTIONLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISMANDATORYPL', 'M_PROMOTIONLINE_ID', 'M_PROMOTION_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__M_PROMOTIONGROUP."M_PROMOTIONGROUP_ID"', 'relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PROMOTIONPRECONDITION](../target/silver/tables/adempiere__m_promotionprecondition.md)

```yaml
relation: silver_ADEMPIERE.M_PROMOTIONPRECONDITION
source: ADEMPIERE.M_PROMOTIONPRECONDITION
grain: ['M_PROMOTIONPRECONDITION_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_PROMOTIONPRECONDITION_ID', 'M_PROMOTION_ID', 'SEQNO', 'STARTDATE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_PROMOTIONREWARD](../target/silver/tables/adempiere__m_promotionreward.md)

```yaml
relation: silver_ADEMPIERE.M_PROMOTIONREWARD
source: ADEMPIERE.M_PROMOTIONREWARD
grain: ['M_PROMOTIONREWARD_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISFORALLDISTRIBUTION', 'ISSAMEDISTRIBUTION', 'M_PROMOTIONREWARD_ID', 'M_PROMOTION_ID', 'REWARDTYPE', 'SEQNO', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__M_PROMOTIONDISTRIBUTION."M_PROMOTIONDISTRIBUTION_ID"', 'relationships → ADEMPIERE__M_PROMOTION."M_PROMOTION_ID"', 'relationships → ADEMPIERE__M_PROMOTIONDISTRIBUTION."M_PROMOTIONDISTRIBUTION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_QUALITYTEST](../target/silver/tables/adempiere__m_qualitytest.md)

```yaml
relation: silver_ADEMPIERE.M_QUALITYTEST
source: ADEMPIERE.M_QUALITYTEST
grain: ['M_QUALITYTEST_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_QUALITYTEST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_QUALITYTESTRESULT](../target/silver/tables/adempiere__m_qualitytestresult.md)

```yaml
relation: silver_ADEMPIERE.M_QUALITYTESTRESULT
source: ADEMPIERE.M_QUALITYTESTRESULT
grain: ['M_QUALITYTESTRESULT_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_QUALITYTESTRESULT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY', 'M_ATTRIBUTESETINSTANCE_ID', 'M_QUALITYTEST_ID', 'ISQCPASS', 'PROCESSED']
references: ['relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_QUALITYTEST."M_QUALITYTEST_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_RELATEDPRODUCT](../target/silver/tables/adempiere__m_relatedproduct.md)

```yaml
relation: silver_ADEMPIERE.M_RELATEDPRODUCT
source: ADEMPIERE.M_RELATEDPRODUCT
grain: ['M_PRODUCT_ID', 'RELATEDPRODUCT_ID', 'RELATEDPRODUCTTYPE']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCT_ID', 'RELATEDPRODUCT_ID', 'RELATEDPRODUCTTYPE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
accepted_values: ["RELATEDPRODUCTTYPE ∈ ['A', 'P', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_REPLENISH](../target/silver/tables/adempiere__m_replenish.md)

```yaml
relation: silver_ADEMPIERE.M_REPLENISH
source: ADEMPIERE.M_REPLENISH
grain: ['M_PRODUCT_ID', 'M_WAREHOUSE_ID']
refresh: 0 * * * * (full)
not_null: ['M_PRODUCT_ID', 'M_WAREHOUSE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'REPLENISHTYPE', 'LEVEL_MIN', 'LEVEL_MAX']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"']
accepted_values: ["REPLENISHTYPE ∈ ['0', '1', '2', '9']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_REQUISITION](../target/silver/tables/adempiere__m_requisition.md)

```yaml
relation: silver_ADEMPIERE.M_REQUISITION
source: ADEMPIERE.M_REQUISITION
grain: ['M_REQUISITION_ID']
refresh: 0 * * * * (full)
not_null: ['M_REQUISITION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'AD_USER_ID', 'M_PRICELIST_ID', 'M_WAREHOUSE_ID', 'ISAPPROVED', 'PRIORITYRULE', 'DATEREQUIRED', 'TOTALLINES', 'DOCACTION', 'DOCSTATUS', 'PROCESSED', 'POSTED', 'DATEDOC', 'C_DOCTYPE_ID']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"']
accepted_values: ["PRIORITYRULE ∈ ['1', '3', '5', '7', '9']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_REQUISITIONLINE](../target/silver/tables/adempiere__m_requisitionline.md)

```yaml
relation: silver_ADEMPIERE.M_REQUISITIONLINE
source: ADEMPIERE.M_REQUISITIONLINE
grain: ['M_REQUISITIONLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_REQUISITIONLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'LINE', 'M_REQUISITION_ID', 'QTY', 'PRICEACTUAL', 'LINENETAMT']
references: ['relationships → ADEMPIERE__M_REQUISITION."M_REQUISITION_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_RMA](../target/silver/tables/adempiere__m_rma.md)

```yaml
relation: silver_ADEMPIERE.M_RMA
source: ADEMPIERE.M_RMA
grain: ['M_RMA_ID']
refresh: 0 * * * * (full)
not_null: ['M_RMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'NAME', 'INOUT_ID', 'PROCESSED', 'C_DOCTYPE_ID', 'SALESREP_ID', 'DOCACTION', 'DOCSTATUS', 'ISAPPROVED', 'ISSOTRX']
references: ['relationships → ADEMPIERE__M_INOUT."M_INOUT_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_RMATYPE."M_RMATYPE_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_RMA."M_RMA_ID"']
accepted_values: ["DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_RMALINE](../target/silver/tables/adempiere__m_rmaline.md)

```yaml
relation: silver_ADEMPIERE.M_RMALINE
source: ADEMPIERE.M_RMALINE
grain: ['M_RMALINE_ID']
refresh: 0 * * * * (full)
not_null: ['M_RMALINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_RMA_ID', 'QTY', 'PROCESSED', 'LINE', 'C_TAX_ID']
references: ['relationships → ADEMPIERE__M_RMA."M_RMA_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID"', 'relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID"', 'relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_RMATAX](../target/silver/tables/adempiere__m_rmatax.md)

```yaml
relation: silver_ADEMPIERE.M_RMATAX
source: ADEMPIERE.M_RMATAX
grain: ['C_TAX_ID', 'M_RMA_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_TAX_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTAXINCLUDED', 'M_RMA_ID', 'PROCESSED', 'TAXAMT', 'TAXBASEAMT', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_TAX."C_TAX_ID"', 'relationships → ADEMPIERE__M_RMA."M_RMA_ID"', 'relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_RMATYPE](../target/silver/tables/adempiere__m_rmatype.md)

```yaml
relation: silver_ADEMPIERE.M_RMATYPE
source: ADEMPIERE.M_RMATYPE
grain: ['M_RMATYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_RMATYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SERNOCTL](../target/silver/tables/adempiere__m_sernoctl.md)

```yaml
relation: silver_ADEMPIERE.M_SERNOCTL
source: ADEMPIERE.M_SERNOCTL
grain: ['M_SERNOCTL_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_SERNOCTL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'UPDATEDBY', 'NAME', 'STARTNO', 'INCREMENTNO', 'CURRENTNEXT', 'CREATEDBY', 'UPDATED']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SERNOCTLEXCLUDE](../target/silver/tables/adempiere__m_sernoctlexclude.md)

```yaml
relation: silver_ADEMPIERE.M_SERNOCTLEXCLUDE
source: ADEMPIERE.M_SERNOCTLEXCLUDE
grain: ['M_SERNOCTLEXCLUDE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_SERNOCTLEXCLUDE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_SERNOCTL_ID', 'AD_TABLE_ID', 'ISSOTRX']
references: ['relationships → ADEMPIERE__M_SERNOCTL."M_SERNOCTL_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPER](../target/silver/tables/adempiere__m_shipper.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPER
source: ADEMPIERE.M_SHIPPER
grain: ['M_SHIPPER_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_SHIPPER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID"', 'relationships → ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPERCFG](../target/silver/tables/adempiere__m_shippercfg.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPERCFG
source: ADEMPIERE.M_SHIPPERCFG
grain: ['M_SHIPPERCFG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISINTERNATIONAL', 'ISONLINE', 'ISRESIDENTIAL', 'ISSATURDAYDELIVERY', 'NAME', 'UPDATED', 'UPDATEDBY', 'M_SHIPPERCFG_ID']
references: ['relationships → ADEMPIERE__M_SHIPPINGPROCESSORCFG."M_SHIPPINGPROCESSORCFG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPERLABELS](../target/silver/tables/adempiere__m_shipperlabels.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPERLABELS
source: ADEMPIERE.M_SHIPPERLABELS
grain: ['M_SHIPPERLABELS_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISDEFAULT', 'M_SHIPPER_ID', 'M_SHIPPERLABELS_ID', 'UPDATED', 'UPDATEDBY', 'M_SHIPPERLABELSCFG_ID', 'NAME']
references: ['relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__M_SHIPPERLABELSCFG."M_SHIPPERLABELSCFG_ID"']
accepted_values: ["LABELPRINTMETHOD ∈ ['E', 'I', 'Z']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPERLABELSCFG](../target/silver/tables/adempiere__m_shipperlabelscfg.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPERLABELSCFG
source: ADEMPIERE.M_SHIPPERLABELSCFG
grain: ['M_SHIPPERLABELSCFG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISDEFAULT', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE', 'M_SHIPPERCFG_ID', 'M_SHIPPERLABELSCFG_ID']
references: ['relationships → ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID"']
accepted_values: ["LABELPRINTMETHOD ∈ ['E', 'I', 'Z']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPERPACKAGING](../target/silver/tables/adempiere__m_shipperpackaging.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPERPACKAGING
source: ADEMPIERE.M_SHIPPERPACKAGING
grain: ['M_SHIPPERPACKAGING_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISDEFAULT', 'M_SHIPPER_ID', 'M_SHIPPERPACKAGING_ID', 'UPDATED', 'UPDATEDBY', 'M_SHIPPERPACKAGINGCFG_ID', 'NAME']
references: ['relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__M_SHIPPERPACKAGINGCFG."M_SHIPPERPACKAGINGCFG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPERPACKAGINGCFG](../target/silver/tables/adempiere__m_shipperpackagingcfg.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPERPACKAGINGCFG
source: ADEMPIERE.M_SHIPPERPACKAGINGCFG
grain: ['M_SHIPPERPACKAGINGCFG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISDEFAULT', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE', 'M_SHIPPERCFG_ID', 'M_SHIPPERPACKAGINGCFG_ID']
references: ['relationships → ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPERPICKUPTYPES](../target/silver/tables/adempiere__m_shipperpickuptypes.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPERPICKUPTYPES
source: ADEMPIERE.M_SHIPPERPICKUPTYPES
grain: ['M_SHIPPERPICKUPTYPES_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISDEFAULT', 'M_SHIPPER_ID', 'M_SHIPPERPICKUPTYPES_ID', 'UPDATED', 'UPDATEDBY', 'M_SHIPPERPICKUPTYPESCFG_ID', 'NAME']
references: ['relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__M_SHIPPERPICKUPTYPESCFG."M_SHIPPERPICKUPTYPESCFG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPERPICKUPTYPESCFG](../target/silver/tables/adempiere__m_shipperpickuptypescfg.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPERPICKUPTYPESCFG
source: ADEMPIERE.M_SHIPPERPICKUPTYPESCFG
grain: ['M_SHIPPERPICKUPTYPESCFG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISDEFAULT', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE', 'M_SHIPPERCFG_ID', 'M_SHIPPERPICKUPTYPESCFG_ID']
references: ['relationships → ADEMPIERE__M_SHIPPERCFG."M_SHIPPERCFG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPINGPROCESSOR](../target/silver/tables/adempiere__m_shippingprocessor.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPINGPROCESSOR
source: ADEMPIERE.M_SHIPPINGPROCESSOR
grain: ['M_SHIPPINGPROCESSOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CONNECTIONPASSWORD', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_SHIPPINGPROCESSOR_ID', 'UPDATED', 'UPDATEDBY', 'USERID', 'M_SHIPPINGPROCESSORCFG_ID', 'NAME']
references: ['relationships → ADEMPIERE__M_SHIPPINGPROCESSORCFG."M_SHIPPINGPROCESSORCFG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPINGPROCESSORCFG](../target/silver/tables/adempiere__m_shippingprocessorcfg.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPINGPROCESSORCFG
source: ADEMPIERE.M_SHIPPINGPROCESSORCFG
grain: ['M_SHIPPINGPROCESSORCFG_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'HOSTADDRESS', 'HOSTPORT', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'M_SHIPPINGPROCESSORCFG_ID']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPINGTRANSACTION](../target/silver/tables/adempiere__m_shippingtransaction.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPINGTRANSACTION
source: ADEMPIERE.M_SHIPPINGTRANSACTION
grain: ['M_SHIPPINGTRANSACTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['ACTION', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CASHONDELIVERY', 'CREATED', 'CREATEDBY', 'DELIVERYCONFIRMATION', 'ISACCESSIBLE', 'ISACTIVE', 'ISADDEDHANDLING', 'ISCARGOAIRCRAFTONLY', 'ISDRYICE', 'ISDUTIABLE', 'ISFUTUREDAYSHIPMENT', 'ISHAZMAT', 'ISHOLDATLOCATION', 'ISIGNOREZIPNOTFOUND', 'ISIGNOREZIPSTATENOTMATCH', 'ISRESIDENTIAL', 'ISSATURDAYDELIVERY', 'ISSATURDAYPICKUP', 'ISVERBALCONFIRMATION', 'M_SHIPPER_ID', 'M_SHIPPINGTRANSACTION_ID', 'PROCESSED', 'UPDATED', 'UPDATEDBY', 'ISALTERNATERETURNADDRESS', 'ISPRIVILEDGEDRATE']
references: ['relationships → ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_INOUT."M_INOUT_ID"', 'relationships → ADEMPIERE__M_PACKAGE."M_PACKAGE_ID"', 'relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID"', 'relationships → ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID"', 'relationships → ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID"', 'relationships → ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID"', 'relationships → ADEMPIERE__M_SHIPPINGPROCESSOR."M_SHIPPINGPROCESSOR_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"', 'relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID"']
accepted_values: ["ACTION ∈ ['PS', 'RI', 'VS']", "DELIVERYCONFIRMATIONTYPE ∈ ['ADULT', 'DIRECT', 'INDIRECT', 'SERVICE_DEFAULT']", "DOTHAZARDCLASSORDIVISION ∈ ['1', '2', '2.1', '2.2', '3', '4', '4.1', '4.2', '4.3', '5', '5.1', '5.2', '6', '6.1', '6.2', '7', '8', '9']", "FOB ∈ ['A_DFOBO', 'B_EXW', 'CFR', 'CIF', 'CIP', 'CPT', 'DAF', 'DDP', 'DDU', 'DEQ', 'DES', 'DFOBD', 'EXW', 'FAS', 'FCA', 'FOB']", "FREIGHTCHARGES ∈ ['A_Col', 'B_3P', 'C_Con', 'D_PP', 'E_PPB']", "HOMEDELIVERYPREMIUMTYPE ∈ ['APPOINTMENT', 'DATE_CERTAIN', 'EVENING']", "INSURANCE ∈ ['1', '2']", "NOTIFICATIONTYPE ∈ ['RE', 'RS', 'SE']", "PAYMENTRULE ∈ ['B', 'D', 'K', 'M', 'P', 'S', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SHIPPINGTRANSACTIONLINE](../target/silver/tables/adempiere__m_shippingtransactionline.md)

```yaml
relation: silver_ADEMPIERE.M_SHIPPINGTRANSACTIONLINE
source: ADEMPIERE.M_SHIPPINGTRANSACTIONLINE
grain: ['M_SHIPPINGTRANSACTIONLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_SHIPPINGTRANSACTION_ID', 'M_SHIPPINGTRANSACTIONLINE_ID', 'PROCESSED', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_SHIPPINGTRANSACTION."M_SHIPPINGTRANSACTION_ID"', 'relationships → ADEMPIERE__M_PACKAGEMPS."M_PACKAGEMPS_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_STORAGEONHAND](../target/silver/tables/adempiere__m_storageonhand.md)

```yaml
relation: silver_ADEMPIERE.M_STORAGEONHAND
source: ADEMPIERE.M_STORAGEONHAND
grain: ['M_PRODUCT_ID', 'M_LOCATOR_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'DATEMATERIALPOLICY']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_ATTRIBUTESETINSTANCE_ID', 'M_LOCATOR_ID', 'M_PRODUCT_ID', 'QTYONHAND', 'UPDATED', 'UPDATEDBY', 'DATEMATERIALPOLICY']
references: ['relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_STORAGERESERVATION](../target/silver/tables/adempiere__m_storagereservation.md)

```yaml
relation: silver_ADEMPIERE.M_STORAGERESERVATION
source: ADEMPIERE.M_STORAGERESERVATION
grain: ['M_PRODUCT_ID', 'M_WAREHOUSE_ID', 'ISSOTRX', 'M_ATTRIBUTESETINSTANCE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISSOTRX', 'M_ATTRIBUTESETINSTANCE_ID', 'M_PRODUCT_ID', 'M_WAREHOUSE_ID', 'QTY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_SUBSTITUTE](../target/silver/tables/adempiere__m_substitute.md)

```yaml
relation: silver_ADEMPIERE.M_SUBSTITUTE
source: ADEMPIERE.M_SUBSTITUTE
grain: ['M_PRODUCT_ID', 'SUBSTITUTE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCT_ID', 'SUBSTITUTE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_TRANSACTION](../target/silver/tables/adempiere__m_transaction.md)

```yaml
relation: silver_ADEMPIERE.M_TRANSACTION
source: ADEMPIERE.M_TRANSACTION
grain: ['M_TRANSACTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_TRANSACTION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'MOVEMENTTYPE', 'M_LOCATOR_ID', 'M_PRODUCT_ID', 'MOVEMENTDATE', 'MOVEMENTQTY', 'M_ATTRIBUTESETINSTANCE_ID']
references: ['relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID"', 'relationships → ADEMPIERE__M_MOVEMENTLINE."M_MOVEMENTLINE_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID"', 'relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID"']
accepted_values: ["MOVEMENTTYPE ∈ ['C+', 'C-', 'I+', 'I-', 'M+', 'M-', 'P+', 'P-', 'V+', 'V-', 'W+', 'W-']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_TRANSACTIONALLOCATION](../target/silver/tables/adempiere__m_transactionallocation.md)

```yaml
relation: silver_ADEMPIERE.M_TRANSACTIONALLOCATION
source: ADEMPIERE.M_TRANSACTIONALLOCATION
grain: ['M_TRANSACTION_ID', 'ALLOCATIONSTRATEGYTYPE']
refresh: 0 * * * * (incremental)
not_null: ['M_TRANSACTION_ID', 'ALLOCATIONSTRATEGYTYPE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_PRODUCT_ID', 'M_ATTRIBUTESETINSTANCE_ID', 'ISALLOCATED', 'QTY', 'ISMANUAL']
references: ['relationships → ADEMPIERE__M_TRANSACTION."M_TRANSACTION_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID"', 'relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID"', 'relationships → ADEMPIERE__M_TRANSACTION."M_TRANSACTION_ID"', 'relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID"', 'relationships → ADEMPIERE__M_PRODUCTIONLINE."M_PRODUCTIONLINE_ID"', 'relationships → ADEMPIERE__M_INVENTORYLINE."M_INVENTORYLINE_ID"']
accepted_values: ["ALLOCATIONSTRATEGYTYPE ∈ ['F', 'L']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_WAREHOUSE](../target/silver/tables/adempiere__m_warehouse.md)

```yaml
relation: silver_ADEMPIERE.M_WAREHOUSE
source: ADEMPIERE.M_WAREHOUSE
grain: ['M_WAREHOUSE_ID']
refresh: 0 * * * * (full)
not_null: ['M_WAREHOUSE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'C_LOCATION_ID', 'SEPARATOR', 'ISDISALLOWNEGATIVEINV']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__M_WAREHOUSE_ACCT](../target/silver/tables/adempiere__m_warehouse_acct.md)

```yaml
relation: silver_ADEMPIERE.M_WAREHOUSE_ACCT
source: ADEMPIERE.M_WAREHOUSE_ACCT
grain: ['M_WAREHOUSE_ID', 'C_ACCTSCHEMA_ID']
refresh: 0 * * * * (full)
not_null: ['M_WAREHOUSE_ID', 'C_ACCTSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'W_DIFFERENCES_ACCT']
references: ['relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_ACHIEVEMENT](../target/silver/tables/adempiere__pa_achievement.md)

```yaml
relation: silver_ADEMPIERE.PA_ACHIEVEMENT
source: ADEMPIERE.PA_ACHIEVEMENT
grain: ['PA_ACHIEVEMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_ACHIEVEMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'SEQNO', 'PA_MEASURE_ID', 'MANUALACTUAL', 'ISACHIEVED']
references: ['relationships → ADEMPIERE__PA_MEASURE."PA_MEASURE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_BENCHMARK](../target/silver/tables/adempiere__pa_benchmark.md)

```yaml
relation: silver_ADEMPIERE.PA_BENCHMARK
source: ADEMPIERE.PA_BENCHMARK
grain: ['PA_BENCHMARK_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_BENCHMARK_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ACCUMULATIONTYPE']
accepted_values: ["ACCUMULATIONTYPE ∈ ['A', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_BENCHMARKDATA](../target/silver/tables/adempiere__pa_benchmarkdata.md)

```yaml
relation: silver_ADEMPIERE.PA_BENCHMARKDATA
source: ADEMPIERE.PA_BENCHMARKDATA
grain: ['PA_BENCHMARKDATA_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_BENCHMARKDATA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PA_BENCHMARK_ID', 'BENCHMARKDATE', 'BENCHMARKVALUE']
references: ['relationships → ADEMPIERE__PA_BENCHMARK."PA_BENCHMARK_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_COLORSCHEMA](../target/silver/tables/adempiere__pa_colorschema.md)

```yaml
relation: silver_ADEMPIERE.PA_COLORSCHEMA
source: ADEMPIERE.PA_COLORSCHEMA
grain: ['PA_COLORSCHEMA_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_COLORSCHEMA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'MARK1PERCENT', 'AD_PRINTCOLOR1_ID', 'MARK2PERCENT', 'AD_PRINTCOLOR2_ID', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_DASHBOARDCONTENT](../target/silver/tables/adempiere__pa_dashboardcontent.md)

```yaml
relation: silver_ADEMPIERE.PA_DASHBOARDCONTENT
source: ADEMPIERE.PA_DASHBOARDCONTENT
grain: ['PA_DASHBOARDCONTENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_DASHBOARDCONTENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISACTIVE', 'NAME', 'ISCOLLAPSIBLE', 'ISSHOWINDASHBOARD', 'ISEMBEDREPORTCONTENT', 'ISCOLLAPSEDBYDEFAULT', 'ISSHOWTITLE', 'ISMAXIMIZABLE']
references: ['relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_CHART."AD_CHART_ID"', 'relationships → ADEMPIERE__AD_STATUSLINE."AD_STATUSLINE_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"']
accepted_values: ["GOALDISPLAY ∈ ['C', 'G', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_DASHBOARDCONTENT_ACCESS](../target/silver/tables/adempiere__pa_dashboardcontent_access.md)

```yaml
relation: silver_ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS
source: ADEMPIERE.PA_DASHBOARDCONTENT_ACCESS
grain: ['PA_DASHBOARDCONTENT_ACCESS_ID']
refresh: 0 * * * * (incremental)
not_null: ['CREATED', 'PA_DASHBOARDCONTENT_ACCESS_ID', 'UPDATED']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_DASHBOARDCONTENT_TRL](../target/silver/tables/adempiere__pa_dashboardcontent_trl.md)

```yaml
relation: silver_ADEMPIERE.PA_DASHBOARDCONTENT_TRL
source: ADEMPIERE.PA_DASHBOARDCONTENT_TRL
grain: ['AD_LANGUAGE', 'PA_DASHBOARDCONTENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'PA_DASHBOARDCONTENT_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_DASHBOARDPREFERENCE](../target/silver/tables/adempiere__pa_dashboardpreference.md)

```yaml
relation: silver_ADEMPIERE.PA_DASHBOARDPREFERENCE
source: ADEMPIERE.PA_DASHBOARDPREFERENCE
grain: ['PA_DASHBOARDPREFERENCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_ROLE_ID', 'AD_USER_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISCOLLAPSEDBYDEFAULT', 'ISSHOWINDASHBOARD', 'PA_DASHBOARDCONTENT_ID', 'PA_DASHBOARDPREFERENCE_ID', 'UPDATED', 'UPDATEDBY', 'FLEXGROW']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_DOCUMENTSTATUS](../target/silver/tables/adempiere__pa_documentstatus.md)

```yaml
relation: silver_ADEMPIERE.PA_DOCUMENTSTATUS
source: ADEMPIERE.PA_DOCUMENTSTATUS
grain: ['PA_DOCUMENTSTATUS_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_DOCUMENTSTATUS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISACTIVE', 'SEQNO', 'AD_TABLE_ID', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID"', 'relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID"', 'relationships → ADEMPIERE__AD_PRINTFONT."AD_PRINTFONT_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_DOCUMENTSTATUSACCESS](../target/silver/tables/adempiere__pa_documentstatusaccess.md)

```yaml
relation: silver_ADEMPIERE.PA_DOCUMENTSTATUSACCESS
source: ADEMPIERE.PA_DOCUMENTSTATUSACCESS
grain: ['PA_DOCUMENTSTATUSACCESS_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_DOCUMENTSTATUSACCESS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__PA_DOCUMENTSTATUS."PA_DOCUMENTSTATUS_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_DOCUMENTSTATUS_TRL](../target/silver/tables/adempiere__pa_documentstatus_trl.md)

```yaml
relation: silver_ADEMPIERE.PA_DOCUMENTSTATUS_TRL
source: ADEMPIERE.PA_DOCUMENTSTATUS_TRL
grain: ['PA_DOCUMENTSTATUS_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'PA_DOCUMENTSTATUS_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__PA_DOCUMENTSTATUS."PA_DOCUMENTSTATUS_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_GOAL](../target/silver/tables/adempiere__pa_goal.md)

```yaml
relation: silver_ADEMPIERE.PA_GOAL
source: ADEMPIERE.PA_GOAL
grain: ['PA_GOAL_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_GOAL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'SEQNO', 'NAME', 'PA_COLORSCHEMA_ID', 'ISSUMMARY', 'MEASURETARGET', 'MEASURESCOPE', 'CHARTTYPE']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__PA_COLORSCHEMA."PA_COLORSCHEMA_ID"', 'relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID"', 'relationships → ADEMPIERE__PA_MEASURE."PA_MEASURE_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"']
accepted_values: ["MEASURESCOPE ∈ ['0', '1', '3', '5', '7', '8']", "MEASUREDISPLAY ∈ ['0', '1', '3', '5', '7', '8']", "CHARTTYPE ∈ ['AC', 'BC', 'LC', 'PC', 'RC', 'WC']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_GOALRESTRICTION](../target/silver/tables/adempiere__pa_goalrestriction.md)

```yaml
relation: silver_ADEMPIERE.PA_GOALRESTRICTION
source: ADEMPIERE.PA_GOALRESTRICTION
grain: ['PA_GOALRESTRICTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_GOALRESTRICTION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'GOALRESTRICTIONTYPE', 'PA_GOAL_ID']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"']
accepted_values: ["GOALRESTRICTIONTYPE ∈ ['B', 'C', 'G', 'O', 'P']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_HIERARCHY](../target/silver/tables/adempiere__pa_hierarchy.md)

```yaml
relation: silver_ADEMPIERE.PA_HIERARCHY
source: ADEMPIERE.PA_HIERARCHY
grain: ['PA_HIERARCHY_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_HIERARCHY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'AD_TREE_ORG_ID', 'AD_TREE_BPARTNER_ID', 'AD_TREE_PROJECT_ID', 'AD_TREE_SALESREGION_ID', 'AD_TREE_PRODUCT_ID', 'AD_TREE_CAMPAIGN_ID', 'AD_TREE_ACTIVITY_ID', 'AD_TREE_ACCOUNT_ID']
references: ['relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"', 'relationships → ADEMPIERE__AD_TREE."AD_TREE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_MEASURE](../target/silver/tables/adempiere__pa_measure.md)

```yaml
relation: silver_ADEMPIERE.PA_MEASURE
source: ADEMPIERE.PA_MEASURE
grain: ['PA_MEASURE_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_MEASURE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'MEASURETYPE', 'MEASUREDATATYPE']
references: ['relationships → ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID"', 'relationships → ADEMPIERE__PA_BENCHMARK."PA_BENCHMARK_ID"', 'relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID"', 'relationships → ADEMPIERE__PA_HIERARCHY."PA_HIERARCHY_ID"', 'relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID"', 'relationships → ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID"']
accepted_values: ["MEASURETYPE ∈ ['A', 'C', 'M', 'P', 'Q', 'R', 'U']", "MEASUREDATATYPE ∈ ['S', 'T']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_MEASURECALC](../target/silver/tables/adempiere__pa_measurecalc.md)

```yaml
relation: silver_ADEMPIERE.PA_MEASURECALC
source: ADEMPIERE.PA_MEASURECALC
grain: ['PA_MEASURECALC_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_MEASURECALC_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'SELECTCLAUSE', 'WHERECLAUSE', 'DATECOLUMN', 'ORGCOLUMN', 'AD_TABLE_ID', 'KEYCOLUMN', 'ENTITYTYPE']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_RATIO](../target/silver/tables/adempiere__pa_ratio.md)

```yaml
relation: silver_ADEMPIERE.PA_RATIO
source: ADEMPIERE.PA_RATIO
grain: ['PA_RATIO_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_RATIO_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'C_ACCTSCHEMA_ID']
references: ['relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_RATIOELEMENT](../target/silver/tables/adempiere__pa_ratioelement.md)

```yaml
relation: silver_ADEMPIERE.PA_RATIOELEMENT
source: ADEMPIERE.PA_RATIOELEMENT
grain: ['PA_RATIOELEMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_RATIOELEMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PA_RATIO_ID', 'RATIOOPERAND', 'RATIOELEMENTTYPE', 'SEQNO']
references: ['relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID"', 'relationships → ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID"']
accepted_values: ["RATIOOPERAND ∈ ['D', 'M', 'N', 'P']", "RATIOELEMENTTYPE ∈ ['A', 'C', 'R', 'X']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_REPORT](../target/silver/tables/adempiere__pa_report.md)

```yaml
relation: silver_ADEMPIERE.PA_REPORT
source: ADEMPIERE.PA_REPORT
grain: ['PA_REPORT_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_REPORT_ID', 'AD_CLIENT_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PA_REPORTLINESET_ID', 'PA_REPORTCOLUMNSET_ID', 'C_ACCTSCHEMA_ID', 'C_CALENDAR_ID', 'PROCESSING', 'LISTSOURCES', 'LISTTRX', 'EXCLUDEADJUSTMENTPERIODS']
references: ['relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__PA_REPORTLINESET."PA_REPORTLINESET_ID"', 'relationships → ADEMPIERE__PA_REPORTCOLUMNSET."PA_REPORTCOLUMNSET_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID"', 'relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__PA_REPORTCUBE."PA_REPORTCUBE_ID"']
accepted_values: ["EXCLUDEADJUSTMENTPERIODS ∈ ['0', '1', '2']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_REPORTCOLUMN](../target/silver/tables/adempiere__pa_reportcolumn.md)

```yaml
relation: silver_ADEMPIERE.PA_REPORTCOLUMN
source: ADEMPIERE.PA_REPORTCOLUMN
grain: ['PA_REPORTCOLUMN_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_REPORTCOLUMN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'PA_REPORTCOLUMNSET_ID', 'NAME', 'SEQNO', 'ISPRINTED', 'POSTINGTYPE', 'COLUMNTYPE', 'ISINCLUDENULLSORG', 'ISINCLUDENULLSELEMENTVALUE', 'ISINCLUDENULLSBPARTNER', 'ISINCLUDENULLSPRODUCT', 'ISINCLUDENULLSLOCATION', 'ISINCLUDENULLSPROJECT', 'ISINCLUDENULLSSALESREGION', 'ISINCLUDENULLSACTIVITY', 'ISINCLUDENULLSCAMPAIGN', 'ISINCLUDENULLSUSERELEMENT1', 'ISINCLUDENULLSUSERELEMENT2', 'ISINCLUDENULLSORGTRX']
references: ['relationships → ADEMPIERE__PA_REPORTCOLUMNSET."PA_REPORTCOLUMNSET_ID"', 'relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__PA_REPORTCOLUMN."PA_REPORTCOLUMN_ID"', 'relationships → ADEMPIERE__PA_REPORTCOLUMN."PA_REPORTCOLUMN_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
accepted_values: ["POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']", "COLUMNTYPE ∈ ['C', 'R', 'S']", "CURRENCYTYPE ∈ ['A', 'S']", "CALCULATIONTYPE ∈ ['A', 'P', 'R', 'S']", "ELEMENTTYPE ∈ ['AC', 'AY', 'BP', 'CO', 'LF', 'LT', 'MC', 'OO', 'OT', 'PJ', 'PR', 'SA', 'SR', 'U1', 'U2', 'X1', 'X2']", "FACTOR ∈ ['M', 'k']", "PAPERIODTYPE ∈ ['N', 'P', 'T', 'Y']", "PAAMOUNTTYPE ∈ ['B', 'C', 'D', 'Q', 'R', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_REPORTCOLUMNSET](../target/silver/tables/adempiere__pa_reportcolumnset.md)

```yaml
relation: silver_ADEMPIERE.PA_REPORTCOLUMNSET
source: ADEMPIERE.PA_REPORTCOLUMNSET
grain: ['PA_REPORTCOLUMNSET_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_REPORTCOLUMNSET_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PROCESSING']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_REPORTCOLUMN_TRL](../target/silver/tables/adempiere__pa_reportcolumn_trl.md)

```yaml
relation: silver_ADEMPIERE.PA_REPORTCOLUMN_TRL
source: ADEMPIERE.PA_REPORTCOLUMN_TRL
grain: ['PA_REPORTCOLUMN_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'PA_REPORTCOLUMN_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__PA_REPORTCOLUMN."PA_REPORTCOLUMN_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_REPORTCUBE](../target/silver/tables/adempiere__pa_reportcube.md)

```yaml
relation: silver_ADEMPIERE.PA_REPORTCUBE
source: ADEMPIERE.PA_REPORTCUBE
grain: ['PA_REPORTCUBE_ID']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_CALENDAR_ID', 'CREATED', 'CREATEDBY', 'NAME', 'PA_REPORTCUBE_ID', 'UPDATED', 'UPDATEDBY', 'PROCESSING']
references: ['relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_REPORTLINE](../target/silver/tables/adempiere__pa_reportline.md)

```yaml
relation: silver_ADEMPIERE.PA_REPORTLINE
source: ADEMPIERE.PA_REPORTLINE
grain: ['PA_REPORTLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_REPORTLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'PA_REPORTLINESET_ID', 'NAME', 'SEQNO', 'ISPRINTED', 'ISSUMMARY', 'LINETYPE', 'ISINVERSEDEBITCREDITONLY']
references: ['relationships → ADEMPIERE__PA_REPORTLINESET."PA_REPORTLINESET_ID"', 'relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID"', 'relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID"', 'relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID"', 'relationships → ADEMPIERE__GL_BUDGET."GL_BUDGET_ID"']
accepted_values: ["LINETYPE ∈ ['B', 'C', 'S']", "CALCULATIONTYPE ∈ ['A', 'P', 'R', 'S']", "POSTINGTYPE ∈ ['A', 'B', 'E', 'R', 'S']", "PAAMOUNTTYPE ∈ ['B', 'C', 'D', 'Q', 'R', 'S']", "PAPERIODTYPE ∈ ['N', 'P', 'T', 'Y']", "OVERLINESTROKETYPE ∈ ['DDS', 'DDT', 'DS', 'DSD', 'DT', 'SD']", "UNDERLINESTROKETYPE ∈ ['DDS', 'DDT', 'DS', 'DSD', 'DT', 'SD']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_REPORTLINESET](../target/silver/tables/adempiere__pa_reportlineset.md)

```yaml
relation: silver_ADEMPIERE.PA_REPORTLINESET
source: ADEMPIERE.PA_REPORTLINESET
grain: ['PA_REPORTLINESET_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_REPORTLINESET_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PROCESSING']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_REPORTLINE_TRL](../target/silver/tables/adempiere__pa_reportline_trl.md)

```yaml
relation: silver_ADEMPIERE.PA_REPORTLINE_TRL
source: ADEMPIERE.PA_REPORTLINE_TRL
grain: ['PA_REPORTLINE_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'PA_REPORTLINE_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_REPORTSOURCE](../target/silver/tables/adempiere__pa_reportsource.md)

```yaml
relation: silver_ADEMPIERE.PA_REPORTSOURCE
source: ADEMPIERE.PA_REPORTSOURCE
grain: ['PA_REPORTSOURCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_REPORTSOURCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'PA_REPORTLINE_ID', 'ELEMENTTYPE', 'ISINCLUDENULLSORG', 'ISINCLUDENULLSELEMENTVALUE', 'ISINCLUDENULLSBPARTNER', 'ISINCLUDENULLSPRODUCT', 'ISINCLUDENULLSLOCATION', 'ISINCLUDENULLSPROJECT', 'ISINCLUDENULLSSALESREGION', 'ISINCLUDENULLSACTIVITY', 'ISINCLUDENULLSCAMPAIGN', 'ISINCLUDENULLSUSERELEMENT1', 'ISINCLUDENULLSUSERELEMENT2', 'ISINCLUDENULLSORGTRX']
references: ['relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_SALESREGION."C_SALESREGION_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"']
accepted_values: ["ELEMENTTYPE ∈ ['AC', 'AY', 'BP', 'CO', 'LF', 'LT', 'MC', 'OO', 'OT', 'PJ', 'PR', 'SA', 'SR', 'U1', 'U2', 'X1', 'X2']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_SLA_CRITERIA](../target/silver/tables/adempiere__pa_sla_criteria.md)

```yaml
relation: silver_ADEMPIERE.PA_SLA_CRITERIA
source: ADEMPIERE.PA_SLA_CRITERIA
grain: ['PA_SLA_CRITERIA_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_SLA_CRITERIA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISMANUAL']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_SLA_GOAL](../target/silver/tables/adempiere__pa_sla_goal.md)

```yaml
relation: silver_ADEMPIERE.PA_SLA_GOAL
source: ADEMPIERE.PA_SLA_GOAL
grain: ['PA_SLA_GOAL_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_SLA_GOAL_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PA_SLA_CRITERIA_ID', 'C_BPARTNER_ID', 'MEASURETARGET', 'MEASUREACTUAL', 'PROCESSED']
references: ['relationships → ADEMPIERE__PA_SLA_CRITERIA."PA_SLA_CRITERIA_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PA_SLA_MEASURE](../target/silver/tables/adempiere__pa_sla_measure.md)

```yaml
relation: silver_ADEMPIERE.PA_SLA_MEASURE
source: ADEMPIERE.PA_SLA_MEASURE
grain: ['PA_SLA_MEASURE_ID']
refresh: 0 * * * * (incremental)
not_null: ['PA_SLA_MEASURE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'PA_SLA_GOAL_ID', 'DATETRX', 'MEASUREACTUAL', 'PROCESSED']
references: ['relationships → ADEMPIERE__PA_SLA_GOAL."PA_SLA_GOAL_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_COST_COLLECTOR](../target/silver/tables/adempiere__pp_cost_collector.md)

```yaml
relation: silver_ADEMPIERE.PP_COST_COLLECTOR
source: ADEMPIERE.PP_COST_COLLECTOR
grain: ['PP_COST_COLLECTOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCT_ID', 'AD_ORG_ID', 'C_DOCTYPETARGET_ID', 'C_DOCTYPE_ID', 'CREATED', 'CREATEDBY', 'DATEACCT', 'ISACTIVE', 'M_LOCATOR_ID', 'M_WAREHOUSE_ID', 'MOVEMENTDATE', 'MOVEMENTQTY', 'PP_COST_COLLECTOR_ID', 'PP_ORDER_ID', 'POSTED', 'PROCESSED', 'S_RESOURCE_ID', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID', 'COSTCOLLECTORTYPE', 'DOCUMENTNO']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__PP_ORDER_BOMLINE."PP_ORDER_BOMLINE_ID"', 'relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID"', 'relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID"', 'relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID"', 'relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID"']
accepted_values: ["DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "COSTCOLLECTORTYPE ∈ ['100', '110', '120', '130', '140', '150', '160']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_COST_COLLECTORMA](../target/silver/tables/adempiere__pp_cost_collectorma.md)

```yaml
relation: silver_ADEMPIERE.PP_COST_COLLECTORMA
source: ADEMPIERE.PP_COST_COLLECTORMA
grain: ['PP_COST_COLLECTORMA_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_ATTRIBUTESETINSTANCE_ID', 'MOVEMENTQTY', 'PP_COST_COLLECTORMA_ID', 'PP_COST_COLLECTOR_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__PP_COST_COLLECTOR."PP_COST_COLLECTOR_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_MRP](../target/silver/tables/adempiere__pp_mrp.md)

```yaml
relation: silver_ADEMPIERE.PP_MRP
source: ADEMPIERE.PP_MRP
grain: ['PP_MRP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ORG_ID', 'CREATED', 'CREATEDBY', 'DATEORDERED', 'DATEPROMISED', 'ISACTIVE', 'M_WAREHOUSE_ID', 'PP_MRP_ID', 'UPDATED', 'UPDATEDBY', 'VALUE', 'AD_CLIENT_ID']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__M_FORECASTLINE."M_FORECASTLINE_ID"', 'relationships → ADEMPIERE__M_FORECAST."M_FORECAST_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_REQUISITIONLINE."M_REQUISITIONLINE_ID"', 'relationships → ADEMPIERE__M_REQUISITION."M_REQUISITION_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__PP_ORDER_BOMLINE."PP_ORDER_BOMLINE_ID"', 'relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID"', 'relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID"', 'relationships → ADEMPIERE__DD_ORDERLINE."DD_ORDERLINE_ID"']
accepted_values: ["DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "ORDERTYPE ∈ ['DOO', 'FCT', 'MOP', 'POO', 'POR', 'SOO', 'STK']", "TYPEMRP ∈ ['D', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER](../target/silver/tables/adempiere__pp_order.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER
source: ADEMPIERE.PP_ORDER
grain: ['PP_ORDER_ID']
refresh: 0 * * * * (incremental)
not_null: ['DOCUMENTNO', 'S_RESOURCE_ID', 'M_PRODUCT_ID', 'M_WAREHOUSE_ID', 'C_DOCTYPETARGET_ID', 'C_UOM_ID', 'CREATED', 'CREATEDBY', 'DATEORDERED', 'DATEPROMISED', 'DATESTARTSCHEDULE', 'DOCACTION', 'DOCSTATUS', 'ISACTIVE', 'ISAPPROVED', 'ISPRINTED', 'ISSOTRX', 'ISSELECTED', 'LINE', 'PP_ORDER_ID', 'PP_PRODUCT_BOM_ID', 'PRIORITYRULE', 'PROCESSED', 'QTYDELIVERED', 'QTYORDERED', 'QTYREJECT', 'QTYSCRAP', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID', 'YIELD', 'AD_ORG_ID', 'AD_WORKFLOW_ID']
references: ['relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"']
accepted_values: ["DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "PRIORITYRULE ∈ ['1', '3', '5', '7', '9']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_BOM](../target/silver/tables/adempiere__pp_order_bom.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_BOM
source: ADEMPIERE.PP_ORDER_BOM
grain: ['PP_ORDER_BOM_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'C_UOM_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_PRODUCT_ID', 'PP_ORDER_BOM_ID', 'PP_ORDER_ID', 'UPDATED', 'UPDATEDBY', 'VALIDFROM', 'AD_CLIENT_ID', 'VALUE']
references: ['relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID"']
accepted_values: ["BOMTYPE ∈ ['A', 'C', 'F', 'K', 'M', 'O', 'P', 'R', 'S']", "BOMUSE ∈ ['A', 'E', 'M', 'P', 'Q']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_BOMLINE](../target/silver/tables/adempiere__pp_order_bomline.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_BOMLINE
source: ADEMPIERE.PP_ORDER_BOMLINE
grain: ['PP_ORDER_BOMLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['M_PRODUCT_ID', 'C_UOM_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISCRITICAL', 'LINE', 'M_WAREHOUSE_ID', 'PP_ORDER_BOMLINE_ID', 'PP_ORDER_BOM_ID', 'PP_ORDER_ID', 'QTYBOM', 'QTYBATCH', 'QTYDELIVERED', 'QTYPOST', 'QTYREJECT', 'QTYREQUIERED', 'QTYRESERVED', 'QTYSCRAP', 'UPDATED', 'UPDATEDBY', 'VALIDFROM', 'AD_CLIENT_ID', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__PP_ORDER_BOM."PP_ORDER_BOM_ID"', 'relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["COMPONENTTYPE ∈ ['BY', 'CO', 'CP', 'OP', 'PH', 'PK', 'PL', 'TL', 'VA']", "ISSUEMETHOD ∈ ['0', '1', '2']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_BOMLINE_TRL](../target/silver/tables/adempiere__pp_order_bomline_trl.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_BOMLINE_TRL
source: ADEMPIERE.PP_ORDER_BOMLINE_TRL
grain: ['AD_LANGUAGE', 'PP_ORDER_BOMLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'PP_ORDER_BOMLINE_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__PP_ORDER_BOMLINE."PP_ORDER_BOMLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_BOM_TRL](../target/silver/tables/adempiere__pp_order_bom_trl.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_BOM_TRL
source: ADEMPIERE.PP_ORDER_BOM_TRL
grain: ['AD_LANGUAGE', 'PP_ORDER_BOM_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'PP_ORDER_BOM_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__PP_ORDER_BOM."PP_ORDER_BOM_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_COST](../target/silver/tables/adempiere__pp_order_cost.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_COST
source: ADEMPIERE.PP_ORDER_COST
grain: ['PP_ORDER_COST_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'C_ACCTSCHEMA_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_COSTTYPE_ID', 'M_PRODUCT_ID', 'PP_ORDER_COST_ID', 'PP_ORDER_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID"', 'relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID"']
accepted_values: ["COSTINGMETHOD ∈ ['A', 'F', 'I', 'L', 'S', 'U', 'i', 'p', 'x']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_NODE](../target/silver/tables/adempiere__pp_order_node.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_NODE
source: ADEMPIERE.PP_ORDER_NODE
grain: ['PP_ORDER_NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_ORG_ID', 'AD_WF_NODE_ID', 'AD_WORKFLOW_ID', 'ACTION', 'COST', 'CREATED', 'CREATEDBY', 'ENTITYTYPE', 'ISACTIVE', 'ISCENTRALLYMAINTAINED', 'JOINELEMENT', 'LIMIT', 'PP_ORDER_ID', 'PP_ORDER_NODE_ID', 'PP_ORDER_WORKFLOW_ID', 'PRIORITY', 'SPLITELEMENT', 'UPDATED', 'UPDATEDBY', 'VALUE', 'WAITINGTIME', 'WORKINGTIME', 'XPOSITION', 'AD_CLIENT_ID', 'YPOSITION']
references: ['relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__AD_FORM."AD_FORM_ID"', 'relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID"', 'relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID"', 'relationships → ADEMPIERE__AD_TASK."AD_TASK_ID"', 'relationships → ADEMPIERE__AD_WF_BLOCK."AD_WF_BLOCK_ID"', 'relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID"', 'relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID"', 'relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID"', 'relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"']
accepted_values: ["ACTION ∈ ['B', 'C', 'D', 'F', 'I', 'M', 'P', 'R', 'T', 'V', 'W', 'X', 'Z']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']", "DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "FINISHMODE ∈ ['A', 'M']", "JOINELEMENT ∈ ['A', 'X']", "SPLITELEMENT ∈ ['A', 'X']", "STARTMODE ∈ ['A', 'M']", "SUBFLOWEXECUTION ∈ ['A', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_NODENEXT](../target/silver/tables/adempiere__pp_order_nodenext.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_NODENEXT
source: ADEMPIERE.PP_ORDER_NODENEXT
grain: ['PP_ORDER_NODENEXT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_WF_NODE_ID', 'CREATED', 'ENTITYTYPE', 'ISACTIVE', 'PP_ORDER_ID', 'PP_ORDER_NODENEXT_ID', 'PP_ORDER_NODE_ID', 'SEQNO', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID"', 'relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID"', 'relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_NODE_ASSET](../target/silver/tables/adempiere__pp_order_node_asset.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_NODE_ASSET
source: ADEMPIERE.PP_ORDER_NODE_ASSET
grain: ['PP_ORDER_NODE_ASSET_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'A_ASSET_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'PP_ORDER_ID', 'PP_ORDER_NODE_ASSET_ID', 'PP_ORDER_NODE_ID', 'PP_ORDER_WORKFLOW_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID"', 'relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID"', 'relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_NODE_PRODUCT](../target/silver/tables/adempiere__pp_order_node_product.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_NODE_PRODUCT
source: ADEMPIERE.PP_ORDER_NODE_PRODUCT
grain: ['PP_ORDER_NODE_PRODUCT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_PRODUCT_ID', 'PP_ORDER_ID', 'PP_ORDER_NODE_ID', 'PP_ORDER_NODE_PRODUCT_ID', 'PP_ORDER_WORKFLOW_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID"', 'relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID"', 'relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_NODE_TRL](../target/silver/tables/adempiere__pp_order_node_trl.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_NODE_TRL
source: ADEMPIERE.PP_ORDER_NODE_TRL
grain: ['AD_LANGUAGE', 'PP_ORDER_NODE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'PP_ORDER_NODE_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_WORKFLOW](../target/silver/tables/adempiere__pp_order_workflow.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_WORKFLOW
source: ADEMPIERE.PP_ORDER_WORKFLOW
grain: ['PP_ORDER_WORKFLOW_ID']
refresh: 0 * * * * (incremental)
not_null: ['NAME', 'AD_WORKFLOW_ID', 'ACCESSLEVEL', 'AUTHOR', 'CREATED', 'CREATEDBY', 'DURATION', 'DURATIONUNIT', 'ENTITYTYPE', 'ISACTIVE', 'LIMIT', 'PP_ORDER_ID', 'PP_ORDER_WORKFLOW_ID', 'PRIORITY', 'PUBLISHSTATUS', 'UPDATED', 'UPDATEDBY', 'VERSION', 'WAITINGTIME', 'AD_CLIENT_ID', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__AD_WF_RESPONSIBLE."AD_WF_RESPONSIBLE_ID"', 'relationships → ADEMPIERE__AD_WORKFLOWPROCESSOR."AD_WORKFLOWPROCESSOR_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID"', 'relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID"', 'relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID"']
accepted_values: ["WORKFLOWTYPE ∈ ['M', 'Q', 'S', 'T']", "ACCESSLEVEL ∈ ['1', '2', '3', '4', '6', '7']", "DURATIONUNIT ∈ ['D', 'M', 'Y', 'h', 'm', 's']", "PROCESSTYPE ∈ ['BF', 'CF', 'DR', 'JS', 'MR', 'PL']", "PUBLISHSTATUS ∈ ['R', 'T', 'U', 'V']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_ORDER_WORKFLOW_TRL](../target/silver/tables/adempiere__pp_order_workflow_trl.md)

```yaml
relation: silver_ADEMPIERE.PP_ORDER_WORKFLOW_TRL
source: ADEMPIERE.PP_ORDER_WORKFLOW_TRL
grain: ['AD_LANGUAGE', 'PP_ORDER_WORKFLOW_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'PP_ORDER_WORKFLOW_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_PRODUCT_BOM](../target/silver/tables/adempiere__pp_product_bom.md)

```yaml
relation: silver_ADEMPIERE.PP_PRODUCT_BOM
source: ADEMPIERE.PP_PRODUCT_BOM
grain: ['PP_PRODUCT_BOM_ID']
refresh: 0 * * * * (incremental)
not_null: ['VALUE', 'NAME', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'AD_CLIENT_ID', 'M_PRODUCT_ID', 'PP_PRODUCT_BOM_ID', 'UPDATED', 'UPDATEDBY', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"']
accepted_values: ["BOMTYPE ∈ ['A', 'C', 'F', 'K', 'M', 'O', 'P', 'R', 'S']", "BOMUSE ∈ ['A', 'E', 'M', 'P', 'Q']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_PRODUCT_BOMLINE](../target/silver/tables/adempiere__pp_product_bomline.md)

```yaml
relation: silver_ADEMPIERE.PP_PRODUCT_BOMLINE
source: ADEMPIERE.PP_PRODUCT_BOMLINE
grain: ['PP_PRODUCT_BOMLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'LINE', 'M_PRODUCT_ID', 'PP_PRODUCT_BOMLINE_ID', 'PP_PRODUCT_BOM_ID', 'UPDATED', 'UPDATEDBY', 'AD_CLIENT_ID']
references: ['relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID"', 'relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID"']
accepted_values: ["COMPONENTTYPE ∈ ['BY', 'CO', 'CP', 'OP', 'PH', 'PK', 'PL', 'TL', 'VA']", "ISSUEMETHOD ∈ ['0', '1', '2']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_PRODUCT_BOMLINE_TRL](../target/silver/tables/adempiere__pp_product_bomline_trl.md)

```yaml
relation: silver_ADEMPIERE.PP_PRODUCT_BOMLINE_TRL
source: ADEMPIERE.PP_PRODUCT_BOMLINE_TRL
grain: ['AD_LANGUAGE', 'PP_PRODUCT_BOMLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'PP_PRODUCT_BOMLINE_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__PP_PRODUCT_BOMLINE."PP_PRODUCT_BOMLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_PRODUCT_BOM_TRL](../target/silver/tables/adempiere__pp_product_bom_trl.md)

```yaml
relation: silver_ADEMPIERE.PP_PRODUCT_BOM_TRL
source: ADEMPIERE.PP_PRODUCT_BOM_TRL
grain: ['AD_LANGUAGE', 'PP_PRODUCT_BOM_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'PP_PRODUCT_BOM_ID', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_PRODUCT_PLANNING](../target/silver/tables/adempiere__pp_product_planning.md)

```yaml
relation: silver_ADEMPIERE.PP_PRODUCT_PLANNING
source: ADEMPIERE.PP_PRODUCT_PLANNING
grain: ['PP_PRODUCT_PLANNING_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISCREATEPLAN', 'ISISSUE', 'ISPHANTOM', 'ISREQUIREDMRP', 'M_PRODUCT_ID', 'PP_PRODUCT_PLANNING_ID', 'UPDATED', 'UPDATEDBY', 'ISREQUIREDDRP']
references: ['relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID"', 'relationships → ADEMPIERE__DD_NETWORKDISTRIBUTION."DD_NETWORKDISTRIBUTION_ID"']
accepted_values: ["ORDER_POLICY ∈ ['FOQ', 'LFL', 'POQ']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_WF_NODE_ASSET](../target/silver/tables/adempiere__pp_wf_node_asset.md)

```yaml
relation: silver_ADEMPIERE.PP_WF_NODE_ASSET
source: ADEMPIERE.PP_WF_NODE_ASSET
grain: ['PP_WF_NODE_ASSET_ID']
refresh: 0 * * * * (incremental)
not_null: ['PP_WF_NODE_ASSET_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISACTIVE', 'AD_WF_NODE_ID', 'A_ASSET_ID', 'SEQNO']
references: ['relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__PP_WF_NODE_PRODUCT](../target/silver/tables/adempiere__pp_wf_node_product.md)

```yaml
relation: silver_ADEMPIERE.PP_WF_NODE_PRODUCT
source: ADEMPIERE.PP_WF_NODE_PRODUCT
grain: ['PP_WF_NODE_PRODUCT_ID']
refresh: 0 * * * * (incremental)
not_null: ['ENTITYTYPE', 'AD_WF_NODE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'M_PRODUCT_ID', 'PP_WF_NODE_PRODUCT_ID', 'UPDATED', 'AD_CLIENT_ID', 'UPDATEDBY', 'AD_ORG_ID']
references: ['relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE"', 'relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
accepted_values: ["CONFIGURATIONLEVEL ∈ ['C', 'O', 'S']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__QM_SPECIFICATION](../target/silver/tables/adempiere__qm_specification.md)

```yaml
relation: silver_ADEMPIERE.QM_SPECIFICATION
source: ADEMPIERE.QM_SPECIFICATION
grain: ['QM_SPECIFICATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['QM_SPECIFICATION_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_PRODUCT_ID', 'M_ATTRIBUTESET_ID', 'AD_CLIENT_ID']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID"', 'relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID"', 'relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__QM_SPECIFICATIONLINE](../target/silver/tables/adempiere__qm_specificationline.md)

```yaml
relation: silver_ADEMPIERE.QM_SPECIFICATIONLINE
source: ADEMPIERE.QM_SPECIFICATIONLINE
grain: ['QM_SPECIFICATIONLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['QM_SPECIFICATIONLINE_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'M_ATTRIBUTE_ID', 'ANDOR', 'OPERATION', 'AD_CLIENT_ID']
references: ['relationships → ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID"', 'relationships → ADEMPIERE__QM_SPECIFICATION."QM_SPECIFICATION_ID"']
accepted_values: ["ANDOR ∈ ['A', 'O']", "OPERATION ∈ ['!=', '<<', '<=', '==', '>=', '>>', 'AB', 'SQ', '~~']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_CATEGORY](../target/silver/tables/adempiere__r_category.md)

```yaml
relation: silver_ADEMPIERE.R_CATEGORY
source: ADEMPIERE.R_CATEGORY
grain: ['R_CATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_CATEGORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_CATEGORYUPDATES](../target/silver/tables/adempiere__r_categoryupdates.md)

```yaml
relation: silver_ADEMPIERE.R_CATEGORYUPDATES
source: ADEMPIERE.R_CATEGORYUPDATES
grain: ['AD_USER_ID', 'R_CATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USER_ID', 'R_CATEGORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISSELFSERVICE']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__R_CATEGORY."R_CATEGORY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_CONTACTINTEREST](../target/silver/tables/adempiere__r_contactinterest.md)

```yaml
relation: silver_ADEMPIERE.R_CONTACTINTEREST
source: ADEMPIERE.R_CONTACTINTEREST
grain: ['AD_USER_ID', 'R_INTERESTAREA_ID']
refresh: 0 * * * * (full)
not_null: ['R_INTERESTAREA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_USER_ID']
references: ['relationships → ADEMPIERE__R_INTERESTAREA."R_INTERESTAREA_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_GROUP](../target/silver/tables/adempiere__r_group.md)

```yaml
relation: silver_ADEMPIERE.R_GROUP
source: ADEMPIERE.R_GROUP
grain: ['R_GROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_GROUP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__M_BOM."M_BOM_ID"', 'relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID"', 'relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_GROUPUPDATES](../target/silver/tables/adempiere__r_groupupdates.md)

```yaml
relation: silver_ADEMPIERE.R_GROUPUPDATES
source: ADEMPIERE.R_GROUPUPDATES
grain: ['AD_USER_ID', 'R_GROUP_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USER_ID', 'R_GROUP_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISSELFSERVICE']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__R_GROUP."R_GROUP_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_INTERESTAREA](../target/silver/tables/adempiere__r_interestarea.md)

```yaml
relation: silver_ADEMPIERE.R_INTERESTAREA
source: ADEMPIERE.R_INTERESTAREA
grain: ['R_INTERESTAREA_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_INTERESTAREA_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISSELFSERVICE', 'VALUE']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_ISSUEKNOWN](../target/silver/tables/adempiere__r_issueknown.md)

```yaml
relation: silver_ADEMPIERE.R_ISSUEKNOWN
source: ADEMPIERE.R_ISSUEKNOWN
grain: ['R_ISSUEKNOWN_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_ISSUEKNOWN_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISSUESUMMARY', 'RELEASENO']
references: ['relationships → ADEMPIERE__R_ISSUESTATUS."R_ISSUESTATUS_ID"', 'relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID"', 'relationships → ADEMPIERE__R_ISSUERECOMMENDATION."R_ISSUERECOMMENDATION_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_ISSUEPROJECT](../target/silver/tables/adempiere__r_issueproject.md)

```yaml
relation: silver_ADEMPIERE.R_ISSUEPROJECT
source: ADEMPIERE.R_ISSUEPROJECT
grain: ['R_ISSUEPROJECT_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_ISSUEPROJECT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'SYSTEMSTATUS']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"']
accepted_values: ["SYSTEMSTATUS ∈ ['E', 'I', 'P']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_ISSUERECOMMENDATION](../target/silver/tables/adempiere__r_issuerecommendation.md)

```yaml
relation: silver_ADEMPIERE.R_ISSUERECOMMENDATION
source: ADEMPIERE.R_ISSUERECOMMENDATION
grain: ['R_ISSUERECOMMENDATION_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_ISSUERECOMMENDATION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_ISSUESOURCE](../target/silver/tables/adempiere__r_issuesource.md)

```yaml
relation: silver_ADEMPIERE.R_ISSUESOURCE
source: ADEMPIERE.R_ISSUESOURCE
grain: ['R_ISSUESOURCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_ISSUESOURCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'R_ISSUESYSTEM_ID', 'R_ISSUEPROJECT_ID', 'R_ISSUEUSER_ID']
references: ['relationships → ADEMPIERE__R_ISSUESYSTEM."R_ISSUESYSTEM_ID"', 'relationships → ADEMPIERE__R_ISSUEPROJECT."R_ISSUEPROJECT_ID"', 'relationships → ADEMPIERE__R_ISSUEUSER."R_ISSUEUSER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_ISSUESTATUS](../target/silver/tables/adempiere__r_issuestatus.md)

```yaml
relation: silver_ADEMPIERE.R_ISSUESTATUS
source: ADEMPIERE.R_ISSUESTATUS
grain: ['R_ISSUESTATUS_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_ISSUESTATUS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_ISSUESYSTEM](../target/silver/tables/adempiere__r_issuesystem.md)

```yaml
relation: silver_ADEMPIERE.R_ISSUESYSTEM
source: ADEMPIERE.R_ISSUESYSTEM
grain: ['R_ISSUESYSTEM_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_ISSUESYSTEM_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DBADDRESS', 'SYSTEMSTATUS']
references: ['relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"']
accepted_values: ["SYSTEMSTATUS ∈ ['E', 'I', 'P']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_ISSUEUSER](../target/silver/tables/adempiere__r_issueuser.md)

```yaml
relation: silver_ADEMPIERE.R_ISSUEUSER
source: ADEMPIERE.R_ISSUEUSER
grain: ['R_ISSUEUSER_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_ISSUEUSER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'USERNAME']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_MAILTEXT](../target/silver/tables/adempiere__r_mailtext.md)

```yaml
relation: silver_ADEMPIERE.R_MAILTEXT
source: ADEMPIERE.R_MAILTEXT
grain: ['R_MAILTEXT_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_MAILTEXT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISHTML']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_MAILTEXT_TRL](../target/silver/tables/adempiere__r_mailtext_trl.md)

```yaml
relation: silver_ADEMPIERE.R_MAILTEXT_TRL
source: ADEMPIERE.R_MAILTEXT_TRL
grain: ['R_MAILTEXT_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['R_MAILTEXT_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'NAME']
references: ['relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_REQUEST](../target/silver/tables/adempiere__r_request.md)

```yaml
relation: silver_ADEMPIERE.R_REQUEST
source: ADEMPIERE.R_REQUEST
grain: ['R_REQUEST_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_REQUEST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'R_REQUESTTYPE_ID', 'PRIORITY', 'DUETYPE', 'SUMMARY', 'CONFIDENTIALTYPE', 'ISESCALATED', 'ISSELFSERVICE', 'SALESREP_ID', 'PROCESSED', 'ISINVOICED', 'REQUESTAMT', 'CONFIDENTIALTYPEENTRY']
references: ['relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID"', 'relationships → ADEMPIERE__R_GROUP."R_GROUP_ID"', 'relationships → ADEMPIERE__R_CATEGORY."R_CATEGORY_ID"', 'relationships → ADEMPIERE__R_STATUS."R_STATUS_ID"', 'relationships → ADEMPIERE__R_RESOLUTION."R_RESOLUTION_ID"', 'relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__M_INOUT."M_INOUT_ID"', 'relationships → ADEMPIERE__M_RMA."M_RMA_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID"', 'relationships → ADEMPIERE__R_STANDARDRESPONSE."R_STANDARDRESPONSE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__M_CHANGEREQUEST."M_CHANGEREQUEST_ID"', 'relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID"']
accepted_values: ["PRIORITY ∈ ['1', '3', '5', '7', '9']", "PRIORITYUSER ∈ ['1', '3', '5', '7', '9']", "DUETYPE ∈ ['3', '5', '7']", "CONFIDENTIALTYPE ∈ ['A', 'C', 'I', 'P']", "CONFIDENTIALTYPEENTRY ∈ ['A', 'C', 'I', 'P']", "NEXTACTION ∈ ['F', 'N']", "TASKSTATUS ∈ ['0', '2', '4', '6', '8', '9', 'A', 'C', 'D']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_REQUESTACTION](../target/silver/tables/adempiere__r_requestaction.md)

```yaml
relation: silver_ADEMPIERE.R_REQUESTACTION
source: ADEMPIERE.R_REQUESTACTION
grain: ['R_REQUESTACTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_REQUESTACTION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'R_REQUEST_ID']
references: ['relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID"', 'relationships → ADEMPIERE__R_GROUP."R_GROUP_ID"', 'relationships → ADEMPIERE__R_CATEGORY."R_CATEGORY_ID"', 'relationships → ADEMPIERE__R_STATUS."R_STATUS_ID"', 'relationships → ADEMPIERE__R_RESOLUTION."R_RESOLUTION_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__C_ORDER."C_ORDER_ID"', 'relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID"', 'relationships → ADEMPIERE__A_ASSET."A_ASSET_ID"', 'relationships → ADEMPIERE__M_INOUT."M_INOUT_ID"', 'relationships → ADEMPIERE__M_RMA."M_RMA_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
accepted_values: ["ISESCALATED ∈ ['N', 'Y']", "CONFIDENTIALTYPE ∈ ['A', 'C', 'I', 'P']", "ISSELFSERVICE ∈ ['N', 'Y']", "PRIORITY ∈ ['1', '3', '5', '7', '9']", "PRIORITYUSER ∈ ['1', '3', '5', '7', '9']", "TASKSTATUS ∈ ['0', '2', '4', '6', '8', '9', 'A', 'C', 'D']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_REQUESTPROCESSOR](../target/silver/tables/adempiere__r_requestprocessor.md)

```yaml
relation: silver_ADEMPIERE.R_REQUESTPROCESSOR
source: ADEMPIERE.R_REQUESTPROCESSOR
grain: ['R_REQUESTPROCESSOR_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_REQUESTPROCESSOR_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'OVERDUEALERTDAYS', 'OVERDUEASSIGNDAYS', 'SUPERVISOR_ID', 'KEEPLOGDAYS', 'REMINDDAYS', 'INACTIVITYALERTDAYS', 'AD_SCHEDULE_ID']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID"', 'relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_REQUESTPROCESSOR_ROUTE](../target/silver/tables/adempiere__r_requestprocessor_route.md)

```yaml
relation: silver_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE
source: ADEMPIERE.R_REQUESTPROCESSOR_ROUTE
grain: ['R_REQUESTPROCESSOR_ROUTE_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_REQUESTPROCESSOR_ROUTE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'R_REQUESTPROCESSOR_ID', 'SEQNO', 'AD_USER_ID']
references: ['relationships → ADEMPIERE__R_REQUESTPROCESSOR."R_REQUESTPROCESSOR_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_REQUESTTYPE](../target/silver/tables/adempiere__r_requesttype.md)

```yaml
relation: silver_ADEMPIERE.R_REQUESTTYPE
source: ADEMPIERE.R_REQUESTTYPE
grain: ['R_REQUESTTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_REQUESTTYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISDEFAULT', 'ISSELFSERVICE', 'DUEDATETOLERANCE', 'ISEMAILWHENOVERDUE', 'ISEMAILWHENDUE', 'CONFIDENTIALTYPE', 'ISAUTOCHANGEREQUEST', 'ISCONFIDENTIALINFO', 'R_STATUSCATEGORY_ID', 'ISINDEXED']
references: ['relationships → ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID"']
accepted_values: ["CONFIDENTIALTYPE ∈ ['A', 'C', 'I', 'P']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_REQUESTTYPEUPDATES](../target/silver/tables/adempiere__r_requesttypeupdates.md)

```yaml
relation: silver_ADEMPIERE.R_REQUESTTYPEUPDATES
source: ADEMPIERE.R_REQUESTTYPEUPDATES
grain: ['AD_USER_ID', 'R_REQUESTTYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USER_ID', 'R_REQUESTTYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISSELFSERVICE']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_REQUESTUPDATE](../target/silver/tables/adempiere__r_requestupdate.md)

```yaml
relation: silver_ADEMPIERE.R_REQUESTUPDATE
source: ADEMPIERE.R_REQUESTUPDATE
grain: ['R_REQUESTUPDATE_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_REQUESTUPDATE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'R_REQUEST_ID', 'CONFIDENTIALTYPEENTRY']
references: ['relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
accepted_values: ["CONFIDENTIALTYPEENTRY ∈ ['A', 'C', 'I', 'P']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_REQUESTUPDATES](../target/silver/tables/adempiere__r_requestupdates.md)

```yaml
relation: silver_ADEMPIERE.R_REQUESTUPDATES
source: ADEMPIERE.R_REQUESTUPDATES
grain: ['AD_USER_ID', 'R_REQUEST_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_USER_ID', 'R_REQUEST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISSELFSERVICE']
references: ['relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_RESOLUTION](../target/silver/tables/adempiere__r_resolution.md)

```yaml
relation: silver_ADEMPIERE.R_RESOLUTION
source: ADEMPIERE.R_RESOLUTION
grain: ['R_RESOLUTION_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_RESOLUTION_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_STANDARDRESPONSE](../target/silver/tables/adempiere__r_standardresponse.md)

```yaml
relation: silver_ADEMPIERE.R_STANDARDRESPONSE
source: ADEMPIERE.R_STANDARDRESPONSE
grain: ['R_STANDARDRESPONSE_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_STANDARDRESPONSE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'RESPONSETEXT']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_STATUS](../target/silver/tables/adempiere__r_status.md)

```yaml
relation: silver_ADEMPIERE.R_STATUS
source: ADEMPIERE.R_STATUS
grain: ['R_STATUS_ID']
refresh: 0 * * * * (full)
not_null: ['R_STATUS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISDEFAULT', 'ISOPEN', 'ISCLOSED', 'VALUE', 'ISWEBCANUPDATE', 'ISFINALCLOSE', 'SEQNO', 'R_STATUSCATEGORY_ID']
references: ['relationships → ADEMPIERE__R_STATUS."R_STATUS_ID"', 'relationships → ADEMPIERE__R_STATUS."R_STATUS_ID"', 'relationships → ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__R_STATUSCATEGORY](../target/silver/tables/adempiere__r_statuscategory.md)

```yaml
relation: silver_ADEMPIERE.R_STATUSCATEGORY
source: ADEMPIERE.R_STATUSCATEGORY
grain: ['R_STATUSCATEGORY_ID']
refresh: 0 * * * * (incremental)
not_null: ['R_STATUSCATEGORY_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISDEFAULT']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__SSO_PRINCIPALCONFIG](../target/silver/tables/adempiere__sso_principalconfig.md)

```yaml
relation: silver_ADEMPIERE.SSO_PRINCIPALCONFIG
source: ADEMPIERE.SSO_PRINCIPALCONFIG
grain: ['SSO_PRINCIPALCONFIG_ID']
refresh: 0 * * * * (incremental)
not_null: ['SSO_PRINCIPALCONFIG_ID', 'SSO_PROVIDER']
accepted_values: ["SSO_PROVIDER ∈ ['OIDC']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__S_EXPENSETYPE](../target/silver/tables/adempiere__s_expensetype.md)

```yaml
relation: silver_ADEMPIERE.S_EXPENSETYPE
source: ADEMPIERE.S_EXPENSETYPE
grain: ['S_EXPENSETYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['S_EXPENSETYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ISINVOICED', 'C_UOM_ID', 'M_PRODUCT_CATEGORY_ID', 'C_TAXCATEGORY_ID']
references: ['relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__S_RESOURCE](../target/silver/tables/adempiere__s_resource.md)

```yaml
relation: silver_ADEMPIERE.S_RESOURCE
source: ADEMPIERE.S_RESOURCE
grain: ['S_RESOURCE_ID']
refresh: 0 * * * * (incremental)
not_null: ['S_RESOURCE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'S_RESOURCETYPE_ID', 'M_WAREHOUSE_ID', 'ISAVAILABLE', 'PERCENTUTILIZATION']
references: ['relationships → ADEMPIERE__S_RESOURCETYPE."S_RESOURCETYPE_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
accepted_values: ["MANUFACTURINGRESOURCETYPE ∈ ['PL', 'PT', 'WC', 'WS']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__S_RESOURCEASSIGNMENT](../target/silver/tables/adempiere__s_resourceassignment.md)

```yaml
relation: silver_ADEMPIERE.S_RESOURCEASSIGNMENT
source: ADEMPIERE.S_RESOURCEASSIGNMENT
grain: ['S_RESOURCEASSIGNMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['S_RESOURCEASSIGNMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'S_RESOURCE_ID', 'NAME', 'ASSIGNDATEFROM', 'ISCONFIRMED']
references: ['relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__S_RESOURCETYPE](../target/silver/tables/adempiere__s_resourcetype.md)

```yaml
relation: silver_ADEMPIERE.S_RESOURCETYPE
source: ADEMPIERE.S_RESOURCETYPE
grain: ['S_RESOURCETYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['S_RESOURCETYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'VALUE', 'NAME', 'ISSINGLEASSIGNMENT', 'C_UOM_ID', 'ALLOWUOMFRACTIONS', 'ISTIMESLOT', 'ISDATESLOT', 'ONSUNDAY', 'ONMONDAY', 'ONTUESDAY', 'ONWEDNESDAY', 'ONTHURSDAY', 'ONFRIDAY', 'ONSATURDAY', 'M_PRODUCT_CATEGORY_ID', 'C_TAXCATEGORY_ID']
references: ['relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__S_RESOURCEUNAVAILABLE](../target/silver/tables/adempiere__s_resourceunavailable.md)

```yaml
relation: silver_ADEMPIERE.S_RESOURCEUNAVAILABLE
source: ADEMPIERE.S_RESOURCEUNAVAILABLE
grain: ['S_RESOURCEUNAVAILABLE_ID']
refresh: 0 * * * * (incremental)
not_null: ['S_RESOURCEUNAVAILABLE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'S_RESOURCE_ID', 'DATEFROM']
references: ['relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__S_TIMEEXPENSE](../target/silver/tables/adempiere__s_timeexpense.md)

```yaml
relation: silver_ADEMPIERE.S_TIMEEXPENSE
source: ADEMPIERE.S_TIMEEXPENSE
grain: ['S_TIMEEXPENSE_ID']
refresh: 0 * * * * (full)
not_null: ['S_TIMEEXPENSE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'DOCUMENTNO', 'C_BPARTNER_ID', 'DATEREPORT', 'PROCESSED', 'M_PRICELIST_ID', 'M_WAREHOUSE_ID', 'ISAPPROVED', 'DOCSTATUS', 'DOCACTION']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"']
accepted_values: ["DOCSTATUS ∈ ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']", "DOCACTION ∈ ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__S_TIMEEXPENSELINE](../target/silver/tables/adempiere__s_timeexpenseline.md)

```yaml
relation: silver_ADEMPIERE.S_TIMEEXPENSELINE
source: ADEMPIERE.S_TIMEEXPENSELINE
grain: ['S_TIMEEXPENSELINE_ID']
refresh: 0 * * * * (full)
not_null: ['S_TIMEEXPENSELINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'S_TIMEEXPENSE_ID', 'LINE', 'ISTIMEREPORT', 'ISINVOICED', 'PROCESSED']
references: ['relationships → ADEMPIERE__S_TIMEEXPENSE."S_TIMEEXPENSE_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID"', 'relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID"', 'relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID"', 'relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID"', 'relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID"', 'relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID"', 'relationships → ADEMPIERE__S_TIMETYPE."S_TIMETYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__S_TIMETYPE](../target/silver/tables/adempiere__s_timetype.md)

```yaml
relation: silver_ADEMPIERE.S_TIMETYPE
source: ADEMPIERE.S_TIMETYPE
grain: ['S_TIMETYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['S_TIMETYPE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__S_TRAINING](../target/silver/tables/adempiere__s_training.md)

```yaml
relation: silver_ADEMPIERE.S_TRAINING
source: ADEMPIERE.S_TRAINING
grain: ['S_TRAINING_ID']
refresh: 0 * * * * (incremental)
not_null: ['S_TRAINING_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATEDBY', 'UPDATED', 'NAME', 'M_PRODUCT_CATEGORY_ID', 'C_TAXCATEGORY_ID', 'C_UOM_ID']
references: ['relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID"', 'relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID"', 'relationships → ADEMPIERE__C_UOM."C_UOM_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__S_TRAINING_CLASS](../target/silver/tables/adempiere__s_training_class.md)

```yaml
relation: silver_ADEMPIERE.S_TRAINING_CLASS
source: ADEMPIERE.S_TRAINING_CLASS
grain: ['S_TRAINING_CLASS_ID']
refresh: 0 * * * * (incremental)
not_null: ['S_TRAINING_CLASS_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'S_TRAINING_ID', 'M_PRODUCT_ID', 'STARTDATE', 'ENDDATE']
references: ['relationships → ADEMPIERE__S_TRAINING."S_TRAINING_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__TEST](../target/silver/tables/adempiere__test.md)

```yaml
relation: silver_ADEMPIERE.TEST
source: ADEMPIERE.TEST
grain: ['TEST_ID']
refresh: 0 * * * * (full)
not_null: ['TEST_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME']
references: ['relationships → ADEMPIERE__C_UOM."C_UOM_ID"', 'relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID"', 'relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID"', 'relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID"', 'relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID"', 'relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__TESTUU](../target/silver/tables/adempiere__testuu.md)

```yaml
relation: silver_ADEMPIERE.TESTUU
source: ADEMPIERE.TESTUU
grain: ['TESTUU_UU']
refresh: 0 * * * * (full)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'TESTUU_UU', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__TESTUUDET](../target/silver/tables/adempiere__testuudet.md)

```yaml
relation: silver_ADEMPIERE.TESTUUDET
source: ADEMPIERE.TESTUUDET
grain: ['TESTUUDET_UU']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'TESTUUDET_UU', 'TESTUU_UU', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__TESTUU."TESTUU_UU"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__TESTUU."TESTUU_UU"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__TESTUU_TRL](../target/silver/tables/adempiere__testuu_trl.md)

```yaml
relation: silver_ADEMPIERE.TESTUU_TRL
source: ADEMPIERE.TESTUU_TRL
grain: ['AD_LANGUAGE', 'TESTUU_UU']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_LANGUAGE', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISTRANSLATED', 'NAME', 'TESTUU_UU', 'UPDATED', 'UPDATEDBY']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"', 'relationships → ADEMPIERE__AD_ORG."AD_ORG_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__TESTUU."TESTUU_UU"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__T_REPORT](../target/silver/tables/adempiere__t_report.md)

```yaml
relation: silver_ADEMPIERE.T_REPORT
source: ADEMPIERE.T_REPORT
grain: ['AD_PINSTANCE_ID', 'PA_REPORTLINE_ID', 'RECORD_ID', 'FACT_ACCT_ID']
refresh: 0 * * * * (full)
not_null: ['AD_PINSTANCE_ID', 'PA_REPORTLINE_ID', 'RECORD_ID', 'FACT_ACCT_ID']
references: ['relationships → ADEMPIERE__AD_PINSTANCE."AD_PINSTANCE_ID"', 'relationships → ADEMPIERE__PA_REPORTLINE."PA_REPORTLINE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__U_BLACKLISTCHEQUE](../target/silver/tables/adempiere__u_blacklistcheque.md)

```yaml
relation: silver_ADEMPIERE.U_BLACKLISTCHEQUE
source: ADEMPIERE.U_BLACKLISTCHEQUE
grain: ['U_BLACKLISTCHEQUE_ID']
refresh: 0 * * * * (incremental)
not_null: ['U_BLACKLISTCHEQUE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'BANKNAME', 'CHEQUENO']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__U_POSTERMINAL](../target/silver/tables/adempiere__u_posterminal.md)

```yaml
relation: silver_ADEMPIERE.U_POSTERMINAL
source: ADEMPIERE.U_POSTERMINAL
grain: ['U_POSTERMINAL_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AUTOLOCK', 'CASHBOOKTRANSFERTYPE', 'C_CASHBOOK_ID', 'C_CASHBPARTNER_ID', 'CREATED', 'CREATEDBY', 'UPDATED', 'U_POSTERMINAL_ID']
references: ['relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID"', 'relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID"', 'relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_BANKACCOUNT."C_BANKACCOUNT_ID"', 'relationships → ADEMPIERE__C_CASHBOOK."C_CASHBOOK_ID"', 'relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"']
accepted_values: ["CARDTRANSFERTYPE ∈ ['B', 'C']", "CASHBOOKTRANSFERTYPE ∈ ['B', 'C']", "CHECKTRANSFERTYPE ∈ ['B', 'C']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__U_ROLEMENU](../target/silver/tables/adempiere__u_rolemenu.md)

```yaml
relation: silver_ADEMPIERE.U_ROLEMENU
source: ADEMPIERE.U_ROLEMENU
grain: ['U_ROLEMENU_ID']
refresh: 0 * * * * (incremental)
not_null: ['U_ROLEMENU_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'AD_ROLE_ID', 'U_WEBMENU_ID']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__U_WEBMENU."U_WEBMENU_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__U_WEBMENU](../target/silver/tables/adempiere__u_webmenu.md)

```yaml
relation: silver_ADEMPIERE.U_WEBMENU
source: ADEMPIERE.U_WEBMENU
grain: ['U_WEBMENU_ID']
refresh: 0 * * * * (incremental)
not_null: ['U_WEBMENU_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'MENULINK', 'MODULE', 'HASSUBMENU']
references: ['relationships → ADEMPIERE__U_WEBMENU."U_WEBMENU_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__U_WEB_PROPERTIES](../target/silver/tables/adempiere__u_web_properties.md)

```yaml
relation: silver_ADEMPIERE.U_WEB_PROPERTIES
source: ADEMPIERE.U_WEB_PROPERTIES
grain: ['U_WEB_PROPERTIES_ID']
refresh: 0 * * * * (incremental)
not_null: ['U_WEB_PROPERTIES_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'U_KEY', 'U_VALUE']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__WS_WEBSERVICE](../target/silver/tables/adempiere__ws_webservice.md)

```yaml
relation: silver_ADEMPIERE.WS_WEBSERVICE
source: ADEMPIERE.WS_WEBSERVICE
grain: ['WS_WEBSERVICE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE', 'WS_WEBSERVICE_ID']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__WS_WEBSERVICEFIELDINPUT](../target/silver/tables/adempiere__ws_webservicefieldinput.md)

```yaml
relation: silver_ADEMPIERE.WS_WEBSERVICEFIELDINPUT
source: ADEMPIERE.WS_WEBSERVICEFIELDINPUT
grain: ['WS_WEBSERVICEFIELDINPUT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'ISACTIVE', 'UPDATED', 'WS_WEBSERVICEFIELDINPUT_ID', 'WS_WEBSERVICETYPE_ID']
references: ['relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"', 'relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__WS_WEBSERVICEFIELDOUTPUT](../target/silver/tables/adempiere__ws_webservicefieldoutput.md)

```yaml
relation: silver_ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT
source: ADEMPIERE.WS_WEBSERVICEFIELDOUTPUT
grain: ['WS_WEBSERVICEFIELDOUTPUT_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'ISACTIVE', 'UPDATED', 'WS_WEBSERVICEFIELDOUTPUT_ID', 'WS_WEBSERVICETYPE_ID']
references: ['relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID"', 'relationships → ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__WS_WEBSERVICEMETHOD](../target/silver/tables/adempiere__ws_webservicemethod.md)

```yaml
relation: silver_ADEMPIERE.WS_WEBSERVICEMETHOD
source: ADEMPIERE.WS_WEBSERVICEMETHOD
grain: ['WS_WEBSERVICEMETHOD_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE', 'WS_WEBSERVICEMETHOD_ID']
references: ['relationships → ADEMPIERE__WS_WEBSERVICE."WS_WEBSERVICE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__WS_WEBSERVICETYPE](../target/silver/tables/adempiere__ws_webservicetype.md)

```yaml
relation: silver_ADEMPIERE.WS_WEBSERVICETYPE
source: ADEMPIERE.WS_WEBSERVICETYPE
grain: ['WS_WEBSERVICETYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'NAME', 'UPDATED', 'UPDATEDBY', 'VALUE', 'WS_WEBSERVICE_ID', 'WS_WEBSERVICEMETHOD_ID', 'WS_WEBSERVICETYPE_ID']
references: ['relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID"', 'relationships → ADEMPIERE__WS_WEBSERVICE."WS_WEBSERVICE_ID"', 'relationships → ADEMPIERE__WS_WEBSERVICEMETHOD."WS_WEBSERVICEMETHOD_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__WS_WEBSERVICETYPEACCESS](../target/silver/tables/adempiere__ws_webservicetypeaccess.md)

```yaml
relation: silver_ADEMPIERE.WS_WEBSERVICETYPEACCESS
source: ADEMPIERE.WS_WEBSERVICETYPEACCESS
grain: ['AD_ROLE_ID', 'WS_WEBSERVICETYPE_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'AD_ROLE_ID', 'CREATED', 'CREATEDBY', 'ISACTIVE', 'ISREADWRITE', 'UPDATED', 'UPDATEDBY', 'WS_WEBSERVICETYPE_ID']
references: ['relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID"', 'relationships → ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__WS_WEBSERVICE_PARA](../target/silver/tables/adempiere__ws_webservice_para.md)

```yaml
relation: silver_ADEMPIERE.WS_WEBSERVICE_PARA
source: ADEMPIERE.WS_WEBSERVICE_PARA
grain: ['WS_WEBSERVICE_PARA_ID']
refresh: 0 * * * * (incremental)
not_null: ['AD_CLIENT_ID', 'AD_ORG_ID', 'CREATED', 'ISACTIVE', 'PARAMETERTYPE', 'UPDATED', 'WS_WEBSERVICE_PARA_ID', 'WS_WEBSERVICETYPE_ID']
references: ['relationships → ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID"']
accepted_values: ["PARAMETERTYPE ∈ ['C', 'F']"]
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__W_ADVERTISEMENT](../target/silver/tables/adempiere__w_advertisement.md)

```yaml
relation: silver_ADEMPIERE.W_ADVERTISEMENT
source: ADEMPIERE.W_ADVERTISEMENT
grain: ['W_ADVERTISEMENT_ID']
refresh: 0 * * * * (incremental)
not_null: ['W_ADVERTISEMENT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISSELFSERVICE', 'C_BPARTNER_ID', 'PUBLISHSTATUS']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__W_CLICKCOUNT."W_CLICKCOUNT_ID"', 'relationships → ADEMPIERE__W_COUNTERCOUNT."W_COUNTERCOUNT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__W_BASKET](../target/silver/tables/adempiere__w_basket.md)

```yaml
relation: silver_ADEMPIERE.W_BASKET
source: ADEMPIERE.W_BASKET
grain: ['W_BASKET_ID']
refresh: 0 * * * * (incremental)
not_null: ['W_BASKET_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'SESSION_ID', 'AD_USER_ID']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__W_BASKETLINE](../target/silver/tables/adempiere__w_basketline.md)

```yaml
relation: silver_ADEMPIERE.W_BASKETLINE
source: ADEMPIERE.W_BASKETLINE
grain: ['W_BASKETLINE_ID']
refresh: 0 * * * * (incremental)
not_null: ['W_BASKETLINE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'W_BASKET_ID', 'LINE', 'QTY', 'PRICE', 'PRODUCT', 'DESCRIPTION']
references: ['relationships → ADEMPIERE__W_BASKET."W_BASKET_ID"', 'relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__W_CLICK](../target/silver/tables/adempiere__w_click.md)

```yaml
relation: silver_ADEMPIERE.W_CLICK
source: ADEMPIERE.W_CLICK
grain: ['W_CLICK_ID']
refresh: 0 * * * * (incremental)
not_null: ['W_CLICK_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'PROCESSED']
references: ['relationships → ADEMPIERE__W_CLICKCOUNT."W_CLICKCOUNT_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__W_CLICKCOUNT](../target/silver/tables/adempiere__w_clickcount.md)

```yaml
relation: silver_ADEMPIERE.W_CLICKCOUNT
source: ADEMPIERE.W_CLICKCOUNT
grain: ['W_CLICKCOUNT_ID']
refresh: 0 * * * * (incremental)
not_null: ['W_CLICKCOUNT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'TARGETURL']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__W_COUNTER](../target/silver/tables/adempiere__w_counter.md)

```yaml
relation: silver_ADEMPIERE.W_COUNTER
source: ADEMPIERE.W_COUNTER
grain: ['W_COUNTER_ID']
refresh: 0 * * * * (incremental)
not_null: ['W_COUNTER_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'PAGEURL', 'PROCESSED']
references: ['relationships → ADEMPIERE__W_COUNTERCOUNT."W_COUNTERCOUNT_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__W_COUNTERCOUNT](../target/silver/tables/adempiere__w_countercount.md)

```yaml
relation: silver_ADEMPIERE.W_COUNTERCOUNT
source: ADEMPIERE.W_COUNTERCOUNT
grain: ['W_COUNTERCOUNT_ID']
refresh: 0 * * * * (incremental)
not_null: ['W_COUNTERCOUNT_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'PAGEURL']
references: ['relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__W_MAILMSG](../target/silver/tables/adempiere__w_mailmsg.md)

```yaml
relation: silver_ADEMPIERE.W_MAILMSG
source: ADEMPIERE.W_MAILMSG
grain: ['W_MAILMSG_ID']
refresh: 0 * * * * (incremental)
not_null: ['W_MAILMSG_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'W_STORE_ID', 'MAILMSGTYPE', 'SUBJECT', 'MESSAGE']
references: ['relationships → ADEMPIERE__W_STORE."W_STORE_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__W_MAILMSG_TRL](../target/silver/tables/adempiere__w_mailmsg_trl.md)

```yaml
relation: silver_ADEMPIERE.W_MAILMSG_TRL
source: ADEMPIERE.W_MAILMSG_TRL
grain: ['W_MAILMSG_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['W_MAILMSG_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED', 'SUBJECT', 'MESSAGE']
references: ['relationships → ADEMPIERE__W_MAILMSG."W_MAILMSG_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__W_STORE](../target/silver/tables/adempiere__w_store.md)

```yaml
relation: silver_ADEMPIERE.W_STORE
source: ADEMPIERE.W_STORE
grain: ['W_STORE_ID']
refresh: 0 * * * * (incremental)
not_null: ['W_STORE_ID', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'NAME', 'ISMENUASSETS', 'ISMENUORDERS', 'ISMENUINVOICES', 'ISMENUSHIPMENTS', 'ISMENUPAYMENTS', 'ISMENURFQS', 'ISMENUREQUESTS', 'ISMENUINTERESTS', 'ISMENUREGISTRATIONS', 'ISMENUCONTACT', 'SALESREP_ID', 'M_WAREHOUSE_ID', 'M_PRICELIST_ID', 'WEBCONTEXT', 'ISDEFAULT', 'URL']
references: ['relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID"', 'relationships → ADEMPIERE__AD_USER."AD_USER_ID"', 'relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID"', 'relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID"', 'relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```

### [ADEMPIERE__W_STORE_TRL](../target/silver/tables/adempiere__w_store_trl.md)

```yaml
relation: silver_ADEMPIERE.W_STORE_TRL
source: ADEMPIERE.W_STORE_TRL
grain: ['W_STORE_ID', 'AD_LANGUAGE']
refresh: 0 * * * * (incremental)
not_null: ['W_STORE_ID', 'AD_LANGUAGE', 'AD_CLIENT_ID', 'AD_ORG_ID', 'ISACTIVE', 'CREATED', 'CREATEDBY', 'UPDATED', 'UPDATEDBY', 'ISTRANSLATED']
references: ['relationships → ADEMPIERE__W_STORE."W_STORE_ID"', 'relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE"']
schema_change_policy: additive changes automatic; breaking changes by approved proposal
```
