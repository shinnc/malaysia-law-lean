import MyLaw.Kernel.ReferencePartition
import MyLaw.Refs.Act136_0

namespace MyLaw.Refs.Act136
open MyLaw.Data
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def Act136_unchecked : List Ref := [].flatten
def Act136_allRefs : List Ref := [
  ⟨"act136-r08dff95de06e29c2", "act136/s29/exception1", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 28, some "act136/s29", some "act136/s29"⟩,
  ⟨"act136-r0964c4ab987c9168", "act136/s15/illustration1", "0cb16c7a1597f901aba16c533e1cd05eee0772660903e6011da2d6b536b1f250", 19, some "act574", some "act574"⟩,
  ⟨"act136-r0f05384512078db3", "act136/s2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 13, some "act136", some "act136"⟩,
  ⟨"act136-r3dfa7086710dcf50", "act136/s39/illustration1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 33, some "act136/s39", some "act136/s39"⟩,
  ⟨"act136-r416354519fa046ea", "act136/s15/expl1", "0cb16c7a1597f901aba16c533e1cd05eee0772660903e6011da2d6b536b1f250", 19, some "act574", some "act574"⟩,
  ⟨"act136-r52b9d0448b33bd6f", "act136/s14/b", "892a1cde2f60e439afa2137b9157f551ff716802193f79cc64a2e1d350259f7a", 18, some "act136/s16", some "act136/s16"⟩,
  ⟨"act136-r5b52dc89f9db27f6", "act136/s14/e", "44573b2cab57c9e2a471ec06bd9d995600b609ea9b0d949d25acd4db6329bf20", 18, some "act136/s21", some "act136/s21"⟩,
  ⟨"act136-r62d541a93c0ac924", "act136/s16/3/b", "37f1bebc0bc37e35eb8c74f3e4778df47144229b7de7af56164807f52de99434", 20, some "act56/s111", some "act56/s111"⟩,
  ⟨"act136-r653206a371d164b4", "act136/s15", "0cb16c7a1597f901aba16c533e1cd05eee0772660903e6011da2d6b536b1f250", 19, some "act574", some "act574"⟩,
  ⟨"act136-r6a2565e407bda866", "act136/s31/2", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 29, some "act136/s31", some "act136/s31"⟩,
  ⟨"act136-r6ce67eb1b77936cb", "act136/s14/c", "a5d6abf8f0c914957b60cb664e03845d42724633ff5d5255cbd5fde78d9f8ac4", 18, some "act136/s17", some "act136/s17"⟩,
  ⟨"act136-r757a228c567b7d5f", "act136/s38/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 32, some "act136", some "act136"⟩,
  ⟨"act136-r84508906d4a5f333", "act136/s1/1", "507ad839e08f66546cc0a95472db7160248fd4e45fdc83dfcb2bcddbb2877930", 13, some "act136", some "act136"⟩,
  ⟨"act136-r87bf04991ef49356", "act136/s24/illustration1", "0cb16c7a1597f901aba16c533e1cd05eee0772660903e6011da2d6b536b1f250", 25, some "act574", some "act574"⟩,
  ⟨"act136-r8a1d72551722fca3", "act136/s29/exception3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 28, some "act136/s29", some "act136/s29"⟩,
  ⟨"act136-r8da2ede524ba5fe6", "act136/s16/3/b", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 20, some "act136/s16/3", some "act136/s16"⟩,
  ⟨"act136-r8e5a3810ed7fb1c0", "act136/s171", "92108b66fd8d5660fc0dd03068babf0894bc7f79d4c39fa3c0bc4f61cccf9d3b", 79, some "act136/s170", some "act136/s170"⟩,
  ⟨"act136-r96e74dfe643b61b0", "act136/s26/expl1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 26, some "act136/s26", some "act136/s26"⟩,
  ⟨"act136-r975ab297d6969ef9", "act136/s19/exception1", "a5d6abf8f0c914957b60cb664e03845d42724633ff5d5255cbd5fde78d9f8ac4", 21, some "act136/s17", some "act136/s17"⟩,
  ⟨"act136-r9b76d559dd3f2d3a", "act136/s1/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 13, some "act136", some "act136"⟩,
  ⟨"act136-r9f091d60dbe1b60a", "act136/s14/a", "1ae136062ec0e8c738cf8a082fddfcc036a734b3ab25d5b028898416d566f956", 18, some "act136/s15", some "act136/s15"⟩,
  ⟨"act136-rb93f988202af7dc2", "act136/s14/e", "44573b2cab57c9e2a471ec06bd9d995600b609ea9b0d949d25acd4db6329bf20", 18, some "act136/s23", some "act136/s23"⟩,
  ⟨"act136-rb99ca5369754346b", "act136/s15/illustration1", "a191fa18131bc540f8e43af69d8892dc31587815af15d8e48b7e41436e64dafb", 19, some "act574/s506", some "act574/s506"⟩,
  ⟨"act136-rc0322a9043d48cef", "act136/s14/d", "bfe92c5e96adcd593644c1c8b9809e07fafdda5a2e97f5052dcd997c5f6c858e", 18, some "act136/s18", some "act136/s18"⟩,
  ⟨"act136-rce4ce60dc5d15789", "act136/s105", "5f8634ac921bb868d93bf72075d0d6edfd942bf467843c9713edcdb104fe4363", 62, some "act136/s104", some "act136/s104"⟩,
  ⟨"act136-rd29bf924e8c09d3e", "act136/s44/expl1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 35, some "act136/s44", some "act136/s44"⟩,
  ⟨"act136-rdd6dc616cf133181", "act136/s1/1", "d5136f3e0e9d4f6560a0d81ab4765aac8e3606cd016da0a5892a3f1d0b96f5c1", 13, some "act136", some "act136"⟩,
  ⟨"act136-rddc810e4178983f9", "act136/s29/exception2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 28, some "act136/s29", some "act136/s29"⟩,
  ⟨"act136-re07f2445b394519e", "act136/s31/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 29, some "act136/s31", some "act136/s31"⟩,
  ⟨"act136-rf357b4bf137c7b40", "act136/s14/e", "44573b2cab57c9e2a471ec06bd9d995600b609ea9b0d949d25acd4db6329bf20", 18, some "act136/s22", some "act136/s22"⟩
]
theorem Act136_uncheckedCount : Act136_unchecked.length = 0 := by decide
theorem Act136_referenceCount : Act136_allRefs.length = 30 := by decide

