import MyLaw.Data.Act388_0
import MyLaw.Data.Act388_1
import MyLaw.Data.Act388_2
import MyLaw.Data.Act574_0
import MyLaw.Data.Const_0
import MyLaw.Data.Const_1
import MyLaw.Data.Const_3
import MyLaw.Data.Const_4
import MyLaw.Data.Const_5

namespace MyLaw.Refs.Act388
open MyLaw.Data
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096

def refs_Act388_act388_0 : List Ref := [
  ⟨"act388-r9e54b5a92c534460", "act388/s1", "507ad839e08f66546cc0a95472db7160248fd4e45fdc83dfcb2bcddbb2877930", 11, some "act388", some "act388"⟩,
  ⟨"act388-r5f2c0b23c8080b2f", "act388/s1", "539eb1fb5e642dc13311a91fb86d4502cc817cb276fe99b683d571526a0af93b", 11, some "act388", some "act388"⟩,
  ⟨"act388-r5048a038791b3e77", "act388/s2/1/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 11, some "act388", some "act388"⟩,
  ⟨"act388-r95cd04b9d3046e3e", "act388/s2/1/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 12, some "act388", some "act388"⟩,
  ⟨"act388-r51072ae126ccbbbd", "act388/s2/1/c", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 12, some "act388", some "act388"⟩,
  ⟨"act388-r3e58eb615349edae", "act388/s2/1/c", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 12, some "act388", some "act388"⟩,
  ⟨"act388-rf74d0ae02b1f14f2", "act388/s2/1/d", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 12, some "act388", some "act388"⟩,
  ⟨"act388-r9d6ae757da4be81f", "act388/s23/1a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 29, some "act388", some "act388"⟩,
  ⟨"act388-race214a7afa83f64", "act388/s25", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 29, some "act388", some "act388"⟩
]
theorem refs_Act388_act388_0_checked : allLive Act388_act388 refs_Act388_act388_0 = true := by decide

def refs_Act388_s2_0 : List Ref := [
  ⟨"act388-r827d304fe39392dd", "act388/s2/1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 11, some "act388/s2", some "act388/s2"⟩,
  ⟨"act388-r38f6b96fe221845e", "act388/s2/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 12, some "act388/s2/1", some "act388/s2"⟩,
  ⟨"act388-r7b400235dbdb4c01", "act388/s19/3", "37e8c43f296197192440564c9e420a5efa0204e9d66e48ea9e995013a47faaab", 27, some "act388/s2/1", some "act388/s2"⟩,
  ⟨"act388-r03581f50f461d769", "act388/s19/3", "37e8c43f296197192440564c9e420a5efa0204e9d66e48ea9e995013a47faaab", 27, some "act388/s2/2", some "act388/s2"⟩
]
theorem refs_Act388_s2_0_checked : allLive Act388_s2 refs_Act388_s2_0 = true := by decide

def refs_Act388_parti_0 : List Ref := [
  ⟨"act388-r702ea2c5ed2212a4", "act388/s2/1", "53b6015ccf532d44d379b643f2fe6437ac398f4ba31b048f8de786e39e55aef8", 11, some "act388/parti", some "act388/parti"⟩,
  ⟨"act388-rdb957f490f7b4ca5", "act388/s2/2", "495768bd3d6957619d4fbe2457811a0483df9e815938bdd9fb195935ece1b264", 12, some "act388/parti", some "act388/parti"⟩,
  ⟨"act388-r9cac442b7b40030b", "act388/s2/3", "495768bd3d6957619d4fbe2457811a0483df9e815938bdd9fb195935ece1b264", 12, some "act388/parti", some "act388/parti"⟩,
  ⟨"act388-rbee12515d9199123", "act388/s19/3/a", "53b6015ccf532d44d379b643f2fe6437ac398f4ba31b048f8de786e39e55aef8", 27, some "act388/parti", some "act388/parti"⟩,
  ⟨"act388-re180cc25e7c1f5e0", "act388/s19/3/b", "53b6015ccf532d44d379b643f2fe6437ac398f4ba31b048f8de786e39e55aef8", 28, some "act388/parti", some "act388/parti"⟩,
  ⟨"act388-r87190f3bfc4974f2", "act388/s52/4", "ee60f740f624497c33b2e963ca41ba5e049dde8672e71e34215accbafec525b1", 40, some "act388/parti/divisionthree", some "act388/parti"⟩,
  ⟨"act388-r639e692741e48242", "act388/s64", "6847db3071fabf0b5652d89cbc2a0e41e65d8cadffe8b9c399e1655bebfe70b3", 44, some "act388/parti", some "act388/parti"⟩,
  ⟨"act388-r72b6dbd7628a3fd3", "act388/s131/1", "6847db3071fabf0b5652d89cbc2a0e41e65d8cadffe8b9c399e1655bebfe70b3", 83, some "act388/parti", some "act388/parti"⟩,
  ⟨"act388-r16880cfba2bd5c60", "act388/s131/2", "6847db3071fabf0b5652d89cbc2a0e41e65d8cadffe8b9c399e1655bebfe70b3", 83, some "act388/parti", some "act388/parti"⟩,
  ⟨"act388-rbf523b42a907bced", "act388/schedule2/item1", "6847db3071fabf0b5652d89cbc2a0e41e65d8cadffe8b9c399e1655bebfe70b3", 85, some "act388/parti", some "act388/parti"⟩
]
theorem refs_Act388_parti_0_checked : allLive Act388_parti refs_Act388_parti_0 = true := by decide

