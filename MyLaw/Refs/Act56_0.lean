import MyLaw.Data.Act56_0
import MyLaw.Data.Act56_1
import MyLaw.Data.Act56_2
import MyLaw.Data.Act56_3
import MyLaw.Data.Act574_0
import MyLaw.Data.Act574_11
import MyLaw.Data.Const_0
import MyLaw.Data.Const_4

namespace MyLaw.Refs.Act56
open MyLaw.Data
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096

def refs_Act56_act56_0 : List Ref := [
  ⟨"act56-r076315bbb156369e", "act56/s1", "507ad839e08f66546cc0a95472db7160248fd4e45fdc83dfcb2bcddbb2877930", 13, some "act56", some "act56"⟩,
  ⟨"act56-re194896ca11e1956", "act56/s1", "34b29bbac91b39aefe88eab3aae34a212d4dcefde671a3d293d9ffdb38306680", 13, some "act56", some "act56"⟩,
  ⟨"act56-re438a32b24cf82b6", "act56/s2", "507ad839e08f66546cc0a95472db7160248fd4e45fdc83dfcb2bcddbb2877930", 13, some "act56", some "act56"⟩,
  ⟨"act56-r57c89684f4ef910a", "act56/s3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 13, some "act56", some "act56"⟩,
  ⟨"act56-r64455f5c4a07dd4a", "act56/s3/def-negative", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 16, some "act56", some "act56"⟩,
  ⟨"act56-r97146e4dc84a0156", "act56/s4/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 16, some "act56", some "act56"⟩,
  ⟨"act56-r907bade31791ca9d", "act56/s4/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 17, some "act56", some "act56"⟩,
  ⟨"act56-r922bf0a629c5d055", "act56/s4/3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 17, some "act56", some "act56"⟩,
  ⟨"act56-r635dc751df18e6ad", "act56/s8/expl1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 19, some "act56", some "act56"⟩,
  ⟨"act56-r006e2569a7263a17", "act56/s32a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 37, some "act56", some "act56"⟩,
  ⟨"act56-r60f686a67998b3d7", "act56/s43", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 41, some "act56", some "act56"⟩,
  ⟨"act56-ra8a26e1a0e56bd7b", "act56/s65/1/f", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 53, some "act56", some "act56"⟩,
  ⟨"act56-r145e8a5d7e203cba", "act56/s73a/6", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 58, some "act56", some "act56"⟩,
  ⟨"act56-r1ccfebda2471ae00", "act56/s73a/7", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 58, some "act56", some "act56"⟩,
  ⟨"act56-r66a02efdaf072dfd", "act56/s90c", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 67, some "act56", some "act56"⟩,
  ⟨"act56-r06e4390c0d64b01c", "act56/s90d", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 68, some "act56", some "act56"⟩,
  ⟨"act56-r656a73041f323859", "act56/s146a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 95, some "act56", some "act56"⟩,
  ⟨"act56-r9fd1cd3186a93883", "act56/s165/proviso1/i", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 103, some "act56", some "act56"⟩
]
theorem refs_Act56_act56_0_checked : allLive Act56_act56 refs_Act56_act56_0 = true := by decide

def refs_Const_partix_0 : List Ref := [
  ⟨"act56-rd3e31a8639eab4bf", "act56/s3/def-court", "7e3a0602f44f1a5c02719bf28235a3ff454b6ea52cb1b74ed80afc5a35c8f06f", 14, some "const/partix", some "const/partix"⟩
]
theorem refs_Const_partix_0_checked : allLive Const_partix refs_Const_partix_0 = true := by decide

def refs_Act56_s3_0 : List Ref := [
  ⟨"act56-r995b1736b75aa90e", "act56/s3/def-document/d", "d3764a18d44678f7711f25aec307b2a509f41abb5ef1bafa579b04a2aa440296", 14, some "act56/s3/def-document/a", some "act56/s3"⟩,
  ⟨"act56-r9454eb86261d7a5f", "act56/s3/def-document/d", "d3764a18d44678f7711f25aec307b2a509f41abb5ef1bafa579b04a2aa440296", 14, some "act56/s3/def-document/b", some "act56/s3"⟩,
  ⟨"act56-r14ad8b7c9f370c11", "act56/s3/def-document/d", "d3764a18d44678f7711f25aec307b2a509f41abb5ef1bafa579b04a2aa440296", 14, some "act56/s3/def-document/c", some "act56/s3"⟩,
  ⟨"act56-re9a3301cd4175d4d", "act56/s3/def-document/d", "622d6773a234f16d114427a827e33891aa5637d2b0bb0ba1d8337b1870fa796b", 14, some "act56/s3/def-document/a", some "act56/s3"⟩,
  ⟨"act56-ra379ce3cae2fcf37", "act56/s3/def-document/d", "622d6773a234f16d114427a827e33891aa5637d2b0bb0ba1d8337b1870fa796b", 14, some "act56/s3/def-document/b", some "act56/s3"⟩,
  ⟨"act56-r42d30a06a3bee99b", "act56/s3/def-document/d", "622d6773a234f16d114427a827e33891aa5637d2b0bb0ba1d8337b1870fa796b", 14, some "act56/s3/def-document/c", some "act56/s3"⟩,
  ⟨"act56-r5754bdc18e8e74e1", "act56/s3/def-document/d", "622d6773a234f16d114427a827e33891aa5637d2b0bb0ba1d8337b1870fa796b", 14, some "act56/s3/def-document/d", some "act56/s3"⟩
]
theorem refs_Act56_s3_0_checked : allLive Act56_s3 refs_Act56_s3_0 = true := by decide

