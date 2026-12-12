---
title: "architecture/application/SequenceDiagrams.md"
order: 50
ekos_generated: true
doc_id: SA-C4-3
purpose: "The components of the platform and the application code, and their responsibilities."
owner: "Solution Architect"
status: generated
version: 2.86f36a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---
# Sequence Diagrams

## Data-Flow Sequences

_Rendered from Transformation IR `FeedsInto` edges — a data-flow sequence between compiled pipeline steps, not a code call sequence._

33572 data-flow sequence(s) are compiled; the 30 with the most steps (at most 25 each) are drawn here. The other 33542 are in the ledger: `ekos transformation graph --object <name>` draws any one of them.

## migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1

```mermaid
sequenceDiagram
    participant n0b1dbf3c026651d7a673777886b4b91f as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:20"
    participant n1a0ee02b5b2356f1a87fafc8484f7c2d as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:6"
    participant n2c4f8b53a20a55d8acd32979c8a85aba as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:9"
    participant n40920015e1b154fe92cd041a57861b61 as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:17"
    participant n544a498b045a521c856cc5390e977e0a as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:4"
    participant n60d623feb07c5c2d925338925b3ed0b7 as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:11"
    participant n6146585fa25451e092a92520cacabc78 as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:3"
    participant n8a1cc375d1375fc69bf480a9baf44b62 as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:18"
    participant n984d18be1c235c9281df3f73aad67740 as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:19"
    participant n9aa45baccd75508293ada2a3fa60f5e5 as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:12"
    participant n9cf2744be80a537ebfd4a7fbdf970d96 as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:7"
    participant n9ff41b3bec0f506d8448d2cde363c7ca as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:10"
    participant na0a536cda849560f8794e343f551df7f as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:14"
    participant nacee4f52ccd956188e2fb0f57cf7cfbb as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:2"
    participant nb935fea312a15bdeb18a8853b610e80d as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:1"
    participant nc0fcd69604f55cc3ae2117de97747bda as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:13"
    participant nc3d186e567bf5d5dafea14989efbd995 as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:16"
    participant nc756141215a3530b8f2f9f18764d7b38 as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:5"
    participant nca47cabd3a44566ebdb7495627f184ac as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:0"
    participant nd06aa0d9bec7587ea00a57f9c1fded28 as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:21"
    participant nd32b9757b2725a41afc9d7c0985913e7 as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:15"
    participant ndf484f2995985ac2aa088cc48b756fec as "migration-historic/331b-340s/oracle/048_FieldGroupType_in_AD_Field_V.sql#1:8"
    n8a1cc375d1375fc69bf480a9baf44b62->>n984d18be1c235c9281df3f73aad67740: Calculate
    nacee4f52ccd956188e2fb0f57cf7cfbb->>n544a498b045a521c856cc5390e977e0a: Join
    n6146585fa25451e092a92520cacabc78->>n544a498b045a521c856cc5390e977e0a: Join
    nca47cabd3a44566ebdb7495627f184ac->>nacee4f52ccd956188e2fb0f57cf7cfbb: Join
    ndf484f2995985ac2aa088cc48b756fec->>n9ff41b3bec0f506d8448d2cde363c7ca: Join
    n9ff41b3bec0f506d8448d2cde363c7ca->>n9aa45baccd75508293ada2a3fa60f5e5: Join
    n9cf2744be80a537ebfd4a7fbdf970d96->>ndf484f2995985ac2aa088cc48b756fec: Join
    n9aa45baccd75508293ada2a3fa60f5e5->>na0a536cda849560f8794e343f551df7f: Join
    na0a536cda849560f8794e343f551df7f->>nc3d186e567bf5d5dafea14989efbd995: Join
    nd32b9757b2725a41afc9d7c0985913e7->>nc3d186e567bf5d5dafea14989efbd995: Join
    n1a0ee02b5b2356f1a87fafc8484f7c2d->>ndf484f2995985ac2aa088cc48b756fec: Join
    n544a498b045a521c856cc5390e977e0a->>n1a0ee02b5b2356f1a87fafc8484f7c2d: Join
    n2c4f8b53a20a55d8acd32979c8a85aba->>n9ff41b3bec0f506d8448d2cde363c7ca: Join
    nc3d186e567bf5d5dafea14989efbd995->>n40920015e1b154fe92cd041a57861b61: Filter
    n0b1dbf3c026651d7a673777886b4b91f->>nd06aa0d9bec7587ea00a57f9c1fded28: Sink
    n60d623feb07c5c2d925338925b3ed0b7->>n9aa45baccd75508293ada2a3fa60f5e5: Join
    nb935fea312a15bdeb18a8853b610e80d->>nacee4f52ccd956188e2fb0f57cf7cfbb: Join
    n984d18be1c235c9281df3f73aad67740->>n0b1dbf3c026651d7a673777886b4b91f: Calculate
    nc756141215a3530b8f2f9f18764d7b38->>n1a0ee02b5b2356f1a87fafc8484f7c2d: Join
    nc0fcd69604f55cc3ae2117de97747bda->>na0a536cda849560f8794e343f551df7f: Join
    n40920015e1b154fe92cd041a57861b61->>n8a1cc375d1375fc69bf480a9baf44b62: Calculate
```

## migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1

```mermaid
sequenceDiagram
    participant n166707d5d7e55019a8b6f231996355d2 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:3"
    participant n1732361c02d654a3ac36969b975b6034 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:20"
    participant n1837f50f19e859389fe9ac6706c46874 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:0"
    participant n1919a94da64e5737974094c744c5cfef as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:16"
    participant n1b1441554cd357cb8aeadd878ed3d851 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:10"
    participant n65f345f0a06852579274358dda59077e as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:6"
    participant n6a6150c4f8eb5dd784f5a69b0b06930b as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:19"
    participant n76b20d5a4be05fd383add718864e5df0 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:13"
    participant n7db8f7c5c4115cf1b39989265877fd52 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:14"
    participant n80c68d0bfa935e7498b45c90b85f5f35 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:12"
    participant n8724d9b04b815a769d418ce8b3eb4e29 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:1"
    participant n8a508adcbd565a5f9645f20cdef09aed as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:7"
    participant n92185ae0ae9a5360ade0004ac931bc23 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:8"
    participant n933f72721d435aefa9ff30b80e79191f as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:9"
    participant n961ee8a777555a18ab0d7177dd637a93 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:15"
    participant n96a07e272c045134a19fcb788567e0d6 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:17"
    participant na45921f4a1545b86a5d1187d2d682281 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:21"
    participant nb6912d921e5a5c3d8172aba553c35b82 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:18"
    participant nd37893ed731d55abaa3da0d28c5f043e as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:5"
    participant ndc266f0664775bba80452b4f2bbc1553 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:4"
    participant neb665ee028695fbab34cfb257d1a9743 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:11"
    participant nfd075fd2fd185433b38f492f42e1d997 as "migration-historic/331b-340s/oracle/084_FR1876642_views.sql#1:2"
    n92185ae0ae9a5360ade0004ac931bc23->>n1b1441554cd357cb8aeadd878ed3d851: Join
    n8724d9b04b815a769d418ce8b3eb4e29->>nfd075fd2fd185433b38f492f42e1d997: Join
    nfd075fd2fd185433b38f492f42e1d997->>ndc266f0664775bba80452b4f2bbc1553: Join
    n7db8f7c5c4115cf1b39989265877fd52->>n1919a94da64e5737974094c744c5cfef: Join
    n96a07e272c045134a19fcb788567e0d6->>nb6912d921e5a5c3d8172aba553c35b82: Calculate
    n80c68d0bfa935e7498b45c90b85f5f35->>n7db8f7c5c4115cf1b39989265877fd52: Join
    n933f72721d435aefa9ff30b80e79191f->>n1b1441554cd357cb8aeadd878ed3d851: Join
    n65f345f0a06852579274358dda59077e->>n92185ae0ae9a5360ade0004ac931bc23: Join
    neb665ee028695fbab34cfb257d1a9743->>n80c68d0bfa935e7498b45c90b85f5f35: Join
    ndc266f0664775bba80452b4f2bbc1553->>n65f345f0a06852579274358dda59077e: Join
    nb6912d921e5a5c3d8172aba553c35b82->>n6a6150c4f8eb5dd784f5a69b0b06930b: Calculate
    n961ee8a777555a18ab0d7177dd637a93->>n1919a94da64e5737974094c744c5cfef: Join
    n76b20d5a4be05fd383add718864e5df0->>n7db8f7c5c4115cf1b39989265877fd52: Join
    n8a508adcbd565a5f9645f20cdef09aed->>n92185ae0ae9a5360ade0004ac931bc23: Join
    n1919a94da64e5737974094c744c5cfef->>n96a07e272c045134a19fcb788567e0d6: Filter
    n1b1441554cd357cb8aeadd878ed3d851->>n80c68d0bfa935e7498b45c90b85f5f35: Join
    n1732361c02d654a3ac36969b975b6034->>na45921f4a1545b86a5d1187d2d682281: Sink
    nd37893ed731d55abaa3da0d28c5f043e->>n65f345f0a06852579274358dda59077e: Join
    n1837f50f19e859389fe9ac6706c46874->>nfd075fd2fd185433b38f492f42e1d997: Join
    n166707d5d7e55019a8b6f231996355d2->>ndc266f0664775bba80452b4f2bbc1553: Join
    n6a6150c4f8eb5dd784f5a69b0b06930b->>n1732361c02d654a3ac36969b975b6034: Calculate
```

## migration-historic/331b-340s/oracle/100_FR1892335.sql#30

```mermaid
sequenceDiagram
    participant n01e2320a44195b55948d7db8dfff5091 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:5"
    participant n04c9d5dc49c55c1c92429a02b47e8b89 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:20"
    participant n179bb79e347c5bda8a682cbd72618cd5 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:19"
    participant n19ea057cbb1451fe8d94cfe2defaf73d as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:9"
    participant n26b1a4be484856679d29a726d34ebef4 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:3"
    participant n2b7b59da8b8a5ba9b2d6bd995a70b684 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:21"
    participant n335001b6808657e7973297aeb667cc78 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:23"
    participant n37eb3f0ba15a5987a3929a23401061b0 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:6"
    participant n4658098b7963530f97824872f02fe272 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:22"
    participant n4d99fac389b85b0484b6794a91a86a0c as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:16"
    participant n5d599b0a2b33556db47f1e63e64dfefb as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:4"
    participant n5e75065c597f51b3a120afa0e6b523cc as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:17"
    participant n7469a79bcd935bf6a8a1ea9e09e82ff2 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:18"
    participant n8947cb77ccff54638ad000b242093aba as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:8"
    participant n8adcb88a55a6568e8b823b2491e0fd8a as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:12"
    participant n8baced9145a058928001bc06723c409e as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:0"
    participant n9546929a9d2c511b805f2124691b2f0a as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:15"
    participant n9d9816c3ff145b76b618bc303877cef0 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:13"
    participant na50158472bdc5fea85232b52314c2845 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:1"
    participant naff85c458b6a5d9f8de3d42f3fef895b as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:24"
    participant nc15ceb623aaa5cd8b64dd77662c3a4ef as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:2"
    participant nc336df31900051dbbefa2a08d6cb6282 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:10"
    participant ne8d8c9cda47852a48185075f6040a089 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:7"
    participant nf5bc691fd01b50f691621f70462ad023 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:14"
    participant nf69a4aa297375c91a77cb93ab4e0e7d0 as "migration-historic/331b-340s/oracle/100_FR1892335.sql#30:11"
    n335001b6808657e7973297aeb667cc78->>naff85c458b6a5d9f8de3d42f3fef895b: Sink
    n8adcb88a55a6568e8b823b2491e0fd8a->>nf5bc691fd01b50f691621f70462ad023: Join
    n01e2320a44195b55948d7db8dfff5091->>n37eb3f0ba15a5987a3929a23401061b0: Join
    n04c9d5dc49c55c1c92429a02b47e8b89->>n2b7b59da8b8a5ba9b2d6bd995a70b684: Calculate
    n179bb79e347c5bda8a682cbd72618cd5->>n04c9d5dc49c55c1c92429a02b47e8b89: Calculate
    n9d9816c3ff145b76b618bc303877cef0->>nf5bc691fd01b50f691621f70462ad023: Join
    n2b7b59da8b8a5ba9b2d6bd995a70b684->>n4658098b7963530f97824872f02fe272: Calculate
    nc336df31900051dbbefa2a08d6cb6282->>n8adcb88a55a6568e8b823b2491e0fd8a: Join
    n26b1a4be484856679d29a726d34ebef4->>n5d599b0a2b33556db47f1e63e64dfefb: Join
    n4d99fac389b85b0484b6794a91a86a0c->>n5e75065c597f51b3a120afa0e6b523cc: Filter
    n19ea057cbb1451fe8d94cfe2defaf73d->>nc336df31900051dbbefa2a08d6cb6282: Join
    n5e75065c597f51b3a120afa0e6b523cc->>n7469a79bcd935bf6a8a1ea9e09e82ff2: Calculate
    n8baced9145a058928001bc06723c409e->>nc15ceb623aaa5cd8b64dd77662c3a4ef: Join
    nc15ceb623aaa5cd8b64dd77662c3a4ef->>n5d599b0a2b33556db47f1e63e64dfefb: Join
    n7469a79bcd935bf6a8a1ea9e09e82ff2->>n179bb79e347c5bda8a682cbd72618cd5: Calculate
    ne8d8c9cda47852a48185075f6040a089->>n8947cb77ccff54638ad000b242093aba: Join
    n4658098b7963530f97824872f02fe272->>n335001b6808657e7973297aeb667cc78: Calculate
    n5d599b0a2b33556db47f1e63e64dfefb->>n37eb3f0ba15a5987a3929a23401061b0: Join
    nf69a4aa297375c91a77cb93ab4e0e7d0->>n8adcb88a55a6568e8b823b2491e0fd8a: Join
    n37eb3f0ba15a5987a3929a23401061b0->>n8947cb77ccff54638ad000b242093aba: Join
    n9546929a9d2c511b805f2124691b2f0a->>n4d99fac389b85b0484b6794a91a86a0c: Join
    n8947cb77ccff54638ad000b242093aba->>nc336df31900051dbbefa2a08d6cb6282: Join
    na50158472bdc5fea85232b52314c2845->>nc15ceb623aaa5cd8b64dd77662c3a4ef: Join
    nf5bc691fd01b50f691621f70462ad023->>n4d99fac389b85b0484b6794a91a86a0c: Join
```

## migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42

```mermaid
sequenceDiagram
    participant n072e9eab1af15c5487b49b98d8eb0e7a as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:21"
    participant n08c1d412b1e9580194d82b74adfd7e1f as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:24"
    participant n0bad917210825987bec8b0f915636b1c as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:10"
    participant n0f541a1da16756a9a5365d7d13d271bc as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:6"
    participant n12711ac7a989555d86e4376fbe8cd6de as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:17"
    participant n14e1b71be8c359339a0d2d1f5529872d as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:13"
    participant n3a9e25b6f3a85545a2ac999f4d0e128c as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:16"
    participant n4e63713ff414524da43f30faffb84e18 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:7"
    participant n5a14c9b0c39d5835b7ebf6efc61b1a45 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:8"
    participant n6555a8d4a37e5385a734a656b23ec36b as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:20"
    participant n6bc7fa08cfa65cc9b2f1f97c38e4b445 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:9"
    participant n77ac3242bdbe5870be14cfa6d5e0f177 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:14"
    participant n7a31ec72281551c6b251fa166211b57e as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:22"
    participant n7fb848ceed465176b339b6c3feec4a4a as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:0"
    participant n82d15758436358918396197bacdc3a10 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:12"
    participant n89758a980a0c5d2b9053afd5e1d60f19 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:5"
    participant n96ed3f9b7e8e5843baa02433d94fec1f as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:1"
    participant n9abf7996adba5b1ead0d504a65024c02 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:23"
    participant na0df992adf0e589298a16f60a9598de2 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:18"
    participant na2166543dc6156b189fa6c42b0b018d5 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:3"
    participant na6ae9a333dd6586f819d6b25b113469a as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:19"
    participant nae4a45d327725f6d94fcdf778986fea6 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:2"
    participant nba88b4b8b5af5c138b39c4886541a83e as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:11"
    participant ncc372cde7f355fd18b3be3c59a2a4be3 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:15"
    participant nd19ede8b640b57de9318b22afdd547c2 as "migration-historic/351a-352a/oracle/222_FR2003044_AutocompleteForTextfields.sql#42:4"
    n0bad917210825987bec8b0f915636b1c->>n82d15758436358918396197bacdc3a10: Join
    n82d15758436358918396197bacdc3a10->>n77ac3242bdbe5870be14cfa6d5e0f177: Join
    n7a31ec72281551c6b251fa166211b57e->>n9abf7996adba5b1ead0d504a65024c02: Calculate
    n77ac3242bdbe5870be14cfa6d5e0f177->>n3a9e25b6f3a85545a2ac999f4d0e128c: Join
    n7fb848ceed465176b339b6c3feec4a4a->>nae4a45d327725f6d94fcdf778986fea6: Join
    n072e9eab1af15c5487b49b98d8eb0e7a->>n7a31ec72281551c6b251fa166211b57e: Calculate
    n5a14c9b0c39d5835b7ebf6efc61b1a45->>n0bad917210825987bec8b0f915636b1c: Join
    n89758a980a0c5d2b9053afd5e1d60f19->>n0f541a1da16756a9a5365d7d13d271bc: Join
    n14e1b71be8c359339a0d2d1f5529872d->>n77ac3242bdbe5870be14cfa6d5e0f177: Join
    n12711ac7a989555d86e4376fbe8cd6de->>na0df992adf0e589298a16f60a9598de2: Calculate
    ncc372cde7f355fd18b3be3c59a2a4be3->>n3a9e25b6f3a85545a2ac999f4d0e128c: Join
    n4e63713ff414524da43f30faffb84e18->>n5a14c9b0c39d5835b7ebf6efc61b1a45: Join
    nd19ede8b640b57de9318b22afdd547c2->>n0f541a1da16756a9a5365d7d13d271bc: Join
    na2166543dc6156b189fa6c42b0b018d5->>nd19ede8b640b57de9318b22afdd547c2: Join
    na6ae9a333dd6586f819d6b25b113469a->>n6555a8d4a37e5385a734a656b23ec36b: Calculate
    nae4a45d327725f6d94fcdf778986fea6->>nd19ede8b640b57de9318b22afdd547c2: Join
    n96ed3f9b7e8e5843baa02433d94fec1f->>nae4a45d327725f6d94fcdf778986fea6: Join
    n0f541a1da16756a9a5365d7d13d271bc->>n5a14c9b0c39d5835b7ebf6efc61b1a45: Join
    n3a9e25b6f3a85545a2ac999f4d0e128c->>n12711ac7a989555d86e4376fbe8cd6de: Filter
    n9abf7996adba5b1ead0d504a65024c02->>n08c1d412b1e9580194d82b74adfd7e1f: Sink
    n6555a8d4a37e5385a734a656b23ec36b->>n072e9eab1af15c5487b49b98d8eb0e7a: Calculate
    na0df992adf0e589298a16f60a9598de2->>na6ae9a333dd6586f819d6b25b113469a: Calculate
    n6bc7fa08cfa65cc9b2f1f97c38e4b445->>n0bad917210825987bec8b0f915636b1c: Join
    nba88b4b8b5af5c138b39c4886541a83e->>n82d15758436358918396197bacdc3a10: Join
```

## migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42

```mermaid
sequenceDiagram
    participant n031f648ae3b7573c931d0ef25c90f565 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:21"
    participant n0a17322e84c35f529d9e0f724fd2d3e4 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:18"
    participant n0be653a5826c533988661efd9d91406d as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:0"
    participant n29d78e44c8b1500fbd8ca226319754a5 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:2"
    participant n2d20ed466a235c4ca552b6b03595ba14 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:19"
    participant n37338344741052709cf6aa72a49e9c3a as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:3"
    participant n3bc7d418a9e35aa7ab5a8193c6be3588 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:24"
    participant n3c584d66b809519d90205e491b03c505 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:4"
    participant n466f6df7a35e51189c99004429f20613 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:22"
    participant n52d0262c28525b0388d1ae5ba2b733c2 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:5"
    participant n55a340ad291353e995254b4cc8438c2a as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:10"
    participant n73ffd620a3d553a8b3b656696f40e6e3 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:11"
    participant n75007741f0dd5d40a1d384dcf0d6c16e as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:8"
    participant n77b781b6793b538ca3a272f07f7d4069 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:16"
    participant n79c4e2bda4835954923835453dcdfc75 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:23"
    participant n7b0565e77152544bb5819984a720282d as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:15"
    participant n89e4b6922c845cc6a22bde92f4b48db5 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:17"
    participant n9d9854a38e7956aeb3975e06dc4ae3a0 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:14"
    participant nbc560a8a25b75a7790dd9bfb2b3515b6 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:9"
    participant nbd1f92ebb7385899ba30514ceee4c96d as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:1"
    participant nc2e62419d40e5502a319e90b25a497a6 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:12"
    participant nd76f00969d525e9aa1dd00e8ec8beda7 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:20"
    participant nf4f1529644325d6ca2db9c883cdfe3c1 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:13"
    participant nf62490b2adb651cd92201ac260cc6602 as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:6"
    participant nf788efeada8e576fbbc51a9a25e8954c as "migration-historic/351a-352a/postgresql/222_FR2003044_AutocompleteForTextfields.sql#42:7"
    n79c4e2bda4835954923835453dcdfc75->>n3bc7d418a9e35aa7ab5a8193c6be3588: Sink
    nf788efeada8e576fbbc51a9a25e8954c->>n75007741f0dd5d40a1d384dcf0d6c16e: Join
    nf62490b2adb651cd92201ac260cc6602->>n75007741f0dd5d40a1d384dcf0d6c16e: Join
    n3c584d66b809519d90205e491b03c505->>nf62490b2adb651cd92201ac260cc6602: Join
    n77b781b6793b538ca3a272f07f7d4069->>n89e4b6922c845cc6a22bde92f4b48db5: Filter
    n29d78e44c8b1500fbd8ca226319754a5->>n3c584d66b809519d90205e491b03c505: Join
    n0be653a5826c533988661efd9d91406d->>n29d78e44c8b1500fbd8ca226319754a5: Join
    n89e4b6922c845cc6a22bde92f4b48db5->>n0a17322e84c35f529d9e0f724fd2d3e4: Calculate
    n75007741f0dd5d40a1d384dcf0d6c16e->>n55a340ad291353e995254b4cc8438c2a: Join
    n031f648ae3b7573c931d0ef25c90f565->>n466f6df7a35e51189c99004429f20613: Calculate
    n2d20ed466a235c4ca552b6b03595ba14->>nd76f00969d525e9aa1dd00e8ec8beda7: Calculate
    n466f6df7a35e51189c99004429f20613->>n79c4e2bda4835954923835453dcdfc75: Calculate
    nd76f00969d525e9aa1dd00e8ec8beda7->>n031f648ae3b7573c931d0ef25c90f565: Calculate
    nc2e62419d40e5502a319e90b25a497a6->>n9d9854a38e7956aeb3975e06dc4ae3a0: Join
    n37338344741052709cf6aa72a49e9c3a->>n3c584d66b809519d90205e491b03c505: Join
    n9d9854a38e7956aeb3975e06dc4ae3a0->>n77b781b6793b538ca3a272f07f7d4069: Join
    n52d0262c28525b0388d1ae5ba2b733c2->>nf62490b2adb651cd92201ac260cc6602: Join
    nbd1f92ebb7385899ba30514ceee4c96d->>n29d78e44c8b1500fbd8ca226319754a5: Join
    n73ffd620a3d553a8b3b656696f40e6e3->>nc2e62419d40e5502a319e90b25a497a6: Join
    n0a17322e84c35f529d9e0f724fd2d3e4->>n2d20ed466a235c4ca552b6b03595ba14: Calculate
    n7b0565e77152544bb5819984a720282d->>n77b781b6793b538ca3a272f07f7d4069: Join
    nbc560a8a25b75a7790dd9bfb2b3515b6->>n55a340ad291353e995254b4cc8438c2a: Join
    nf4f1529644325d6ca2db9c883cdfe3c1->>n9d9854a38e7956aeb3975e06dc4ae3a0: Join
    n55a340ad291353e995254b4cc8438c2a->>nc2e62419d40e5502a319e90b25a497a6: Join
```

## migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11

```mermaid
sequenceDiagram
    participant n0c2dcb3566d256db8399ddd2db6d648d as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:24"
    participant n1cbf091cdb27504aaca62316fc12cc1f as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:15"
    participant n20ea6fa41c5c5b59900c9818f6982b23 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:0"
    participant n2935c93e60e4576ab2d3e99c1f766c90 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:8"
    participant n2bd24e20852d5f27a5b8ffc516c5c231 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:9"
    participant n3385e279273658c7a16bbef501f59f02 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:18"
    participant n41d78348a38c5955851428274b78dd48 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:22"
    participant n4880ad319f845db796a6bd3e68c7dcbc as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:16"
    participant n563aaaebbd8d583680f7f7404a44b3ec as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:17"
    participant n69cec9fe558151e1a3681f9208d3910c as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:12"
    participant n6a658887a7c45414b5bdc921ef77e64d as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:20"
    participant n8337630f0c515dfe9d89b3671aea2085 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:14"
    participant n85aa784922dd52ac9f6f7424617d0a03 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:7"
    participant n90af963f22f05c5bbff80f180ebce1d1 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:5"
    participant n941f220de81656248b6ca56f29496b88 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:11"
    participant na821360155015e3ea790fb331a687507 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:2"
    participant nbcfd9570eafd536dad1a4b32d67c46c2 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:21"
    participant nc7b64fd9cfd25714966f910ce75c27da as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:4"
    participant ncc43bdf7d70554bca920c79eace513f2 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:10"
    participant nd80a42d22a8b514dbfd2071b806b2de3 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:19"
    participant nda507829e4d751f5abc195a7f302cb93 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:3"
    participant ndc58cc3fc1ac520cb4f124c3983424b9 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:6"
    participant nf00b1125aca95547b35f0bffe4d53f22 as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:1"
    participant nf1c9c752f8155205a5fc9d4145c3494d as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:13"
    participant nf651fe2f093854798a59d9949781422b as "migration-historic/353a-354a/oracle/559_FR2851987LogoInHeaderViews.sql#11:23"
    n90af963f22f05c5bbff80f180ebce1d1->>ndc58cc3fc1ac520cb4f124c3983424b9: Join
    nf00b1125aca95547b35f0bffe4d53f22->>na821360155015e3ea790fb331a687507: Join
    nda507829e4d751f5abc195a7f302cb93->>nc7b64fd9cfd25714966f910ce75c27da: Join
    n8337630f0c515dfe9d89b3671aea2085->>n4880ad319f845db796a6bd3e68c7dcbc: Join
    ndc58cc3fc1ac520cb4f124c3983424b9->>n2935c93e60e4576ab2d3e99c1f766c90: Join
    n1cbf091cdb27504aaca62316fc12cc1f->>n4880ad319f845db796a6bd3e68c7dcbc: Join
    n41d78348a38c5955851428274b78dd48->>nf651fe2f093854798a59d9949781422b: Calculate
    n563aaaebbd8d583680f7f7404a44b3ec->>n3385e279273658c7a16bbef501f59f02: Join
    n4880ad319f845db796a6bd3e68c7dcbc->>n3385e279273658c7a16bbef501f59f02: Join
    nf651fe2f093854798a59d9949781422b->>n0c2dcb3566d256db8399ddd2db6d648d: Sink
    nd80a42d22a8b514dbfd2071b806b2de3->>n6a658887a7c45414b5bdc921ef77e64d: Join
    n85aa784922dd52ac9f6f7424617d0a03->>n2935c93e60e4576ab2d3e99c1f766c90: Join
    n941f220de81656248b6ca56f29496b88->>n69cec9fe558151e1a3681f9208d3910c: Join
    n2bd24e20852d5f27a5b8ffc516c5c231->>ncc43bdf7d70554bca920c79eace513f2: Join
    na821360155015e3ea790fb331a687507->>nc7b64fd9cfd25714966f910ce75c27da: Join
    n69cec9fe558151e1a3681f9208d3910c->>n8337630f0c515dfe9d89b3671aea2085: Join
    n20ea6fa41c5c5b59900c9818f6982b23->>na821360155015e3ea790fb331a687507: Join
    n2935c93e60e4576ab2d3e99c1f766c90->>ncc43bdf7d70554bca920c79eace513f2: Join
    n6a658887a7c45414b5bdc921ef77e64d->>nbcfd9570eafd536dad1a4b32d67c46c2: Calculate
    n3385e279273658c7a16bbef501f59f02->>n6a658887a7c45414b5bdc921ef77e64d: Join
    nbcfd9570eafd536dad1a4b32d67c46c2->>n41d78348a38c5955851428274b78dd48: Calculate
    nc7b64fd9cfd25714966f910ce75c27da->>ndc58cc3fc1ac520cb4f124c3983424b9: Join
    nf1c9c752f8155205a5fc9d4145c3494d->>n8337630f0c515dfe9d89b3671aea2085: Join
    ncc43bdf7d70554bca920c79eace513f2->>n69cec9fe558151e1a3681f9208d3910c: Join
```

## migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23

```mermaid
sequenceDiagram
    participant n0369b92217e15c5ead6ee2c30eb911e9 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:16"
    participant n15fe3e3628605e589d720dd95e1f411e as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:2"
    participant n47c937413a225adab4e36905cc91c189 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:0"
    participant n5a067f019e4a5bdba1e458fc19ff0e11 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:8"
    participant n66e83fc8744957f187edd810910d9932 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:4"
    participant n6c457190aaab514ebd0821584e417644 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:12"
    participant n74564eeaa20558a6ae172b43893e37e2 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:18"
    participant n7b32da3c2adb5f558791cc9b068458e1 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:5"
    participant n82e4a13c45fe59af96361f7cce4f325b as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:17"
    participant n83072262672a54469baee536b3f2d33e as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:21"
    participant n8f59de380303547cb15bbe508e8f6c38 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:9"
    participant n91ad3c3381b75e36863952930baa3bb1 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:6"
    participant n9acf7c8996135180b5763dfb9b0ee6e9 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:10"
    participant na27322d2389b5cc7ad0c25071f4e4442 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:1"
    participant nb870a15411ba5982b6c3fb19a9e4c4ef as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:7"
    participant ncbdf8a2120ea5a27a3b14595a4949b80 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:13"
    participant nd1d29ad9ffbf5cd7b42a9b3348e04828 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:24"
    participant nd203e2b437f155b9ad239d710c54ee46 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:22"
    participant nd8c2911370825cea86d29e85f03be062 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:15"
    participant ndec65a4952b257e68db1ef0de4ace0c6 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:20"
    participant ne53c1105f7535339b169e0d62c55603b as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:23"
    participant ne9369e98ede05ab9900d9e2ca27de29b as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:19"
    participant ne9633b513f2d5f948cb8b7c119cc9003 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:14"
    participant nf262c7a88fbf56e7990e728365574e64 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:3"
    participant nffea40b1c27b589b88038d6f30ec8c69 as "migration-historic/353a-354a/postgresql/559_FR2851987LogoInHeaderViews.sql#23:11"
    nd8c2911370825cea86d29e85f03be062->>n0369b92217e15c5ead6ee2c30eb911e9: Join
    n66e83fc8744957f187edd810910d9932->>n91ad3c3381b75e36863952930baa3bb1: Join
    n0369b92217e15c5ead6ee2c30eb911e9->>n74564eeaa20558a6ae172b43893e37e2: Join
    ndec65a4952b257e68db1ef0de4ace0c6->>n83072262672a54469baee536b3f2d33e: Calculate
    n5a067f019e4a5bdba1e458fc19ff0e11->>n9acf7c8996135180b5763dfb9b0ee6e9: Join
    na27322d2389b5cc7ad0c25071f4e4442->>n15fe3e3628605e589d720dd95e1f411e: Join
    ne53c1105f7535339b169e0d62c55603b->>nd1d29ad9ffbf5cd7b42a9b3348e04828: Sink
    n9acf7c8996135180b5763dfb9b0ee6e9->>n6c457190aaab514ebd0821584e417644: Join
    n91ad3c3381b75e36863952930baa3bb1->>n5a067f019e4a5bdba1e458fc19ff0e11: Join
    n6c457190aaab514ebd0821584e417644->>ne9633b513f2d5f948cb8b7c119cc9003: Join
    n74564eeaa20558a6ae172b43893e37e2->>ndec65a4952b257e68db1ef0de4ace0c6: Join
    nffea40b1c27b589b88038d6f30ec8c69->>n6c457190aaab514ebd0821584e417644: Join
    n83072262672a54469baee536b3f2d33e->>nd203e2b437f155b9ad239d710c54ee46: Calculate
    nf262c7a88fbf56e7990e728365574e64->>n66e83fc8744957f187edd810910d9932: Join
    n15fe3e3628605e589d720dd95e1f411e->>n66e83fc8744957f187edd810910d9932: Join
    n7b32da3c2adb5f558791cc9b068458e1->>n91ad3c3381b75e36863952930baa3bb1: Join
    ne9369e98ede05ab9900d9e2ca27de29b->>ndec65a4952b257e68db1ef0de4ace0c6: Join
    n47c937413a225adab4e36905cc91c189->>n15fe3e3628605e589d720dd95e1f411e: Join
    ncbdf8a2120ea5a27a3b14595a4949b80->>ne9633b513f2d5f948cb8b7c119cc9003: Join
    n82e4a13c45fe59af96361f7cce4f325b->>n74564eeaa20558a6ae172b43893e37e2: Join
    ne9633b513f2d5f948cb8b7c119cc9003->>n0369b92217e15c5ead6ee2c30eb911e9: Join
    nb870a15411ba5982b6c3fb19a9e4c4ef->>n5a067f019e4a5bdba1e458fc19ff0e11: Join
    nd203e2b437f155b9ad239d710c54ee46->>ne53c1105f7535339b169e0d62c55603b: Calculate
    n8f59de380303547cb15bbe508e8f6c38->>n9acf7c8996135180b5763dfb9b0ee6e9: Join
```

## migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110

```mermaid
sequenceDiagram
    participant n027c1b88239f5e77888528388db283e5 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:1"
    participant n07b107c71747576c9131bcc6b7132aca as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:10"
    participant n0c6a599d9de95ba09c9448c4404b87e8 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:5"
    participant n16c90a1df68254c1bf17b558e2838ca3 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:15"
    participant n347a1aa7baa757d7bc5b2f0a84844fa4 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:14"
    participant n3b9578ae83cb50eeb3af7a8439c2c731 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:2"
    participant n426fd3fd859454a494b76c0ab6b93432 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:4"
    participant n4d4ae772265b5fed976178fb083ea52b as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:20"
    participant n560fc33812325b788e1e981d7420674a as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:0"
    participant n5df3ed66c0c258ed99e8676b60d01785 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:12"
    participant n61539322d07d5076b3c446e9863337c1 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:8"
    participant n8111f9f0d41555769bcaa56de1883fd9 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:11"
    participant n87623562077b556bb11ed4ba0931cd1c as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:19"
    participant nad80ac99937d5dca8f0c690bdb1abeb9 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:24"
    participant nadb2736b8fa45a05a219a19fadc13d0f as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:18"
    participant nb2de5b672bbe5faeae70864016569e5e as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:21"
    participant nbc198f9b5a085fc39e07115cc0c89557 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:6"
    participant nbe4b0bac98045a109b982aae241db8d0 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:13"
    participant nc860cbaa6b0357cab29e1be1ca7ab87f as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:17"
    participant nd35dcb7ddee85205bcca45d371cc5f50 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:7"
    participant nd37f3c1e0f14590ba661458c22dcb555 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:16"
    participant nd5eac88c924d58bea65d5d62f6c2034d as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:9"
    participant ndc1473709bef52b480e62684fece87f2 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:23"
    participant ne884c68e68a25ff5bd8a032a33945776 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:3"
    participant neacb9b6022065990b377579d3c058a17 as "migration-historic/i1.0a-i1.0b/oracle/201211211000_IDEMPIERE-163.sql#110:22"
    ndc1473709bef52b480e62684fece87f2->>nad80ac99937d5dca8f0c690bdb1abeb9: Sink
    n07b107c71747576c9131bcc6b7132aca->>n8111f9f0d41555769bcaa56de1883fd9: Filter
    nadb2736b8fa45a05a219a19fadc13d0f->>n87623562077b556bb11ed4ba0931cd1c: Calculate
    n87623562077b556bb11ed4ba0931cd1c->>n4d4ae772265b5fed976178fb083ea52b: Calculate
    nd35dcb7ddee85205bcca45d371cc5f50->>n61539322d07d5076b3c446e9863337c1: Join
    nbe4b0bac98045a109b982aae241db8d0->>n347a1aa7baa757d7bc5b2f0a84844fa4: Calculate
    n16c90a1df68254c1bf17b558e2838ca3->>nd37f3c1e0f14590ba661458c22dcb555: Calculate
    nd37f3c1e0f14590ba661458c22dcb555->>nc860cbaa6b0357cab29e1be1ca7ab87f: Calculate
    nbc198f9b5a085fc39e07115cc0c89557->>n61539322d07d5076b3c446e9863337c1: Join
    nb2de5b672bbe5faeae70864016569e5e->>neacb9b6022065990b377579d3c058a17: Calculate
    n8111f9f0d41555769bcaa56de1883fd9->>n5df3ed66c0c258ed99e8676b60d01785: Calculate
    n560fc33812325b788e1e981d7420674a->>n3b9578ae83cb50eeb3af7a8439c2c731: Join
    nc860cbaa6b0357cab29e1be1ca7ab87f->>nadb2736b8fa45a05a219a19fadc13d0f: Calculate
    neacb9b6022065990b377579d3c058a17->>ndc1473709bef52b480e62684fece87f2: Calculate
    n0c6a599d9de95ba09c9448c4404b87e8->>nbc198f9b5a085fc39e07115cc0c89557: Join
    n027c1b88239f5e77888528388db283e5->>n3b9578ae83cb50eeb3af7a8439c2c731: Join
    n426fd3fd859454a494b76c0ab6b93432->>nbc198f9b5a085fc39e07115cc0c89557: Join
    nd5eac88c924d58bea65d5d62f6c2034d->>n07b107c71747576c9131bcc6b7132aca: Join
    n3b9578ae83cb50eeb3af7a8439c2c731->>n426fd3fd859454a494b76c0ab6b93432: Join
    n347a1aa7baa757d7bc5b2f0a84844fa4->>n16c90a1df68254c1bf17b558e2838ca3: Calculate
    n61539322d07d5076b3c446e9863337c1->>n07b107c71747576c9131bcc6b7132aca: Join
    ne884c68e68a25ff5bd8a032a33945776->>n426fd3fd859454a494b76c0ab6b93432: Join
    n4d4ae772265b5fed976178fb083ea52b->>nb2de5b672bbe5faeae70864016569e5e: Calculate
    n5df3ed66c0c258ed99e8676b60d01785->>nbe4b0bac98045a109b982aae241db8d0: Calculate
```

## migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29

```mermaid
sequenceDiagram
    participant n0dafa5a2223557d5b71a1a37bb938f6c as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:1"
    participant n199f34d028aa5a2f86a670df3f066608 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:0"
    participant n1f769ed2c425575298c566b721f0eb93 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:10"
    participant n21219c4e4af75b638a98300a67db5697 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:5"
    participant n2d45b6f9e24051c887777875a4034c01 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:23"
    participant n3a0198a09b9f5768a8e5463d7e1f4b4b as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:7"
    participant n3e28598d6aae53b08f40d3f285278d63 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:4"
    participant n4e8a948d556a55c5b332487d82051e5b as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:8"
    participant n5e2a86d6437f5f789676434f9ec64e54 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:6"
    participant n5e7b60428874513399a1bd15ae96a713 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:16"
    participant n62ff164ef287529097ef4fb58646f214 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:3"
    participant n651919fb02e754ecbfd3f639704a6b43 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:22"
    participant n71041e7deaf756509d9eac9c37fc2bee as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:17"
    participant n92252eb3e6a85948ae6ee6b8c84dfbcc as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:11"
    participant n9507c236436e522d831fb8fecfa4e710 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:15"
    participant n9b0c8afcad1150ca9c0a245fd2c6d60a as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:12"
    participant n9ff1adeb04b75268b2948ad22a8c330b as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:9"
    participant na31fd49d98bb56e2b29dc6ed99305220 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:2"
    participant na33f0728d07c587199d7a0e1f60f1e40 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:14"
    participant nabd27dc35bc25216bd161b9c6dda7344 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:20"
    participant naf6ce5ee0cd653dfabf0e8111b01f8f0 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:19"
    participant nbacd1807383757b69b704f23033d8976 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:21"
    participant nf4ad71f3a5b259529f967110afd0539e as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:13"
    participant nfd5737050b36560db00fc4edec7cfef4 as "migration-historic/i1.0a-i1.0b/oracle/201303191127_TICKET-1001025.sql#29:18"
    n3e28598d6aae53b08f40d3f285278d63->>n5e2a86d6437f5f789676434f9ec64e54: Join
    n3a0198a09b9f5768a8e5463d7e1f4b4b->>n4e8a948d556a55c5b332487d82051e5b: Join
    na33f0728d07c587199d7a0e1f60f1e40->>n5e7b60428874513399a1bd15ae96a713: Join
    n5e7b60428874513399a1bd15ae96a713->>nfd5737050b36560db00fc4edec7cfef4: Join
    n92252eb3e6a85948ae6ee6b8c84dfbcc->>n9b0c8afcad1150ca9c0a245fd2c6d60a: Join
    na31fd49d98bb56e2b29dc6ed99305220->>n3e28598d6aae53b08f40d3f285278d63: Join
    n9507c236436e522d831fb8fecfa4e710->>n5e7b60428874513399a1bd15ae96a713: Join
    nabd27dc35bc25216bd161b9c6dda7344->>nbacd1807383757b69b704f23033d8976: Calculate
    n5e2a86d6437f5f789676434f9ec64e54->>n4e8a948d556a55c5b332487d82051e5b: Join
    n1f769ed2c425575298c566b721f0eb93->>n9b0c8afcad1150ca9c0a245fd2c6d60a: Join
    n4e8a948d556a55c5b332487d82051e5b->>n1f769ed2c425575298c566b721f0eb93: Join
    n651919fb02e754ecbfd3f639704a6b43->>n2d45b6f9e24051c887777875a4034c01: Sink
    naf6ce5ee0cd653dfabf0e8111b01f8f0->>nabd27dc35bc25216bd161b9c6dda7344: Join
    nbacd1807383757b69b704f23033d8976->>n651919fb02e754ecbfd3f639704a6b43: Calculate
    nfd5737050b36560db00fc4edec7cfef4->>nabd27dc35bc25216bd161b9c6dda7344: Join
    n0dafa5a2223557d5b71a1a37bb938f6c->>na31fd49d98bb56e2b29dc6ed99305220: Join
    n71041e7deaf756509d9eac9c37fc2bee->>nfd5737050b36560db00fc4edec7cfef4: Join
    n21219c4e4af75b638a98300a67db5697->>n5e2a86d6437f5f789676434f9ec64e54: Join
    nf4ad71f3a5b259529f967110afd0539e->>na33f0728d07c587199d7a0e1f60f1e40: Join
    n9b0c8afcad1150ca9c0a245fd2c6d60a->>na33f0728d07c587199d7a0e1f60f1e40: Join
    n199f34d028aa5a2f86a670df3f066608->>na31fd49d98bb56e2b29dc6ed99305220: Join
    n9ff1adeb04b75268b2948ad22a8c330b->>n1f769ed2c425575298c566b721f0eb93: Join
    n62ff164ef287529097ef4fb58646f214->>n3e28598d6aae53b08f40d3f285278d63: Join
```

## migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110

```mermaid
sequenceDiagram
    participant n0b48252e1d2f561e841e376cd4c9041b as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:5"
    participant n0c3bf29b4c545d08990af53d97d145ba as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:4"
    participant n2ce524231f98560eb5bea992bb9ac7f4 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:14"
    participant n2fad6d8033c95a28ab636f567fff7c0c as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:13"
    participant n305fd507f2915e0b8fe174ed028d0b49 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:20"
    participant n31533c7f7c145ac588fb9572b2ec76d5 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:6"
    participant n343ba55119f05838aef904342a41ca2c as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:7"
    participant n3ddb801354445a88a2f772e72d0c1ca5 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:10"
    participant n4274a621156c560e8eb6386cef7c6591 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:8"
    participant n63f16e145d7d56b49825b70751964632 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:3"
    participant n6406751d50b85f838eda4e7b7e9c249b as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:16"
    participant n6a934c13006c5eebaa213df9586fdae2 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:23"
    participant n7106fd536d3b5fc3b07e882d1eecba17 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:12"
    participant n7a94e3878aed5250ad1949434d3ed524 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:15"
    participant n9b389db37d2c5d5ebd9f63caeef65234 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:21"
    participant na53ba27760e85e0ca56b47a96ce00765 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:17"
    participant nb0b652aa6c7157c292aeb885703d6573 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:1"
    participant nb40b02b599865007a457dc1f335aec06 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:11"
    participant nb8896d79af195e52a97d1a0bff1dcb18 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:18"
    participant nc41d2f7c571f55f19e16bb566c8b9754 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:22"
    participant nd0243255937a5a9e8702b9abf20c50a3 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:9"
    participant nd082dc34ba165975b89e933fc4b3b363 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:19"
    participant ndfbfcde12cc95879b2d5b87db1dd22c0 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:24"
    participant neac274e57db55514bc214ebe5013245e as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:0"
    participant nf889940a4dc55000b8aa593d66e13469 as "migration-historic/i1.0a-i1.0b/postgresql/201211211000_IDEMPIERE-163.sql#110:2"
    n6a934c13006c5eebaa213df9586fdae2->>ndfbfcde12cc95879b2d5b87db1dd22c0: Sink
    n63f16e145d7d56b49825b70751964632->>n0c3bf29b4c545d08990af53d97d145ba: Join
    n305fd507f2915e0b8fe174ed028d0b49->>n9b389db37d2c5d5ebd9f63caeef65234: Calculate
    nb8896d79af195e52a97d1a0bff1dcb18->>nd082dc34ba165975b89e933fc4b3b363: Calculate
    nd082dc34ba165975b89e933fc4b3b363->>n305fd507f2915e0b8fe174ed028d0b49: Calculate
    n0b48252e1d2f561e841e376cd4c9041b->>n31533c7f7c145ac588fb9572b2ec76d5: Join
    n4274a621156c560e8eb6386cef7c6591->>n3ddb801354445a88a2f772e72d0c1ca5: Join
    n3ddb801354445a88a2f772e72d0c1ca5->>nb40b02b599865007a457dc1f335aec06: Filter
    nb40b02b599865007a457dc1f335aec06->>n7106fd536d3b5fc3b07e882d1eecba17: Calculate
    n2ce524231f98560eb5bea992bb9ac7f4->>n7a94e3878aed5250ad1949434d3ed524: Calculate
    nf889940a4dc55000b8aa593d66e13469->>n0c3bf29b4c545d08990af53d97d145ba: Join
    n31533c7f7c145ac588fb9572b2ec76d5->>n4274a621156c560e8eb6386cef7c6591: Join
    nb0b652aa6c7157c292aeb885703d6573->>nf889940a4dc55000b8aa593d66e13469: Join
    n2fad6d8033c95a28ab636f567fff7c0c->>n2ce524231f98560eb5bea992bb9ac7f4: Calculate
    na53ba27760e85e0ca56b47a96ce00765->>nb8896d79af195e52a97d1a0bff1dcb18: Calculate
    n0c3bf29b4c545d08990af53d97d145ba->>n31533c7f7c145ac588fb9572b2ec76d5: Join
    n7a94e3878aed5250ad1949434d3ed524->>n6406751d50b85f838eda4e7b7e9c249b: Calculate
    n6406751d50b85f838eda4e7b7e9c249b->>na53ba27760e85e0ca56b47a96ce00765: Calculate
    nc41d2f7c571f55f19e16bb566c8b9754->>n6a934c13006c5eebaa213df9586fdae2: Calculate
    nd0243255937a5a9e8702b9abf20c50a3->>n3ddb801354445a88a2f772e72d0c1ca5: Join
    n9b389db37d2c5d5ebd9f63caeef65234->>nc41d2f7c571f55f19e16bb566c8b9754: Calculate
    n343ba55119f05838aef904342a41ca2c->>n4274a621156c560e8eb6386cef7c6591: Join
    n7106fd536d3b5fc3b07e882d1eecba17->>n2fad6d8033c95a28ab636f567fff7c0c: Calculate
    neac274e57db55514bc214ebe5013245e->>nf889940a4dc55000b8aa593d66e13469: Join
```

## migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29

```mermaid
sequenceDiagram
    participant n0871fdc2a75a5e92b3ee742a56523a62 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:3"
    participant n0e1c86cb3662575c90199b70e1f1cfe2 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:7"
    participant n103fab04fba45841a35877c68980700f as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:22"
    participant n12ae154d9a9b532597bbabaead028b46 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:15"
    participant n16156bfa967d5334a1265dec482c1943 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:16"
    participant n1b9501f199285a26b9c7ea5a046af68b as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:18"
    participant n1dad92638aae5bfbb36e13cf4454f677 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:4"
    participant n2818f58245055713baa96e8ae8e34803 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:8"
    participant n328924ad71ed5e9c917a12b751e026f0 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:1"
    participant n4d3f23b8021850e3b98f2a167da7eac2 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:5"
    participant n5d3c523aede95ecdb652cb29ea9b8209 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:14"
    participant n6d2490476ded545fbd8d1f108413fc0d as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:9"
    participant n71c301c687f35241a67ab40a945edd0c as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:23"
    participant n781ca26ebb4155b39ec33e4487c2a92b as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:20"
    participant n7d31d72f047b55cf803805db2df1d0b3 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:13"
    participant n8b1091de753153079e1bbe4c89d4fb4a as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:6"
    participant n965a7246d49b5b16a07e4cddb62dffd2 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:17"
    participant nd3666fcffdf252e2ab4a7a43b4bd22b2 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:11"
    participant nd55a413f372b50d9996c1bb25d71377e as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:21"
    participant nd5cee44886d4585594333df0ba7a649e as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:0"
    participant ne1768e5e2ae259db8eea202327d9021c as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:19"
    participant neaaa2d1d317e5021b38a4b48bcb00fb7 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:12"
    participant nefb6ccabc8da5a52ae4b85df2eb4f0b0 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:10"
    participant nf465fa1ca9b55aabb3fa27e62f2c5d32 as "migration-historic/i1.0a-i1.0b/postgresql/201303191127_TICKET-1001025.sql#29:2"
    n965a7246d49b5b16a07e4cddb62dffd2->>n1b9501f199285a26b9c7ea5a046af68b: Join
    n2818f58245055713baa96e8ae8e34803->>nefb6ccabc8da5a52ae4b85df2eb4f0b0: Join
    n12ae154d9a9b532597bbabaead028b46->>n16156bfa967d5334a1265dec482c1943: Join
    nefb6ccabc8da5a52ae4b85df2eb4f0b0->>neaaa2d1d317e5021b38a4b48bcb00fb7: Join
    ne1768e5e2ae259db8eea202327d9021c->>n781ca26ebb4155b39ec33e4487c2a92b: Join
    n0871fdc2a75a5e92b3ee742a56523a62->>n1dad92638aae5bfbb36e13cf4454f677: Join
    n103fab04fba45841a35877c68980700f->>n71c301c687f35241a67ab40a945edd0c: Sink
    n16156bfa967d5334a1265dec482c1943->>n1b9501f199285a26b9c7ea5a046af68b: Join
    nd3666fcffdf252e2ab4a7a43b4bd22b2->>neaaa2d1d317e5021b38a4b48bcb00fb7: Join
    n8b1091de753153079e1bbe4c89d4fb4a->>n2818f58245055713baa96e8ae8e34803: Join
    n0e1c86cb3662575c90199b70e1f1cfe2->>n2818f58245055713baa96e8ae8e34803: Join
    n7d31d72f047b55cf803805db2df1d0b3->>n5d3c523aede95ecdb652cb29ea9b8209: Join
    n328924ad71ed5e9c917a12b751e026f0->>nf465fa1ca9b55aabb3fa27e62f2c5d32: Join
    n5d3c523aede95ecdb652cb29ea9b8209->>n16156bfa967d5334a1265dec482c1943: Join
    nd55a413f372b50d9996c1bb25d71377e->>n103fab04fba45841a35877c68980700f: Calculate
    n4d3f23b8021850e3b98f2a167da7eac2->>n8b1091de753153079e1bbe4c89d4fb4a: Join
    n781ca26ebb4155b39ec33e4487c2a92b->>nd55a413f372b50d9996c1bb25d71377e: Calculate
    n1b9501f199285a26b9c7ea5a046af68b->>n781ca26ebb4155b39ec33e4487c2a92b: Join
    nd5cee44886d4585594333df0ba7a649e->>nf465fa1ca9b55aabb3fa27e62f2c5d32: Join
    nf465fa1ca9b55aabb3fa27e62f2c5d32->>n1dad92638aae5bfbb36e13cf4454f677: Join
    n6d2490476ded545fbd8d1f108413fc0d->>nefb6ccabc8da5a52ae4b85df2eb4f0b0: Join
    n1dad92638aae5bfbb36e13cf4454f677->>n8b1091de753153079e1bbe4c89d4fb4a: Join
    neaaa2d1d317e5021b38a4b48bcb00fb7->>n5d3c523aede95ecdb652cb29ea9b8209: Join
```

## migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0