def refs_Const_art43_0 : List Ref := [
  ⟨"act388-rf03ab189c30a7cca", "act388/s3/def-cabinet", "e2f972cc76ae9948f6507f6914eeaadfaae96a56f6b1bdaac6850aafe096d28d", 13, some "const/art43", some "const/art43"⟩,
  ⟨"act388-rb855403e4552b7cd", "act388/s66/def-cabinet", "cf09f5b7e2417239023075d8a609cd4f9a446dafa0456eca8ec3a12311455573", 46, some "const/art43", some "const/art43"⟩,
  ⟨"act388-rd21795971c090f29", "act388/s66/def-minister", "cf09f5b7e2417239023075d8a609cd4f9a446dafa0456eca8ec3a12311455573", 52, some "const/art43", some "const/art43"⟩,
  ⟨"act388-r8c798d6734f4769a", "act388/s66/def-prime-minister", "cf09f5b7e2417239023075d8a609cd4f9a446dafa0456eca8ec3a12311455573", 54, some "const/art43", some "const/art43"⟩
]
theorem refs_Const_art43_0_checked : allLive Const_art43 refs_Const_art43_0 = true := by decide

def refs_Const_art160_0 : List Ref := [
  ⟨"act388-r06d6df69aa96ff95", "act388/s3/def-common-law", "70115ecee384d2caf1a5e1d6d8480830ea67dd2a6d4852335ed75680871bfc0a", 13, some "const/art160/2", some "const/art160"⟩,
  ⟨"act388-r5a4e3520ded9352c", "act388/s3/def-law", "70115ecee384d2caf1a5e1d6d8480830ea67dd2a6d4852335ed75680871bfc0a", 17, some "const/art160/2", some "const/art160"⟩,
  ⟨"act388-rf75a9ba9cbf37fa0", "act388/s3/def-legislature", "70115ecee384d2caf1a5e1d6d8480830ea67dd2a6d4852335ed75680871bfc0a", 17, some "const/art160/2", some "const/art160"⟩,
  ⟨"act388-r38e11899fbed6bde", "act388/s3/def-malay", "70115ecee384d2caf1a5e1d6d8480830ea67dd2a6d4852335ed75680871bfc0a", 17, some "const/art160/2", some "const/art160"⟩
]
theorem refs_Const_art160_0_checked : allLive Const_art160 refs_Const_art160_0 = true := by decide

def refs_Const_art38_0 : List Ref := [
  ⟨"act388-r2592fd076a5fe344", "act388/s3/def-conference-of-rulers", "13a2c36772d4411a3fad910f5fd37f1afebb0abdfa33cab81b72c7adaa3f9c87", 14, some "const/art38", some "const/art38"⟩,
  ⟨"act388-rca80112904cb5b16", "act388/s66/def-conference-of-rulers", "753e0367c915892a8c7f34da12c04d2ace9fd44663a9bbcb165c6446bd56d1ca", 47, some "const/art38", some "const/art38"⟩
]
theorem refs_Const_art38_0_checked : allLive Const_art38 refs_Const_art38_0 = true := by decide