def refs_Act56_s5_0 : List Ref := [
  ⟨"act56-rf2430f8bc2218172", "act56/s5/expl1", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 17, some "act56/s5", some "act56/s5"⟩,
  ⟨"act56-r1b6d82410516ae0a", "act56/s5/illustration1", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 17, some "act56/s5", some "act56/s5"⟩
]
theorem refs_Act56_s5_0_checked : allLive Act56_s5 refs_Act56_s5_0 = true := by decide

def refs_Act56_s8_0 : List Ref := [
  ⟨"act56-r976a5975bdad5863", "act56/s8/expl1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 19, some "act56/s8", some "act56/s8"⟩,
  ⟨"act56-rae6c875c8e75374a", "act56/s8/illustration1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 20, some "act56/s8", some "act56/s8"⟩,
  ⟨"act56-rb5b97d01a0f1f313", "act56/s8/illustration1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 21, some "act56/s8", some "act56/s8"⟩,
  ⟨"act56-r50346438677103da", "act56/s9/illustration1", "dbd4926edb8d6b11a4d1dc7b4fac29d322802053997a2301f605d72e6d15ba31", 21, some "act56/s8", some "act56/s8"⟩,
  ⟨"act56-r8f662aa53c80fa3b", "act56/s43/illustration1", "dbd4926edb8d6b11a4d1dc7b4fac29d322802053997a2301f605d72e6d15ba31", 42, some "act56/s8", some "act56/s8"⟩
]
theorem refs_Act56_s8_0_checked : allLive Act56_s8 refs_Act56_s8_0 = true := by decide

def refs_Act56_s32_0 : List Ref := [
  ⟨"act56-re04a9a977e771632", "act56/s8/illustration1", "9bba97a67803d4b83e03453f88039f73651532320c7d58bae91323c53b0afff2", 20, some "act56/s32/1/a", some "act56/s32"⟩,
  ⟨"act56-rb4029e090f827ba4", "act56/s8/illustration1", "9bba97a67803d4b83e03453f88039f73651532320c7d58bae91323c53b0afff2", 21, some "act56/s32/1/a", some "act56/s32"⟩,
  ⟨"act56-r033276a9ecd23a84", "act56/s21/a", "390bc7b5f0ac08e0f53abee6e1956747d63931e682ba939b17f2bb14f44ed43f", 30, some "act56/s32", some "act56/s32"⟩,
  ⟨"act56-rec94f7ab86dbfe02", "act56/s21/illustration1", "ab763223f7d93d938629484709b832ba55aca712a21a37bc476b78d03085c21a", 30, some "act56/s32/1/b", some "act56/s32"⟩,
  ⟨"act56-r80a238288a726817", "act56/s21/illustration1", "ab763223f7d93d938629484709b832ba55aca712a21a37bc476b78d03085c21a", 30, some "act56/s32/1/b", some "act56/s32"⟩,
  ⟨"act56-ree6c018dff95c5a6", "act56/s32/2", "8108944d61f893d0059cbdf0ecbbda018a18cb6612a80247304073fa5ddd1857", 37, some "act56/s32/1/i", some "act56/s32"⟩,
  ⟨"act56-r210c107042ce2602", "act56/s32/2", "8108944d61f893d0059cbdf0ecbbda018a18cb6612a80247304073fa5ddd1857", 37, some "act56/s32/1/j", some "act56/s32"⟩,
  ⟨"act56-rf70e0a40d87b5cdc", "act56/s136/illustration1", "390bc7b5f0ac08e0f53abee6e1956747d63931e682ba939b17f2bb14f44ed43f", 91, some "act56/s32", some "act56/s32"⟩,
  ⟨"act56-re18c52de6a4b22b3", "act56/s158", "cc8822aec269bf585b483e2b10cbe3eed720629930002efb0ccfa4a98d14e6c3", 100, some "act56/s32", some "act56/s32"⟩
]
theorem refs_Act56_s32_0_checked : allLive Act56_s32 refs_Act56_s32_0 = true := by decide

def refs_Act56_s157_0 : List Ref := [
  ⟨"act56-r35e67561c98bf05d", "act56/s8/illustration1", "5f6385e1b56084b13dd33d79415325f4fdf79bf877f6b5d92a334d8f03ebd20c", 20, some "act56/s157", some "act56/s157"⟩,
  ⟨"act56-r60d86fe4d4cf2ab2", "act56/s8/illustration1", "5f6385e1b56084b13dd33d79415325f4fdf79bf877f6b5d92a334d8f03ebd20c", 21, some "act56/s157", some "act56/s157"⟩
]
theorem refs_Act56_s157_0_checked : allLive Act56_s157 refs_Act56_s157_0 = true := by decide