def Act136_outcomeIds : List String := [
  checkedIds Act136_act136 refs_Act136_act136_0 refs_Act136_act136_0_checked,
  checkedIds Act136_s15 refs_Act136_s15_0 refs_Act136_s15_0_checked,
  checkedIds Act136_s16 refs_Act136_s16_0 refs_Act136_s16_0_checked,
  checkedIds Act136_s17 refs_Act136_s17_0 refs_Act136_s17_0_checked,
  checkedIds Act136_s18 refs_Act136_s18_0 refs_Act136_s18_0_checked,
  checkedIds Act136_s21 refs_Act136_s21_0 refs_Act136_s21_0_checked,
  checkedIds Act136_s22 refs_Act136_s22_0 refs_Act136_s22_0_checked,
  checkedIds Act136_s23 refs_Act136_s23_0 refs_Act136_s23_0_checked,
  checkedIds Act574_act574 refs_Act574_act574_0 refs_Act574_act574_0_checked,
  checkedIds Act574_s506 refs_Act574_s506_0 refs_Act574_s506_0_checked,
  checkedIds Act56_s111 refs_Act56_s111_0 refs_Act56_s111_0_checked,
  checkedIds Act136_s26 refs_Act136_s26_0 refs_Act136_s26_0_checked,
  checkedIds Act136_s29 refs_Act136_s29_0 refs_Act136_s29_0_checked,
  checkedIds Act136_s31 refs_Act136_s31_0 refs_Act136_s31_0_checked,
  checkedIds Act136_s39 refs_Act136_s39_0 refs_Act136_s39_0_checked,
  checkedIds Act136_s44 refs_Act136_s44_0 refs_Act136_s44_0_checked,
  checkedIds Act136_s104 refs_Act136_s104_0 refs_Act136_s104_0_checked,
  checkedIds Act136_s170 refs_Act136_s170_0 refs_Act136_s170_0_checked
].flatten ++ [

] ++ Act136_unchecked.map Ref.id

theorem Act136_referencePartition : (Act136_allRefs.map Ref.id).Perm Act136_outcomeIds :=
  referencePartition (by decide)

theorem Act136_referenceIdsNodup : (Act136_allRefs.map Ref.id).Nodup :=
  nodupOfIncreasing _ (by decide)

end MyLaw.Refs.Act136