def refs_Const_const_0 : List Ref := [
  ⟨"act388-r96ce8d449824535c", "act388/s3/def-consolidated-fund", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 14, some "const", some "const"⟩,
  ⟨"act388-rec019c5377cc992e", "act388/s3/def-constitution", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 14, some "const", some "const"⟩,
  ⟨"act388-r8d57cb3ecb04f681", "act388/s3/def-executive-council", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 14, some "const", some "const"⟩,
  ⟨"act388-rd96a8e5bee0fdf6a", "act388/s3/def-federal-constitution", "dfa6e011a0dbaf75d50d8502515b5e12f6799b22d8925c235a1d1335e430aabe", 15, some "const", some "const"⟩,
  ⟨"act388-rbf59ca99f05ae3a4", "act388/s3/def-federal-constitution", "c99b997d617d2d0290a67e7544e2e3288bcbaba6c642a26aaa9e93b702a64288", 15, some "const", some "const"⟩,
  ⟨"act388-rfd2acea620b47ec8", "act388/s3/def-forfeited", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 15, some "const", some "const"⟩,
  ⟨"act388-rcfec112888ce1e58", "act388/s3/def-rules-committee", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 19, some "const", some "const"⟩,
  ⟨"act388-r513cef8fa92c9bed", "act388/s3/def-written-law/a", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 22, some "const", some "const"⟩,
  ⟨"act388-r52473e1a6a25c267", "act388/s5", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 23, some "const", some "const"⟩,
  ⟨"act388-rd67d4c09ad0fe10a", "act388/s8/1", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 23, some "const", some "const"⟩,
  ⟨"act388-rc27e1a6bbfef0e54", "act388/s66/def-appropriate-service-commission", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 46, some "const", some "const"⟩,
  ⟨"act388-r7d6e93cf5f501521", "act388/s66/def-commonwealth-country", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 47, some "const", some "const"⟩,
  ⟨"act388-rd1d4b041f9e7e8ac", "act388/s66/def-constitution", "dfa6e011a0dbaf75d50d8502515b5e12f6799b22d8925c235a1d1335e430aabe", 47, some "const", some "const"⟩,
  ⟨"act388-r84e281eb656ecb7a", "act388/s66/def-constitution", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 47, some "const", some "const"⟩,
  ⟨"act388-r79e60b0ab5f92ab5", "act388/s66/def-federal-ordinance/b", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 49, some "const", some "const"⟩,
  ⟨"act388-rba0f581ca5c98292", "act388/s66/def-written-law", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 59, some "const", some "const"⟩,
  ⟨"act388-red8807ba09fd7e97", "act388/s66/def-yang-di-pertuan-agong", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 59, some "const", some "const"⟩
]
theorem refs_Const_const_0_checked : allLive Const_const refs_Const_const_0 = true := by decide

def refs_Const_art132_0 : List Ref := [
  ⟨"act388-rc7e9b9e6d3334fee", "act388/s3/def-federal-public-office", "4c98e3d6719686dd313d431020a1fa35e562991770573015ee1f55c8a3f4f01a", 15, some "const/art132/1/c", some "const/art132"⟩,
  ⟨"act388-r0b53ccd4a12a9bc7", "act388/s3/def-public-services", "cdba97e93b2ed986da0059a96cf7a173f0180e497ac22c4992d9a3f5dcf74ec0", 19, some "const/art132/1", some "const/art132"⟩
]
theorem refs_Const_art132_0_checked : allLive Const_art132 refs_Const_art132_0 = true := by decide

def refs_Act388_s18_0 : List Ref := [
  ⟨"act388-rc1495d8b72252b37", "act388/s3/def-gazette", "955c76bf50765db10cf1c5ea3a971745b9a9936649681f2263db8dac7f785def", 15, some "act388/s18/3", some "act388/s18"⟩,
  ⟨"act388-r4aa8566de84a21ca", "act388/s18/1/e", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 27, some "act388/s18/1", some "act388/s18"⟩,
  ⟨"act388-r3459097444b739fe", "act388/s19/1", "bfe92c5e96adcd593644c1c8b9809e07fafdda5a2e97f5052dcd997c5f6c858e", 27, some "act388/s18", some "act388/s18"⟩,
  ⟨"act388-rbb8f074a319b8db3", "act388/schedule2/item8", "11e26be05617b67c652aabbe9a6cd4570c1202591d0736f25adfaf8eb8fdcabb", 86, some "act388/s18", some "act388/s18"⟩
]
theorem refs_Act388_s18_0_checked : allLive Act388_s18 refs_Act388_s18_0 = true := by decide

def refs_Const_art44_0 : List Ref := [
  ⟨"act388-rd8bb8b28cdf52a89", "act388/s3/def-house-of-representatives", "e0033fcb88929bde45e39074fb87861fb7a47c77c6ea802dd57058cbf54ca0f9", 16, some "const/art44", some "const/art44"⟩,
  ⟨"act388-r41b51c7fb5a3bc39", "act388/s3/def-senate", "e0033fcb88929bde45e39074fb87861fb7a47c77c6ea802dd57058cbf54ca0f9", 20, some "const/art44", some "const/art44"⟩,
  ⟨"act388-r828c652e6fe2e26e", "act388/s66/def-house-of-representatives", "26ba83e87d387bd7233590d4b3fc62ca57f5aa2ce8095732a959eb528381a54e", 50, some "const/art44", some "const/art44"⟩,
  ⟨"act388-r032467828f887115", "act388/s66/def-senate", "26ba83e87d387bd7233590d4b3fc62ca57f5aa2ce8095732a959eb528381a54e", 56, some "const/art44", some "const/art44"⟩
]
theorem refs_Const_art44_0_checked : allLive Const_art44 refs_Const_art44_0 = true := by decide