def refs_Act56_s14_0 : List Ref := [
  ⟨"act56-r74f3392b38ff94d0", "act56/s14/expl2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 24, some "act56/s14", some "act56/s14"⟩
]
theorem refs_Act56_s14_0_checked : allLive Act56_s14 refs_Act56_s14_0 = true := by decide

def refs_Act56_s17_0 : List Ref := [
  ⟨"act56-r43e718713286d89f", "act56/s17/3", "9a60609079b99b9c1c2ffffb163131154d0b81ce1164435625abff5f4409e333", 28, some "act56/s17/2", some "act56/s17"⟩
]
theorem refs_Act56_s17_0_checked : allLive Act56_s17 refs_Act56_s17_0 = true := by decide

def refs_Act56_s23_0 : List Ref := [
  ⟨"act56-r6c72433cbfafc248", "act56/s23/expl1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 31, some "act56/s23", some "act56/s23"⟩
]
theorem refs_Act56_s23_0_checked : allLive Act56_s23 refs_Act56_s23_0 = true := by decide

def refs_Act56_s126_0 : List Ref := [
  ⟨"act56-r2943a155079b6225", "act56/s23/expl1", "8e909cd41be6e66202e8b5d17c4ba808c1bdb745c37a96450d9e7023dd7fb7b8", 31, some "act56/s126", some "act56/s126"⟩,
  ⟨"act56-r91312b7435ed2127", "act56/s126/1/proviso1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 87, some "act56/s126", some "act56/s126"⟩,
  ⟨"act56-r7ec74b1ec562fc87", "act56/s126/expl1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 87, some "act56/s126", some "act56/s126"⟩,
  ⟨"act56-r388d841456874a57", "act56/s127", "ee67e18814a52b3c748a0128f7c218d74d33788a1b3efd33c6c37366d00f00b1", 88, some "act56/s126", some "act56/s126"⟩,
  ⟨"act56-r2c7fa1e41787c10d", "act56/s128", "8e909cd41be6e66202e8b5d17c4ba808c1bdb745c37a96450d9e7023dd7fb7b8", 88, some "act56/s126", some "act56/s126"⟩,
  ⟨"act56-r11547eac09086fbd", "act56/s165/proviso1/ii", "51d131efd86d02fe26a02f109cddcd668c620d05f8fdb296c8a13adf70a11c26", 103, some "act56/s126", some "act56/s126"⟩
]
theorem refs_Act56_s126_0_checked : allLive Act56_s126 refs_Act56_s126_0 = true := by decide

def refs_Act56_s24_0 : List Ref := [
  ⟨"act56-rdb4e2c01e2c88f70", "act56/s28/1", "78c7b2d07c36df062576f6a18d78f213270443baeaaab679583fa91151079229", 32, some "act56/s24", some "act56/s24"⟩,
  ⟨"act56-r17d3d2f62dbbfae4", "act56/s29/1", "78c7b2d07c36df062576f6a18d78f213270443baeaaab679583fa91151079229", 33, some "act56/s24", some "act56/s24"⟩
]
theorem refs_Act56_s24_0_checked : allLive Act56_s24 refs_Act56_s24_0 = true := by decide

def refs_Act56_s30_0 : List Ref := [
  ⟨"act56-reac4147331466e45", "act56/s30/expl1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 33, some "act56/s30", some "act56/s30"⟩
]
theorem refs_Act56_s30_0_checked : allLive Act56_s30 refs_Act56_s30_0 = true := by decide

def refs_Act56_s13_0 : List Ref := [
  ⟨"act56-r18decf1d48de9eda", "act56/s32/1/g", "d7517a8419970afd46b8b73a099efd0026ef9d55294f4a7f517b06ef8c8fd9e4", 35, some "act56/s13/a", some "act56/s13"⟩
]
theorem refs_Act56_s13_0_checked : allLive Act56_s13 refs_Act56_s13_0 = true := by decide

def refs_Act56_s33_0 : List Ref := [
  ⟨"act56-r28bf07462358add7", "act56/s33/expl1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 38, some "act56/s33", some "act56/s33"⟩,
  ⟨"act56-r474ba73cf1df00ad", "act56/s158", "cc8822aec269bf585b483e2b10cbe3eed720629930002efb0ccfa4a98d14e6c3", 100, some "act56/s33", some "act56/s33"⟩
]
theorem refs_Act56_s33_0_checked : allLive Act56_s33 refs_Act56_s33_0 = true := by decide

def refs_Act56_s41_0 : List Ref := [
  ⟨"act56-r7a23ec3f5fa0fe48", "act56/s42", "70c1774c9253802b2ed5d2e6aeca3b1c0b20362de2d7e8e4db4a767970e88503", 41, some "act56/s41", some "act56/s41"⟩,
  ⟨"act56-rc5cc9d27a9cc29eb", "act56/s43", "7d4a1e42d8a1c6f66fae380f7892c60068fa13d4edadfd4a2a31179737f3e80c", 41, some "act56/s41", some "act56/s41"⟩,
  ⟨"act56-red9eb1c4499f731e", "act56/s44", "70ec19bc755214232b5af7193866f646db98c218f652d39a0ee181033eab3a69", 42, some "act56/s41", some "act56/s41"⟩
]
theorem refs_Act56_s41_0_checked : allLive Act56_s41 refs_Act56_s41_0 = true := by decide

