---
title: "adempiere.productattribute()"
order: 55
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.3d7ef1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.productattribute()

A plpgsql function of the source database: it reads 4 table(s) and writes none, returns `character varying`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/productattribute(p_m_attributesetinstance_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 14
- arguments: `p_m_attributesetinstance_id numeric`
- returns: `character varying`

**Reads:** [M_ATTRIBUTE](../../source/data-model/m/m_attribute.md), [M_ATTRIBUTEINSTANCE](../../source/data-model/m/m_attributeinstance.md), [M_ATTRIBUTESET](../../source/data-model/m/m_attributeset.md), [M_ATTRIBUTESETINSTANCE](../../source/data-model/m/m_attributesetinstance.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 50 | `if` | `(p_M_AttributeSetInstance_ID > 0)` |  |
| 51 | · `sql` |  | m_attributeset, m_attributesetinstance |
| 60 | · `if` | `(v_SerNo IS NOT NULL)` |  |
| 61 | · · `assign` |  |  |
| 63 | · `if` | `(v_Lot IS NOT NULL)` |  |
| 64 | · · `assign` |  |  |
| 66 | · `if` | `(v_GuaranteeDate IS NOT NULL)` |  |
| 67 | · · `assign` |  |  |
| 71 | · `loop` |  | m_attribute, m_attributeinstance |
| 77 | · · `assign` |  |  |
| 80 | · `if` | `(LENGTH(v_NameAdd) > 0)` |  |
| 81 | · · `assign` |  |  |
| 83 | · · `assign` |  |  |
| 86 | `return` |  |  |