def refs_Const_schedule5_0 : List Ref := [
  ⟨"act388-r46e890bd1ca62398", "act388/s3/def-keeper-of-the-rulers-seal", "8719857e86bba9ccc6aad1ea90058468bd1a58cb5ef9983d5d517e44a04ff6b1", 16, some "const/schedule5/item3", some "const/schedule5"⟩,
  ⟨"act388-reaca769d8277b294", "act388/s3/def-keeper-of-the-rulers-seal", "8719857e86bba9ccc6aad1ea90058468bd1a58cb5ef9983d5d517e44a04ff6b1", 16, some "const/schedule5/item4", some "const/schedule5"⟩,
  ⟨"act388-rd042843a78f79ef3", "act388/s66/def-keeper-of-the-rulers-seal", "2bcd4f9397a4239a657052fe6bef334f3403cf5be18bc7889a6d2ff4260b1344", 51, some "const/schedule5/item3", some "const/schedule5"⟩
]
theorem refs_Const_schedule5_0_checked : allLive Const_schedule5 refs_Const_schedule5_0 = true := by decide

def refs_Act388_s8_0 : List Ref := [
  ⟨"act388-r1678bcd766e0172a", "act388/s3/def-minister", "9b829b02f380200869e5525950fbe3ab048f90ab1ab7843a9ce6a4f0dd48b960", 17, some "act388/s8/2", some "act388/s8"⟩
]
theorem refs_Act388_s8_0_checked : allLive Act388_s8 refs_Act388_s8_0 = true := by decide

def refs_Const_art152_0 : List Ref := [
  ⟨"act388-r203c584deaa71c32", "act388/s3/def-national-language", "5bfdc44f34756ceacc5fed9bedd99c3655f5d39de6a93b7129fcf8662525a537", 18, some "const/art152", some "const/art152"⟩
]
theorem refs_Const_art152_0_checked : allLive Const_art152 refs_Const_art152_0 = true := by decide

def refs_Const_art56_0 : List Ref := [
  ⟨"act388-re8a12e176046f6cc", "act388/s3/def-president-of-the-senate", "468ca7b0978083737541e0f223e61a640421e5652411ee1e6319f378ac47f875", 18, some "const/art56/1", some "const/art56"⟩
]
theorem refs_Const_art56_0_checked : allLive Const_art56 refs_Const_art56_0 = true := by decide

def refs_Const_art42_0 : List Ref := [
  ⟨"act388-r4f5093f19d829a35", "act388/s3/def-state-pardons-board", "9cc02e829ed2f5ec7fb2e14b4eb769e614486e2685052566d0e815e13402704e", 21, some "const/art42/5", some "const/art42"⟩,
  ⟨"act388-rdf43df4a9eef2d00", "act388/s66/def-state-pardons-board", "9cce4e82f2ec91249837104ee4150f6d76dbb4dac6551e3e910904650badf958", 57, some "const/art42", some "const/art42"⟩
]
theorem refs_Const_art42_0_checked : allLive Const_art42 refs_Const_art42_0 = true := by decide

def refs_Act388_s6_0 : List Ref := [
  ⟨"act388-r99b86d9d2d398727", "act388/s6/2", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 23, some "act388/s6", some "act388/s6"⟩
]
theorem refs_Act388_s6_0_checked : allLive Act388_s6 refs_Act388_s6_0 = true := by decide

def refs_Act388_s50_0 : List Ref := [
  ⟨"act388-rb6307ebbfe2a342a", "act388/s7", "12bd006f0158bd8c1053da0b439df167471e4d5fbe0b05fdb29b77a5b0308608", 23, some "act388/s50", some "act388/s50"⟩
]
theorem refs_Act388_s50_0_checked : allLive Act388_s50 refs_Act388_s50_0 = true := by decide

def refs_Act388_s65_0 : List Ref := [
  ⟨"act388-rd577c4dfb79dd53d", "act388/s19/3", "37e8c43f296197192440564c9e420a5efa0204e9d66e48ea9e995013a47faaab", 27, some "act388/s65/2", some "act388/s65"⟩,
  ⟨"act388-r6cac6828734f34f8", "act388/s65/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 45, some "act388/s65/1", some "act388/s65"⟩,
  ⟨"act388-rbca4be2274c751dd", "act388/s129", "3f5c8692b407f6bdf31e0e5f41b1c86ba7ffc091838df8e799d2d4ee6f544d16", 82, some "act388/s65", some "act388/s65"⟩
]
theorem refs_Act388_s65_0_checked : allLive Act388_s65 refs_Act388_s65_0 = true := by decide

def refs_Act388_s19_0 : List Ref := [
  ⟨"act388-rba5ea3488b3e1471", "act388/s19/3", "ba8507b8ffa8415b36cdc05cf7c0b2c7cce9cfbfbc24da6ff74e913ed3296fb7", 27, some "act388/s19/1", some "act388/s19"⟩,
  ⟨"act388-r3f332e7cf80913e6", "act388/s19/3", "ba8507b8ffa8415b36cdc05cf7c0b2c7cce9cfbfbc24da6ff74e913ed3296fb7", 27, some "act388/s19/2", some "act388/s19"⟩
]
theorem refs_Act388_s19_0_checked : allLive Act388_s19 refs_Act388_s19_0 = true := by decide