def refs_Act56_s40_0 : List Ref := [
  ⟨"act56-rb7c2c6ec5dce42f7", "act56/s43", "7d4a1e42d8a1c6f66fae380f7892c60068fa13d4edadfd4a2a31179737f3e80c", 41, some "act56/s40", some "act56/s40"⟩,
  ⟨"act56-r2fbd1e4f58dd6ab7", "act56/s44", "70ec19bc755214232b5af7193866f646db98c218f652d39a0ee181033eab3a69", 42, some "act56/s40", some "act56/s40"⟩
]
theorem refs_Act56_s40_0_checked : allLive Act56_s40 refs_Act56_s40_0 = true := by decide

def refs_Act56_s42_0 : List Ref := [
  ⟨"act56-raf28f64d7f30738c", "act56/s43", "7d4a1e42d8a1c6f66fae380f7892c60068fa13d4edadfd4a2a31179737f3e80c", 41, some "act56/s42", some "act56/s42"⟩,
  ⟨"act56-raeb78fb8619b6290", "act56/s44", "70ec19bc755214232b5af7193866f646db98c218f652d39a0ee181033eab3a69", 42, some "act56/s42", some "act56/s42"⟩
]
theorem refs_Act56_s42_0_checked : allLive Act56_s42 refs_Act56_s42_0 = true := by decide

def refs_Act574_s498_0 : List Ref := [
  ⟨"act56-rf08099e2a3b5a0ae", "act56/s43/illustration1", "3d246882d1be8911d3a56e6a6575c53fa884cd6cafe650123dae89a1e57d8c6b", 42, some "act574/s498", some "act574/s498"⟩,
  ⟨"act56-r6b482187a215a04c", "act56/s50/2", "1847d71764241262c271086e0f9ecb0a5066ca906a1ee7b590b39890813dc01d", 45, some "act574/s498", some "act574/s498"⟩
]
theorem refs_Act574_s498_0_checked : allLive Act574_s498 refs_Act574_s498_0 = true := by decide

def refs_Act56_s48_0 : List Ref := [
  ⟨"act56-rcd44fb07c44d1dfc", "act56/s48/illustration1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 45, some "act56/s48", some "act56/s48"⟩
]
theorem refs_Act56_s48_0_checked : allLive Act56_s48 refs_Act56_s48_0 = true := by decide

def refs_Const_const_0 : List Ref := [
  ⟨"act56-r27db43266878c169", "act56/s49/b", "d1bd4299dd0e637b5634bb955202a6dc3b5e7db9444f0949772506de3932196f", 45, some "const", some "const"⟩
]
theorem refs_Const_const_0_checked : allLive Const_const refs_Const_const_0 = true := by decide

def refs_Act574_s494_0 : List Ref := [
  ⟨"act56-r277fdc7f4e8ab57c", "act56/s50/2", "1847d71764241262c271086e0f9ecb0a5066ca906a1ee7b590b39890813dc01d", 45, some "act574/s494", some "act574/s494"⟩
]
theorem refs_Act574_s494_0_checked : allLive Act574_s494 refs_Act574_s494_0 = true := by decide

def refs_Act574_s495_0 : List Ref := [
  ⟨"act56-rb4487fcd19c0eae8", "act56/s50/2", "1847d71764241262c271086e0f9ecb0a5066ca906a1ee7b590b39890813dc01d", 45, some "act574/s495", some "act574/s495"⟩
]
theorem refs_Act574_s495_0_checked : allLive Act574_s495 refs_Act574_s495_0 = true := by decide

def refs_Act574_act574_0 : List Ref := [
  ⟨"act56-r6fc7339c1b8ae5bc", "act56/s50/2", "ff727b726df4fae7e5ab6d17bd827280e61aa4d0926296b8e86b38720b59267e", 45, some "act574", some "act574"⟩,
  ⟨"act56-ra926a0c16d0c35fa", "act56/s105", "0cb16c7a1597f901aba16c533e1cd05eee0772660903e6011da2d6b536b1f250", 78, some "act574", some "act574"⟩
]
theorem refs_Act574_act574_0_checked : allLive Act574_act574 refs_Act574_act574_0 = true := by decide

def refs_Act56_s54_0 : List Ref := [
  ⟨"act56-r00334be9bc0b6f05", "act56/s54/expl1", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 47, some "act56/s54", some "act56/s54"⟩,
  ⟨"act56-r389e5a81ddddf443", "act56/s55/expl1", "a19cef0d8a2b711c5d4dc3e88f2f436307249a8a7f8430dbc5269a61cbd8d261", 47, some "act56/s54", some "act56/s54"⟩,
  ⟨"act56-r4f018992cfd53fb8", "act56/s55/expl1", "53459eb9448b633e75219705683709186a0f3f2f3ce096ff5723516005645ba2", 47, some "act56/s54", some "act56/s54"⟩
]
theorem refs_Act56_s54_0_checked : allLive Act56_s54 refs_Act56_s54_0 = true := by decide