```mermaid
sequenceDiagram
    participant n18f9eb49eaf35258a96e46d4965e7d41 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:7"
    participant n23e922eea2bd5c35859af9f076a02278 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:10"
    participant n388119f56d7b5cec86bb7ac416438d66 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:24"
    participant n3a9fc22c4115518eb02ed2183820d499 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:17"
    participant n4119973091ff542498f3ac3ac080eea9 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:9"
    participant n4690867d95d65ce0a96d29f28b14d0d1 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:12"
    participant n4ea9eb8788db51d69072b7185a48c532 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:4"
    participant n53b356b82bc45b869ee72654a4f58ae9 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:19"
    participant n5bd948e2ef4f5d48a90c2102a5baf6f9 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:15"
    participant n62ca3d37a6e053a988e72d5bca94257d as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:8"
    participant n65470a18fcc55ac890a0a2ec9e297e59 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:22"
    participant n6ce86c9675c15e71a95afe5ac27024e6 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:6"
    participant n7e4bdeed930e5c85b486bf72ee23108e as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:2"
    participant n89d9e5a3eeee56d38c1a02db74c5f4ea as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:23"
    participant n8c01bd6cc2db5ea299b973fe2c65dff3 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:18"
    participant nad3cd6746c315b5ead247cb736bb985a as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:0"
    participant nb020a30b47e753d7bc00d92f8bac3a89 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:11"
    participant nb234e3042b7150c581c1547803683ab4 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:14"
    participant nb53bfb28ff57528e9293158f13817185 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:20"
    participant nbaea151804e45e7fa82ba76c07b1a412 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:16"
    participant nc1012a96f60c5ae0b6c5b192cafbc3e4 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:13"
    participant nca9a487d79a7515c940141092bbe14b4 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:5"
    participant ndcf8bc46863f51ac83a4c0a9550d5ec1 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:1"
    participant ne29a8d58a72a5ab7a5551fd5ea73bebf as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:3"
    participant ned140d2196e75d3badae6728ff6e9847 as "migration-historic/i1.0b-i1.0c/oracle/201306021150_IDEMPIERE-1010.sql#0:21"
    n62ca3d37a6e053a988e72d5bca94257d->>n23e922eea2bd5c35859af9f076a02278: Join
    n6ce86c9675c15e71a95afe5ac27024e6->>n62ca3d37a6e053a988e72d5bca94257d: Join
    n4ea9eb8788db51d69072b7185a48c532->>n6ce86c9675c15e71a95afe5ac27024e6: Join
    n89d9e5a3eeee56d38c1a02db74c5f4ea->>n388119f56d7b5cec86bb7ac416438d66: Sink
    n4119973091ff542498f3ac3ac080eea9->>n23e922eea2bd5c35859af9f076a02278: Join
    n53b356b82bc45b869ee72654a4f58ae9->>nb53bfb28ff57528e9293158f13817185: Calculate
    n7e4bdeed930e5c85b486bf72ee23108e->>n4ea9eb8788db51d69072b7185a48c532: Join
    n8c01bd6cc2db5ea299b973fe2c65dff3->>n53b356b82bc45b869ee72654a4f58ae9: Calculate
    n23e922eea2bd5c35859af9f076a02278->>nb020a30b47e753d7bc00d92f8bac3a89: Filter
    n4690867d95d65ce0a96d29f28b14d0d1->>nc1012a96f60c5ae0b6c5b192cafbc3e4: Calculate
    n65470a18fcc55ac890a0a2ec9e297e59->>n89d9e5a3eeee56d38c1a02db74c5f4ea: Calculate
    nb234e3042b7150c581c1547803683ab4->>n5bd948e2ef4f5d48a90c2102a5baf6f9: Calculate
    n3a9fc22c4115518eb02ed2183820d499->>n8c01bd6cc2db5ea299b973fe2c65dff3: Calculate
    ndcf8bc46863f51ac83a4c0a9550d5ec1->>n7e4bdeed930e5c85b486bf72ee23108e: Join
    nbaea151804e45e7fa82ba76c07b1a412->>n3a9fc22c4115518eb02ed2183820d499: Calculate
    ned140d2196e75d3badae6728ff6e9847->>n65470a18fcc55ac890a0a2ec9e297e59: Calculate
    nad3cd6746c315b5ead247cb736bb985a->>n7e4bdeed930e5c85b486bf72ee23108e: Join
    n5bd948e2ef4f5d48a90c2102a5baf6f9->>nbaea151804e45e7fa82ba76c07b1a412: Calculate
    ne29a8d58a72a5ab7a5551fd5ea73bebf->>n4ea9eb8788db51d69072b7185a48c532: Join
    n18f9eb49eaf35258a96e46d4965e7d41->>n62ca3d37a6e053a988e72d5bca94257d: Join
    nca9a487d79a7515c940141092bbe14b4->>n6ce86c9675c15e71a95afe5ac27024e6: Join
    nc1012a96f60c5ae0b6c5b192cafbc3e4->>nb234e3042b7150c581c1547803683ab4: Calculate
    nb020a30b47e753d7bc00d92f8bac3a89->>n4690867d95d65ce0a96d29f28b14d0d1: Calculate
    nb53bfb28ff57528e9293158f13817185->>ned140d2196e75d3badae6728ff6e9847: Calculate
```

## migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0

```mermaid
sequenceDiagram
    participant n0a89c5b5f4b55dfaa79a478f7b4fa2da as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:0"
    participant n0b32d023307f5cd8a4c7ab6a4582498c as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:22"
    participant n1bd1a87478ee5178b106e637e68552c3 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:24"
    participant n22be061e44585a6b85ea5fc4e1a37ad0 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:6"
    participant n23f82e9fdbe354e1814b2873d356cee9 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:12"
    participant n291aceb3303359f99af4ab56dc2aaf13 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:7"
    participant n2be8415318a0527f9891d3e55380a8b0 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:15"
    participant n314e0bf4190a5042bc807317c9e00201 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:4"
    participant n402bcc47b5575311a5d30423b514781a as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:11"
    participant n406e16a973775573b68cd13ccee1a104 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:10"
    participant n430210db1fca56bf95e0a3fe0e4d1fc3 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:1"
    participant n64c30e0d5aeb589b89abb715706d8eb7 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:21"
    participant n6698a444fee056799c73e0c31c95742f as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:5"
    participant n69e54387672a51ba8079f49a0d7e75f6 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:19"
    participant n6fed19d587ff557aa9ab8a487c49f6c0 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:8"
    participant n8d900d9e0dbc5824a43e06b713ffca47 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:13"
    participant n9e200208fbbd5388bd8d114bcc31b998 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:9"
    participant na664e9ccc610505b93ed7bd1b5f842f3 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:16"
    participant nab37bcb3ac8d5bb3997adbddede58e1d as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:14"
    participant nb24d33e5528f5becbaa8d34c0dd7bf1d as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:17"
    participant ne88bbaa079ed558eb73ee3affbeb83b4 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:3"
    participant nec219509cdcf56f7a20411886fc85046 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:2"
    participant ned1db46c611a58c9be8b756634efe93a as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:18"
    participant nf4b686580eef55adab2ea057d322bd21 as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:23"
    participant nff6369a4634e575aa680fab3a2e2c02b as "migration-historic/i1.0b-i1.0c/postgresql/201306021150_IDEMPIERE-1010.sql#0:20"
    na664e9ccc610505b93ed7bd1b5f842f3->>nb24d33e5528f5becbaa8d34c0dd7bf1d: Calculate
    n0a89c5b5f4b55dfaa79a478f7b4fa2da->>nec219509cdcf56f7a20411886fc85046: Join
    nab37bcb3ac8d5bb3997adbddede58e1d->>n2be8415318a0527f9891d3e55380a8b0: Calculate
    n23f82e9fdbe354e1814b2873d356cee9->>n8d900d9e0dbc5824a43e06b713ffca47: Calculate
    ne88bbaa079ed558eb73ee3affbeb83b4->>n314e0bf4190a5042bc807317c9e00201: Join
    n291aceb3303359f99af4ab56dc2aaf13->>n6fed19d587ff557aa9ab8a487c49f6c0: Join
    nff6369a4634e575aa680fab3a2e2c02b->>n64c30e0d5aeb589b89abb715706d8eb7: Calculate
    n69e54387672a51ba8079f49a0d7e75f6->>nff6369a4634e575aa680fab3a2e2c02b: Calculate
    n64c30e0d5aeb589b89abb715706d8eb7->>n0b32d023307f5cd8a4c7ab6a4582498c: Calculate
    n9e200208fbbd5388bd8d114bcc31b998->>n406e16a973775573b68cd13ccee1a104: Join
    n22be061e44585a6b85ea5fc4e1a37ad0->>n6fed19d587ff557aa9ab8a487c49f6c0: Join
    ned1db46c611a58c9be8b756634efe93a->>n69e54387672a51ba8079f49a0d7e75f6: Calculate
    n402bcc47b5575311a5d30423b514781a->>n23f82e9fdbe354e1814b2873d356cee9: Calculate
    n314e0bf4190a5042bc807317c9e00201->>n22be061e44585a6b85ea5fc4e1a37ad0: Join
    n6698a444fee056799c73e0c31c95742f->>n22be061e44585a6b85ea5fc4e1a37ad0: Join
    n2be8415318a0527f9891d3e55380a8b0->>na664e9ccc610505b93ed7bd1b5f842f3: Calculate
    n6fed19d587ff557aa9ab8a487c49f6c0->>n406e16a973775573b68cd13ccee1a104: Join
    n406e16a973775573b68cd13ccee1a104->>n402bcc47b5575311a5d30423b514781a: Filter
    nb24d33e5528f5becbaa8d34c0dd7bf1d->>ned1db46c611a58c9be8b756634efe93a: Calculate
    nec219509cdcf56f7a20411886fc85046->>n314e0bf4190a5042bc807317c9e00201: Join
    n0b32d023307f5cd8a4c7ab6a4582498c->>nf4b686580eef55adab2ea057d322bd21: Calculate
    nf4b686580eef55adab2ea057d322bd21->>n1bd1a87478ee5178b106e637e68552c3: Sink
    n8d900d9e0dbc5824a43e06b713ffca47->>nab37bcb3ac8d5bb3997adbddede58e1d: Calculate
    n430210db1fca56bf95e0a3fe0e4d1fc3->>nec219509cdcf56f7a20411886fc85046: Join
```

## migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50

```mermaid
sequenceDiagram
    participant n0293fe74c1115b34ba2a886f11a332d8 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:1"
    participant n1b1e453578bd57ada7f9d496dc9758fd as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:6"
    participant n1eb7631abb16599f9df19ecb4cdebe48 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:7"
    participant n2153926033ec50a29ebfaa386c855d13 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:10"
    participant n2dc218da739d566d886f5ad2c6d6d9d4 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:21"
    participant n43391403709559fb9eaae62aad2bde90 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:9"
    participant n4a12a15107475c67a88daf7e06e9579a as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:8"
    participant n52d0b4e222095bdab4bce44df43dfe0e as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:20"
    participant n539bb610667a58a4b79b83535c427ff2 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:24"
    participant n5e6b8b0d1e8d58daad098a330549411c as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:12"
    participant n62b4f72e10b45777bce925ef5b161d92 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:5"
    participant n65e8ea6aad2a51618acd273a2808dc3f as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:15"
    participant n66119a84bff75a3bbe5a1d19973c2941 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:17"
    participant n6b2e2ed5b97e5ad3994430e433002b0e as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:3"
    participant n7235a045824a5775ac38ffeff32b78ca as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:14"
    participant n776f75c0cd7655fc95a4a071631e7443 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:19"
    participant n9641ddd151d65b1dbdbde4881991eab6 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:2"
    participant n984a9c2fdbde504e88b09d0691831d9f as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:16"
    participant n9861b5dcdcf45d008f1c3689a817c19e as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:13"
    participant n9ee5e671cc645dd48695e5687f46cfd8 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:23"
    participant nb982303f093857e1825337c50ba0f4c1 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:22"
    participant nbfe978b9fb065d1090da2b1a00dc45dc as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:4"
    participant ncabfef22261353a7a2b9233efd79c1c2 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:18"
    participant nee415c9bae8c5046b227e41ee08b442f as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:0"
    participant nfcb1ca3df21e50ff8f33af12ea7908c8 as "migration-historic/i1.0c/oracle/20130801160000_IDEMPIERE-1160.sql#50:11"
    n5e6b8b0d1e8d58daad098a330549411c->>n9861b5dcdcf45d008f1c3689a817c19e: Calculate
    nfcb1ca3df21e50ff8f33af12ea7908c8->>n5e6b8b0d1e8d58daad098a330549411c: Calculate
    n776f75c0cd7655fc95a4a071631e7443->>n52d0b4e222095bdab4bce44df43dfe0e: Calculate
    ncabfef22261353a7a2b9233efd79c1c2->>n776f75c0cd7655fc95a4a071631e7443: Calculate
    nbfe978b9fb065d1090da2b1a00dc45dc->>n1b1e453578bd57ada7f9d496dc9758fd: Join
    n9ee5e671cc645dd48695e5687f46cfd8->>n539bb610667a58a4b79b83535c427ff2: Sink
    n43391403709559fb9eaae62aad2bde90->>n2153926033ec50a29ebfaa386c855d13: Join
    n984a9c2fdbde504e88b09d0691831d9f->>n66119a84bff75a3bbe5a1d19973c2941: Calculate
    nb982303f093857e1825337c50ba0f4c1->>n9ee5e671cc645dd48695e5687f46cfd8: Calculate
    n1b1e453578bd57ada7f9d496dc9758fd->>n4a12a15107475c67a88daf7e06e9579a: Join
    n2153926033ec50a29ebfaa386c855d13->>nfcb1ca3df21e50ff8f33af12ea7908c8: Filter
    n4a12a15107475c67a88daf7e06e9579a->>n2153926033ec50a29ebfaa386c855d13: Join
    n0293fe74c1115b34ba2a886f11a332d8->>n9641ddd151d65b1dbdbde4881991eab6: Join
    n7235a045824a5775ac38ffeff32b78ca->>n65e8ea6aad2a51618acd273a2808dc3f: Calculate
    n65e8ea6aad2a51618acd273a2808dc3f->>n984a9c2fdbde504e88b09d0691831d9f: Calculate
    n1eb7631abb16599f9df19ecb4cdebe48->>n4a12a15107475c67a88daf7e06e9579a: Join
    n9861b5dcdcf45d008f1c3689a817c19e->>n7235a045824a5775ac38ffeff32b78ca: Calculate
    n66119a84bff75a3bbe5a1d19973c2941->>ncabfef22261353a7a2b9233efd79c1c2: Calculate
    n52d0b4e222095bdab4bce44df43dfe0e->>n2dc218da739d566d886f5ad2c6d6d9d4: Calculate
    n2dc218da739d566d886f5ad2c6d6d9d4->>nb982303f093857e1825337c50ba0f4c1: Calculate
    nee415c9bae8c5046b227e41ee08b442f->>n9641ddd151d65b1dbdbde4881991eab6: Join
    n6b2e2ed5b97e5ad3994430e433002b0e->>nbfe978b9fb065d1090da2b1a00dc45dc: Join
    n9641ddd151d65b1dbdbde4881991eab6->>nbfe978b9fb065d1090da2b1a00dc45dc: Join
    n62b4f72e10b45777bce925ef5b161d92->>n1b1e453578bd57ada7f9d496dc9758fd: Join
```

## migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51

```mermaid
sequenceDiagram
    participant n0618bfc1def45518b63922667060edae as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:11"
    participant n0c694534b6b35dc98ff89271e05b8054 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:5"
    participant n0e32288f171b558087a840afed7d6f29 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:13"
    participant n1a5603577e6f50efa18d00e4fe6906e0 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:1"
    participant n1ac2b4ec9c545cb48f677effd269b807 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:0"
    participant n32aa1a110d205cb7a0a33319cbe0d8a0 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:23"
    participant n33f26613abb15d9e9a445a58659a8295 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:20"
    participant n4525774099e6539b89f354bb4924c3bb as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:21"
    participant n5c1c7d37c9b35d63a057981476047839 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:19"
    participant n79395844b1415a609d78d4f9f4aca18e as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:14"
    participant n7cbed62f8ba85404ad66afe2778678e5 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:6"
    participant n7db0b0559ba25231ac125f228ebbea12 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:7"
    participant n81ccde5e5be1526ca73806f692ee2c92 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:24"
    participant n90e36d827d1d59a0b17184e23a2ef3c4 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:16"
    participant n991b52c70daf5f03865ce5fe415ae1ec as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:4"
    participant n9ac5aa8604d45788b1a99aba4345b09e as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:15"
    participant n9bd787f55a4b51af8085ad33d6aab136 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:10"
    participant naba56c6b262c56ee94270b859cc64b8a as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:9"
    participant nadaed3e03ad1583e9565671a6d668ed6 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:8"
    participant nafb901c382bc5cd5b5a49e293e3bf23b as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:22"
    participant nb4cb22d778695a6e9e07270c1e3bf9ea as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:2"
    participant nc725dfb6f81d5449ab8467a829659094 as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:12"
    participant nd4ba175bf6f15f89b0d06556479dd40f as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:17"
    participant ne4c7cfb63e9b52c0a7df43a258d52efa as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:3"
    participant ne6d194b22b595ad38d61ef98745d245d as "migration-historic/i1.0c/postgresql/20130801160000_IDEMPIERE-1160.sql#51:18"
    n0c694534b6b35dc98ff89271e05b8054->>n7cbed62f8ba85404ad66afe2778678e5: Join
    n9bd787f55a4b51af8085ad33d6aab136->>n0618bfc1def45518b63922667060edae: Filter
    nb4cb22d778695a6e9e07270c1e3bf9ea->>n991b52c70daf5f03865ce5fe415ae1ec: Join
    nc725dfb6f81d5449ab8467a829659094->>n0e32288f171b558087a840afed7d6f29: Calculate
    n79395844b1415a609d78d4f9f4aca18e->>n9ac5aa8604d45788b1a99aba4345b09e: Calculate
    nafb901c382bc5cd5b5a49e293e3bf23b->>n32aa1a110d205cb7a0a33319cbe0d8a0: Calculate
    ne6d194b22b595ad38d61ef98745d245d->>n5c1c7d37c9b35d63a057981476047839: Calculate
    n7db0b0559ba25231ac125f228ebbea12->>nadaed3e03ad1583e9565671a6d668ed6: Join
    n32aa1a110d205cb7a0a33319cbe0d8a0->>n81ccde5e5be1526ca73806f692ee2c92: Sink
    n90e36d827d1d59a0b17184e23a2ef3c4->>nd4ba175bf6f15f89b0d06556479dd40f: Calculate
    n991b52c70daf5f03865ce5fe415ae1ec->>n7cbed62f8ba85404ad66afe2778678e5: Join
    n9ac5aa8604d45788b1a99aba4345b09e->>n90e36d827d1d59a0b17184e23a2ef3c4: Calculate
    n33f26613abb15d9e9a445a58659a8295->>n4525774099e6539b89f354bb4924c3bb: Calculate
    naba56c6b262c56ee94270b859cc64b8a->>n9bd787f55a4b51af8085ad33d6aab136: Join
    n0e32288f171b558087a840afed7d6f29->>n79395844b1415a609d78d4f9f4aca18e: Calculate
    nadaed3e03ad1583e9565671a6d668ed6->>n9bd787f55a4b51af8085ad33d6aab136: Join
    n7cbed62f8ba85404ad66afe2778678e5->>nadaed3e03ad1583e9565671a6d668ed6: Join
    n0618bfc1def45518b63922667060edae->>nc725dfb6f81d5449ab8467a829659094: Calculate
    n1a5603577e6f50efa18d00e4fe6906e0->>nb4cb22d778695a6e9e07270c1e3bf9ea: Join
    nd4ba175bf6f15f89b0d06556479dd40f->>ne6d194b22b595ad38d61ef98745d245d: Calculate
    n5c1c7d37c9b35d63a057981476047839->>n33f26613abb15d9e9a445a58659a8295: Calculate
    n1ac2b4ec9c545cb48f677effd269b807->>nb4cb22d778695a6e9e07270c1e3bf9ea: Join
    ne4c7cfb63e9b52c0a7df43a258d52efa->>n991b52c70daf5f03865ce5fe415ae1ec: Join
    n4525774099e6539b89f354bb4924c3bb->>nafb901c382bc5cd5b5a49e293e3bf23b: Calculate
```

## migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43

```mermaid
sequenceDiagram
    participant n190729515188595fa3eb14185c41cd52 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:8"
    participant n1b4a9f10b50d581dbe5de283825237a3 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:24"
    participant n21dc3a2d613951c18289ddbd1f67544a as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:2"
    participant n2249ede39fbd5fdc94732bf6b1c4debc as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:11"
    participant n4c763362875d5930ac532fadc76bd953 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:0"
    participant n4c9fae74e4fb55aabdf8c07e162ae5b0 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:6"
    participant n5128c7379bbe55a4823702bede885e4d as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:21"
    participant n543c68fdc25954d99b03c0638e62bdb2 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:13"
    participant n62c63992b8685e9ebb09efa0aa4de660 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:23"
    participant n639c8c482d475b68a415008293cc1d49 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:19"
    participant n6d2c4b0fa64e538ab5f8527a0ed28cc9 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:16"
    participant n6d2cfbe3344d588e8c32c5aa48c0468a as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:14"
    participant n70a371078bab5594bf3274dfc61fc38c as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:1"
    participant n72ff344c5ece554eb99fd09fda773d7d as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:22"
    participant n786601e4326b52719bdca9ce411e381e as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:3"
    participant n80c78647708954069fb42c70c88bca5e as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:9"
    participant n86dd89b4312753dbb62b4ecdbfe911f8 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:18"
    participant n8f29f1fb896f50359937192e820188f9 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:10"
    participant n8fc080ea320e5f9890ae29da8581d613 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:20"
    participant n95774c84d0715aa0bbe585b198affd85 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:15"
    participant na4aaa87b2c3952eda5896100c1d5e13d as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:17"
    participant ne442bac4efd15cf18151c6b605c6429a as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:7"
    participant nf11a0aad3db0581d8fc6e06d99affa49 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:5"
    participant nf3215c1ec67f5351855261e8804b507a as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:4"
    participant nf7bac62c1130543eaf359f7a8975b8a3 as "migration-historic/i1.0z/oracle/201307291518_IDEMPIERE-1149.sql#43:12"
    nf3215c1ec67f5351855261e8804b507a->>n4c9fae74e4fb55aabdf8c07e162ae5b0: Join
    n8f29f1fb896f50359937192e820188f9->>n2249ede39fbd5fdc94732bf6b1c4debc: Filter
    n62c63992b8685e9ebb09efa0aa4de660->>n1b4a9f10b50d581dbe5de283825237a3: Sink
    n2249ede39fbd5fdc94732bf6b1c4debc->>nf7bac62c1130543eaf359f7a8975b8a3: Calculate
    n72ff344c5ece554eb99fd09fda773d7d->>n62c63992b8685e9ebb09efa0aa4de660: Calculate
    nf7bac62c1130543eaf359f7a8975b8a3->>n543c68fdc25954d99b03c0638e62bdb2: Calculate
    n80c78647708954069fb42c70c88bca5e->>n8f29f1fb896f50359937192e820188f9: Join
    n86dd89b4312753dbb62b4ecdbfe911f8->>n639c8c482d475b68a415008293cc1d49: Calculate
    n6d2cfbe3344d588e8c32c5aa48c0468a->>n95774c84d0715aa0bbe585b198affd85: Calculate
    n543c68fdc25954d99b03c0638e62bdb2->>n6d2cfbe3344d588e8c32c5aa48c0468a: Calculate
    n95774c84d0715aa0bbe585b198affd85->>n6d2c4b0fa64e538ab5f8527a0ed28cc9: Calculate
    n5128c7379bbe55a4823702bede885e4d->>n72ff344c5ece554eb99fd09fda773d7d: Calculate
    n21dc3a2d613951c18289ddbd1f67544a->>nf3215c1ec67f5351855261e8804b507a: Join
    n4c763362875d5930ac532fadc76bd953->>n21dc3a2d613951c18289ddbd1f67544a: Join
    n786601e4326b52719bdca9ce411e381e->>nf3215c1ec67f5351855261e8804b507a: Join
    ne442bac4efd15cf18151c6b605c6429a->>n190729515188595fa3eb14185c41cd52: Join
    nf11a0aad3db0581d8fc6e06d99affa49->>n4c9fae74e4fb55aabdf8c07e162ae5b0: Join
    n639c8c482d475b68a415008293cc1d49->>n8fc080ea320e5f9890ae29da8581d613: Calculate
    na4aaa87b2c3952eda5896100c1d5e13d->>n86dd89b4312753dbb62b4ecdbfe911f8: Calculate
    n4c9fae74e4fb55aabdf8c07e162ae5b0->>n190729515188595fa3eb14185c41cd52: Join
    n190729515188595fa3eb14185c41cd52->>n8f29f1fb896f50359937192e820188f9: Join
    n8fc080ea320e5f9890ae29da8581d613->>n5128c7379bbe55a4823702bede885e4d: Calculate
    n70a371078bab5594bf3274dfc61fc38c->>n21dc3a2d613951c18289ddbd1f67544a: Join
    n6d2c4b0fa64e538ab5f8527a0ed28cc9->>na4aaa87b2c3952eda5896100c1d5e13d: Calculate
```

## migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0

```mermaid
sequenceDiagram
    participant n008eb5091a075b818725025e0ed23ee9 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:21"
    participant n0505c573a8455e77af3b4c5aa571ccdf as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:16"
    participant n24430d98a95c51b48c73351a9c993619 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:12"
    participant n3b34e478456551e7b190208681ddc759 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:6"
    participant n438cb10f29785e27816833e247af0c45 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:13"
    participant n50d5a1b3c996547ebf8d139936af9cd9 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:4"
    participant n57446a45eca057e1a0cdfe114f9950b2 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:11"
    participant n5ae2ea8c90895a799070864033e2e61c as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:23"
    participant n5b74ac250437541087e8a4599f1d1f27 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:22"
    participant n5ba4904f05425422a02944fe62829e7e as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:3"
    participant n5c9f2b01bddd5acca3c45ef09f5d7018 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:1"
    participant n608fa826cc6a507fa980c3209848cf0b as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:17"
    participant n68b91adcd0ec5f278beccfddd64c9391 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:15"
    participant n6d6e4d8e78db5ec497b76636a9817ff5 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:10"
    participant n798fd88ae9c45cfdbb1ac8b5282c7aa3 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:0"
    participant n818e4ab528835dafa08a9e52a1be66df as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:18"
    participant na20cf54242225d359d97187000c8830e as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:7"
    participant na7018881e9e7595a9d8b9ec1395e392a as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:9"
    participant nb06fdc73acba54ec860cc11c9c4eab65 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:2"
    participant nb32139fee2be5c2a89d24e6472344c08 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:19"
    participant nc9bbc0213ef65c99a8d57d31e7ca8cbb as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:8"
    participant nd23bad5072ff506f82e3e07509d8df24 as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:14"
    participant ne0e8acd49e1c59868ca97ea7f311fc5b as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:24"
    participant ne7f5bdae10105106b7bff633c7d764ef as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:5"
    participant nf0b4759df4115b829992191acb17d00d as "migration-historic/i1.0z/oracle/201308011601_IDEMPIERE-1149.sql#0:20"
    n818e4ab528835dafa08a9e52a1be66df->>nb32139fee2be5c2a89d24e6472344c08: Calculate
    nb32139fee2be5c2a89d24e6472344c08->>nf0b4759df4115b829992191acb17d00d: Calculate
    n57446a45eca057e1a0cdfe114f9950b2->>n24430d98a95c51b48c73351a9c993619: Calculate
    n3b34e478456551e7b190208681ddc759->>nc9bbc0213ef65c99a8d57d31e7ca8cbb: Join
    n5c9f2b01bddd5acca3c45ef09f5d7018->>nb06fdc73acba54ec860cc11c9c4eab65: Join
    n438cb10f29785e27816833e247af0c45->>nd23bad5072ff506f82e3e07509d8df24: Calculate
    nc9bbc0213ef65c99a8d57d31e7ca8cbb->>n6d6e4d8e78db5ec497b76636a9817ff5: Join
    na7018881e9e7595a9d8b9ec1395e392a->>n6d6e4d8e78db5ec497b76636a9817ff5: Join
    n5b74ac250437541087e8a4599f1d1f27->>n5ae2ea8c90895a799070864033e2e61c: Calculate
    n50d5a1b3c996547ebf8d139936af9cd9->>n3b34e478456551e7b190208681ddc759: Join
    n68b91adcd0ec5f278beccfddd64c9391->>n0505c573a8455e77af3b4c5aa571ccdf: Calculate
    n24430d98a95c51b48c73351a9c993619->>n438cb10f29785e27816833e247af0c45: Calculate
    na20cf54242225d359d97187000c8830e->>nc9bbc0213ef65c99a8d57d31e7ca8cbb: Join
    ne7f5bdae10105106b7bff633c7d764ef->>n3b34e478456551e7b190208681ddc759: Join
    nf0b4759df4115b829992191acb17d00d->>n008eb5091a075b818725025e0ed23ee9: Calculate
    n5ae2ea8c90895a799070864033e2e61c->>ne0e8acd49e1c59868ca97ea7f311fc5b: Sink
    n798fd88ae9c45cfdbb1ac8b5282c7aa3->>nb06fdc73acba54ec860cc11c9c4eab65: Join
    n6d6e4d8e78db5ec497b76636a9817ff5->>n57446a45eca057e1a0cdfe114f9950b2: Filter
    n008eb5091a075b818725025e0ed23ee9->>n5b74ac250437541087e8a4599f1d1f27: Calculate
    n0505c573a8455e77af3b4c5aa571ccdf->>n608fa826cc6a507fa980c3209848cf0b: Calculate
    n5ba4904f05425422a02944fe62829e7e->>n50d5a1b3c996547ebf8d139936af9cd9: Join
    nb06fdc73acba54ec860cc11c9c4eab65->>n50d5a1b3c996547ebf8d139936af9cd9: Join
    n608fa826cc6a507fa980c3209848cf0b->>n818e4ab528835dafa08a9e52a1be66df: Calculate
    nd23bad5072ff506f82e3e07509d8df24->>n68b91adcd0ec5f278beccfddd64c9391: Calculate
```

## migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0

```mermaid
sequenceDiagram
    participant n1076c5f23d995b6e80da45afd44723bf as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:19"
    participant n18ccb7bfcc865958b866b9ba92688e0a as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:3"
    participant n2e4df5561cb3563eaa57893d6627c187 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:12"
    participant n38097002c0b452c9af55f5376dd68910 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:14"
    participant n3a870c3c98495aecb94f85d7a992af48 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:0"
    participant n3ed86c0f67e45f7eac921b195a8d2eb2 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:7"
    participant n493613aff6365789bceda792a0ccde12 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:2"
    participant n4dd13015bc3f55d7b9e1a9a182a48a58 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:4"
    participant n5a4bec6f2bae550fbc476fe76b5b5ede as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:20"
    participant n5fc1112364c253a58bf86b592c5e80ad as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:23"
    participant n71ba09f1c6225073b86bebbd8af6e53e as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:21"
    participant n724a2d4d348a5e3ba1e7c71ea18f6176 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:5"
    participant n75c5eea5455e5b41bc27ac81f71e5909 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:6"
    participant na4c46f794ade5b45a3cdcc735643f867 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:22"
    participant nbd6f6ab9d6225b0582ad9675d84aff8b as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:15"
    participant nc1ba6c9ff73d51e590e3530cb2e75261 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:17"
    participant nca595d8dcf5055d7af80c554c333430d as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:11"
    participant nd1b72bdc3b455d30af71bbe26175d5da as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:13"
    participant nd7d89c2857e95d46a7a8f3b47d83dbbe as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:9"
    participant nd8fd660eb23b5e9d955ef8a7a5dbd5d1 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:18"
    participant ndedcc3360cb8569fa7d034335dc793a0 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:24"
    participant ne5e82964776c5c2f8c05df135541eec9 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:16"
    participant nf8f806778671584e864a6578e3d0d923 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:10"
    participant nfa97aea9483053c6b9a7675e691bd0e9 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:1"
    participant nfdc4f7011eaa59f09b97b98b59264541 as "migration-historic/i1.0z/oracle/201308221905_IDEMPIERE-1157.sql#0:8"
    n71ba09f1c6225073b86bebbd8af6e53e->>na4c46f794ade5b45a3cdcc735643f867: Calculate
    n3a870c3c98495aecb94f85d7a992af48->>n493613aff6365789bceda792a0ccde12: Join
    nd7d89c2857e95d46a7a8f3b47d83dbbe->>nf8f806778671584e864a6578e3d0d923: Join
    n5a4bec6f2bae550fbc476fe76b5b5ede->>n71ba09f1c6225073b86bebbd8af6e53e: Calculate
    n75c5eea5455e5b41bc27ac81f71e5909->>nfdc4f7011eaa59f09b97b98b59264541: Join
    nca595d8dcf5055d7af80c554c333430d->>n2e4df5561cb3563eaa57893d6627c187: Calculate
    n493613aff6365789bceda792a0ccde12->>n4dd13015bc3f55d7b9e1a9a182a48a58: Join
    n2e4df5561cb3563eaa57893d6627c187->>nd1b72bdc3b455d30af71bbe26175d5da: Calculate
    ne5e82964776c5c2f8c05df135541eec9->>nc1ba6c9ff73d51e590e3530cb2e75261: Calculate
    nfa97aea9483053c6b9a7675e691bd0e9->>n493613aff6365789bceda792a0ccde12: Join
    n3ed86c0f67e45f7eac921b195a8d2eb2->>nfdc4f7011eaa59f09b97b98b59264541: Join
    n18ccb7bfcc865958b866b9ba92688e0a->>n4dd13015bc3f55d7b9e1a9a182a48a58: Join
    nbd6f6ab9d6225b0582ad9675d84aff8b->>ne5e82964776c5c2f8c05df135541eec9: Calculate
    nf8f806778671584e864a6578e3d0d923->>nca595d8dcf5055d7af80c554c333430d: Filter
    nfdc4f7011eaa59f09b97b98b59264541->>nf8f806778671584e864a6578e3d0d923: Join
    nc1ba6c9ff73d51e590e3530cb2e75261->>nd8fd660eb23b5e9d955ef8a7a5dbd5d1: Calculate
    na4c46f794ade5b45a3cdcc735643f867->>n5fc1112364c253a58bf86b592c5e80ad: Calculate
    n5fc1112364c253a58bf86b592c5e80ad->>ndedcc3360cb8569fa7d034335dc793a0: Sink
    n4dd13015bc3f55d7b9e1a9a182a48a58->>n75c5eea5455e5b41bc27ac81f71e5909: Join
    nd1b72bdc3b455d30af71bbe26175d5da->>n38097002c0b452c9af55f5376dd68910: Calculate
    nd8fd660eb23b5e9d955ef8a7a5dbd5d1->>n1076c5f23d995b6e80da45afd44723bf: Calculate
    n38097002c0b452c9af55f5376dd68910->>nbd6f6ab9d6225b0582ad9675d84aff8b: Calculate
    n724a2d4d348a5e3ba1e7c71ea18f6176->>n75c5eea5455e5b41bc27ac81f71e5909: Join
    n1076c5f23d995b6e80da45afd44723bf->>n5a4bec6f2bae550fbc476fe76b5b5ede: Calculate
```

## migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44

```mermaid
sequenceDiagram
    participant n08d2d484b2b553189e444a6420707672 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:21"
    participant n186bfb3de6fd5275ab033e1a32831869 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:20"
    participant n190bcf183d525d74a444c54532b8746a as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:10"
    participant n1b1f14302d4a5c47ac8e1cca7a585ee3 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:15"
    participant n3853b0980b3d57dbb1f8b39d37304e26 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:13"
    participant n3890f5b9b1b154d495d3b81fdaa6a8c3 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:12"
    participant n389c5d8b37c358a9a46bf4b8baf5f058 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:17"
    participant n3a0286383e255f36adc3595d4204c662 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:5"
    participant n4a60f14188b454abbca93fc46b0b2896 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:11"
    participant n5a4c0ec0a8075bd8a66d4d43d05a4645 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:22"
    participant n5c2de8dda69354f1ba9d01922e88861f as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:16"
    participant n6ba54d7e7b295b599453ad6ae589abb4 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:7"
    participant n6cc7526a1d7c5163bf7aecef9d376977 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:2"
    participant n718e3228941c5d318a6988c51a3e3096 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:14"
    participant n774b7357db1d5655b17f6c445ae94389 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:23"
    participant n7e2c025a8e275858aa133ca665fd3c60 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:24"
    participant n874d48f9c4815b5fadd7aa0304aeafff as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:8"
    participant n9c2cde96d96f5c94b098d748b1f10e21 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:4"
    participant na22c52470fa85556bdd3552dc914e21f as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:3"
    participant na781c1df090d5f4da9b7f38845a6bec6 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:19"
    participant nad331eda336254e0ba380b739abb1e17 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:1"
    participant nbd73109605075f139de7821057b2f77d as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:6"
    participant nd1b8792e08ce55ada020eca2d5495d9f as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:0"
    participant nd5abf0e36d40537b93f46560c0bd1a37 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:18"
    participant nfe95bd663d345bb7a09d546c94099226 as "migration-historic/i1.0z/postgresql/201307291518_IDEMPIERE-1149.sql#44:9"
    n5a4c0ec0a8075bd8a66d4d43d05a4645->>n774b7357db1d5655b17f6c445ae94389: Calculate
    n6cc7526a1d7c5163bf7aecef9d376977->>n9c2cde96d96f5c94b098d748b1f10e21: Join
    n186bfb3de6fd5275ab033e1a32831869->>n08d2d484b2b553189e444a6420707672: Calculate
    nad331eda336254e0ba380b739abb1e17->>n6cc7526a1d7c5163bf7aecef9d376977: Join
    n9c2cde96d96f5c94b098d748b1f10e21->>nbd73109605075f139de7821057b2f77d: Join
    nbd73109605075f139de7821057b2f77d->>n874d48f9c4815b5fadd7aa0304aeafff: Join
    n774b7357db1d5655b17f6c445ae94389->>n7e2c025a8e275858aa133ca665fd3c60: Sink
    nd5abf0e36d40537b93f46560c0bd1a37->>na781c1df090d5f4da9b7f38845a6bec6: Calculate
    n190bcf183d525d74a444c54532b8746a->>n4a60f14188b454abbca93fc46b0b2896: Filter
    na781c1df090d5f4da9b7f38845a6bec6->>n186bfb3de6fd5275ab033e1a32831869: Calculate
    nd1b8792e08ce55ada020eca2d5495d9f->>n6cc7526a1d7c5163bf7aecef9d376977: Join
    n5c2de8dda69354f1ba9d01922e88861f->>n389c5d8b37c358a9a46bf4b8baf5f058: Calculate
    n4a60f14188b454abbca93fc46b0b2896->>n3890f5b9b1b154d495d3b81fdaa6a8c3: Calculate
    n874d48f9c4815b5fadd7aa0304aeafff->>n190bcf183d525d74a444c54532b8746a: Join
    n6ba54d7e7b295b599453ad6ae589abb4->>n874d48f9c4815b5fadd7aa0304aeafff: Join
    n3890f5b9b1b154d495d3b81fdaa6a8c3->>n3853b0980b3d57dbb1f8b39d37304e26: Calculate
    n08d2d484b2b553189e444a6420707672->>n5a4c0ec0a8075bd8a66d4d43d05a4645: Calculate
    n3853b0980b3d57dbb1f8b39d37304e26->>n718e3228941c5d318a6988c51a3e3096: Calculate
    n3a0286383e255f36adc3595d4204c662->>nbd73109605075f139de7821057b2f77d: Join
    na22c52470fa85556bdd3552dc914e21f->>n9c2cde96d96f5c94b098d748b1f10e21: Join
    n718e3228941c5d318a6988c51a3e3096->>n1b1f14302d4a5c47ac8e1cca7a585ee3: Calculate
    n389c5d8b37c358a9a46bf4b8baf5f058->>nd5abf0e36d40537b93f46560c0bd1a37: Calculate
    n1b1f14302d4a5c47ac8e1cca7a585ee3->>n5c2de8dda69354f1ba9d01922e88861f: Calculate
    nfe95bd663d345bb7a09d546c94099226->>n190bcf183d525d74a444c54532b8746a: Join
```

## migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1

```mermaid
sequenceDiagram
    participant n02ca7003c0a559beba2990e6e055c432 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:23"
    participant n3ff8d916882c513aaf386c85c07a5184 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:19"
    participant n50d9eb44939f55299d0f07ad4ff0fba0 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:13"
    participant n62dc67babb1e51599fa8b97cbc1eab7f as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:2"
    participant n637a977c2cc65e598f6ea21deaf7147b as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:6"
    participant n68163cdf1386571c8ee0d6d905021cb9 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:16"
    participant n6f03f7fda4385873840b2d6dcbf69eba as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:21"
    participant n7696ba232a89593f9b2925e4bda86ffa as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:12"
    participant n880bd7f4a8c3559cbf8fad59d1d476b8 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:8"
    participant n8f6441f1898a56cda683069b1a3d4d3b as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:1"
    participant n9485b1be3a29588ba4e8606ba48ad57f as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:24"
    participant n948814e778165d87b6b44c6bd7d5aa38 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:10"
    participant n95260c419eb35c84a77501736898e1dc as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:11"
    participant na02e4810dff75d2ab328932a1f3c3db7 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:22"
    participant nb497600dfc3f5208ad3d4b8ace6d980d as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:15"
    participant nc141e2ad44625f5b8df84de475d7eebe as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:5"
    participant nc87cbbf459345ed49c6cbd3be5bd0091 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:0"
    participant nc967bc7a28df510d90095cf3d5eaa97d as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:4"
    participant nc96b1c52e90358189f3935e14dcf16d3 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:7"
    participant ncc3d9c0eec7c52f3ae3bc53b4b316b38 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:20"
    participant nd15127b9fe6e5338adc63a46adb02a3c as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:3"
    participant nd32b049c3c2756fd9d3631b0456e5ff3 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:17"
    participant neeb1e921eaa25ee0935f93d7c6860196 as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:14"
    participant nf4d691849d6259dab1e529d6bbd4bebf as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:18"
    participant nfa1336000db75402a2aeff81405847da as "migration-historic/i1.0z/postgresql/201308011601_IDEMPIERE-1149.sql#1:9"
    nd15127b9fe6e5338adc63a46adb02a3c->>nc967bc7a28df510d90095cf3d5eaa97d: Join
    n02ca7003c0a559beba2990e6e055c432->>n9485b1be3a29588ba4e8606ba48ad57f: Sink
    nc87cbbf459345ed49c6cbd3be5bd0091->>n62dc67babb1e51599fa8b97cbc1eab7f: Join
    n50d9eb44939f55299d0f07ad4ff0fba0->>neeb1e921eaa25ee0935f93d7c6860196: Calculate
    nfa1336000db75402a2aeff81405847da->>n948814e778165d87b6b44c6bd7d5aa38: Join
    nc967bc7a28df510d90095cf3d5eaa97d->>n637a977c2cc65e598f6ea21deaf7147b: Join
    na02e4810dff75d2ab328932a1f3c3db7->>n02ca7003c0a559beba2990e6e055c432: Calculate
    n62dc67babb1e51599fa8b97cbc1eab7f->>nc967bc7a28df510d90095cf3d5eaa97d: Join
    nc96b1c52e90358189f3935e14dcf16d3->>n880bd7f4a8c3559cbf8fad59d1d476b8: Join
    ncc3d9c0eec7c52f3ae3bc53b4b316b38->>n6f03f7fda4385873840b2d6dcbf69eba: Calculate
    nd32b049c3c2756fd9d3631b0456e5ff3->>nf4d691849d6259dab1e529d6bbd4bebf: Calculate
    n948814e778165d87b6b44c6bd7d5aa38->>n95260c419eb35c84a77501736898e1dc: Filter
    nc141e2ad44625f5b8df84de475d7eebe->>n637a977c2cc65e598f6ea21deaf7147b: Join
    n95260c419eb35c84a77501736898e1dc->>n7696ba232a89593f9b2925e4bda86ffa: Calculate
    n880bd7f4a8c3559cbf8fad59d1d476b8->>n948814e778165d87b6b44c6bd7d5aa38: Join
    n68163cdf1386571c8ee0d6d905021cb9->>nd32b049c3c2756fd9d3631b0456e5ff3: Calculate
    neeb1e921eaa25ee0935f93d7c6860196->>nb497600dfc3f5208ad3d4b8ace6d980d: Calculate
    n6f03f7fda4385873840b2d6dcbf69eba->>na02e4810dff75d2ab328932a1f3c3db7: Calculate
    nb497600dfc3f5208ad3d4b8ace6d980d->>n68163cdf1386571c8ee0d6d905021cb9: Calculate
    n637a977c2cc65e598f6ea21deaf7147b->>n880bd7f4a8c3559cbf8fad59d1d476b8: Join
    n7696ba232a89593f9b2925e4bda86ffa->>n50d9eb44939f55299d0f07ad4ff0fba0: Calculate
    nf4d691849d6259dab1e529d6bbd4bebf->>n3ff8d916882c513aaf386c85c07a5184: Calculate
    n8f6441f1898a56cda683069b1a3d4d3b->>n62dc67babb1e51599fa8b97cbc1eab7f: Join
    n3ff8d916882c513aaf386c85c07a5184->>ncc3d9c0eec7c52f3ae3bc53b4b316b38: Calculate
```

## migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1

```mermaid
sequenceDiagram
    participant n0110f36eb9455f20b8442616ff4fe849 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:12"
    participant n039508af72fc58eeb44d55e95e8f5e35 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:21"
    participant n18f4adc0b5c957ef959e465a1d900284 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:19"
    participant n1f0c037d08d45da985d5df2ccf8ba76d as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:23"
    participant n28b50818a6e65447b59dcedb6dc555a8 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:14"
    participant n2cc07ca684925af0baf7ab770d2c7fef as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:6"
    participant n30720d7991195640810a9c672553b968 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:11"
    participant n41adaa0a341a55d696249b1f97e731cc as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:7"
    participant n4c2df7b8c3b25973b045b4151d89753d as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:8"
    participant n4fce4bcd1cfa52ed88db37369f9766c8 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:13"
    participant n50342e568fab598c8003cb2730ed5250 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:5"
    participant n55d5734bc54659298e1a4498b99c7a2c as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:16"
    participant n6fe47414ebcd5ea1b1883036aa944dbb as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:2"
    participant n84b785688da05017a3ace85e7a2ee18c as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:24"
    participant n88decf94e47f5b6990ed89d8122015b9 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:15"
    participant n9803f5a46cf556b786c41156ca9faf13 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:18"
    participant na2fea7a6a0b65468a1c4d8cf6190bd23 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:20"
    participant nb664ee89dd4a5f87bc8f42e303ac10de as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:3"
    participant nbe96a611f00a5c9aa801bc7b8e1dc597 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:4"
    participant nc8981667aeb65de9989a099452f74d8d as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:1"
    participant nd5faa1976d60504d9da35b235854e847 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:10"
    participant nd84b42dd3d535730bcc1ccca2dbf88d5 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:22"
    participant nda7d05fe2b285b8f9f5827cfcf5953f9 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:17"
    participant ndbf9a54450de5099b46033345bfbab10 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:9"
    participant nf8849e6d68da5f50941133fbf8cde097 as "migration-historic/i1.0z/postgresql/201308221905_IDEMPIERE-1157.sql#1:0"
    n55d5734bc54659298e1a4498b99c7a2c->>nda7d05fe2b285b8f9f5827cfcf5953f9: Calculate
    nb664ee89dd4a5f87bc8f42e303ac10de->>nbe96a611f00a5c9aa801bc7b8e1dc597: Join
    nf8849e6d68da5f50941133fbf8cde097->>n6fe47414ebcd5ea1b1883036aa944dbb: Join
    n1f0c037d08d45da985d5df2ccf8ba76d->>n84b785688da05017a3ace85e7a2ee18c: Sink
    n6fe47414ebcd5ea1b1883036aa944dbb->>nbe96a611f00a5c9aa801bc7b8e1dc597: Join
    n41adaa0a341a55d696249b1f97e731cc->>n4c2df7b8c3b25973b045b4151d89753d: Join
    n9803f5a46cf556b786c41156ca9faf13->>n18f4adc0b5c957ef959e465a1d900284: Calculate
    nd5faa1976d60504d9da35b235854e847->>n30720d7991195640810a9c672553b968: Filter
    n88decf94e47f5b6990ed89d8122015b9->>n55d5734bc54659298e1a4498b99c7a2c: Calculate
    n4c2df7b8c3b25973b045b4151d89753d->>nd5faa1976d60504d9da35b235854e847: Join
    nbe96a611f00a5c9aa801bc7b8e1dc597->>n2cc07ca684925af0baf7ab770d2c7fef: Join
    n28b50818a6e65447b59dcedb6dc555a8->>n88decf94e47f5b6990ed89d8122015b9: Calculate
    nda7d05fe2b285b8f9f5827cfcf5953f9->>n9803f5a46cf556b786c41156ca9faf13: Calculate
    n50342e568fab598c8003cb2730ed5250->>n2cc07ca684925af0baf7ab770d2c7fef: Join
    na2fea7a6a0b65468a1c4d8cf6190bd23->>n039508af72fc58eeb44d55e95e8f5e35: Calculate
    nd84b42dd3d535730bcc1ccca2dbf88d5->>n1f0c037d08d45da985d5df2ccf8ba76d: Calculate
    n0110f36eb9455f20b8442616ff4fe849->>n4fce4bcd1cfa52ed88db37369f9766c8: Calculate
    n039508af72fc58eeb44d55e95e8f5e35->>nd84b42dd3d535730bcc1ccca2dbf88d5: Calculate
    n18f4adc0b5c957ef959e465a1d900284->>na2fea7a6a0b65468a1c4d8cf6190bd23: Calculate
    n2cc07ca684925af0baf7ab770d2c7fef->>n4c2df7b8c3b25973b045b4151d89753d: Join
    n30720d7991195640810a9c672553b968->>n0110f36eb9455f20b8442616ff4fe849: Calculate
    ndbf9a54450de5099b46033345bfbab10->>nd5faa1976d60504d9da35b235854e847: Join
    nc8981667aeb65de9989a099452f74d8d->>n6fe47414ebcd5ea1b1883036aa944dbb: Join
    n4fce4bcd1cfa52ed88db37369f9766c8->>n28b50818a6e65447b59dcedb6dc555a8: Calculate
```

## migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205

```mermaid
sequenceDiagram
    participant n18a657d8c6a35c9fb0009100dedbe421 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:6"
    participant n20692eb6db805b4f9456747510372aaf as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:21"
    participant n2c6b0a23f0e55a7b8b7d880de8f9397b as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:1"
    participant n3d726df238a257f2b9507fdbac3f511e as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:11"
    participant n52c9cf91b4715616bd1b18958449d244 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:14"
    participant n54bd7f9e35f8570284eea856e6f269a6 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:17"
    participant n5cc230acb8845a9b8dac9319f6963a3a as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:0"
    participant n61fe181ccec15887a175f9d657c19060 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:3"
    participant n71165056a6895a76afa7d317e706ea0d as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:8"
    participant n78de5081fb3f544899df41cfed61f1ec as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:18"
    participant n9569869aaab15659a0a7be91bc78c830 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:20"
    participant n9a2e91aa591f538cbea02f54e112731b as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:9"
    participant na8fa1734031054dfabd15fadeaf02999 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:10"
    participant na98da07f6d665ea98f1506c32c1fe616 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:12"
    participant nb96b7e0367d85ad2939bdd4d6f44412f as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:7"
    participant nc017b286b9715665b73de7dc0c84bdaa as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:13"
    participant nc715dfbb32c350cfb951eee7e5b9f0d8 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:24"
    participant nc904a308e8a858dd96b027493c8f2a3f as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:19"
    participant ndc92fa6657d958508cb88410550381ac as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:4"
    participant ne0d7c83d68eb5d2d8dffdb98824f5f38 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:2"
    participant ne19d0a4cc26a52d49162595eb2d172df as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:22"
    participant ne277431042655fc5abfe3fecc8f86931 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:16"
    participant ne85bc63db10b5b1ca840c9704fed0af3 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:5"
    participant ne994f8bbc6a55110a0838c4cbd682e11 as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:23"
    participant nf06cbcbbcb3f592390ca151ce8d9c56d as "migration-historic/i3.1/oracle/201605061800_Ticket_1006003.sql#205:15"
    n61fe181ccec15887a175f9d657c19060->>ndc92fa6657d958508cb88410550381ac: Join
    ne994f8bbc6a55110a0838c4cbd682e11->>nc715dfbb32c350cfb951eee7e5b9f0d8: Sink
    n9569869aaab15659a0a7be91bc78c830->>n20692eb6db805b4f9456747510372aaf: Calculate
    n54bd7f9e35f8570284eea856e6f269a6->>n78de5081fb3f544899df41cfed61f1ec: Calculate
    n9a2e91aa591f538cbea02f54e112731b->>na8fa1734031054dfabd15fadeaf02999: Join
    n71165056a6895a76afa7d317e706ea0d->>na8fa1734031054dfabd15fadeaf02999: Join
    nc904a308e8a858dd96b027493c8f2a3f->>n9569869aaab15659a0a7be91bc78c830: Calculate
    n20692eb6db805b4f9456747510372aaf->>ne19d0a4cc26a52d49162595eb2d172df: Calculate
    n3d726df238a257f2b9507fdbac3f511e->>na98da07f6d665ea98f1506c32c1fe616: Calculate
    na8fa1734031054dfabd15fadeaf02999->>n3d726df238a257f2b9507fdbac3f511e: Filter
    ndc92fa6657d958508cb88410550381ac->>n18a657d8c6a35c9fb0009100dedbe421: Join
    na98da07f6d665ea98f1506c32c1fe616->>nc017b286b9715665b73de7dc0c84bdaa: Calculate
    n78de5081fb3f544899df41cfed61f1ec->>nc904a308e8a858dd96b027493c8f2a3f: Calculate
    n52c9cf91b4715616bd1b18958449d244->>nf06cbcbbcb3f592390ca151ce8d9c56d: Calculate
    n18a657d8c6a35c9fb0009100dedbe421->>n71165056a6895a76afa7d317e706ea0d: Join
    ne0d7c83d68eb5d2d8dffdb98824f5f38->>ndc92fa6657d958508cb88410550381ac: Join
    nf06cbcbbcb3f592390ca151ce8d9c56d->>ne277431042655fc5abfe3fecc8f86931: Calculate
    ne85bc63db10b5b1ca840c9704fed0af3->>n18a657d8c6a35c9fb0009100dedbe421: Join
    n2c6b0a23f0e55a7b8b7d880de8f9397b->>ne0d7c83d68eb5d2d8dffdb98824f5f38: Join
    nc017b286b9715665b73de7dc0c84bdaa->>n52c9cf91b4715616bd1b18958449d244: Calculate
    ne19d0a4cc26a52d49162595eb2d172df->>ne994f8bbc6a55110a0838c4cbd682e11: Calculate
    n5cc230acb8845a9b8dac9319f6963a3a->>ne0d7c83d68eb5d2d8dffdb98824f5f38: Join
    ne277431042655fc5abfe3fecc8f86931->>n54bd7f9e35f8570284eea856e6f269a6: Calculate
    nb96b7e0367d85ad2939bdd4d6f44412f->>n71165056a6895a76afa7d317e706ea0d: Join
```

## migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204