def refs_Act388_s23_0 : List Ref := [
  ⟨"act388-rf9da7eeed01d0874", "act388/s23/1a", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 29, some "act388/s23/1", some "act388/s23"⟩,
  ⟨"act388-r287d6c97465c4379", "act388/s23/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 29, some "act388/s23", some "act388/s23"⟩,
  ⟨"act388-rdbc8573a4f2d2657", "act388/schedule2/item10", "24052255f61684c7514d0c6f57cf9b1dcf38c48ab37907e2cd67b3176f76f04a", 87, some "act388/s23", some "act388/s23"⟩
]
theorem refs_Act388_s23_0_checked : allLive Act388_s23 refs_Act388_s23_0 = true := by decide

def refs_Act388_s30_0 : List Ref := [
  ⟨"act388-r3a0b4ddeff65849a", "act388/s30/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 31, some "act388/s30/1", some "act388/s30"⟩,
  ⟨"act388-r2166d1469bcdaf0c", "act388/s32", "e79cc58d167f0a9fda7735013c049b5e3b2a6c53eddcff7a5bf9130a29229645", 32, some "act388/s30", some "act388/s30"⟩,
  ⟨"act388-ra9190d8b6cdca82b", "act388/s33", "52135ddd4a586454814c6b39f947973ea9dfcbdf10286d7aa05de44a2d6fdaf1", 32, some "act388/s30", some "act388/s30"⟩
]
theorem refs_Act388_s30_0_checked : allLive Act388_s30 refs_Act388_s30_0 = true := by decide

def refs_Act388_s31_0 : List Ref := [
  ⟨"act388-r5cde65a1f1c211f5", "act388/s31/proviso1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 32, some "act388/s31", some "act388/s31"⟩,
  ⟨"act388-r0ff29ffc06f940da", "act388/s32", "e79cc58d167f0a9fda7735013c049b5e3b2a6c53eddcff7a5bf9130a29229645", 32, some "act388/s31", some "act388/s31"⟩,
  ⟨"act388-r9ad45d4584d162a4", "act388/s33", "52135ddd4a586454814c6b39f947973ea9dfcbdf10286d7aa05de44a2d6fdaf1", 32, some "act388/s31", some "act388/s31"⟩
]
theorem refs_Act388_s31_0_checked : allLive Act388_s31 refs_Act388_s31_0 = true := by decide

def refs_Act388_s28_0 : List Ref := [
  ⟨"act388-rbda0d269a6bc950f", "act388/s32", "e79cc58d167f0a9fda7735013c049b5e3b2a6c53eddcff7a5bf9130a29229645", 32, some "act388/s28", some "act388/s28"⟩,
  ⟨"act388-r76e5d87e2c8944fd", "act388/s33", "52135ddd4a586454814c6b39f947973ea9dfcbdf10286d7aa05de44a2d6fdaf1", 32, some "act388/s28", some "act388/s28"⟩
]
theorem refs_Act388_s28_0_checked : allLive Act388_s28 refs_Act388_s28_0 = true := by decide

def refs_Act388_s29_0 : List Ref := [
  ⟨"act388-r6c85ff97a53605e8", "act388/s32", "e79cc58d167f0a9fda7735013c049b5e3b2a6c53eddcff7a5bf9130a29229645", 32, some "act388/s29", some "act388/s29"⟩,
  ⟨"act388-r2380a4ea46bd130e", "act388/s33", "52135ddd4a586454814c6b39f947973ea9dfcbdf10286d7aa05de44a2d6fdaf1", 32, some "act388/s29", some "act388/s29"⟩
]
theorem refs_Act388_s29_0_checked : allLive Act388_s29 refs_Act388_s29_0 = true := by decide

def refs_Act388_s32_0 : List Ref := [
  ⟨"act388-r9e272eb52028ec02", "act388/s33", "52135ddd4a586454814c6b39f947973ea9dfcbdf10286d7aa05de44a2d6fdaf1", 32, some "act388/s32", some "act388/s32"⟩
]
theorem refs_Act388_s32_0_checked : allLive Act388_s32 refs_Act388_s32_0 = true := by decide

def refs_Act388_s40_0 : List Ref := [
  ⟨"act388-rddfbeb4c5020afa0", "act388/s40/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 35, some "act388/s40/1", some "act388/s40"⟩
]
theorem refs_Act388_s40_0_checked : allLive Act388_s40 refs_Act388_s40_0 = true := by decide