def refs_Act56_s52_0 : List Ref := [
  ⟨"act56-r52f72f581777fa13", "act56/s55/expl1", "a19cef0d8a2b711c5d4dc3e88f2f436307249a8a7f8430dbc5269a61cbd8d261", 47, some "act56/s52", some "act56/s52"⟩
]
theorem refs_Act56_s52_0_checked : allLive Act56_s52 refs_Act56_s52_0 = true := by decide

def refs_Act56_s53_0 : List Ref := [
  ⟨"act56-rf710044ccd380b2c", "act56/s55/expl1", "a19cef0d8a2b711c5d4dc3e88f2f436307249a8a7f8430dbc5269a61cbd8d261", 47, some "act56/s53", some "act56/s53"⟩
]
theorem refs_Act56_s53_0_checked : allLive Act56_s53 refs_Act56_s53_0 = true := by decide

def refs_Act56_s55_0 : List Ref := [
  ⟨"act56-r016e96d6c8689aa3", "act56/s55/expl1", "a19cef0d8a2b711c5d4dc3e88f2f436307249a8a7f8430dbc5269a61cbd8d261", 47, some "act56/s55", some "act56/s55"⟩
]
theorem refs_Act56_s55_0_checked : allLive Act56_s55 refs_Act56_s55_0 = true := by decide

def refs_Act56_s57_0 : List Ref := [
  ⟨"act56-r2f29174ed93f8416", "act56/s57/expl1", "4213e14f6c61c6168dccb62a31cfa9fe2f45cbf92d22bc884b4c82c51501d339", 49, some "act56/s57/1/b", some "act56/s57"⟩,
  ⟨"act56-r8fd44838f838dbd1", "act56/s57/expl1", "4213e14f6c61c6168dccb62a31cfa9fe2f45cbf92d22bc884b4c82c51501d339", 49, some "act56/s57/1/d", some "act56/s57"⟩
]
theorem refs_Act56_s57_0_checked : allLive Act56_s57 refs_Act56_s57_0 = true := by decide

def refs_Act56_s58_0 : List Ref := [
  ⟨"act56-r238e4b7ac0c88f89", "act56/s58/2", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 50, some "act56/s58", some "act56/s58"⟩
]
theorem refs_Act56_s58_0_checked : allLive Act56_s58 refs_Act56_s58_0 = true := by decide

def refs_Act56_s66_0 : List Ref := [
  ⟨"act56-r3c4ac08d493d64ea", "act56/s65/1/a/iii", "9e0d1700035dd66d1745c94591c1da21c86b808f6ce7e5a1464a44541d8361e4", 53, some "act56/s66", some "act56/s66"⟩,
  ⟨"act56-r0bbf4f1c500c1e3f", "act56/s89", "9e0d1700035dd66d1745c94591c1da21c86b808f6ce7e5a1464a44541d8361e4", 64, some "act56/s66", some "act56/s66"⟩
]
theorem refs_Act56_s66_0_checked : allLive Act56_s66 refs_Act56_s66_0 = true := by decide

def refs_Act56_s74_0 : List Ref := [
  ⟨"act56-r915f9ca0a6226e83", "act56/s65/1/e", "61fbe8d633313fc9b133c107a8efdf2c5e83a1e0a222c0d37cd33abeea0351e9", 53, some "act56/s74", some "act56/s74"⟩,
  ⟨"act56-ra126289bfff24992", "act56/s75", "61fbe8d633313fc9b133c107a8efdf2c5e83a1e0a222c0d37cd33abeea0351e9", 59, some "act56/s74", some "act56/s74"⟩
]
theorem refs_Act56_s74_0_checked : allLive Act56_s74 refs_Act56_s74_0 = true := by decide

def refs_Act56_s65_0 : List Ref := [
  ⟨"act56-r46478b12a658dd19", "act56/s65/2/a", "4b88a6c57429e5cb717b9f750236a292fc355ba94f932362b9cfb614bd5c02bd", 54, some "act56/s65/1/a", some "act56/s65"⟩,
  ⟨"act56-rbc26e98909daa4f6", "act56/s65/2/a", "4b88a6c57429e5cb717b9f750236a292fc355ba94f932362b9cfb614bd5c02bd", 54, some "act56/s65/1/c", some "act56/s65"⟩,
  ⟨"act56-rd6e7a55b91489c9e", "act56/s65/2/a", "4b88a6c57429e5cb717b9f750236a292fc355ba94f932362b9cfb614bd5c02bd", 54, some "act56/s65/1/d", some "act56/s65"⟩,
  ⟨"act56-rb5c9f9381bead7d8", "act56/s65/2/b", "018877edf686a1c2c29941ee200f475587f4bff72c78e464c18c32a56378cb16", 54, some "act56/s65/1/b", some "act56/s65"⟩,
  ⟨"act56-r9ae8b3db9b679c1c", "act56/s65/2/c", "47b22f38aea441f8c9766d53daed5357780be9588036395dbbc4743509d2d74f", 54, some "act56/s65/1/e", some "act56/s65"⟩,
  ⟨"act56-rf2ad62e9f6f44c69", "act56/s65/2/c", "47b22f38aea441f8c9766d53daed5357780be9588036395dbbc4743509d2d74f", 54, some "act56/s65/1/f", some "act56/s65"⟩,
  ⟨"act56-rac2e967f549e9e81", "act56/s65/2/d", "bf0a35f3ffde4d29fd04e0b54ef547d838ac455f87c2dcfc8f5e62e6817bb457", 54, some "act56/s65/1/g", some "act56/s65"⟩,
  ⟨"act56-ra66ee4fb5203702d", "act56/s66", "1567b0c04c341078d7913ee65fe389a8ecc5472f4d88566e10558a4df74d9291", 54, some "act56/s65/1/a", some "act56/s65"⟩
]
theorem refs_Act56_s65_0_checked : allLive Act56_s65 refs_Act56_s65_0 = true := by decide