```mermaid
sequenceDiagram
    participant n0c18e8afc6f355838fbb8926309d0268 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:21"
    participant n0ed445149726558ebb8c4e940e8db01d as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:24"
    participant n0ee5ae99017f52e3ac0ddacb0851ef1d as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:14"
    participant n1b8e9bbba8cc5a9982efebe4b01f8ca2 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:9"
    participant n1d9ed0a4350157c2ab1ba97649c37ba8 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:7"
    participant n27ee617066db560f84b5b3faad1c3044 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:3"
    participant n3babe32e8093560ab00a5c7be2c160f2 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:18"
    participant n4a981e668c855b1895b5c10f49266166 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:13"
    participant n4c1c16df931f5a6e8d8f7b47f33444f2 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:19"
    participant n6fae4218fa995f8ab538655760a7b6cb as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:11"
    participant n71ce8d5cc87f5881b9b5374b4203ae61 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:20"
    participant n7b0fff1ffc8e5f5ab27e22e9f7f67a8c as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:0"
    participant n874795fc6dbf5f718e8227316a89b2c9 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:22"
    participant n8ca9a6e2263253d2a40aeb78b688dce6 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:8"
    participant n91934c32451f50a0ab4e8d5e015dc222 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:15"
    participant na51aa155ce565dfd985b00b264edb60a as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:1"
    participant nab5465d2b8015349bf1a37ad26471766 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:10"
    participant nbea1eb3e97f25b1b8f66bdfbfe68d320 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:4"
    participant nd020bf1db3b951f6964e02e77a8450f4 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:16"
    participant nd6b060b134975bc5bc3fe9693eaf6aeb as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:12"
    participant nd7cf50996b8450f8980ef79c421f7630 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:6"
    participant ndcbabfc15ba95ec89cc82b2013d5bdda as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:2"
    participant ne4cc1b4be42b5046bdca9cf97e601f33 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:5"
    participant nf130384ded5355b9932a3506cb70f3c4 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:23"
    participant nf3251c054b6b55b5bd3a7990925de869 as "migration-historic/i3.1/postgresql/201605061800_Ticket_1006003.sql#204:17"
    nd6b060b134975bc5bc3fe9693eaf6aeb->>n4a981e668c855b1895b5c10f49266166: Calculate
    n0ee5ae99017f52e3ac0ddacb0851ef1d->>n91934c32451f50a0ab4e8d5e015dc222: Calculate
    na51aa155ce565dfd985b00b264edb60a->>ndcbabfc15ba95ec89cc82b2013d5bdda: Join
    nd7cf50996b8450f8980ef79c421f7630->>n8ca9a6e2263253d2a40aeb78b688dce6: Join
    n91934c32451f50a0ab4e8d5e015dc222->>nd020bf1db3b951f6964e02e77a8450f4: Calculate
    nd020bf1db3b951f6964e02e77a8450f4->>nf3251c054b6b55b5bd3a7990925de869: Calculate
    n1b8e9bbba8cc5a9982efebe4b01f8ca2->>nab5465d2b8015349bf1a37ad26471766: Join
    ne4cc1b4be42b5046bdca9cf97e601f33->>nd7cf50996b8450f8980ef79c421f7630: Join
    n4c1c16df931f5a6e8d8f7b47f33444f2->>n71ce8d5cc87f5881b9b5374b4203ae61: Calculate
    n7b0fff1ffc8e5f5ab27e22e9f7f67a8c->>ndcbabfc15ba95ec89cc82b2013d5bdda: Join
    nab5465d2b8015349bf1a37ad26471766->>n6fae4218fa995f8ab538655760a7b6cb: Filter
    n8ca9a6e2263253d2a40aeb78b688dce6->>nab5465d2b8015349bf1a37ad26471766: Join
    n3babe32e8093560ab00a5c7be2c160f2->>n4c1c16df931f5a6e8d8f7b47f33444f2: Calculate
    n4a981e668c855b1895b5c10f49266166->>n0ee5ae99017f52e3ac0ddacb0851ef1d: Calculate
    ndcbabfc15ba95ec89cc82b2013d5bdda->>nbea1eb3e97f25b1b8f66bdfbfe68d320: Join
    n27ee617066db560f84b5b3faad1c3044->>nbea1eb3e97f25b1b8f66bdfbfe68d320: Join
    n1d9ed0a4350157c2ab1ba97649c37ba8->>n8ca9a6e2263253d2a40aeb78b688dce6: Join
    nbea1eb3e97f25b1b8f66bdfbfe68d320->>nd7cf50996b8450f8980ef79c421f7630: Join
    n874795fc6dbf5f718e8227316a89b2c9->>nf130384ded5355b9932a3506cb70f3c4: Calculate
    nf3251c054b6b55b5bd3a7990925de869->>n3babe32e8093560ab00a5c7be2c160f2: Calculate
    n0c18e8afc6f355838fbb8926309d0268->>n874795fc6dbf5f718e8227316a89b2c9: Calculate
    nf130384ded5355b9932a3506cb70f3c4->>n0ed445149726558ebb8c4e940e8db01d: Sink
    n71ce8d5cc87f5881b9b5374b4203ae61->>n0c18e8afc6f355838fbb8926309d0268: Calculate
    n6fae4218fa995f8ab538655760a7b6cb->>nd6b060b134975bc5bc3fe9693eaf6aeb: Calculate
```

## migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46

```mermaid
sequenceDiagram
    participant n0e739b74a6445d90a3d2517b86efd1f4 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:24"
    participant n0f11061045d5541fbe2546a8e48f6a3f as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:19"
    participant n1a4cafe0a31d5aef85f1ca13de8661c6 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:16"
    participant n21187da4e212542c9297487f7c43385e as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:9"
    participant n22f6b38386a656ed84f433d7db9f8cb7 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:2"
    participant n402d6aab908a5ede9080f8e419a1b868 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:17"
    participant n5b1a9fbb4ba55ea9b06742f5f53c6d34 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:4"
    participant n5bb5b8810d295ea48d9f695e99737a99 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:12"
    participant n6db18edb07d95f87b6b2b508d6f2e580 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:7"
    participant n6e352455842e5531ad3bac33a9544c38 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:14"
    participant n72bf6c0a8dae54f28dbf9742a66e6cb9 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:21"
    participant n8769fc8666c05b8dab059d7811806126 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:6"
    participant n8e4bbe8142a85d8db2970a2ce9e8c92a as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:8"
    participant n9254da9738905e19a023afc2f0977a2a as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:11"
    participant n92674a5b742c513e9b293d06572a938a as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:10"
    participant n9ef977f5eabd50dc9d24bd95b2191715 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:13"
    participant n9f83b50978e852d1b03d40ef7e853b67 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:18"
    participant na48c1503bd365c258f4e49bf861ed5c4 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:0"
    participant nbe0fa5700e095ff4ab1dd81535a10193 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:22"
    participant nbf2148e78c6c565da2240d177c624b31 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:1"
    participant nbf6ea0e21624595d868a2e052425406a as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:5"
    participant nc525a31cdc1e52fe84f36868b10f89b2 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:15"
    participant nc8f85b8928d05a7eafd4e7d2540123b5 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:20"
    participant ne10d0a3c9869537ea2d1f669bc265786 as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:3"
    participant ne145f88a9940557d9926062c5944dc0b as "migration/i4.1/oracle/201605101800_System_Ticket_1006008.sql#46:23"
    na48c1503bd365c258f4e49bf861ed5c4->>n22f6b38386a656ed84f433d7db9f8cb7: Join
    n5b1a9fbb4ba55ea9b06742f5f53c6d34->>n8769fc8666c05b8dab059d7811806126: Join
    nbf6ea0e21624595d868a2e052425406a->>n8769fc8666c05b8dab059d7811806126: Join
    n9ef977f5eabd50dc9d24bd95b2191715->>n6e352455842e5531ad3bac33a9544c38: Calculate
    nc525a31cdc1e52fe84f36868b10f89b2->>n1a4cafe0a31d5aef85f1ca13de8661c6: Calculate
    nbe0fa5700e095ff4ab1dd81535a10193->>ne145f88a9940557d9926062c5944dc0b: Calculate
    ne10d0a3c9869537ea2d1f669bc265786->>n5b1a9fbb4ba55ea9b06742f5f53c6d34: Join
    n402d6aab908a5ede9080f8e419a1b868->>n9f83b50978e852d1b03d40ef7e853b67: Calculate
    ne145f88a9940557d9926062c5944dc0b->>n0e739b74a6445d90a3d2517b86efd1f4: Sink
    n5bb5b8810d295ea48d9f695e99737a99->>n9ef977f5eabd50dc9d24bd95b2191715: Calculate
    n6e352455842e5531ad3bac33a9544c38->>nc525a31cdc1e52fe84f36868b10f89b2: Calculate
    n6db18edb07d95f87b6b2b508d6f2e580->>n8e4bbe8142a85d8db2970a2ce9e8c92a: Join
    n8e4bbe8142a85d8db2970a2ce9e8c92a->>n92674a5b742c513e9b293d06572a938a: Join
    n9f83b50978e852d1b03d40ef7e853b67->>n0f11061045d5541fbe2546a8e48f6a3f: Calculate
    n9254da9738905e19a023afc2f0977a2a->>n5bb5b8810d295ea48d9f695e99737a99: Calculate
    nbf2148e78c6c565da2240d177c624b31->>n22f6b38386a656ed84f433d7db9f8cb7: Join
    n8769fc8666c05b8dab059d7811806126->>n8e4bbe8142a85d8db2970a2ce9e8c92a: Join
    n92674a5b742c513e9b293d06572a938a->>n9254da9738905e19a023afc2f0977a2a: Filter
    n1a4cafe0a31d5aef85f1ca13de8661c6->>n402d6aab908a5ede9080f8e419a1b868: Calculate
    nc8f85b8928d05a7eafd4e7d2540123b5->>n72bf6c0a8dae54f28dbf9742a66e6cb9: Calculate
    n21187da4e212542c9297487f7c43385e->>n92674a5b742c513e9b293d06572a938a: Join
    n72bf6c0a8dae54f28dbf9742a66e6cb9->>nbe0fa5700e095ff4ab1dd81535a10193: Calculate
    n0f11061045d5541fbe2546a8e48f6a3f->>nc8f85b8928d05a7eafd4e7d2540123b5: Calculate
    n22f6b38386a656ed84f433d7db9f8cb7->>n5b1a9fbb4ba55ea9b06742f5f53c6d34: Join
```

## migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46

```mermaid
sequenceDiagram
    participant n05768a3581865b75a128ccb819ca147d as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:15"
    participant n168936d7e9e1520ba4ff249e478b1445 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:11"
    participant n171b5572eb7c51b58238af82b134830b as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:4"
    participant n20f7ce1f80135bf9b151f0cdeac34ec9 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:1"
    participant n214076bde59050b79a3abadfc32b3687 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:12"
    participant n25648f2c6ca05ef39289ae3eb170253b as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:22"
    participant n259b7bb2c92c5ceda690c9a2be135595 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:23"
    participant n3dac5dfeae2b5022957e52e809ac0cfc as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:13"
    participant n4343688a1c445b7489a5d85221eb8e00 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:10"
    participant n498e91774d565360bd8a255fa073d4ba as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:24"
    participant n5d2dffea038e581fb688e31a86687901 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:3"
    participant n6163192948cf5afea80477db5409d35d as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:20"
    participant n62c3e42fc8e25757ad6ca04c0b20b3e2 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:8"
    participant n73cc64951d17584fbc6020c7cc39b9d9 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:7"
    participant n7500b9d7a03e5ddeb4b461f2826eb928 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:17"
    participant n77d240cedb2453e880ccda80b24291da as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:16"
    participant n8a0b4d2324695f5d9affaaefb69f665b as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:2"
    participant n98dfa68d70fe5aa580f404705ea85ef3 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:21"
    participant nacaf4130dd5050a4b2c3f45a6bfde7d2 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:18"
    participant nb70fc449126b5354a47f65fb7931ce1e as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:9"
    participant nc4417edecbd25224b3470cb5e2edae90 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:5"
    participant nd1074e26c4a651db84341b7c240023cf as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:6"
    participant nda9c687562a25eb68fcc32033080d464 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:19"
    participant ne3ffb163bb765528bc60c2214151c75b as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:14"
    participant nf16169fff8cf54e2b6ec90a9bd587636 as "migration/i4.1/postgresql/201605101800_System_Ticket_1006008.sql#46:0"
    n5d2dffea038e581fb688e31a86687901->>n171b5572eb7c51b58238af82b134830b: Join
    n3dac5dfeae2b5022957e52e809ac0cfc->>ne3ffb163bb765528bc60c2214151c75b: Calculate
    n77d240cedb2453e880ccda80b24291da->>n7500b9d7a03e5ddeb4b461f2826eb928: Calculate
    n171b5572eb7c51b58238af82b134830b->>nd1074e26c4a651db84341b7c240023cf: Join
    nacaf4130dd5050a4b2c3f45a6bfde7d2->>nda9c687562a25eb68fcc32033080d464: Calculate
    n73cc64951d17584fbc6020c7cc39b9d9->>n62c3e42fc8e25757ad6ca04c0b20b3e2: Join
    n4343688a1c445b7489a5d85221eb8e00->>n168936d7e9e1520ba4ff249e478b1445: Filter
    n6163192948cf5afea80477db5409d35d->>n98dfa68d70fe5aa580f404705ea85ef3: Calculate
    n8a0b4d2324695f5d9affaaefb69f665b->>n171b5572eb7c51b58238af82b134830b: Join
    n259b7bb2c92c5ceda690c9a2be135595->>n498e91774d565360bd8a255fa073d4ba: Sink
    n05768a3581865b75a128ccb819ca147d->>n77d240cedb2453e880ccda80b24291da: Calculate
    n214076bde59050b79a3abadfc32b3687->>n3dac5dfeae2b5022957e52e809ac0cfc: Calculate
    nc4417edecbd25224b3470cb5e2edae90->>nd1074e26c4a651db84341b7c240023cf: Join
    nda9c687562a25eb68fcc32033080d464->>n6163192948cf5afea80477db5409d35d: Calculate
    ne3ffb163bb765528bc60c2214151c75b->>n05768a3581865b75a128ccb819ca147d: Calculate
    n168936d7e9e1520ba4ff249e478b1445->>n214076bde59050b79a3abadfc32b3687: Calculate
    n20f7ce1f80135bf9b151f0cdeac34ec9->>n8a0b4d2324695f5d9affaaefb69f665b: Join
    nf16169fff8cf54e2b6ec90a9bd587636->>n8a0b4d2324695f5d9affaaefb69f665b: Join
    n62c3e42fc8e25757ad6ca04c0b20b3e2->>n4343688a1c445b7489a5d85221eb8e00: Join
    nb70fc449126b5354a47f65fb7931ce1e->>n4343688a1c445b7489a5d85221eb8e00: Join
    n25648f2c6ca05ef39289ae3eb170253b->>n259b7bb2c92c5ceda690c9a2be135595: Calculate
    n7500b9d7a03e5ddeb4b461f2826eb928->>nacaf4130dd5050a4b2c3f45a6bfde7d2: Calculate
    n98dfa68d70fe5aa580f404705ea85ef3->>n25648f2c6ca05ef39289ae3eb170253b: Calculate
    nd1074e26c4a651db84341b7c240023cf->>n62c3e42fc8e25757ad6ca04c0b20b3e2: Join
```

## migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45

```mermaid
sequenceDiagram
    participant n0a1f90b8711354e39707c5cb5957241f as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:4"
    participant n2889d64c55615277ad13e8fe5300a93d as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:15"
    participant n2bdd94fc77df590782861c511172c967 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:3"
    participant n31ed29efb7955427a763df30061a1c7c as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:20"
    participant n3980cd9128f159fbb88d3980e06377ac as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:17"
    participant n4102ec9c7ac05fa6b42d60c1917f16e6 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:7"
    participant n4d6634f99c6d50a88f1a01ebeec40518 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:19"
    participant n5ecc0964b820591aa823c6db3afda4de as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:5"
    participant n701ddf31eaca57dfae8de8724d077b4d as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:9"
    participant n721f93aa22815a489c3abaea0fe2a66f as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:14"
    participant n77c7bd661d9c52ad963318275f350545 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:18"
    participant n7ae60e71cc45516caf0cf0d23ea53cd0 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:21"
    participant n7dab4b8e9c5750a396a87396bf8c0cf3 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:6"
    participant n891f419cf41958a0b6450e2ace0120ad as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:23"
    participant n8e371a5f7e395211862125efc4cc1a4b as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:11"
    participant n9337b80a05555e5aac7300077dcec7a4 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:10"
    participant n953bbd001ea05a56a8582c1384b83280 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:1"
    participant n962c40cb226252a4ae15e9b7d5fb2c66 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:8"
    participant na5bca9c2a8a958418e5826bf8aea5af7 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:22"
    participant nb9f3922b6c3751989496a8a0fb7fd764 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:12"
    participant nc79f396155d45b6abfb19ab271c6e589 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:0"
    participant ndf46efbc030a5e21a35b7bfe4ec551dd as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:16"
    participant ne8baa5c217be56f58266192df685379a as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:13"
    participant nff647997aa4e52eb81fc762d77b15b82 as "migration/i7.1z/oracle/202006031349_IDEMPIERE-3358.sql#45:2"
    ne8baa5c217be56f58266192df685379a->>n721f93aa22815a489c3abaea0fe2a66f: Calculate
    n2889d64c55615277ad13e8fe5300a93d->>ndf46efbc030a5e21a35b7bfe4ec551dd: Calculate
    n4102ec9c7ac05fa6b42d60c1917f16e6->>n962c40cb226252a4ae15e9b7d5fb2c66: Join
    n2bdd94fc77df590782861c511172c967->>n0a1f90b8711354e39707c5cb5957241f: Join
    n7ae60e71cc45516caf0cf0d23ea53cd0->>na5bca9c2a8a958418e5826bf8aea5af7: Calculate
    n9337b80a05555e5aac7300077dcec7a4->>n8e371a5f7e395211862125efc4cc1a4b: Calculate
    n77c7bd661d9c52ad963318275f350545->>n4d6634f99c6d50a88f1a01ebeec40518: Calculate
    n701ddf31eaca57dfae8de8724d077b4d->>n9337b80a05555e5aac7300077dcec7a4: Calculate
    na5bca9c2a8a958418e5826bf8aea5af7->>n891f419cf41958a0b6450e2ace0120ad: Sink
    n5ecc0964b820591aa823c6db3afda4de->>n7dab4b8e9c5750a396a87396bf8c0cf3: Join
    nc79f396155d45b6abfb19ab271c6e589->>nff647997aa4e52eb81fc762d77b15b82: Join
    n4d6634f99c6d50a88f1a01ebeec40518->>n31ed29efb7955427a763df30061a1c7c: Calculate
    n953bbd001ea05a56a8582c1384b83280->>nff647997aa4e52eb81fc762d77b15b82: Join
    nb9f3922b6c3751989496a8a0fb7fd764->>ne8baa5c217be56f58266192df685379a: Calculate
    n3980cd9128f159fbb88d3980e06377ac->>n77c7bd661d9c52ad963318275f350545: Calculate
    n31ed29efb7955427a763df30061a1c7c->>n7ae60e71cc45516caf0cf0d23ea53cd0: Calculate
    n8e371a5f7e395211862125efc4cc1a4b->>nb9f3922b6c3751989496a8a0fb7fd764: Calculate
    n962c40cb226252a4ae15e9b7d5fb2c66->>n701ddf31eaca57dfae8de8724d077b4d: Filter
    ndf46efbc030a5e21a35b7bfe4ec551dd->>n3980cd9128f159fbb88d3980e06377ac: Calculate
    n7dab4b8e9c5750a396a87396bf8c0cf3->>n962c40cb226252a4ae15e9b7d5fb2c66: Join
    n0a1f90b8711354e39707c5cb5957241f->>n7dab4b8e9c5750a396a87396bf8c0cf3: Join
    nff647997aa4e52eb81fc762d77b15b82->>n0a1f90b8711354e39707c5cb5957241f: Join
    n721f93aa22815a489c3abaea0fe2a66f->>n2889d64c55615277ad13e8fe5300a93d: Calculate
```

## migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45

```mermaid
sequenceDiagram
    participant n193e98e73600524cb9586a48fd618437 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:8"
    participant n1dc55885dab45ea8abea6202ec53a88d as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:2"
    participant n1f201f1768025d89aefcddcd7a94b66f as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:10"
    participant n298502b65790536cbfd019d059545f44 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:22"
    participant n2d09ec2be9d850efac269446255b7c7c as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:9"
    participant n53688c9b68ca567b85d17b8ae4678174 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:3"
    participant n55498fe67285558a83e35508d2872e4b as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:23"
    participant n64abed4f71ef58e58babe3c39b833db2 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:13"
    participant n678113e26f6157e2be0317ce1e4a6fb9 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:11"
    participant n76b5bfdc97255a458f6d557d6a86800e as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:14"
    participant n7dfcc3b8695050148ab70505393ba4e7 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:5"
    participant n7eb49cc3ed56590983a73c870d73e71a as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:21"
    participant n7f3f9a3e23735fe8b786c2d823ab1f1c as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:6"
    participant n92ea4bd130aa5a8181909cdbba416461 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:18"
    participant na054a0db6df05914a7c3767411718d6c as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:4"
    participant na454f1b03fe757e2b576da561d0b9760 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:19"
    participant na57812fe7f4a5819a38b07b09ee7b458 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:20"
    participant nacc59794927a5b52b8eccf91856d244f as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:15"
    participant naddf77dd43e654b2b1e41ea3962ee825 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:7"
    participant nc06411b279305cdebb6366e8db2232da as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:1"
    participant nd8086744c05b5bc5995abce92df35f78 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:17"
    participant neb7490b32941524eaad365ecdd23fad2 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:0"
    participant ned7178a29f8e56eba999ad030dce0ae4 as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:12"
    participant nf758da89bc2456b5a74af425dfb64dcc as "migration/i7.1z/postgresql/202006031349_IDEMPIERE-3358.sql#45:16"
    n64abed4f71ef58e58babe3c39b833db2->>n76b5bfdc97255a458f6d557d6a86800e: Calculate
    n7dfcc3b8695050148ab70505393ba4e7->>n7f3f9a3e23735fe8b786c2d823ab1f1c: Join
    na57812fe7f4a5819a38b07b09ee7b458->>n7eb49cc3ed56590983a73c870d73e71a: Calculate
    nacc59794927a5b52b8eccf91856d244f->>nf758da89bc2456b5a74af425dfb64dcc: Calculate
    n7f3f9a3e23735fe8b786c2d823ab1f1c->>n193e98e73600524cb9586a48fd618437: Join
    nf758da89bc2456b5a74af425dfb64dcc->>nd8086744c05b5bc5995abce92df35f78: Calculate
    nc06411b279305cdebb6366e8db2232da->>n1dc55885dab45ea8abea6202ec53a88d: Join
    n2d09ec2be9d850efac269446255b7c7c->>n1f201f1768025d89aefcddcd7a94b66f: Calculate
    n1dc55885dab45ea8abea6202ec53a88d->>na054a0db6df05914a7c3767411718d6c: Join
    nd8086744c05b5bc5995abce92df35f78->>n92ea4bd130aa5a8181909cdbba416461: Calculate
    n53688c9b68ca567b85d17b8ae4678174->>na054a0db6df05914a7c3767411718d6c: Join
    na454f1b03fe757e2b576da561d0b9760->>na57812fe7f4a5819a38b07b09ee7b458: Calculate
    n193e98e73600524cb9586a48fd618437->>n2d09ec2be9d850efac269446255b7c7c: Filter
    n92ea4bd130aa5a8181909cdbba416461->>na454f1b03fe757e2b576da561d0b9760: Calculate
    na054a0db6df05914a7c3767411718d6c->>n7f3f9a3e23735fe8b786c2d823ab1f1c: Join
    n7eb49cc3ed56590983a73c870d73e71a->>n298502b65790536cbfd019d059545f44: Calculate
    naddf77dd43e654b2b1e41ea3962ee825->>n193e98e73600524cb9586a48fd618437: Join
    n678113e26f6157e2be0317ce1e4a6fb9->>ned7178a29f8e56eba999ad030dce0ae4: Calculate
    ned7178a29f8e56eba999ad030dce0ae4->>n64abed4f71ef58e58babe3c39b833db2: Calculate
    n76b5bfdc97255a458f6d557d6a86800e->>nacc59794927a5b52b8eccf91856d244f: Calculate
    n1f201f1768025d89aefcddcd7a94b66f->>n678113e26f6157e2be0317ce1e4a6fb9: Calculate
    neb7490b32941524eaad365ecdd23fad2->>n1dc55885dab45ea8abea6202ec53a88d: Join
    n298502b65790536cbfd019d059545f44->>n55498fe67285558a83e35508d2872e4b: Sink
```

## migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148

```mermaid
sequenceDiagram
    participant n095d93fef62c56f887b9a1a9d8a2177b as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:11"
    participant n09fc55f216b25333bced6d952ae7bac1 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:20"
    participant n10cd28620e1c545b9d5490c5c2f4f117 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:19"
    participant n1c52e83176de5be0b8755d459123e3c7 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:3"
    participant n1e85e5f009e250d1bab7506865acf1f3 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:23"
    participant n24c182c19fd25f21a880eb6ed7a774df as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:22"
    participant n29ffedde0d715d33966ddfb1a959efb4 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:6"
    participant n32c25e59e6295c11a3000c7b35155f08 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:7"
    participant n357de80e5a7a5b34a00545c410988270 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:17"
    participant n434943b591eb5889b2302612ba8e691f as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:13"
    participant n475a067e3f3c5e6b8c2302dc04f98121 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:2"
    participant n501a2ca209105f0895340c3b87fd08c8 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:8"
    participant n718d16e101b25571ad031bfcbdb15289 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:4"
    participant n76a66319fcbb543ea73eb33ccf583a0c as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:9"
    participant n7a16cc445bc553d0b8e389a1becc9c7f as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:10"
    participant n8472efe79f4d5d86a561968d1b5673a0 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:21"
    participant na18585781c7a5cf692ca4f1cf3f0ca63 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:14"
    participant na74de2e214a05eaf8a25db653662f203 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:5"
    participant nbe0f52d043345936859b3c08b8af64f5 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:18"
    participant nd1fa98d4738a5921b465a7ca1d7bca68 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:1"
    participant ne6434831b80d575e9868ff87bc346033 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:0"
    participant neee1960dbbeb5f6e8ade48c6d15299fe as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:15"
    participant nf3efe596b5265816a854a14de634958e as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:12"
    participant nff6517fa92df54ca8f47f7e0cfeda0e8 as "migration/i8.2z/oracle/202111282319_IDEMPIERE-5059.sql#148:16"
    n501a2ca209105f0895340c3b87fd08c8->>n7a16cc445bc553d0b8e389a1becc9c7f: Join
    n718d16e101b25571ad031bfcbdb15289->>n29ffedde0d715d33966ddfb1a959efb4: Join
    n10cd28620e1c545b9d5490c5c2f4f117->>n09fc55f216b25333bced6d952ae7bac1: Join
    nf3efe596b5265816a854a14de634958e->>na18585781c7a5cf692ca4f1cf3f0ca63: Join
    n24c182c19fd25f21a880eb6ed7a774df->>n1e85e5f009e250d1bab7506865acf1f3: Sink
    na74de2e214a05eaf8a25db653662f203->>n29ffedde0d715d33966ddfb1a959efb4: Join
    neee1960dbbeb5f6e8ade48c6d15299fe->>nff6517fa92df54ca8f47f7e0cfeda0e8: Join
    n29ffedde0d715d33966ddfb1a959efb4->>n501a2ca209105f0895340c3b87fd08c8: Join
    n434943b591eb5889b2302612ba8e691f->>na18585781c7a5cf692ca4f1cf3f0ca63: Join
    n475a067e3f3c5e6b8c2302dc04f98121->>n718d16e101b25571ad031bfcbdb15289: Join
    n095d93fef62c56f887b9a1a9d8a2177b->>nf3efe596b5265816a854a14de634958e: Join
    n8472efe79f4d5d86a561968d1b5673a0->>n24c182c19fd25f21a880eb6ed7a774df: Calculate
    nff6517fa92df54ca8f47f7e0cfeda0e8->>nbe0f52d043345936859b3c08b8af64f5: Join
    n7a16cc445bc553d0b8e389a1becc9c7f->>nf3efe596b5265816a854a14de634958e: Join
    n76a66319fcbb543ea73eb33ccf583a0c->>n7a16cc445bc553d0b8e389a1becc9c7f: Join
    n09fc55f216b25333bced6d952ae7bac1->>n8472efe79f4d5d86a561968d1b5673a0: Calculate
    na18585781c7a5cf692ca4f1cf3f0ca63->>nff6517fa92df54ca8f47f7e0cfeda0e8: Join
    n32c25e59e6295c11a3000c7b35155f08->>n501a2ca209105f0895340c3b87fd08c8: Join
    n1c52e83176de5be0b8755d459123e3c7->>n718d16e101b25571ad031bfcbdb15289: Join
    ne6434831b80d575e9868ff87bc346033->>n475a067e3f3c5e6b8c2302dc04f98121: Join
    n357de80e5a7a5b34a00545c410988270->>nbe0f52d043345936859b3c08b8af64f5: Join
    nbe0f52d043345936859b3c08b8af64f5->>n09fc55f216b25333bced6d952ae7bac1: Join
    nd1fa98d4738a5921b465a7ca1d7bca68->>n475a067e3f3c5e6b8c2302dc04f98121: Join
```

## migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148

```mermaid
sequenceDiagram
    participant n0053137d345151e3b89407e28cf00664 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:23"
    participant n02872c6676195fb4a508dfd6d827973c as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:18"
    participant n0810771c61a55385a388ab4d8090a4d8 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:17"
    participant n14798f3a9cba5d8d9e6cee285e301ced as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:15"
    participant n1a5d8981867f580c809e3e4246ef3385 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:22"
    participant n290388615d9150048fed12c17a30f336 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:12"
    participant n2ce701ed6e65568d97197ffd02ac17a9 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:13"
    participant n36cda95876cf53d3998d0afd4f3602db as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:19"
    participant n40d1a11bbf9e595b8be15a03f9f3f980 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:5"
    participant n4dc2d01df486573c976bf3cf86372ad8 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:16"
    participant n4e603fa60edd5a7cbee6c8cc59570147 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:3"
    participant n51eb501221c75dc48862ab30f9dbea05 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:9"
    participant n7665af0bc514556785f3fbb4718bb437 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:8"
    participant n885498c2485d5dd4a05865497ad2efa6 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:11"
    participant n96f9e861cad259aba6e5d1984a9a83cc as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:7"
    participant n99a1ddd16b8c5237a7f724660453d944 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:6"
    participant nb87253eae5a752f599f94103da37e1f2 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:2"
    participant nbdd717aa3eee52829997ca282113ecf6 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:10"
    participant nd28d13bc4de450a6bce2ad82c7285f67 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:0"
    participant nd4c83a52347851eea7908f8d2d283929 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:20"
    participant nda1285cc89e35706875e3e350b7dec2e as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:4"
    participant nde4a6c7343c65bbd8b42a7d3e15982c2 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:1"
    participant nee2453f50df95ec597b0434f090fa0d9 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:14"
    participant nfd627ce65f4f5c1dafa78e2bda748f67 as "migration/i8.2z/postgresql/202111282319_IDEMPIERE-5059.sql#148:21"
    n14798f3a9cba5d8d9e6cee285e301ced->>n4dc2d01df486573c976bf3cf86372ad8: Join
    nd4c83a52347851eea7908f8d2d283929->>nfd627ce65f4f5c1dafa78e2bda748f67: Calculate
    n885498c2485d5dd4a05865497ad2efa6->>n290388615d9150048fed12c17a30f336: Join
    n40d1a11bbf9e595b8be15a03f9f3f980->>n99a1ddd16b8c5237a7f724660453d944: Join
    nde4a6c7343c65bbd8b42a7d3e15982c2->>nb87253eae5a752f599f94103da37e1f2: Join
    nb87253eae5a752f599f94103da37e1f2->>nda1285cc89e35706875e3e350b7dec2e: Join
    n96f9e861cad259aba6e5d1984a9a83cc->>n7665af0bc514556785f3fbb4718bb437: Join
    nd28d13bc4de450a6bce2ad82c7285f67->>nb87253eae5a752f599f94103da37e1f2: Join
    n36cda95876cf53d3998d0afd4f3602db->>nd4c83a52347851eea7908f8d2d283929: Join
    n4dc2d01df486573c976bf3cf86372ad8->>n02872c6676195fb4a508dfd6d827973c: Join
    n99a1ddd16b8c5237a7f724660453d944->>n7665af0bc514556785f3fbb4718bb437: Join
    nda1285cc89e35706875e3e350b7dec2e->>n99a1ddd16b8c5237a7f724660453d944: Join
    nbdd717aa3eee52829997ca282113ecf6->>n290388615d9150048fed12c17a30f336: Join
    n4e603fa60edd5a7cbee6c8cc59570147->>nda1285cc89e35706875e3e350b7dec2e: Join
    n1a5d8981867f580c809e3e4246ef3385->>n0053137d345151e3b89407e28cf00664: Sink
    n51eb501221c75dc48862ab30f9dbea05->>nbdd717aa3eee52829997ca282113ecf6: Join
    n0810771c61a55385a388ab4d8090a4d8->>n02872c6676195fb4a508dfd6d827973c: Join
    n290388615d9150048fed12c17a30f336->>nee2453f50df95ec597b0434f090fa0d9: Join
    n7665af0bc514556785f3fbb4718bb437->>nbdd717aa3eee52829997ca282113ecf6: Join
    nfd627ce65f4f5c1dafa78e2bda748f67->>n1a5d8981867f580c809e3e4246ef3385: Calculate
    nee2453f50df95ec597b0434f090fa0d9->>n4dc2d01df486573c976bf3cf86372ad8: Join
    n2ce701ed6e65568d97197ffd02ac17a9->>nee2453f50df95ec597b0434f090fa0d9: Join
    n02872c6676195fb4a508dfd6d827973c->>nd4c83a52347851eea7908f8d2d283929: Join
```

## migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0

```mermaid
sequenceDiagram
    participant n0e68f8414741599c98ea5ab9ffd7ef44 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:18"
    participant n203dfb8ee446540f9e8ad8bf4c29c7d7 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:6"
    participant n20f1867f12c854c49cf16a84deb548d7 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:17"
    participant n2d5c2b97e8f95c8fa434afdf25fd54c3 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:20"
    participant n30bcaad955a45be48560751aebb3f2a3 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:21"
    participant n5b8adc9ff9125a5caca00f9d74805ad7 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:1"
    participant n68cbc62d1ac65f9cb3ac0d6a4dc24329 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:14"
    participant n6dae08e35ae558ab92e9f271507c7e8d as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:22"
    participant n6f246788a5165c82a3c9d8fb81a90b2d as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:15"
    participant n6f5e3e0ba4685f829f348ee05ee8232b as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:11"
    participant n717c8559ec175118a5302cf80e75f12c as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:0"
    participant n7534187bf5cd55629a2479b88493f793 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:19"
    participant n8a29b0065cd15dd8904eac0431b97bd8 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:10"
    participant n994dc98e22b15b8d920b079c1befae07 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:5"
    participant nb59aa81deefb5753bf6f3dcbe597c544 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:7"
    participant nbf024ec09a1054bd93427582505c86f5 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:2"
    participant ncb50f6843dbf58599048b8f2cef60e09 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:13"
    participant nd2fbb8ad3015589fbb71f77cc61177b2 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:8"
    participant nd52ce73b96905aed95c4987a1b1c8f54 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:9"
    participant ne146a8e80c315752a645591cde1f5ce9 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:4"
    participant nefac0b9212e25bc0bc704720712bb727 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:12"
    participant nf302bb80ba965fb38101ec0b53b980db as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:3"
    participant nf85766de48925911876e4832cea52132 as "migration/processes_post_migration/postgresql/01_add_missing_translations.sql#0:16"
    nefac0b9212e25bc0bc704720712bb727->>ncb50f6843dbf58599048b8f2cef60e09: Filter
```

## Call Sequences

_Rendered from real `Calls` edges (function/method call graph, RFC 0041) — grouped by the caller's containing module. A genuine code call sequence, distinct from the data-flow sequences above._

### (file unknown)

```mermaid
sequenceDiagram
    participant ndcac90ad7c4854098707c8b9fb7b4ddf as "adempiere.generate_uuid"
    participant n04373765e961552d9d450262992a8808 as "adempiere.uuid_generate_v4"
    ndcac90ad7c4854098707c8b9fb7b4ddf->>n04373765e961552d9d450262992a8808: calls
```

### db/oracle/procedures/AD_Syncronize.sql

```mermaid
sequenceDiagram
    participant nb8cd711b26065c729b600193dc5de3a4 as "AD_Synchronize"
    participant ndd37587c5334555cbc099c83a070ddf3 as "AD_Sequence_Next"
    nb8cd711b26065c729b600193dc5de3a4->>ndd37587c5334555cbc099c83a070ddf3: calls
```

### migration-historic/360lts-i1.0a/postgresql/840_IDEMPIERE-274.sql

```mermaid
sequenceDiagram
    participant n74f7b3482daa5466b0005d1c3b8c52dc as "generate_uuid"
    participant n04373765e961552d9d450262992a8808 as "adempiere.uuid_generate_v4"
    n74f7b3482daa5466b0005d1c3b8c52dc->>n04373765e961552d9d450262992a8808: calls
```

### migration-historic/360lts-i1.0a/postgresql/874_IDEMPIERE-384.sql

```mermaid
sequenceDiagram
    participant nb87e894ea4a952aab4fb10c4031c697b as "generate_uuid"
    participant n04373765e961552d9d450262992a8808 as "adempiere.uuid_generate_v4"
    nb87e894ea4a952aab4fb10c4031c697b->>n04373765e961552d9d450262992a8808: calls
```