def refs_Act388_s46_0 : List Ref := [
  ⟨"act388-r8f7755a6ac10c3dc", "act388/s46/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 38, some "act388/s46/1", some "act388/s46"⟩,
  ⟨"act388-ra51cf0b8868af3ea", "act388/schedule2/item12", "713fde8514e3816eeb12636278727f394aa9a8a780b50c2e62dad346fb63b400", 87, some "act388/s46", some "act388/s46"⟩
]
theorem refs_Act388_s46_0_checked : allLive Act388_s46 refs_Act388_s46_0 = true := by decide

def refs_Act388_s51_0 : List Ref := [
  ⟨"act388-r7c9ae4fe69d39520", "act388/s51/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 39, some "act388/s51/1", some "act388/s51"⟩,
  ⟨"act388-r395aa26f9de2a95c", "act388/schedule2/item13", "6d5f7c6689dc24765f759396e734d1426d188c5b9264ef14b86526149e66beb8", 87, some "act388/s51", some "act388/s51"⟩
]
theorem refs_Act388_s51_0_checked : allLive Act388_s51 refs_Act388_s51_0 = true := by decide

def refs_Act388_s52_0 : List Ref := [
  ⟨"act388-r0f7095a16bc78f35", "act388/s52/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 40, some "act388/s52", some "act388/s52"⟩
]
theorem refs_Act388_s52_0_checked : allLive Act388_s52 refs_Act388_s52_0 = true := by decide

def refs_Act388_s53_0 : List Ref := [
  ⟨"act388-rf440b589f8ecfa04", "act388/s53/proviso1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 40, some "act388/s53", some "act388/s53"⟩
]
theorem refs_Act388_s53_0_checked : allLive Act388_s53 refs_Act388_s53_0 = true := by decide

def refs_Act388_s54_0 : List Ref := [
  ⟨"act388-ra75af0c4c1d72b7f", "act388/s54/1/b", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 41, some "act388/s54/1", some "act388/s54"⟩
]
theorem refs_Act388_s54_0_checked : allLive Act388_s54 refs_Act388_s54_0 = true := by decide

def refs_Act388_s57_0 : List Ref := [
  ⟨"act388-rffcceb9c543c96bb", "act388/s57/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 42, some "act388/s57/1", some "act388/s57"⟩,
  ⟨"act388-r45f5299d5dfa23de", "act388/s57/2", "155b8f86225cc03cd7f3f0f3a489507be3e75ef8a041f28fc27b30cd46d992ce", 42, some "act388/s57/1/a", some "act388/s57"⟩,
  ⟨"act388-r347d7f8f9d854e09", "act388/s57/2", "155b8f86225cc03cd7f3f0f3a489507be3e75ef8a041f28fc27b30cd46d992ce", 42, some "act388/s57/1/b", some "act388/s57"⟩
]
theorem refs_Act388_s57_0_checked : allLive Act388_s57 refs_Act388_s57_0 = true := by decide

def refs_Act388_partii_0 : List Ref := [
  ⟨"act388-r13ab68ea54576c45", "act388/s65/1", "730d4061a89025bc8ec73077fe5919fa2fa6884f71bcf9fc0c567b33d1126f83", 44, some "act388/partii", some "act388/partii"⟩,
  ⟨"act388-r9943f5a135eae838", "act388/s65/2", "730d4061a89025bc8ec73077fe5919fa2fa6884f71bcf9fc0c567b33d1126f83", 45, some "act388/partii", some "act388/partii"⟩,
  ⟨"act388-rae90fda34cfda166", "act388/s66", "730d4061a89025bc8ec73077fe5919fa2fa6884f71bcf9fc0c567b33d1126f83", 45, some "act388/partii", some "act388/partii"⟩,
  ⟨"act388-ra9eaeb3016be31ae", "act388/s66/def-movable-property", "4c5d8274cdf97f57b273ffc64944fb2bac646bedd8290b6f3c1020fd10c60b26", 53, some "act388/partii", some "act388/partii"⟩,
  ⟨"act388-rcc1546ccefb21dd6", "act388/s66/def-ordinance", "730d4061a89025bc8ec73077fe5919fa2fa6884f71bcf9fc0c567b33d1126f83", 53, some "act388/partii", some "act388/partii"⟩,
  ⟨"act388-r642f873ecff49502", "act388/s128", "730d4061a89025bc8ec73077fe5919fa2fa6884f71bcf9fc0c567b33d1126f83", 82, some "act388/partii", some "act388/partii"⟩,
  ⟨"act388-rcae3eba744e03672", "act388/s129", "4c5d8274cdf97f57b273ffc64944fb2bac646bedd8290b6f3c1020fd10c60b26", 82, some "act388/partii", some "act388/partii"⟩,
  ⟨"act388-r78b9372b913119ca", "act388/s132/1", "730d4061a89025bc8ec73077fe5919fa2fa6884f71bcf9fc0c567b33d1126f83", 83, some "act388/partii", some "act388/partii"⟩,
  ⟨"act388-ra92dd9f04f32ebb3", "act388/s132/2", "730d4061a89025bc8ec73077fe5919fa2fa6884f71bcf9fc0c567b33d1126f83", 83, some "act388/partii", some "act388/partii"⟩
]
theorem refs_Act388_partii_0_checked : allLive Act388_partii refs_Act388_partii_0 = true := by decide