def refs_Act56_s73_0 : List Ref := [
  ⟨"act56-r5bfe1a07fe918a24", "act56/s73/3", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 56, some "act56/s73", some "act56/s73"⟩
]
theorem refs_Act56_s73_0_checked : allLive Act56_s73 refs_Act56_s73_0 = true := by decide

def refs_Act56_partii_0 : List Ref := [
  ⟨"act56-r35ba7d2437b0b853", "act56/s73a/1", "f0a9d68feb083cd730a36453a799209bba88c7532565b6c36b5070c02818d7c9", 56, some "act56/partii/chapterv", some "act56/partii"⟩,
  ⟨"act56-r56e5d40c331e8635", "act56/s73aa", "f0a9d68feb083cd730a36453a799209bba88c7532565b6c36b5070c02818d7c9", 58, some "act56/partii/chapterv", some "act56/partii"⟩,
  ⟨"act56-r4a8ee2059e903525", "act56/s90d", "f0a9d68feb083cd730a36453a799209bba88c7532565b6c36b5070c02818d7c9", 68, some "act56/partii/chapterva", some "act56/partii"⟩,
  ⟨"act56-r26023f609921220d", "act56/s90e/9", "f0a9d68feb083cd730a36453a799209bba88c7532565b6c36b5070c02818d7c9", 69, some "act56/partii/chapterva", some "act56/partii"⟩,
  ⟨"act56-rf6635ee9596b9a55", "act56/s90e/10", "f0a9d68feb083cd730a36453a799209bba88c7532565b6c36b5070c02818d7c9", 69, some "act56/partii/chapterva", some "act56/partii"⟩,
  ⟨"act56-rcdd2d16170120087", "act56/s90e/11", "f0a9d68feb083cd730a36453a799209bba88c7532565b6c36b5070c02818d7c9", 70, some "act56/partii/chapterva", some "act56/partii"⟩
]
theorem refs_Act56_partii_0_checked : allLive Act56_partii refs_Act56_partii_0 = true := by decide

def refs_Act56_s73a_0 : List Ref := [
  ⟨"act56-r3cf929d946e8b6e8", "act56/s73a/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 57, some "act56/s73a/1", some "act56/s73a"⟩,
  ⟨"act56-r99b10665fd7aa498", "act56/s73a/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 57, some "act56/s73a", some "act56/s73a"⟩,
  ⟨"act56-r63bd14a151a82a7b", "act56/s73a/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 57, some "act56/s73a", some "act56/s73a"⟩,
  ⟨"act56-r72b04e50c6c0aa62", "act56/s73a/5", "4df0dedf052af7eb07a2a2eb182ed77d845e20e2cbcec240ccc9dfaf23f95111", 58, some "act56/s73a/1", some "act56/s73a"⟩,
  ⟨"act56-rd068460e85ac074c", "act56/s73a/5", "4df0dedf052af7eb07a2a2eb182ed77d845e20e2cbcec240ccc9dfaf23f95111", 58, some "act56/s73a/2", some "act56/s73a"⟩,
  ⟨"act56-rb5e6220d37f0b3ae", "act56/s73a/5", "4df0dedf052af7eb07a2a2eb182ed77d845e20e2cbcec240ccc9dfaf23f95111", 58, some "act56/s73a/3", some "act56/s73a"⟩,
  ⟨"act56-rbcdd8906e3c05d50", "act56/s73a/5", "4df0dedf052af7eb07a2a2eb182ed77d845e20e2cbcec240ccc9dfaf23f95111", 58, some "act56/s73a/4", some "act56/s73a"⟩,
  ⟨"act56-rcbdf145563678dca", "act56/s73a/5", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 58, some "act56/s73a", some "act56/s73a"⟩
]
theorem refs_Act56_s73a_0_checked : allLive Act56_s73a refs_Act56_s73a_0 = true := by decide

def refs_Act56_s76_0 : List Ref := [
  ⟨"act56-r2af7ca20ee55e2d9", "act56/s76/expl1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 59, some "act56/s76", some "act56/s76"⟩,
  ⟨"act56-ra96dabceea6b65c9", "act56/s77", "c383960b7c620396455f7a1d81802ebdd2584d0741be75dd605fafac5e02bc55", 59, some "act56/s76", some "act56/s76"⟩
]
theorem refs_Act56_s76_0_checked : allLive Act56_s76 refs_Act56_s76_0 = true := by decide