def refs_Act574_act574_0 : List Ref := [
  ⟨"act388-r8977609af293a1e0", "act388/s66", "0cb16c7a1597f901aba16c533e1cd05eee0772660903e6011da2d6b536b1f250", 45, some "act574", some "act574"⟩,
  ⟨"act388-rda9576cd37a412b8", "act388/s66", "ff727b726df4fae7e5ab6d17bd827280e61aa4d0926296b8e86b38720b59267e", 45, some "act574", some "act574"⟩
]
theorem refs_Act574_act574_0_checked : allLive Act574_act574 refs_Act574_act574_0 = true := by decide

def refs_Const_art137_0 : List Ref := [
  ⟨"act388-rc4642f386cbe2721", "act388/s66/def-armed-forces-council", "f6d59c85adac2544443ae32e79dba5210917df21a082a784300a11b36767aa37", 46, some "const/art137", some "const/art137"⟩
]
theorem refs_Const_art137_0_checked : allLive Const_art137 refs_Const_art137_0 = true := by decide

def refs_Const_schedule9_0 : List Ref := [
  ⟨"act388-r584cf0a740ac0c7d", "act388/s66/def-concurrent-list", "2281b95c32a6a2ca679ee4c0d3983ce72b9b945a74c28c140726f377a1bd3806", 47, some "const/schedule9", some "const/schedule9"⟩,
  ⟨"act388-rb5d80871fea1eb84", "act388/s66/def-federal-list", "2281b95c32a6a2ca679ee4c0d3983ce72b9b945a74c28c140726f377a1bd3806", 49, some "const/schedule9", some "const/schedule9"⟩,
  ⟨"act388-r61a0c9f99d1fd971", "act388/s66/def-state-list", "2281b95c32a6a2ca679ee4c0d3983ce72b9b945a74c28c140726f377a1bd3806", 57, some "const/schedule9", some "const/schedule9"⟩
]
theorem refs_Const_schedule9_0_checked : allLive Const_schedule9 refs_Const_schedule9_0 = true := by decide

def refs_Const_art97_0 : List Ref := [
  ⟨"act388-r238047c800040fcf", "act388/s66/def-consolidated-fund", "ae5ac764aa013952fc5f9f9fd429410a503f35cb3c1dd9bb5d04d7e63f0cf152", 47, some "const/art97", some "const/art97"⟩
]
theorem refs_Const_art97_0_checked : allLive Const_art97 refs_Const_art97_0 = true := by decide

def refs_Const_art113_0 : List Ref := [
  ⟨"act388-r4bb9746ec665a3e1", "act388/s66/def-election-commission", "6d43e10dc414ae0fdf97f3839fa62db725043b461fc61be54f307753767a5448", 48, some "const/art113", some "const/art113"⟩
]
theorem refs_Const_art113_0_checked : allLive Const_art113 refs_Const_art113_0 = true := by decide

def refs_Const_art76_0 : List Ref := [
  ⟨"act388-r4ccfa2f1f924088f", "act388/s66/def-federal-purposes", "f1d6b3d8e009c5a363dd8fc570ca527e1b7cb5f88185bacf10c13a82cc47fec9", 50, some "const/art76", some "const/art76"⟩,
  ⟨"act388-r2c3d55ec36d0ce15", "act388/s130", "165166dc0aba0a770171e4b68e1012262daee872efb5e6ade010b1cf82f3e2c1", 82, some "const/art76/1/b", some "const/art76"⟩,
  ⟨"act388-r0191abefbc4f6c62", "act388/s130", "2b2de4c5d2e8a10622574b1605bac2c47a27b7dcfed05bc5500f07b9ac40bfe7", 82, some "const/art76/3", some "const/art76"⟩,
  ⟨"act388-r8bac2c0aadab29b5", "act388/s131/1", "2b2de4c5d2e8a10622574b1605bac2c47a27b7dcfed05bc5500f07b9ac40bfe7", 83, some "const/art76/3", some "const/art76"⟩
]
theorem refs_Const_art76_0_checked : allLive Const_art76 refs_Const_art76_0 = true := by decide

def refs_Const_art108_0 : List Ref := [
  ⟨"act388-rb315578cd8a94cbb", "act388/s66/def-national-finance-council", "f4cd2f2da6cc351f0189fb650b63b109c6ba13d5909257e40cef0cebfddc405b", 53, some "const/art108", some "const/art108"⟩
]
theorem refs_Const_art108_0_checked : allLive Const_art108 refs_Const_art108_0 = true := by decide