def refs_Act56_s78_0 : List Ref := [
  ⟨"act56-r6072c9f6bc0d8f4e", "act56/s78/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 61, some "act56/s78", some "act56/s78"⟩,
  ⟨"act56-rcb2f4e692a919915", "act56/s78a", "68160d04317bc70758c7acd967865ae30b4a44c742a4f0e72e0fc585bf425e2d", 61, some "act56/s78", some "act56/s78"⟩
]
theorem refs_Act56_s78_0_checked : allLive Act56_s78 refs_Act56_s78_0 = true := by decide

def refs_Act56_s77_0 : List Ref := [
  ⟨"act56-r69fee4524132aa4f", "act56/s78a", "68160d04317bc70758c7acd967865ae30b4a44c742a4f0e72e0fc585bf425e2d", 61, some "act56/s77", some "act56/s77"⟩
]
theorem refs_Act56_s77_0_checked : allLive Act56_s77 refs_Act56_s77_0 = true := by decide

def refs_Act56_s90a_0 : List Ref := [
  ⟨"act56-r76b86824688b873f", "act56/s78a", "f8d6e55a60ed57196ad6f9ba045a127b1566e66e6907f94909bb7e933dfcdc1e", 61, some "act56/s90a", some "act56/s90a"⟩,
  ⟨"act56-r34d047f16bf746ac", "act56/s90a/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 65, some "act56/s90a", some "act56/s90a"⟩,
  ⟨"act56-r5f8fa86e935c1cd4", "act56/s90a/3/a", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 66, some "act56/s90a/2", some "act56/s90a"⟩,
  ⟨"act56-ra0a62df8c75d97b9", "act56/s90a/3/b", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 66, some "act56/s90a/2", some "act56/s90a"⟩,
  ⟨"act56-r74463e067b4ac28b", "act56/s90a/4", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 66, some "act56/s90a/2", some "act56/s90a"⟩,
  ⟨"act56-r7564196dcdfc35ff", "act56/s90a/7", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 66, some "act56/s90a", some "act56/s90a"⟩,
  ⟨"act56-ra25b5cef60f5ad87", "act56/s90b", "f8a65b0d4ecba41c8362e3d1e8b1a6f133ec38e20c7b3c67ace48d5e61c3a405", 67, some "act56/s90a", some "act56/s90a"⟩,
  ⟨"act56-r4468e40690ce6155", "act56/s90c", "dcb223a793cc388004869cc049ad2a51e3f54a113b8205edb6ff2a6969ce29b8", 67, some "act56/s90a", some "act56/s90a"⟩
]
theorem refs_Act56_s90a_0_checked : allLive Act56_s90a refs_Act56_s90a_0 = true := by decide

def refs_Act56_s90b_0 : List Ref := [
  ⟨"act56-rce503c44b99eac24", "act56/s78a", "f8d6e55a60ed57196ad6f9ba045a127b1566e66e6907f94909bb7e933dfcdc1e", 61, some "act56/s90b", some "act56/s90b"⟩,
  ⟨"act56-r6c08bd0f68af18af", "act56/s90c", "dcb223a793cc388004869cc049ad2a51e3f54a113b8205edb6ff2a6969ce29b8", 67, some "act56/s90b", some "act56/s90b"⟩
]
theorem refs_Act56_s90b_0_checked : allLive Act56_s90b refs_Act56_s90b_0 = true := by decide

def refs_Act56_s90c_0 : List Ref := [
  ⟨"act56-r113c1f415b68e1ef", "act56/s78a", "f8d6e55a60ed57196ad6f9ba045a127b1566e66e6907f94909bb7e933dfcdc1e", 61, some "act56/s90c", some "act56/s90c"⟩
]
theorem refs_Act56_s90c_0_checked : allLive Act56_s90c refs_Act56_s90c_0 = true := by decide

def refs_Act56_s90_0 : List Ref := [
  ⟨"act56-raf057a8b12e5e902", "act56/s81/expl1", "ed90d26faca0cf5e938271e78e27d29e5ac40d60e65999d96dde0569abe7b6a7", 62, some "act56/s90", some "act56/s90"⟩
]
theorem refs_Act56_s90_0_checked : allLive Act56_s90 refs_Act56_s90_0 = true := by decide

def refs_Act56_s81_0 : List Ref := [
  ⟨"act56-r6a8ddaecdb10ba35", "act56/s90/expl1", "b17ccf95ab8c053050105fd2d9220264eca1096efa7d715807dc50fea3e90fa9", 65, some "act56/s81", some "act56/s81"⟩
]
theorem refs_Act56_s81_0_checked : allLive Act56_s81 refs_Act56_s81_0 = true := by decide