def refs_Const_art91_0 : List Ref := [
  ⟨"act388-rf7b5c0c4688a05c7", "act388/s66/def-national-land-council", "658639a01aecc032c7786aa4d477afe97005db93d163b2edf9d3bbfaf8e896cb", 53, some "const/art91", some "const/art91"⟩
]
theorem refs_Const_art91_0_checked : allLive Const_art91 refs_Const_art91_0 = true := by decide

def refs_Const_art140_0 : List Ref := [
  ⟨"act388-r35765094a97bfae3", "act388/s66/def-police-force-commission", "c4b4afd08075c6a76871c65f7593ec23fe085f66aa4fe357e6697ec62298bd04", 54, some "const/art140", some "const/art140"⟩
]
theorem refs_Const_art140_0_checked : allLive Const_art140 refs_Const_art140_0 = true := by decide

def refs_Const_art139_0 : List Ref := [
  ⟨"act388-rb781e8cad4dff259", "act388/s66/def-public-services-commission", "34d46c19310579d5bcdb87bb741e1b7eb1e335a766cfcca874c9fec682df655b", 55, some "const/art139", some "const/art139"⟩
]
theorem refs_Const_art139_0_checked : allLive Const_art139 refs_Const_art139_0 = true := by decide

def refs_Const_partx_0 : List Ref := [
  ⟨"act388-r8cb3ffd205e676f3", "act388/s66/def-service-commission", "cc740534a8a478f0d370de1bbffdff2d01c0b7a02cec8fd90811fbfca3dbf3d2", 56, some "const/partx", some "const/partx"⟩,
  ⟨"act388-r5a3cde4c43a11dad", "act388/s97/a", "cc740534a8a478f0d370de1bbffdff2d01c0b7a02cec8fd90811fbfca3dbf3d2", 71, some "const/partx", some "const/partx"⟩
]
theorem refs_Const_partx_0_checked : allLive Const_partx refs_Const_partx_0 = true := by decide

def refs_Const_art109_0 : List Ref := [
  ⟨"act388-rc1666b6b6b51c88b", "act388/s66/def-state-reserve-fund", "538bfb3fb2c4264a90842845f8047c51e1e60ad0ce27dd6455b7286b4a53fd82", 58, some "const/art109", some "const/art109"⟩
]
theorem refs_Const_art109_0_checked : allLive Const_art109 refs_Const_art109_0 = true := by decide

def refs_Const_partix_0 : List Ref := [
  ⟨"act388-rb627c775154a4c0a", "act388/s66/def-supreme-court", "b2bbf3380e2005c1986383a7e634b09fd7ea1b4fe3467eb4ebe7dc53ffaa661c", 58, some "const/partix", some "const/partix"⟩
]
theorem refs_Const_partix_0_checked : allLive Const_partix refs_Const_partix_0 = true := by decide

def refs_Const_art144_0 : List Ref := [
  ⟨"act388-r5139e45aeb020272", "act388/s97/b", "7910e7e5912f686b043d8b32cb607338efa37ac2d389b75a1b5a025bdf41af90", 71, some "const/art144/3", some "const/art144"⟩,
  ⟨"act388-rf0fc4be612cf6001", "act388/s97/b", "7910e7e5912f686b043d8b32cb607338efa37ac2d389b75a1b5a025bdf41af90", 71, some "const/art144/4", some "const/art144"⟩,
  ⟨"act388-r15e5431d8f69931d", "act388/s97/b", "7910e7e5912f686b043d8b32cb607338efa37ac2d389b75a1b5a025bdf41af90", 71, some "const/art144/5", some "const/art144"⟩
]
theorem refs_Const_art144_0_checked : allLive Const_art144 refs_Const_art144_0 = true := by decide

def refs_Act388_s99_0 : List Ref := [
  ⟨"act388-r99352607ef1ad3c8", "act388/s99/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 72, some "act388/s99/1", some "act388/s99"⟩
]
theorem refs_Act388_s99_0_checked : allLive Act388_s99 refs_Act388_s99_0 = true := by decide

def refs_Act388_s100_0 : List Ref := [
  ⟨"act388-rf70a448a773654af", "act388/s100/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 73, some "act388/s100/1", some "act388/s100"⟩
]
theorem refs_Act388_s100_0_checked : allLive Act388_s100 refs_Act388_s100_0 = true := by decide

def refs_Act388_s105_0 : List Ref := [
  ⟨"act388-rbc7be4b98be326d8", "act388/s105/b", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 75, some "act388/s105", some "act388/s105"⟩
]
theorem refs_Act388_s105_0_checked : allLive Act388_s105 refs_Act388_s105_0 = true := by decide

end MyLaw.Refs.Act388