def refs_Act56_s90e_0 : List Ref := [
  ⟨"act56-r456a21ba57e97088", "act56/s90e/1", "b4d88a7c8b43584cef238781e958ded1b0301760566a5c496d7d280ff0fb7909", 68, some "act56/s90e/2", some "act56/s90e"⟩,
  ⟨"act56-r0de9767428055676", "act56/s90e/1", "b4d88a7c8b43584cef238781e958ded1b0301760566a5c496d7d280ff0fb7909", 68, some "act56/s90e/3", some "act56/s90e"⟩,
  ⟨"act56-r0409e91c8036acf9", "act56/s90e/1", "b4d88a7c8b43584cef238781e958ded1b0301760566a5c496d7d280ff0fb7909", 68, some "act56/s90e/4", some "act56/s90e"⟩,
  ⟨"act56-re7f4cc785ce21f7d", "act56/s90e/1", "b4d88a7c8b43584cef238781e958ded1b0301760566a5c496d7d280ff0fb7909", 68, some "act56/s90e/5", some "act56/s90e"⟩,
  ⟨"act56-rf763864c434cba46", "act56/s90e/1", "b4d88a7c8b43584cef238781e958ded1b0301760566a5c496d7d280ff0fb7909", 68, some "act56/s90e/6", some "act56/s90e"⟩,
  ⟨"act56-rf272052f5af1149a", "act56/s90e/1", "b4d88a7c8b43584cef238781e958ded1b0301760566a5c496d7d280ff0fb7909", 68, some "act56/s90e/7", some "act56/s90e"⟩,
  ⟨"act56-r70ead11febd5ec74", "act56/s90e/1", "b4d88a7c8b43584cef238781e958ded1b0301760566a5c496d7d280ff0fb7909", 68, some "act56/s90e/8", some "act56/s90e"⟩,
  ⟨"act56-r206ef15e74884080", "act56/s90e/1", "b4d88a7c8b43584cef238781e958ded1b0301760566a5c496d7d280ff0fb7909", 68, some "act56/s90e/9", some "act56/s90e"⟩,
  ⟨"act56-ra9c79a3a6243b3d4", "act56/s90e/4", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 69, some "act56/s90e/3", some "act56/s90e"⟩,
  ⟨"act56-raa80a393beb8834d", "act56/s90e/5", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 69, some "act56/s90e/3", some "act56/s90e"⟩,
  ⟨"act56-ra808fb2b8890cc22", "act56/s90e/6", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 69, some "act56/s90e/2", some "act56/s90e"⟩,
  ⟨"act56-r75079f13d4efcea0", "act56/s90e/7", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 69, some "act56/s90e/3", some "act56/s90e"⟩,
  ⟨"act56-r6ff3a0420a5c63eb", "act56/s90e/10", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 69, some "act56/s90e/1", some "act56/s90e"⟩
]
theorem refs_Act56_s90e_0_checked : allLive Act56_s90e refs_Act56_s90e_0 = true := by decide

def refs_Act56_s91_0 : List Ref := [
  ⟨"act56-r3daa2041403025a2", "act56/s91/exception2/expl1", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 70, some "act56/s91", some "act56/s91"⟩,
  ⟨"act56-r894c651c1a636321", "act56/s91/exception2/expl3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 71, some "act56/s91", some "act56/s91"⟩,
  ⟨"act56-ra3ddbc844d57a48f", "act56/s92", "427987b4fc014bf0310ff40ea10ef4fbb44fc766e90bd58568e8d0a2cf9a0ba8", 71, some "act56/s91", some "act56/s91"⟩,
  ⟨"act56-ra37012495c9a09f3", "act56/s100", "564b51a19cc4ccad98e85bd1add93066eef075209dabc982ba965645677c6274", 75, some "act56/s91", some "act56/s91"⟩
]
theorem refs_Act56_s91_0_checked : allLive Act56_s91 refs_Act56_s91_0 = true := by decide

def refs_Act56_s92_0 : List Ref := [
  ⟨"act56-r4f30e3dc4aa1fa13", "act56/s100", "564b51a19cc4ccad98e85bd1add93066eef075209dabc982ba965645677c6274", 75, some "act56/s92", some "act56/s92"⟩
]
theorem refs_Act56_s92_0_checked : allLive Act56_s92 refs_Act56_s92_0 = true := by decide

def refs_Act56_s93_0 : List Ref := [
  ⟨"act56-r02b361a7a0b8bafa", "act56/s100", "564b51a19cc4ccad98e85bd1add93066eef075209dabc982ba965645677c6274", 75, some "act56/s93", some "act56/s93"⟩
]
theorem refs_Act56_s93_0_checked : allLive Act56_s93 refs_Act56_s93_0 = true := by decide

def refs_Act56_s94_0 : List Ref := [
  ⟨"act56-rfb8b86d0a7cff87e", "act56/s100", "564b51a19cc4ccad98e85bd1add93066eef075209dabc982ba965645677c6274", 75, some "act56/s94", some "act56/s94"⟩
]
theorem refs_Act56_s94_0_checked : allLive Act56_s94 refs_Act56_s94_0 = true := by decide

def refs_Act56_s95_0 : List Ref := [
  ⟨"act56-r54550b6861dd72f8", "act56/s100", "564b51a19cc4ccad98e85bd1add93066eef075209dabc982ba965645677c6274", 75, some "act56/s95", some "act56/s95"⟩
]
theorem refs_Act56_s95_0_checked : allLive Act56_s95 refs_Act56_s95_0 = true := by decide

end MyLaw.Refs.Act56
