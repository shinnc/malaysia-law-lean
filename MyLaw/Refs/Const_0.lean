import MyLaw.Data.Const_0
import MyLaw.Data.Const_1
import MyLaw.Data.Const_2
import MyLaw.Data.Const_3
import MyLaw.Data.Const_4
import MyLaw.Data.Const_5

namespace MyLaw.Refs.Const
open MyLaw.Data
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096

def refs_Const_art1_0 : List Ref := [
  ⟨"const-r319e2cb3a9efd73f", "const/art1/3", "82f05e38016bf0e26fc8c16b17016215337fb585cf229d410ca944b566374727", 19, some "const/art1/4", some "const/art1"⟩,
  ⟨"const-r631f59c0c2744cf3", "const/art1/3", "50f75345a9b7c48c500025f672fdb2808ff08d17fc927eeaf8f3d3c644b46837", 19, some "const/art1/2", some "const/art1"⟩
]
theorem refs_Const_art1_0_checked : allLive Const_art1 refs_Const_art1_0 = true := by decide

def refs_Const_const_0 : List Ref := [
  ⟨"const-r60c420921e743826", "const/art1/4", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 19, some "const", some "const"⟩,
  ⟨"const-r1369faae00548368", "const/art1/4", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 19, some "const", some "const"⟩,
  ⟨"const-rcccabdeff9d482d3", "const/art3/4", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 20, some "const", some "const"⟩,
  ⟨"const-r83ec8c554f970eb2", "const/art3/5", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 20, some "const", some "const"⟩,
  ⟨"const-r1c9c50227d6f1e12", "const/art4/1", "178c6f1b838fdf8dddb9ca05683d699b77dcc21559b96a473f11c49579a7497c", 20, some "const", some "const"⟩,
  ⟨"const-rf5d136f6470d2720", "const/art4/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 20, some "const", some "const"⟩,
  ⟨"const-r006f6a508c4174e0", "const/art8/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 26, some "const", some "const"⟩,
  ⟨"const-rf9c47c75ad27e77b", "const/art9/3", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 28, some "const", some "const"⟩,
  ⟨"const-rb46b08826952c8e0", "const/art18/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 41, some "const", some "const"⟩,
  ⟨"const-r2c2b41b8b610df1b", "const/art18/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 41, some "const", some "const"⟩,
  ⟨"const-r3c25d5f664f6b351", "const/art18/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 41, some "const", some "const"⟩,
  ⟨"const-ree4c447f6944d445", "const/art18/3", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 41, some "const", some "const"⟩,
  ⟨"const-r03416e60f2f6eded", "const/art26a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 54, some "const", some "const"⟩,
  ⟨"const-r0f45860264eb8aec", "const/art38/2/c", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 73, some "const", some "const"⟩,
  ⟨"const-r8afc2a1297423f85", "const/art40/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 75, some "const", some "const"⟩,
  ⟨"const-r179880c46b9e9fce", "const/art40/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 75, some "const", some "const"⟩,
  ⟨"const-r4dcdddfb5d5c3c1b", "const/art40/1a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 75, some "const", some "const"⟩,
  ⟨"const-r62b8adfd3335e44c", "const/art40/2/c", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 77, some "const", some "const"⟩,
  ⟨"const-ra5d49805548669f0", "const/art42/12", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 81, some "const", some "const"⟩,
  ⟨"const-rc2490c371be90242", "const/art47/b", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 95, some "const", some "const"⟩
]
theorem refs_Const_const_0_checked : allLive Const_const refs_Const_const_0 = true := by decide

def refs_Const_const_1 : List Ref := [
  ⟨"const-r30d49b5d7b7c5a81", "const/art57/1a/proviso1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 109, some "const", some "const"⟩,
  ⟨"const-r931988898129f64a", "const/art62/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 115, some "const", some "const"⟩,
  ⟨"const-r46d8b6398695333c", "const/art68/5", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 123, some "const", some "const"⟩,
  ⟨"const-r2816525bd3f1f3f7", "const/art71/3", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 127, some "const", some "const"⟩,
  ⟨"const-r72c80eefa7c96658", "const/art71/3", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 127, some "const", some "const"⟩,
  ⟨"const-r8cd9ed4d353b3ce7", "const/art71/4", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 127, some "const", some "const"⟩,
  ⟨"const-r5c915c2917eee1ea", "const/art73", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 131, some "const", some "const"⟩,
  ⟨"const-r084069d738fb1367", "const/art74/3", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 131, some "const", some "const"⟩,
  ⟨"const-r73328b18a7a3e42d", "const/art82", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 139, some "const", some "const"⟩,
  ⟨"const-r56bb83b7f5270666", "const/art89/7", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 153, some "const", some "const"⟩,
  ⟨"const-rfa5fcc9132fa7c59", "const/art90/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 155, some "const", some "const"⟩,
  ⟨"const-rfdb36d6742a1b46a", "const/art90/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 155, some "const", some "const"⟩,
  ⟨"const-r6e5c21bd3dd6531d", "const/art92/8/a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 161, some "const", some "const"⟩,
  ⟨"const-r2ce2166673e4f05a", "const/art94/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 163, some "const", some "const"⟩,
  ⟨"const-r53e561ea1ddb14be", "const/art94/3", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 163, some "const", some "const"⟩,
  ⟨"const-redb17a7e093f3bf6", "const/art97/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 173, some "const", some "const"⟩,
  ⟨"const-r9002e357a128cb2f", "const/art97/4", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 173, some "const", some "const"⟩,
  ⟨"const-r4e1cc381efb021c6", "const/art108/4/h", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 183, some "const", some "const"⟩,
  ⟨"const-re34d25e43bd4d7f6", "const/art113/7", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 201, some "const", some "const"⟩,
  ⟨"const-r47083873795ca57c", "const/art113/8", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 201, some "const", some "const"⟩
]
theorem refs_Const_const_1_checked : allLive Const_const refs_Const_const_1 = true := by decide

def refs_Const_const_2 : List Ref := [
  ⟨"const-r8ac6d5017ec7fd8f", "const/art122/1a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 215, some "const", some "const"⟩,
  ⟨"const-rbc69769e3c18ff0e", "const/art125a/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 227, some "const", some "const"⟩,
  ⟨"const-r649d6dd7104daec5", "const/art125a/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 227, some "const", some "const"⟩,
  ⟨"const-r9aee6b06f6e3e464", "const/art128/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 229, some "const", some "const"⟩,
  ⟨"const-r36a4431414d56368", "const/art130", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 229, some "const", some "const"⟩,
  ⟨"const-r9c66a03780f5ef77", "const/art131a/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 231, some "const", some "const"⟩,
  ⟨"const-r02b17a740ec34a4a", "const/art131a/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 231, some "const", some "const"⟩,
  ⟨"const-rddc168bb2019ea6a", "const/art132/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 231, some "const", some "const"⟩,
  ⟨"const-racabbca42950a238", "const/art132/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 231, some "const", some "const"⟩,
  ⟨"const-r0f337c426ec336e8", "const/art132/2a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 233, some "const", some "const"⟩,
  ⟨"const-r809e6bcfcc45efd8", "const/art132/3/d", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 233, some "const", some "const"⟩,
  ⟨"const-r4d311690dda3f43f", "const/art137/4", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 241, some "const", some "const"⟩,
  ⟨"const-rc7f5a277203ec1b9", "const/art144/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 257, some "const", some "const"⟩,
  ⟨"const-rfe201dbf63816480", "const/art144/8", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 261, some "const", some "const"⟩,
  ⟨"const-rf10cd8c2b4f1d6f3", "const/art145/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 261, some "const", some "const"⟩,
  ⟨"const-r875559b72d835dd7", "const/art148/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 269, some "const", some "const"⟩,
  ⟨"const-r90bac3276b56fb70", "const/art150/4", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 275, some "const", some "const"⟩,
  ⟨"const-rf858422b161ec658", "const/art150/5", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 275, some "const", some "const"⟩,
  ⟨"const-r1c9a80e507683073", "const/art150/5", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 275, some "const", some "const"⟩,
  ⟨"const-re1a617f51f29aa81", "const/art150/6", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 275, some "const", some "const"⟩
]
theorem refs_Const_const_2_checked : allLive Const_const refs_Const_const_2 = true := by decide

def refs_Const_const_3 : List Ref := [
  ⟨"const-r6a10297b2fb95b76", "const/art150/6a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 277, some "const", some "const"⟩,
  ⟨"const-r34c4b603f24a2784", "const/art150/8", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 277, some "const", some "const"⟩,
  ⟨"const-ra7dc66de5c58ebcf", "const/art153/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 283, some "const", some "const"⟩,
  ⟨"const-rd593586a04f37171", "const/art153/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 283, some "const", some "const"⟩,
  ⟨"const-rd580d2716502a12a", "const/art153/4", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 283, some "const", some "const"⟩,
  ⟨"const-r5a51c413a1010e48", "const/art153/8", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 285, some "const", some "const"⟩,
  ⟨"const-r59da789ce794b2c6", "const/art153/8a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 287, some "const", some "const"⟩,
  ⟨"const-r09ebf431cf2d0b76", "const/art155/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 287, some "const", some "const"⟩,
  ⟨"const-r902c2d7db5d3bf40", "const/art159/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 289, some "const", some "const"⟩,
  ⟨"const-rbfb44fe75fd11f40", "const/art159/3", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 291, some "const", some "const"⟩,
  ⟨"const-re5f3a883a235f176", "const/art159/4/b", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 291, some "const", some "const"⟩,
  ⟨"const-r556f2e7199e373ee", "const/art159/4/bb", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 291, some "const", some "const"⟩,
  ⟨"const-rb1ec02b08593c099", "const/art159a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 291, some "const", some "const"⟩,
  ⟨"const-rbe59c81082d0b4e8", "const/art159a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 291, some "const", some "const"⟩,
  ⟨"const-rc8d5104a795db925", "const/art159a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 291, some "const", some "const"⟩,
  ⟨"const-r87d4356764614501", "const/art160/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 293, some "const", some "const"⟩,
  ⟨"const-r01b8c238eafdfbdc", "const/art160/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 293, some "const", some "const"⟩,
  ⟨"const-rc332cd8af5283b0c", "const/art160/2/def-written-law", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 301, some "const", some "const"⟩,
  ⟨"const-rabc8408e27851d14", "const/art160/3", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 301, some "const", some "const"⟩,
  ⟨"const-r4a203caf140e295f", "const/art160/3", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 301, some "const", some "const"⟩
]
theorem refs_Const_const_3_checked : allLive Const_const refs_Const_const_3 = true := by decide

def refs_Const_const_4 : List Ref := [
  ⟨"const-r96f768c764634a82", "const/art160/4", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 303, some "const", some "const"⟩,
  ⟨"const-r7850872dcd79425e", "const/art160/5", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 303, some "const", some "const"⟩,
  ⟨"const-r20b467a370271806", "const/art160/6", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 303, some "const", some "const"⟩,
  ⟨"const-r71602f85f44ace3d", "const/art160/7", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 303, some "const", some "const"⟩,
  ⟨"const-r6b43ff0bd73dbba7", "const/art160a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 303, some "const", some "const"⟩,
  ⟨"const-rfa685a342a62698f", "const/art160a", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 303, some "const", some "const"⟩,
  ⟨"const-r37362cb30a329c36", "const/art160a", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 303, some "const", some "const"⟩,
  ⟨"const-r047c6d949782a32d", "const/art160b", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 305, some "const", some "const"⟩,
  ⟨"const-r8970929d37498d5d", "const/art160b", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 305, some "const", some "const"⟩,
  ⟨"const-r5af3892417b9ffe8", "const/art161e/1", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 309, some "const", some "const"⟩,
  ⟨"const-rc91f14bccbb27d09", "const/art161e/1", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 309, some "const", some "const"⟩,
  ⟨"const-ra824197d23dc7c91", "const/art161e/1", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 309, some "const", some "const"⟩,
  ⟨"const-r3eda455eeb986c07", "const/art161e/2", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 311, some "const", some "const"⟩,
  ⟨"const-reec55704c788eb38", "const/art161e/2", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 311, some "const", some "const"⟩,
  ⟨"const-r7492cce8e6a5d310", "const/art161e/2/a", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 311, some "const", some "const"⟩,
  ⟨"const-rf13cb5f175a16063", "const/art161e/2/b", "d1bd4299dd0e637b5634bb955202a6dc3b5e7db9444f0949772506de3932196f", 311, some "const", some "const"⟩,
  ⟨"const-r9af2b3f27e7f838f", "const/art161e/3", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 311, some "const", some "const"⟩,
  ⟨"const-r6875308b8b7bf544", "const/art161e/4", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 311, some "const", some "const"⟩,
  ⟨"const-r0342e698a3bc2309", "const/art162/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 313, some "const", some "const"⟩,
  ⟨"const-rc4074147427423d2", "const/art162/6", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 315, some "const", some "const"⟩
]
theorem refs_Const_const_4_checked : allLive Const_const refs_Const_const_4 = true := by decide

def refs_Const_const_5 : List Ref := [
  ⟨"const-r9b7d8c61a69a6d18", "const/art166/3", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 315, some "const", some "const"⟩,
  ⟨"const-r2249ac6a77965a55", "const/art176/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 325, some "const", some "const"⟩,
  ⟨"const-rd2299a419c7a2486", "const/art180/2", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 327, some "const", some "const"⟩,
  ⟨"const-r8a6271b4902a8729", "const/art181/1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 327, some "const", some "const"⟩,
  ⟨"const-r8ffa121d7a71fcd4", "const/art182/4", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 329, some "const", some "const"⟩,
  ⟨"const-r5aab91a68ca2996d", "const/schedule5/item5", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 355, some "const", some "const"⟩,
  ⟨"const-rc5d30945c9789134", "const/schedule5/item9", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 355, some "const", some "const"⟩,
  ⟨"const-r30ec2f3709558b8b", "const/schedule8/parti/item1/1", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 359, some "const", some "const"⟩,
  ⟨"const-ra05911466ad351bd", "const/schedule8/parti/item1/1", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 359, some "const", some "const"⟩,
  ⟨"const-r255c257c148ecb18", "const/schedule8/parti/item1/1a", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 361, some "const", some "const"⟩,
  ⟨"const-ra08473e04b40164e", "const/schedule8/parti/item1/2", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 361, some "const", some "const"⟩,
  ⟨"const-ra7ddb913485a4737", "const/schedule8/parti/item1/3/b", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 361, some "const", some "const"⟩,
  ⟨"const-r4a7fbcd94e8ed054", "const/schedule8/parti/item2/3", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 363, some "const", some "const"⟩,
  ⟨"const-r45800625f2eb75fd", "const/schedule8/parti/item2/4", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 363, some "const", some "const"⟩,
  ⟨"const-r6cea77a3b5c082eb", "const/schedule8/parti/item5", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 365, some "const", some "const"⟩,
  ⟨"const-rd9932b9ff1c62910", "const/schedule8/parti/item5", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 365, some "const", some "const"⟩,
  ⟨"const-raf98ef8aff8c969f", "const/schedule8/parti/item18", "54fd4753b05be6e5e1176b568dfacc49c009fdc27395f925665dda5effa09e11", 377, some "const", some "const"⟩,
  ⟨"const-rfead7b48840dcdbb", "const/schedule8/parti/item18", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 377, some "const", some "const"⟩,
  ⟨"const-rd8cb7677062e2c67", "const/schedule8/parti/item19/1", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 377, some "const", some "const"⟩,
  ⟨"const-ra3968d5ae4a4906c", "const/schedule8/parti/item19/5/b", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 379, some "const", some "const"⟩
]
theorem refs_Const_const_5_checked : allLive Const_const refs_Const_const_5 = true := by decide

def refs_Const_const_6 : List Ref := [
  ⟨"const-r458ed2ab02fdde0d", "const/schedule8/parti/item19/6", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 379, some "const", some "const"⟩,
  ⟨"const-r3c5f2873c9626b3a", "const/schedule8/parti/item19b/1", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 381, some "const", some "const"⟩,
  ⟨"const-r59f4de1311da5706", "const/schedule8/parti/item19d/1", "1d8b415dd9525459fb766c7a9f2f4cb3bf41ed4459ca97f2eb14f9e41692ba13", 383, some "const", some "const"⟩,
  ⟨"const-rbab5328829d609be", "const/schedule8/partii/item20/3", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 383, some "const", some "const"⟩,
  ⟨"const-rb689670e8e760691", "const/schedule8/partii/item20/4", "1e3fda361874c9088e442329158ce103c7ec8cf24fd5132bbb536303a0f14d18", 383, some "const", some "const"⟩,
  ⟨"const-re8e7ae1b588bc44b", "const/schedule8/partii/item21/1/b", "cf9d8ae41ff5cbba88d493ecb8cda937ec198afb8d4f083f4bad7a9cab5ab66f", 385, some "const", some "const"⟩,
  ⟨"const-r18f424d890583cf1", "const/schedule9/listii/item1", "d1bd4299dd0e637b5634bb955202a6dc3b5e7db9444f0949772506de3932196f", 397, some "const", some "const"⟩,
  ⟨"const-r339c2d025e1b0f09", "const/schedule9/listiia/item13", "d1bd4299dd0e637b5634bb955202a6dc3b5e7db9444f0949772506de3932196f", 401, some "const", some "const"⟩,
  ⟨"const-r4ea6eea732378b99", "const/schedule13/parti/item1", "81781082734a41d1dabfce61a41fed20b8156f30ea0fc1bf3a222fc387a2d2e8", 424, some "const", some "const"⟩
]
theorem refs_Const_const_6_checked : allLive Const_const refs_Const_const_6 = true := by decide

def refs_Const_art3_0 : List Ref := [
  ⟨"const-r7c3892b48bdf8005", "const/art3/4", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 20, some "const/art3", some "const/art3"⟩
]
theorem refs_Const_art3_0_checked : allLive Const_art3 refs_Const_art3_0 = true := by decide

def refs_Const_art9_0 : List Ref := [
  ⟨"const-r10c2b2566d025880", "const/art4/2/a", "87a8784a5c9da89e9a4f87ff04301120164ab34411c269b282bc6866f648afa2", 20, some "const/art9/2", some "const/art9"⟩,
  ⟨"const-rcbcb0ffa5bddd271", "const/art9/2", "ac0968ebe1b5fff16269410e5d50d12efbf770367362aa3bd66e9cc61e59dcd6", 28, some "const/art9/3", some "const/art9"⟩,
  ⟨"const-rffe236ee066a58eb", "const/art9/3", "50f75345a9b7c48c500025f672fdb2808ff08d17fc927eeaf8f3d3c644b46837", 28, some "const/art9/2", some "const/art9"⟩,
  ⟨"const-r3c67822a0b5a8332", "const/art149/1/f", "ba2e152f43ddb49b20fa9f1033074df77e474a0c741637df67e6269263289483", 271, some "const/art9", some "const/art9"⟩
]
theorem refs_Const_art9_0_checked : allLive Const_art9 refs_Const_art9_0 = true := by decide

def refs_Const_art10_0 : List Ref := [
  ⟨"const-r9572bed0345e9fa2", "const/art4/2/b", "802ae73392c360ce25fdb53d9a066bce021f42e904b79596cb351a6e98e85eb1", 23, some "const/art10/2", some "const/art10"⟩,
  ⟨"const-rc1acf342c15f2759", "const/art10/1", "3311137fcf0b8b4e60fd945b538b075fcdcab047325779b6306e54de7782be0e", 28, some "const/art10/2", some "const/art10"⟩,
  ⟨"const-r002c0c90fcbe5c3e", "const/art10/1", "3311137fcf0b8b4e60fd945b538b075fcdcab047325779b6306e54de7782be0e", 28, some "const/art10/3", some "const/art10"⟩,
  ⟨"const-re062e133355e6faf", "const/art10/1", "3311137fcf0b8b4e60fd945b538b075fcdcab047325779b6306e54de7782be0e", 28, some "const/art10/3a", some "const/art10"⟩,
  ⟨"const-rd1f7a2f19c873eb3", "const/art10/1", "3311137fcf0b8b4e60fd945b538b075fcdcab047325779b6306e54de7782be0e", 28, some "const/art10/4", some "const/art10"⟩,
  ⟨"const-r876e9622bbef8454", "const/art10/2/a", "b0366f33b51beb877e917225498994018e0257689856b8cba0dcbf2bad17d099", 30, some "const/art10/1/a", some "const/art10"⟩,
  ⟨"const-r8131b8022d6bb241", "const/art10/2/b", "998b46076780e8a6035f4c83421cb7b1e890e17f0fec578f2f475881a5edd389", 30, some "const/art10/1/b", some "const/art10"⟩,
  ⟨"const-r2496d58ca616c271", "const/art10/2/c", "ccd40cbeec39e648a66f48526de2649286416d4124a5318efa4fd014e3a4ff6b", 30, some "const/art10/1/c", some "const/art10"⟩,
  ⟨"const-r39b7506192a07b57", "const/art10/3", "ccd40cbeec39e648a66f48526de2649286416d4124a5318efa4fd014e3a4ff6b", 30, some "const/art10/1/c", some "const/art10"⟩,
  ⟨"const-r3e9326a2cbfa48d2", "const/art10/3a", "9fbf5d1a505910593cdbec0f58da4f3e788a4b355fe2d85df397c95c751c6fd5", 30, some "const/art10/2/c", some "const/art10"⟩,
  ⟨"const-ra09cc352b9ef8985", "const/art10/3a", "ac0968ebe1b5fff16269410e5d50d12efbf770367362aa3bd66e9cc61e59dcd6", 30, some "const/art10/3", some "const/art10"⟩,
  ⟨"const-rc775e094c11dfcb2", "const/art10/3a", "ccd40cbeec39e648a66f48526de2649286416d4124a5318efa4fd014e3a4ff6b", 30, some "const/art10/1/c", some "const/art10"⟩,
  ⟨"const-rb17fd441907bbe4a", "const/art10/4", "a85ed8dd1e0b58121ea7f5da91deb308adca7761a047337627016abc8443f735", 30, some "const/art10/2/a", some "const/art10"⟩,
  ⟨"const-r45d5ba1d67326d2b", "const/art63/4", "9d45fccc253479e66d95dab7d84231cd1ece8e39e0b3e5dc3ed006bb0296b4d0", 115, some "const/art10/4", some "const/art10"⟩,
  ⟨"const-rd51a13743834bf1f", "const/art72/4", "9d45fccc253479e66d95dab7d84231cd1ece8e39e0b3e5dc3ed006bb0296b4d0", 129, some "const/art10/4", some "const/art10"⟩,
  ⟨"const-r0665c27891bcf2c5", "const/art149/1/f", "ba2e152f43ddb49b20fa9f1033074df77e474a0c741637df67e6269263289483", 271, some "const/art10", some "const/art10"⟩,
  ⟨"const-rae318892a83b7174", "const/art159/3", "9d45fccc253479e66d95dab7d84231cd1ece8e39e0b3e5dc3ed006bb0296b4d0", 291, some "const/art10/4", some "const/art10"⟩,
  ⟨"const-r6075bb3c2b4bbf0f", "const/art159/5", "9d45fccc253479e66d95dab7d84231cd1ece8e39e0b3e5dc3ed006bb0296b4d0", 291, some "const/art10/4", some "const/art10"⟩
]
theorem refs_Const_art10_0_checked : allLive Const_art10 refs_Const_art10_0 = true := by decide

def refs_Const_art4_0 : List Ref := [
  ⟨"const-r563c7317b7e5a4ff", "const/art4/4", "ac0968ebe1b5fff16269410e5d50d12efbf770367362aa3bd66e9cc61e59dcd6", 23, some "const/art4/3", some "const/art4"⟩,
  ⟨"const-r42e45516365f102e", "const/art159a", "adb10c9ca7f68b65dbd1eefbca027c43e0c4591ed6c883ee99f2aa7905463bce", 293, some "const/art4/1", some "const/art4"⟩
]
theorem refs_Const_art4_0_checked : allLive Const_art4 refs_Const_art4_0 = true := by decide

def refs_Const_art5_0 : List Ref := [
  ⟨"const-r30b0d6dd6419d4de", "const/art5/4/proviso1", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 24, some "const/art5/4", some "const/art5"⟩,
  ⟨"const-rb50be1e9bc345552", "const/art5/4/proviso1", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 24, some "const/art5/4", some "const/art5"⟩,
  ⟨"const-r143d77a6b0977eae", "const/art5/4/proviso1", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 24, some "const/art5", some "const/art5"⟩,
  ⟨"const-r564a71c7ae719882", "const/art5/4/proviso2", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 24, some "const/art5/4", some "const/art5"⟩,
  ⟨"const-ra5d30484c14cbe20", "const/art5/4/proviso2", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 24, some "const/art5/4", some "const/art5"⟩,
  ⟨"const-re8278e3eaf764418", "const/art5/5", "bc7a0d42045c74d8bd4cbd1bc9773d4023a29c65b948ecdeb43fdae2a1c32a06", 24, some "const/art5/3", some "const/art5"⟩,
  ⟨"const-r897190b82c581050", "const/art5/5", "bc7a0d42045c74d8bd4cbd1bc9773d4023a29c65b948ecdeb43fdae2a1c32a06", 24, some "const/art5/4", some "const/art5"⟩,
  ⟨"const-rdf482fb3707dceec", "const/art149/1/f", "ba2e152f43ddb49b20fa9f1033074df77e474a0c741637df67e6269263289483", 271, some "const/art5", some "const/art5"⟩
]
theorem refs_Const_art5_0_checked : allLive Const_art5 refs_Const_art5_0 = true := by decide

def refs_Const_art6_0 : List Ref := [
  ⟨"const-re3a4e26f49a77252", "const/art6/3", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 24, some "const/art6", some "const/art6"⟩,
  ⟨"const-r546375bb5c4f5852", "const/art6/4", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 26, some "const/art6", some "const/art6"⟩
]
theorem refs_Const_art6_0_checked : allLive Const_art6 refs_Const_art6_0 = true := by decide

def refs_Const_art8_0 : List Ref := [
  ⟨"const-rf01ca53cf5831676", "const/art8/5", "2ba2c7e6efdcc880a5c6b353f55e41f204d7f70bd7851411c3c50e9ba65c4ed3", 26, some "const/art8", some "const/art8"⟩,
  ⟨"const-r54d4b473284840f6", "const/art12/1", "57ae9c64add116434017e03df8995727ae7e4c3751e2576bdb19072410105143", 32, some "const/art8", some "const/art8"⟩,
  ⟨"const-rbd39ded9fa6fe518", "const/art161a/5", "57ae9c64add116434017e03df8995727ae7e4c3751e2576bdb19072410105143", 307, some "const/art8", some "const/art8"⟩
]
theorem refs_Const_art8_0_checked : allLive Const_art8 refs_Const_art8_0 = true := by decide

def refs_Const_art49a_0 : List Ref := [
  ⟨"const-ra8d794aae41b38a1", "const/art10/3a", "b307fbb911386fbcf6cbb86e17699b6e155001e67bc79c7b7398d512ab2c3e7d", 30, some "const/art49a", some "const/art49a"⟩,
  ⟨"const-r2f29d7e4061908fb", "const/art49a/1", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 99, some "const/art49a", some "const/art49a"⟩,
  ⟨"const-r707cde63348e473f", "const/art49a/1", "ac0968ebe1b5fff16269410e5d50d12efbf770367362aa3bd66e9cc61e59dcd6", 99, some "const/art49a/3", some "const/art49a"⟩,
  ⟨"const-r68a6790683c2e690", "const/art49a/2", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 101, some "const/art49a", some "const/art49a"⟩,
  ⟨"const-r427ae71bb72653e0", "const/art49a/3", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 101, some "const/art49a", some "const/art49a"⟩
]
theorem refs_Const_art49a_0_checked : allLive Const_art49a refs_Const_art49a_0 = true := by decide

def refs_Const_schedule8_0 : List Ref := [
  ⟨"const-rc3772d36bd98a2d6", "const/art10/3a", "28b62021e72474161f810d6f00c9944a910da704500c9db5668cd48566fe4f10", 30, some "const/schedule8/parti/item7a", some "const/schedule8"⟩,
  ⟨"const-r5dae7cb9a7e5579c", "const/art71/4", "b7cd5cdf1e032b16a182b97d1e2bd87652ac0a350d80b4afc23d95c3d6861a28", 127, some "const/schedule8/parti", some "const/schedule8"⟩,
  ⟨"const-r3fc779390d053adc", "const/art71/5", "b7cd5cdf1e032b16a182b97d1e2bd87652ac0a350d80b4afc23d95c3d6861a28", 127, some "const/schedule8/parti", some "const/schedule8"⟩,
  ⟨"const-re365b3ffb977773e", "const/art71/5", "f1e46d9c6b07ada8b70f7496e3dafdf9dbc5e7141e7633cb172f15f3af3f76f7", 127, some "const/schedule8/parti/item2", some "const/schedule8"⟩,
  ⟨"const-rb465d496e065555a", "const/art71/5", "f1e46d9c6b07ada8b70f7496e3dafdf9dbc5e7141e7633cb172f15f3af3f76f7", 127, some "const/schedule8/parti/item4", some "const/schedule8"⟩,
  ⟨"const-r22a41aa1184a8eef", "const/art71/5", "b4273ffdf0f8393ed3c14a9e2d265ade1d94d0abb1e07a01d1691f9d0024d2d4", 127, some "const/schedule8/partii", some "const/schedule8"⟩,
  ⟨"const-r6c1586159d5950e0", "const/art71/5/b", "ec0c726e7895a7d616be9808f136c8b8c49e73cc5328f480c408defe974c3c10", 127, some "const/schedule8/parti/item2", some "const/schedule8"⟩,
  ⟨"const-r3552b08fa34b4309", "const/art160/2/def-enactment", "d613c285c54d5e6090ad54278871ba559a00da06a40bc91d1a1a1804a1e1aa2e", 295, some "const/schedule8", some "const/schedule8"⟩,
  ⟨"const-rc815bc4447c6a888", "const/art160/2/def-legislative-assembly", "d613c285c54d5e6090ad54278871ba559a00da06a40bc91d1a1a1804a1e1aa2e", 297, some "const/schedule8", some "const/schedule8"⟩,
  ⟨"const-rc57b0ff9b837e32f", "const/schedule8/parti/item1a/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 361, some "const/schedule8/parti/item1a/1", some "const/schedule8"⟩,
  ⟨"const-r2ed75b5609855c7d", "const/schedule8/parti/item2/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 363, some "const/schedule8/parti/item2", some "const/schedule8"⟩,
  ⟨"const-r58fd95cc0826d05e", "const/schedule8/parti/item2/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 363, some "const/schedule8/parti/item2", some "const/schedule8"⟩,
  ⟨"const-r3505957e1ce8db9a", "const/schedule8/parti/item2/7", "ed15bde95fc9ec017dd6adafc9303e6ae3cc5e6f7d824ee04a2b3ea80c86d4b2", 363, some "const/schedule8/parti/item2/6", some "const/schedule8"⟩,
  ⟨"const-ref7164d456e59dc3", "const/schedule8/parti/item5", "792c165b6970d8337f6d9964e837f96a44033014481ff724eb09bd30fd225a06", 365, some "const/schedule8/parti/item6", some "const/schedule8"⟩,
  ⟨"const-r54b7253ae1c2722a", "const/schedule8/parti/item5", "d8e438303006ed6ae84784590d6f6b700c98251b686f404d7f9351a8688fc0da", 365, some "const/schedule8", some "const/schedule8"⟩,
  ⟨"const-rb697e2ef208f2f20", "const/schedule8/parti/item6/1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 365, some "const/schedule8/parti/item6", some "const/schedule8"⟩,
  ⟨"const-rfe1f885175effd71", "const/schedule8/parti/item6/2", "63431fade50b95a3734139bc46300f235632d17f1036fa0309900891aadbb6c4", 365, some "const/schedule8/parti/item6/1/d", some "const/schedule8"⟩,
  ⟨"const-ra53293397e55be37", "const/schedule8/parti/item6/2", "63431fade50b95a3734139bc46300f235632d17f1036fa0309900891aadbb6c4", 365, some "const/schedule8/parti/item6/1/e", some "const/schedule8"⟩,
  ⟨"const-rc2faff0026ee91fb", "const/schedule8/parti/item6/2", "b2fade1123926779be62e315d044f45f7367a05982ecfca966e498d0d58964a5", 365, some "const/schedule8/parti/item6/1/d", some "const/schedule8"⟩,
  ⟨"const-r2ee57df3231527ff", "const/schedule8/parti/item6/2", "4ba4530ef32a0fdf420c5dfe64489af4adff911c14b8c89fe524bb163914b263", 365, some "const/schedule8/parti/item6/1/e", some "const/schedule8"⟩
]
theorem refs_Const_schedule8_0_checked : allLive Const_schedule8 refs_Const_schedule8_0 = true := by decide

def refs_Const_schedule8_1 : List Ref := [
  ⟨"const-r6bd7d45d03ad50c2", "const/schedule8/parti/item6/2", "4ba4530ef32a0fdf420c5dfe64489af4adff911c14b8c89fe524bb163914b263", 365, some "const/schedule8/parti/item6/1/e", some "const/schedule8"⟩,
  ⟨"const-rbd8d61241f7a9240", "const/schedule8/parti/item6/2", "326ec812ec8bfa197abc350735fa9036167c09ea0af744e9c34a4f4f4b82396a", 365, some "const/schedule8/parti/item6/1/g", some "const/schedule8"⟩,
  ⟨"const-r04b792c654aadf0e", "const/schedule8/parti/item6/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 367, some "const/schedule8/parti/item6", some "const/schedule8"⟩,
  ⟨"const-r196dd1a2ca6745b8", "const/schedule8/parti/item6/3", "36812c2b54e8ee0716a051a62d55b56a151e9ca0c0863392d768cbeb5b2ad274", 367, some "const/schedule8/parti/item6/1/e", some "const/schedule8"⟩,
  ⟨"const-r10fc6376bd70f627", "const/schedule8/parti/item6/3", "b8a9a9bfc5b4c06bd1c1f89acc1fcde766a5c3dcf86e3d373e5a3bcc603aa173", 367, some "const/schedule8/parti/item6/1/f", some "const/schedule8"⟩,
  ⟨"const-ree152adf1f634f65", "const/schedule8/parti/item6/3/a/i", "935c7053841a19116c80fc5df375e2f08cdd92fabf1df4c6d0d93dba00f15201", 367, some "const/schedule8/parti/item6/1/e", some "const/schedule8"⟩,
  ⟨"const-r25d0eaccd1f6c877", "const/schedule8/parti/item6/3/a/ii", "5938756c0e2e5b87a85fcce5a130764ad387d0495a1110005c2e235283675411", 367, some "const/schedule8/parti/item6/1/f", some "const/schedule8"⟩,
  ⟨"const-rc412ce47c22cab62", "const/schedule8/parti/item6/3/b", "306b48314577259f715783d1c78d9f32b37fb6e6e3dfb03e4864d1e431a3413c", 367, some "const/schedule8/parti/item6/3/a", some "const/schedule8"⟩,
  ⟨"const-r00a035be6de0714f", "const/schedule8/parti/item6/3/c", "306b48314577259f715783d1c78d9f32b37fb6e6e3dfb03e4864d1e431a3413c", 367, some "const/schedule8/parti/item6/3/a", some "const/schedule8"⟩,
  ⟨"const-rfd904ade3afbda96", "const/schedule8/parti/item6/3/c", "a04fb98f6bea532ab4a9f9b663d3c8842e8e67058d632b62bbc2781f0cad4f9b", 367, some "const/schedule8/parti/item6/3/b", some "const/schedule8"⟩,
  ⟨"const-r9cd4b20206a5aeef", "const/schedule8/parti/item6/4", "fb54422ebc795fa30ddeb7f6e93f43b82685108e7414d8ae7ed2142519fcab26", 367, some "const/schedule8/parti/item6/3", some "const/schedule8"⟩,
  ⟨"const-r7a4e9664e2191d50", "const/schedule8/parti/item6/4", "bdaed1d9736e199a4deb453c36dd1f545e900691b5ad976fb2eaa1564105369a", 367, some "const/schedule8/parti/item6/1/e", some "const/schedule8"⟩,
  ⟨"const-rfedd7df37a138b6b", "const/schedule8/parti/item6/4", "bdaed1d9736e199a4deb453c36dd1f545e900691b5ad976fb2eaa1564105369a", 367, some "const/schedule8/parti/item6/1/f", some "const/schedule8"⟩,
  ⟨"const-r7ac89064a9ab5923", "const/schedule8/parti/item7a/1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 367, some "const/schedule8/parti/item7a", some "const/schedule8"⟩,
  ⟨"const-rdf91db05a1c357cf", "const/schedule8/parti/item7a/1", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 367, some "const/schedule8/parti/item7a/3", some "const/schedule8"⟩,
  ⟨"const-re4b6a64be31c5d3f", "const/schedule8/parti/item7a/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 369, some "const/schedule8/parti/item7a", some "const/schedule8"⟩,
  ⟨"const-rc9e0f375b173ac61", "const/schedule8/parti/item7a/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 369, some "const/schedule8/parti/item7a", some "const/schedule8"⟩,
  ⟨"const-r47c4250597fdcf01", "const/schedule8/parti/item7a/4", "0a58198601a82e33ecc8a7b6c660ae80bccc0efb650c66b0cb8480f7f860cc56", 369, some "const/schedule8/parti/item9/5", some "const/schedule8"⟩,
  ⟨"const-r38d496bb8675c0dc", "const/schedule8/parti/item8/1/proviso1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 369, some "const/schedule8/parti/item8", some "const/schedule8"⟩,
  ⟨"const-r33a0b75697b77f0e", "const/schedule8/parti/item8/2", "57dbde874a774e6cde3273ddcdb67e267666995aa1a912314b84b76b22ad9194", 369, some "const/schedule8/parti/item6/1/e", some "const/schedule8"⟩
]
theorem refs_Const_schedule8_1_checked : allLive Const_schedule8 refs_Const_schedule8_1 = true := by decide

def refs_Const_schedule8_2 : List Ref := [
  ⟨"const-r4c97a259b38094b0", "const/schedule8/parti/item8/2", "7ae9ab8b3013716c287537e850711031891157fa42d21a58dc39d32afce91294", 369, some "const/schedule8/parti/item6/1/f", some "const/schedule8"⟩,
  ⟨"const-re8881d8e5a58c4d7", "const/schedule8/parti/item8/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 369, some "const/schedule8/parti/item8/1", some "const/schedule8"⟩,
  ⟨"const-ra26339417e5b2deb", "const/schedule8/parti/item8/2", "3ad469535d18fe75114d5f51b46812303d319c5322209fbf328e8d1b2e68ebb8", 369, some "const/schedule8/parti/item6/3", some "const/schedule8"⟩,
  ⟨"const-r6ea2f8eb89f10407", "const/schedule8/parti/item9/5/proviso1", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 371, some "const/schedule8/parti/item9/3", some "const/schedule8"⟩,
  ⟨"const-rab3cedb37667d276", "const/schedule8/parti/item10/1b/proviso1", "a04fb98f6bea532ab4a9f9b663d3c8842e8e67058d632b62bbc2781f0cad4f9b", 371, some "const/schedule8/parti/item10/1b/b", some "const/schedule8"⟩,
  ⟨"const-r8d3b33b185e41fff", "const/schedule8/parti/item10/1b/proviso1", "1143ba57494ab8bf80e682431bf81e424b6a53f23f58c0b73d90b6b73f32f4b0", 371, some "const/schedule8/parti/item2", some "const/schedule8"⟩,
  ⟨"const-r03cbe4a7e758f106", "const/schedule8/parti/item10/2/b", "54562f3e0838a774baf82d1a204d22d61e0cc6cc8366d87583415fa7f3870da4", 371, some "const/schedule8/parti/item10/1b/b", some "const/schedule8"⟩,
  ⟨"const-re7135fdbcbeef1df", "const/schedule8/parti/item10/2/c", "609bf75c1f65cd9b27a9e2b45dd2e68658190ece21673cfd4e6cd787a0752201", 371, some "const/schedule8/parti/item10/4", some "const/schedule8"⟩,
  ⟨"const-rbe9993b870fb36ff", "const/schedule8/parti/item10/5", "609bf75c1f65cd9b27a9e2b45dd2e68658190ece21673cfd4e6cd787a0752201", 373, some "const/schedule8/parti/item10/4", some "const/schedule8"⟩,
  ⟨"const-rffea66a5908c5a32", "const/schedule8/parti/item11/2b", "fe031e25fffedb0cbe5c6be5e182868416e911bee72eee502bc0ec5e503d2528", 373, some "const/schedule8/parti/item11/2a", some "const/schedule8"⟩,
  ⟨"const-r7da7ae4428b11f6e", "const/schedule8/parti/item11/3", "d969ce01d34f56745c5d6b0b416a8c1831a4618588cdf4898cde44fc99cfedd1", 373, some "const/schedule8/parti/item11/2b", some "const/schedule8"⟩,
  ⟨"const-ra2c2eec15fb07fa8", "const/schedule8/parti/item14/1", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 375, some "const/schedule8/parti/item14/3", some "const/schedule8"⟩,
  ⟨"const-rc249dc3b4e2ff0db", "const/schedule8/parti/item14/2/b", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 375, some "const/schedule8/parti/item14/3", some "const/schedule8"⟩,
  ⟨"const-rf682f3c77c708822", "const/schedule8/parti/item14/3", "807ce1de93e07bd8a1b94f3280148a2a7f285e861dc1d730b0e590f79cd163f3", 375, some "const/schedule8/parti/item14/2/b", some "const/schedule8"⟩,
  ⟨"const-rfb4f0966f60009f3", "const/schedule8/parti/item15", "f68ac8276daba5c722e02420bd487f64c578bb47156904e50e3aa5137bb890e0", 375, some "const/schedule8/parti/item14/3/a", some "const/schedule8"⟩,
  ⟨"const-re71ef3e044d4084d", "const/schedule8/parti/item15", "f68ac8276daba5c722e02420bd487f64c578bb47156904e50e3aa5137bb890e0", 375, some "const/schedule8/parti/item14/3/b", some "const/schedule8"⟩,
  ⟨"const-r7c411a75a6f06f34", "const/schedule8/parti/item17/1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 377, some "const/schedule8/parti/item17", some "const/schedule8"⟩,
  ⟨"const-rcbc648469274c59d", "const/schedule8/parti/item17/3", "c9cfdc30e3d8a286f55499a24cc14730f7c57683b251c44f03b703b8a0de7adc", 377, some "const/schedule8/parti/item17/1", some "const/schedule8"⟩,
  ⟨"const-r2f0a94a1ea0161a5", "const/schedule8/parti/item17/3", "55feeef63c4de1a2b007098df18c22c7842c5dcc12fddf3a72b47a2dfa3eb84d", 377, some "const/schedule8/parti/item14/3/a", some "const/schedule8"⟩,
  ⟨"const-r0df40768c05ea177", "const/schedule8/parti/item17/3", "55feeef63c4de1a2b007098df18c22c7842c5dcc12fddf3a72b47a2dfa3eb84d", 377, some "const/schedule8/parti/item14/3/b", some "const/schedule8"⟩
]
theorem refs_Const_schedule8_2_checked : allLive Const_schedule8 refs_Const_schedule8_2 = true := by decide

def refs_Const_schedule8_3 : List Ref := [
  ⟨"const-r3cb8f64f187ec7fe", "const/schedule8/parti/item17/3", "55feeef63c4de1a2b007098df18c22c7842c5dcc12fddf3a72b47a2dfa3eb84d", 377, some "const/schedule8/parti/item14/3/c", some "const/schedule8"⟩,
  ⟨"const-re385d43e8c736962", "const/schedule8/parti/item19/1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 377, some "const/schedule8/parti/item19", some "const/schedule8"⟩,
  ⟨"const-raa96b44ae1839e94", "const/schedule8/parti/item19/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 379, some "const/schedule8/parti/item19", some "const/schedule8"⟩,
  ⟨"const-rcea35910c33ae03c", "const/schedule8/parti/item19/4", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 379, some "const/schedule8/parti/item19/4", some "const/schedule8"⟩,
  ⟨"const-r845fb8455147ab75", "const/schedule8/parti/item19/5", "609bf75c1f65cd9b27a9e2b45dd2e68658190ece21673cfd4e6cd787a0752201", 379, some "const/schedule8/parti/item19/4", some "const/schedule8"⟩,
  ⟨"const-r0a655018ea653ceb", "const/schedule8/parti/item19/5/a", "a92886d4ce83fff9424a4497486bc3f3f0716e07ba354cced508c172163237db", 379, some "const/schedule8/parti/item4", some "const/schedule8"⟩,
  ⟨"const-r6b4b9b1db1dcba29", "const/schedule8/parti/item19/5/a", "a92886d4ce83fff9424a4497486bc3f3f0716e07ba354cced508c172163237db", 379, some "const/schedule8/partii/item21", some "const/schedule8"⟩,
  ⟨"const-r97112ab2f3b9def9", "const/schedule8/parti/item19/5/b", "2192fc26937d4842ec09281f566b0f19d61b3c87f09fc4dde8ebc1af20ff4a99", 379, some "const/schedule8/parti/item4", some "const/schedule8"⟩,
  ⟨"const-re2dda7024a522062", "const/schedule8/parti/item19/6", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 379, some "const/schedule8/parti/item19", some "const/schedule8"⟩,
  ⟨"const-r57c799030c755750", "const/schedule8/parti/item19/7", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 379, some "const/schedule8/parti/item19", some "const/schedule8"⟩,
  ⟨"const-r619db8b8a4a7cddd", "const/schedule8/parti/item19a/4", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 381, some "const/schedule8/parti/item19a/3", some "const/schedule8"⟩,
  ⟨"const-rc55d392d38831f37", "const/schedule8/parti/item19d/2", "be67b07483c859a63922c80e0c74d7dd9d5b7d4606c30248bb7f8b599a769725", 383, some "const/schedule8/parti/item19a/3", some "const/schedule8"⟩,
  ⟨"const-rbd8868bcb47fedbb", "const/schedule8/parti/item19d/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 383, some "const/schedule8/parti/item19d/1", some "const/schedule8"⟩,
  ⟨"const-rab725afd6153df82", "const/schedule8/partii/item20/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 383, some "const/schedule8/partii/item20", some "const/schedule8"⟩,
  ⟨"const-raaa86ed18eb0b5dc", "const/schedule8/partii/item20/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 383, some "const/schedule8/partii/item20", some "const/schedule8"⟩,
  ⟨"const-rd9462203eb409731", "const/schedule8/partii/item20/7", "ed15bde95fc9ec017dd6adafc9303e6ae3cc5e6f7d824ee04a2b3ea80c86d4b2", 383, some "const/schedule8/partii/item20/6", some "const/schedule8"⟩,
  ⟨"const-reef18fa92fafc2fe", "const/schedule8/partii/item20/8", "392b19828a456086a6d00e4d652e3b61060182cd3780011632e1cdd9fc2c77ff", 385, some "const/schedule8/parti/item4", some "const/schedule8"⟩,
  ⟨"const-r62a0250eb79107ff", "const/schedule8/partii/item21/2", "d127d53b33383719ed87e5d54f6e190eeaa9f279d108d0ca652d8a59ef55e830", 385, some "const/schedule8/parti/item6", some "const/schedule8"⟩,
  ⟨"const-r8fcbeeb3f526f427", "const/schedule8/partiii/item22", "d41d387db5a623ce77a96dcb7d46f58010efce9d380edc60cd9f2b6f370ede62", 385, some "const/schedule8/parti", some "const/schedule8"⟩,
  ⟨"const-r9a64a1e14c0ce8ae", "const/schedule8/partiii/item22", "d41d387db5a623ce77a96dcb7d46f58010efce9d380edc60cd9f2b6f370ede62", 385, some "const/schedule8/partii", some "const/schedule8"⟩
]
theorem refs_Const_schedule8_3_checked : allLive Const_schedule8 refs_Const_schedule8_3 = true := by decide

def refs_Const_schedule8_4 : List Ref := [
  ⟨"const-r1c10031a870b39bb", "const/schedule8/partiii/item22", "92f2fffbf2bf8a64930d7d2cb59ccbd14281f47d09d7d30dff35d1dc17c8027a", 385, some "const/schedule8/parti/item1/2/c", some "const/schedule8"⟩,
  ⟨"const-r04b21b27ff35e28c", "const/schedule8/partiii/item22", "92f2fffbf2bf8a64930d7d2cb59ccbd14281f47d09d7d30dff35d1dc17c8027a", 385, some "const/schedule8/parti/item1/2/d", some "const/schedule8"⟩,
  ⟨"const-r8ea50c26ed4fb6ce", "const/schedule8/partiii/item22", "92f2fffbf2bf8a64930d7d2cb59ccbd14281f47d09d7d30dff35d1dc17c8027a", 385, some "const/schedule8/parti/item1/2/e", some "const/schedule8"⟩,
  ⟨"const-r699bf7603aba8abf", "const/schedule8/partiii/item22", "92f2fffbf2bf8a64930d7d2cb59ccbd14281f47d09d7d30dff35d1dc17c8027a", 385, some "const/schedule8/parti/item1/2/f", some "const/schedule8"⟩,
  ⟨"const-rf2dfde7982fbb512", "const/schedule8/partiii/item22", "92f2fffbf2bf8a64930d7d2cb59ccbd14281f47d09d7d30dff35d1dc17c8027a", 385, some "const/schedule8/parti/item1/2/g", some "const/schedule8"⟩,
  ⟨"const-r04b058a5d6b084e6", "const/schedule8/partiii/item22", "ada605aee260c9c2fab25e5823b2ebae534bea595eeecb257b4bb735393ca5c1", 385, some "const/schedule8/parti/item1a", some "const/schedule8"⟩,
  ⟨"const-r24cdf9f8581552d6", "const/schedule8/partiii/item22", "5dee73e61da0485cce30afae4960b9e1a75bbcfff09a8f447bc47c6405d79d8c", 385, some "const/schedule8/parti/item2/4", some "const/schedule8"⟩,
  ⟨"const-rba99a5abe2abdd69", "const/schedule8/partiii/item22", "9a9247c26d960b5c273b3e8679ef2e7902cff87f4657316a46e2c6a80257eceb", 385, some "const/schedule8/parti/item19/2", some "const/schedule8"⟩,
  ⟨"const-r73a08cecd9b45f00", "const/schedule8/partiii/item22", "9a9247c26d960b5c273b3e8679ef2e7902cff87f4657316a46e2c6a80257eceb", 385, some "const/schedule8/parti/item19/6", some "const/schedule8"⟩,
  ⟨"const-r534d7279dc448f87", "const/schedule8/partiii/item22", "d615492948ae677c28d589c883596e3ec4fb200c623d83ce39366b1a742e4d3d", 385, some "const/schedule8/partii/item20/4", some "const/schedule8"⟩,
  ⟨"const-rc38ee2ff6b406d0c", "const/schedule8/partiii/item22", "94a54e208d3ff3b55fadc9d1d068a092d1518bbd02fcf6646d7fcff6a83de408", 385, some "const/schedule8/parti/item14/3", some "const/schedule8"⟩,
  ⟨"const-rf487a2266c9be960", "const/schedule8/partiii/item22", "bc1b46aa81336edf9e1d70fdc28840daa53c530cfdef42922575652597ddc1a8", 385, some "const/schedule8/parti/item19/3", some "const/schedule8"⟩,
  ⟨"const-r893a7ffbbf7e96d7", "const/schedule8/partiii/item23", "3eeb654af46287263651eca15aebcc269389be5be3abb9302855082becd92963", 385, some "const/schedule8/parti", some "const/schedule8"⟩
]
theorem refs_Const_schedule8_4_checked : allLive Const_schedule8 refs_Const_schedule8_4 = true := by decide

def refs_Const_partiii_0 : List Ref := [
  ⟨"const-re81036d5dfca0a60", "const/art10/4", "90042264c40322f32695570a8b1e8adfd5e96ca93226df6f546741bd6b8995b2", 30, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r2508404abeca1dc2", "const/art14/1", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 34, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r4929d7cc73a941ea", "const/art28/1", "f0a9d68feb083cd730a36453a799209bba88c7532565b6c36b5070c02818d7c9", 57, some "const/partiii/chapter2", some "const/partiii"⟩,
  ⟨"const-rfed6b02c1d9277d8", "const/art31", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 63, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-rf2fd708d35f78771", "const/art159/5", "90042264c40322f32695570a8b1e8adfd5e96ca93226df6f546741bd6b8995b2", 291, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r42f6f28480bc9405", "const/schedule2/parti/item1/1", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 333, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r0bfed76c50977ecc", "const/schedule2/parti/item2", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 335, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-reac18f74bce9ca77", "const/schedule2/partii/item1", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 335, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r5e87d9c3c6d43337", "const/schedule2/partiii/item1", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 338, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r47b1188a76a2c542", "const/schedule2/partiii/item2", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 338, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r28e49ddcf3df434b", "const/schedule2/partiii/item4/1", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 338, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r6f0c8e51ed8ada5f", "const/schedule2/partiii/item6", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 338, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r09b0007eef8120c6", "const/schedule2/partiii/item7", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 340, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-rdd1be13ac234d6ba", "const/schedule2/partiii/item10/1/d", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 340, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-ra927787449b7f21e", "const/schedule2/partiii/item16/1/a", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 340, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-rd1d6f69b3f3010f2", "const/schedule2/partiii/item16/2", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 343, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r74473302c5ed6a6e", "const/schedule2/partiii/item17", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 343, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-rcaa7bcc90e9a3465", "const/schedule2/partiii/item19", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 343, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-rdf4f48a5f216637e", "const/schedule2/partiii/item20/1", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 345, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r3e72eeb6c486f423", "const/schedule2/partiii/item20/2", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 345, some "const/partiii", some "const/partiii"⟩
]
theorem refs_Const_partiii_0_checked : allLive Const_partiii refs_Const_partiii_0 = true := by decide

def refs_Const_partiii_1 : List Ref := [
  ⟨"const-rf59757efe86aabec", "const/schedule2/partiii/item20/3", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 345, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-rd87715934d2498b0", "const/schedule2/partiii/item21", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 347, some "const/partiii", some "const/partiii"⟩,
  ⟨"const-r63ab06c5164239da", "const/schedule2/partiii/item22", "cfc67b85d430c7532307ecbd66c6f7482e0bd88f0b046ebab709a799033e956d", 347, some "const/partiii", some "const/partiii"⟩
]
theorem refs_Const_partiii_1_checked : allLive Const_partiii refs_Const_partiii_1 = true := by decide

def refs_Const_art152_0 : List Ref := [
  ⟨"const-r6443d76a72c9f530", "const/art10/4", "1a8547950193a69978990e2005c48ea66c09ccf2ca1fac95e8711ce45db200ce", 30, some "const/art152", some "const/art152"⟩,
  ⟨"const-r51311d52bf1f6eb2", "const/art152/1/proviso1/b", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 279, some "const/art152/1", some "const/art152"⟩,
  ⟨"const-r4e5abf82e3bc3f24", "const/art152/2", "efb6f05c02a00ca2397479b94ff9f7d53059b6cb223bf856255668c930bc56fa", 281, some "const/art152/1", some "const/art152"⟩,
  ⟨"const-rd353cba6c86c781b", "const/art152/3", "efb6f05c02a00ca2397479b94ff9f7d53059b6cb223bf856255668c930bc56fa", 281, some "const/art152/1", some "const/art152"⟩,
  ⟨"const-r78c1a93846e47c79", "const/art152/4", "efb6f05c02a00ca2397479b94ff9f7d53059b6cb223bf856255668c930bc56fa", 281, some "const/art152/1", some "const/art152"⟩,
  ⟨"const-r62b6b123e90f9778", "const/art152/5", "efb6f05c02a00ca2397479b94ff9f7d53059b6cb223bf856255668c930bc56fa", 281, some "const/art152/1", some "const/art152"⟩,
  ⟨"const-r1be1fd1116de606c", "const/art152/6", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 281, some "const/art152", some "const/art152"⟩,
  ⟨"const-r4bb82c0f081cb52e", "const/art159/5", "6f860df339b8d4f0867d468f1a74555ba98e779de4244b9118c6f0b636b1828f", 291, some "const/art152", some "const/art152"⟩,
  ⟨"const-r995b45bdd673d07c", "const/art161/1", "5572dfca443e2ae81d3a491f8554957f7a5a40b2484ef16574a0248eca26452c", 305, some "const/art152/2", some "const/art152"⟩,
  ⟨"const-r849cbc54ebfce7ee", "const/art161/1", "5572dfca443e2ae81d3a491f8554957f7a5a40b2484ef16574a0248eca26452c", 305, some "const/art152/3", some "const/art152"⟩,
  ⟨"const-r7b15c289d707fbe7", "const/art161/1", "5572dfca443e2ae81d3a491f8554957f7a5a40b2484ef16574a0248eca26452c", 305, some "const/art152/4", some "const/art152"⟩,
  ⟨"const-r9e8666668d012ac9", "const/art161/1", "5572dfca443e2ae81d3a491f8554957f7a5a40b2484ef16574a0248eca26452c", 305, some "const/art152/5", some "const/art152"⟩,
  ⟨"const-r68d018e2d28ad1be", "const/art161/5", "e171cca309d2dc5769c3cf35bd05593feba1ca8084faa76d3840907675ec0751", 307, some "const/art152", some "const/art152"⟩
]
theorem refs_Const_art152_0_checked : allLive Const_art152 refs_Const_art152_0 = true := by decide

def refs_Const_art153_0 : List Ref := [
  ⟨"const-ra377b3b235387e14", "const/art10/4", "1a8547950193a69978990e2005c48ea66c09ccf2ca1fac95e8711ce45db200ce", 30, some "const/art153", some "const/art153"⟩,
  ⟨"const-r80c436d1c693b000", "const/art38/5", "c588cb2ce5785d1beab77c001c22933bbdddae71a6feda9c83ad6bdd8bd7703d", 73, some "const/art153", some "const/art153"⟩,
  ⟨"const-r46a1026ba0d45bc7", "const/art153/1", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 281, some "const/art153", some "const/art153"⟩,
  ⟨"const-r295bf4740cc3af54", "const/art153/2", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 283, some "const/art153", some "const/art153"⟩,
  ⟨"const-r01b8769cc5995f36", "const/art153/2", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 283, some "const/art153", some "const/art153"⟩,
  ⟨"const-rab4e8cf3111d56e9", "const/art153/3", "50f75345a9b7c48c500025f672fdb2808ff08d17fc927eeaf8f3d3c644b46837", 283, some "const/art153/2", some "const/art153"⟩,
  ⟨"const-r7ea39e37375229eb", "const/art153/4", "4d5767582a6b699166ed3fd9baa0f4a4c85305e9b4b87d7f423dbe5de12819c8", 283, some "const/art153/1", some "const/art153"⟩,
  ⟨"const-rb9f9450603975810", "const/art153/4", "4d5767582a6b699166ed3fd9baa0f4a4c85305e9b4b87d7f423dbe5de12819c8", 283, some "const/art153/2", some "const/art153"⟩,
  ⟨"const-r3e32c4ae5f295c14", "const/art153/4", "4d5767582a6b699166ed3fd9baa0f4a4c85305e9b4b87d7f423dbe5de12819c8", 283, some "const/art153/3", some "const/art153"⟩,
  ⟨"const-r82ecb0641779a5a6", "const/art153/5", "2ba2c7e6efdcc880a5c6b353f55e41f204d7f70bd7851411c3c50e9ba65c4ed3", 283, some "const/art153", some "const/art153"⟩,
  ⟨"const-r4438b606ff5a47ba", "const/art153/7", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 285, some "const/art153", some "const/art153"⟩,
  ⟨"const-r177b5353f2882cd1", "const/art153/8a", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 287, some "const/art153", some "const/art153"⟩,
  ⟨"const-rcfaab763905c9fb7", "const/art153/9", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 287, some "const/art153", some "const/art153"⟩,
  ⟨"const-r7d873f1f2b4b6a59", "const/art153/9a", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 287, some "const/art153", some "const/art153"⟩,
  ⟨"const-r3a8b123451205d5d", "const/art153/10", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 287, some "const/art153", some "const/art153"⟩,
  ⟨"const-r9bc4f0d0fa871cf2", "const/art159/5", "6f860df339b8d4f0867d468f1a74555ba98e779de4244b9118c6f0b636b1828f", 291, some "const/art153", some "const/art153"⟩,
  ⟨"const-r15c38d2129a8209e", "const/art161a/4", "c588cb2ce5785d1beab77c001c22933bbdddae71a6feda9c83ad6bdd8bd7703d", 307, some "const/art153", some "const/art153"⟩
]
theorem refs_Const_art153_0_checked : allLive Const_art153 refs_Const_art153_0 = true := by decide

def refs_Const_art181_0 : List Ref := [
  ⟨"const-r66ab771639b75075", "const/art10/4", "1a8547950193a69978990e2005c48ea66c09ccf2ca1fac95e8711ce45db200ce", 30, some "const/art181", some "const/art181"⟩,
  ⟨"const-r97129051e304bbd5", "const/art160/2/def-ruler/b", "d0247f403151d4c626a1bbc8592d20d349608f8fc7d7d37690f4a51f4ae6d816", 299, some "const/art181/2", some "const/art181"⟩
]
theorem refs_Const_art181_0_checked : allLive Const_art181 refs_Const_art181_0 = true := by decide

def refs_Const_art11_0 : List Ref := [
  ⟨"const-r1339e567697a7c75", "const/art11/1", "82f05e38016bf0e26fc8c16b17016215337fb585cf229d410ca944b566374727", 30, some "const/art11/4", some "const/art11"⟩,
  ⟨"const-r6cd0d9b761b62d41", "const/art11/5", "2ba2c7e6efdcc880a5c6b353f55e41f204d7f70bd7851411c3c50e9ba65c4ed3", 32, some "const/art11", some "const/art11"⟩
]
theorem refs_Const_art11_0_checked : allLive Const_art11 refs_Const_art11_0 = true := by decide

def refs_Const_art12_0 : List Ref := [
  ⟨"const-r99446ec46bc43491", "const/art12/4", "ac0968ebe1b5fff16269410e5d50d12efbf770367362aa3bd66e9cc61e59dcd6", 34, some "const/art12/3", some "const/art12"⟩
]
theorem refs_Const_art12_0_checked : allLive Const_art12 refs_Const_art12_0 = true := by decide

def refs_Const_schedule2_0 : List Ref := [
  ⟨"const-rd4d7607c085adffb", "const/art14/1/a", "e21f1f15e6f35276728d3a0f6297d92d6d069b837f2400dc31fce7c5400e1d76", 34, some "const/schedule2/parti", some "const/schedule2"⟩,
  ⟨"const-r02eebaa4a0194616", "const/art14/1/b", "89de5c953b5f23afb1ed59bc1c1bc18cb966c3d8038e8d5c3eef9c42c3f24e81", 34, some "const/schedule2/partii", some "const/schedule2"⟩,
  ⟨"const-r4b59979a6637a4fb", "const/art31", "a177d062a84ceb42db0844e4bdb7938d33a7aa90a61030b043ce484adb139405", 63, some "const/schedule2/partiii", some "const/schedule2"⟩,
  ⟨"const-r65e3ec8dc8a99eb2", "const/art39", "628b1b7fa96be8fda4f3a743d6872e47c0c0d1d5afe535063574860a6a029ac4", 75, some "const/schedule2", some "const/schedule2"⟩,
  ⟨"const-r47897049fb1ca02d", "const/art159/4/a", "c268eeec0eb340661845d0ffaabafb7a24c921800d119376a4aef5de0dd7bf89", 291, some "const/schedule2/partiii", some "const/schedule2"⟩,
  ⟨"const-rd6d7e270b3987cb3", "const/schedule2/parti/item1/2", "7231ca4a21024456bc56c56ae17224ba5808149a7145ac135bb500f448589ccc", 333, some "const/schedule2/parti/item1/1/b", some "const/schedule2"⟩,
  ⟨"const-r66fe223d86598f76", "const/schedule2/parti/item1/2", "7231ca4a21024456bc56c56ae17224ba5808149a7145ac135bb500f448589ccc", 333, some "const/schedule2/parti/item1/1/c", some "const/schedule2"⟩,
  ⟨"const-r568a9cdd4ce0ba5f", "const/schedule2/partii/item1/d", "e75bc121344ff64cf3186eb460383c4d92055e11281c4d991e422a82710371b7", 335, some "const/schedule2/partii/item1/d", some "const/schedule2"⟩,
  ⟨"const-r05ef959fb319d90f", "const/schedule2/partii/item1/e", "e75bc121344ff64cf3186eb460383c4d92055e11281c4d991e422a82710371b7", 335, some "const/schedule2/partii/item1/e", some "const/schedule2"⟩,
  ⟨"const-r9bde83e0c5c181df", "const/schedule2/partii/item2/1", "0150e8fd3d2b8edef5e65d9ceeb385d6c6fa0cc507efea7c8e341b68986cd3c7", 335, some "const/schedule2/partii/item1/a", some "const/schedule2"⟩,
  ⟨"const-r65e8aefbb5405c76", "const/schedule2/partii/item2/1", "0150e8fd3d2b8edef5e65d9ceeb385d6c6fa0cc507efea7c8e341b68986cd3c7", 335, some "const/schedule2/partii/item1/d", some "const/schedule2"⟩,
  ⟨"const-r84707f065a141403", "const/schedule2/partii/item2/1", "0150e8fd3d2b8edef5e65d9ceeb385d6c6fa0cc507efea7c8e341b68986cd3c7", 335, some "const/schedule2/partii/item1/e", some "const/schedule2"⟩,
  ⟨"const-r4872b9b753cdbd9a", "const/schedule2/partii/item2/2", "e8edaa4ef082870dfe6a4cfdd6cd64c0367ac840fc4e95457f39577e769ca207", 335, some "const/schedule2/partii/item1", some "const/schedule2"⟩,
  ⟨"const-r1728718be52057dc", "const/schedule2/partii/item2/2", "a04fb98f6bea532ab4a9f9b663d3c8842e8e67058d632b62bbc2781f0cad4f9b", 335, some "const/schedule2/partii/item1/b", some "const/schedule2"⟩,
  ⟨"const-r45383cd1cdc39eed", "const/schedule2/partii/item2/3", "d45afe97a5f20a9e7c1a398b4b33c3ee160b3a9becac66147a32933fb85fd63d", 338, some "const/schedule2/partii/item1/e", some "const/schedule2"⟩,
  ⟨"const-r4218e05f63081634", "const/schedule2/partiii/item1", "31abcca7b2b8c8a7e7ef06fb0df4facc75aafd0659ea8ab21acb7aa3903e6311", 338, some "const/schedule2", some "const/schedule2"⟩,
  ⟨"const-r74b5f74212712296", "const/schedule2/partiii/item4/1", "31abcca7b2b8c8a7e7ef06fb0df4facc75aafd0659ea8ab21acb7aa3903e6311", 338, some "const/schedule2", some "const/schedule2"⟩,
  ⟨"const-r43ea947f4381aa8a", "const/schedule2/partiii/item4/3", "c9cfdc30e3d8a286f55499a24cc14730f7c57683b251c44f03b703b8a0de7adc", 338, some "const/schedule2/partiii/item4/1", some "const/schedule2"⟩,
  ⟨"const-r9c66e21f3daa6c21", "const/schedule2/partiii/item9", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 340, some "const/schedule2/partiii/item9", some "const/schedule2"⟩,
  ⟨"const-r1a485c671105d0aa", "const/schedule2/partiii/item10/1/f", "6d17bbe1176c5445ad568239d6d510bbec429be8919aa4aa689328f7575a734e", 340, some "const/schedule2/partiii/item10/1/a", some "const/schedule2"⟩
]
theorem refs_Const_schedule2_0_checked : allLive Const_schedule2 refs_Const_schedule2_0 = true := by decide

def refs_Const_schedule2_1 : List Ref := [
  ⟨"const-r48239abaf3187c57", "const/schedule2/partiii/item10/1/f", "6d17bbe1176c5445ad568239d6d510bbec429be8919aa4aa689328f7575a734e", 340, some "const/schedule2/partiii/item10/1/b", some "const/schedule2"⟩,
  ⟨"const-ra67b3f7244ce1a72", "const/schedule2/partiii/item10/1/f", "6d17bbe1176c5445ad568239d6d510bbec429be8919aa4aa689328f7575a734e", 340, some "const/schedule2/partiii/item10/1/c", some "const/schedule2"⟩,
  ⟨"const-rbda1315935e45ece", "const/schedule2/partiii/item10/1/f", "6d17bbe1176c5445ad568239d6d510bbec429be8919aa4aa689328f7575a734e", 340, some "const/schedule2/partiii/item10/1/d", some "const/schedule2"⟩,
  ⟨"const-r23ed69b6c80c80fa", "const/schedule2/partiii/item10/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 340, some "const/schedule2/partiii/item10", some "const/schedule2"⟩,
  ⟨"const-rc0da4f9f95eb4a47", "const/schedule2/partiii/item10/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 340, some "const/schedule2/partiii/item10", some "const/schedule2"⟩,
  ⟨"const-r6606571a29192af2", "const/schedule2/partiii/item11", "1bd043bc448dd6074c67276fbda3a04e9dab1f0e27c10d9f97a28df8646aa2a2", 340, some "const/schedule2/partiii/item10", some "const/schedule2"⟩,
  ⟨"const-r79e9e26bc0174fef", "const/schedule2/partiii/item12", "10cf0310974ee2caed25d540e3a8b6f712aee75588d91df491e315bb80f77742", 340, some "const/schedule2/partiii/item11", some "const/schedule2"⟩,
  ⟨"const-r3588356dc22a2fdc", "const/schedule2/partiii/item16/1/c", "792c165b6970d8337f6d9964e837f96a44033014481ff724eb09bd30fd225a06", 343, some "const/schedule2/partiii/item6", some "const/schedule2"⟩,
  ⟨"const-r575c5cf00b128c6e", "const/schedule2/partiii/item16/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 343, some "const/schedule2/partiii/item16", some "const/schedule2"⟩,
  ⟨"const-rdf434fdcea5ad3e3", "const/schedule2/partiii/item17", "a724628fe0bda0b086bf3175bd603919c20b075a6ed50b6721cb69e965e4de54", 343, some "const/schedule2/partiii/item19", some "const/schedule2"⟩,
  ⟨"const-r86b9f82fef2d894d", "const/schedule2/partiii/item18", "d4fad9e169a431a97f06ca97751158a690767da1eb00b88b2e85a1d79ab6755d", 343, some "const/schedule2/partiii/item9", some "const/schedule2"⟩,
  ⟨"const-r750e449627db57fb", "const/schedule2/partiii/item19", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 343, some "const/schedule2/partiii/item19", some "const/schedule2"⟩,
  ⟨"const-r28120e52c4f0f297", "const/schedule2/partiii/item19a", "fa6f058ce68b7403816b66480171b4632f52b8935ca25c9e3353375d24ab4ed5", 343, some "const/schedule2/parti", some "const/schedule2"⟩,
  ⟨"const-r660cfdaedf5089d8", "const/schedule2/partiii/item19a", "fa6f058ce68b7403816b66480171b4632f52b8935ca25c9e3353375d24ab4ed5", 343, some "const/schedule2/partii", some "const/schedule2"⟩,
  ⟨"const-rff84ca1f4e7599d1", "const/schedule2/partiii/item19b", "fa6f058ce68b7403816b66480171b4632f52b8935ca25c9e3353375d24ab4ed5", 345, some "const/schedule2/parti", some "const/schedule2"⟩,
  ⟨"const-r52c8425e9b175a80", "const/schedule2/partiii/item19b", "fa6f058ce68b7403816b66480171b4632f52b8935ca25c9e3353375d24ab4ed5", 345, some "const/schedule2/partii", some "const/schedule2"⟩,
  ⟨"const-r164e2616b7376735", "const/schedule2/partiii/item19b", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 345, some "const/schedule2/partiii/item19b", some "const/schedule2"⟩,
  ⟨"const-r3fd6ab82c39b145e", "const/schedule2/partiii/item19c", "fa6f058ce68b7403816b66480171b4632f52b8935ca25c9e3353375d24ab4ed5", 345, some "const/schedule2/parti", some "const/schedule2"⟩,
  ⟨"const-r6d007915622b280c", "const/schedule2/partiii/item19c", "fa6f058ce68b7403816b66480171b4632f52b8935ca25c9e3353375d24ab4ed5", 345, some "const/schedule2/partii", some "const/schedule2"⟩,
  ⟨"const-rfd95b12158c4276b", "const/schedule2/partiii/item20/2/c", "5653f986202af59725891a66993567370144d6d3530fca2cfec23fd7b608e23d", 345, some "const/schedule2/partiii/item20/2/c", some "const/schedule2"⟩
]
theorem refs_Const_schedule2_1_checked : allLive Const_schedule2 refs_Const_schedule2_1 = true := by decide

def refs_Const_schedule2_2 : List Ref := [
  ⟨"const-r114ac8e1d2bc6260", "const/schedule2/partiii/item20/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 345, some "const/schedule2/partiii/item20/1", some "const/schedule2"⟩,
  ⟨"const-r2f8294114a58dcac", "const/schedule2/partiii/item20/4", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 347, some "const/schedule2/partiii/item20", some "const/schedule2"⟩,
  ⟨"const-r7854cb159d15481e", "const/schedule2/partiii/item20/4", "e086b931a45ce52298639f79a2080b521b846505bbaaee6faff31763dc011a68", 347, some "const/schedule2/partiii/item20/1/d", some "const/schedule2"⟩,
  ⟨"const-r6df09c188762b43f", "const/schedule2/partiii/item20/4", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 347, some "const/schedule2/partiii/item20/3", some "const/schedule2"⟩,
  ⟨"const-r5cbe1b283c9372ca", "const/schedule2/partiii/item22", "31abcca7b2b8c8a7e7ef06fb0df4facc75aafd0659ea8ab21acb7aa3903e6311", 347, some "const/schedule2", some "const/schedule2"⟩,
  ⟨"const-rddf860e07b08a792", "const/schedule2/partiii/item22", "31abcca7b2b8c8a7e7ef06fb0df4facc75aafd0659ea8ab21acb7aa3903e6311", 347, some "const/schedule2", some "const/schedule2"⟩
]
theorem refs_Const_schedule2_2_checked : allLive Const_schedule2 refs_Const_schedule2_2 = true := by decide

def refs_Const_art18_0 : List Ref := [
  ⟨"const-r1dfc53ba27a5f54f", "const/art15/1", "5b835eb3d9e1f07170482c9c119448f617dce91c00192078b0287dd61069efa3", 34, some "const/art18", some "const/art18"⟩,
  ⟨"const-r4f986de39a08ddc3", "const/art15/2", "5b835eb3d9e1f07170482c9c119448f617dce91c00192078b0287dd61069efa3", 38, some "const/art18", some "const/art18"⟩,
  ⟨"const-r1caef52bd98d038a", "const/art15/3", "5b835eb3d9e1f07170482c9c119448f617dce91c00192078b0287dd61069efa3", 38, some "const/art18", some "const/art18"⟩,
  ⟨"const-r0829daddf2101748", "const/art15a", "5b835eb3d9e1f07170482c9c119448f617dce91c00192078b0287dd61069efa3", 39, some "const/art18", some "const/art18"⟩,
  ⟨"const-ra8e9bf796a3ff0bc", "const/art16", "5b835eb3d9e1f07170482c9c119448f617dce91c00192078b0287dd61069efa3", 39, some "const/art18", some "const/art18"⟩,
  ⟨"const-ra14a0dba82bf1d0d", "const/art16a", "5b835eb3d9e1f07170482c9c119448f617dce91c00192078b0287dd61069efa3", 39, some "const/art18", some "const/art18"⟩,
  ⟨"const-rf3bad9a585cda687", "const/schedule1", "c325f70a350e0257303860b18f5a946d3f5c0b11ed2993bac38822ec70e66e5d", 333, some "const/art18/1", some "const/art18"⟩
]
theorem refs_Const_art18_0_checked : allLive Const_art18 refs_Const_art18_0 = true := by decide

def refs_Const_art15_0 : List Ref := [
  ⟨"const-r27173a9cc1273ae2", "const/art15/4", "efb6f05c02a00ca2397479b94ff9f7d53059b6cb223bf856255668c930bc56fa", 38, some "const/art15/1", some "const/art15"⟩,
  ⟨"const-r68fc27ff5ef78000", "const/art15/5", "efb6f05c02a00ca2397479b94ff9f7d53059b6cb223bf856255668c930bc56fa", 38, some "const/art15/1", some "const/art15"⟩,
  ⟨"const-r4dcd4c7c2c3a2be0", "const/art15/5/proviso1", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 38, some "const/art15/5", some "const/art15"⟩,
  ⟨"const-r778d00970bd5c867", "const/art24/4", "166b11d09f3280494a4a2940abf71b7c61248a9e3f2c16cf35de08c6354c4ce0", 50, some "const/art15/1", some "const/art15"⟩,
  ⟨"const-r6781247c233264c3", "const/art26/2", "166b11d09f3280494a4a2940abf71b7c61248a9e3f2c16cf35de08c6354c4ce0", 54, some "const/art15/1", some "const/art15"⟩,
  ⟨"const-r13189410564df5d9", "const/art28/1/b", "166b11d09f3280494a4a2940abf71b7c61248a9e3f2c16cf35de08c6354c4ce0", 59, some "const/art15/1", some "const/art15"⟩,
  ⟨"const-r30d56f11473775fb", "const/art28a/3", "166b11d09f3280494a4a2940abf71b7c61248a9e3f2c16cf35de08c6354c4ce0", 61, some "const/art15/1", some "const/art15"⟩,
  ⟨"const-r6fdfdd9d6cd91919", "const/schedule2/partiii/item18", "c5d5557ef744f69322c2f1c6009cee8a1e65898c06f84e961eec3da7fbde9a11", 343, some "const/art15/3", some "const/art15"⟩
]
theorem refs_Const_art15_0_checked : allLive Const_art15 refs_Const_art15_0 = true := by decide

def refs_Const_schedule1_0 : List Ref := [
  ⟨"const-r91be5c5379b64c44", "const/art18/1", "4e6a8d187a549d6cd95f7ad07ba74a490bfc71f1384c4cba508dea21e55fff26", 41, some "const/schedule1", some "const/schedule1"⟩,
  ⟨"const-r855ef1d691ecf0a6", "const/art19/9", "4e6a8d187a549d6cd95f7ad07ba74a490bfc71f1384c4cba508dea21e55fff26", 45, some "const/schedule1", some "const/schedule1"⟩
]
theorem refs_Const_schedule1_0_checked : allLive Const_schedule1 refs_Const_schedule1_0 = true := by decide

def refs_Const_art19_0 : List Ref := [
  ⟨"const-r5dbbeb2bf3397c50", "const/art19/1", "585ceb08e7ff96bfb7cadc8e644abc47831cb36f2daabcdce3d2276e38e93ec0", 41, some "const/art19/9", some "const/art19"⟩,
  ⟨"const-rc9e4fce18b1c3db2", "const/art19/2", "585ceb08e7ff96bfb7cadc8e644abc47831cb36f2daabcdce3d2276e38e93ec0", 45, some "const/art19/9", some "const/art19"⟩,
  ⟨"const-red1b7a9d232a373d", "const/art19/4", "39bd876ef892a6312e5ba1d949b92c4d3ee0b66ee0d2372926c4af4de5372eb3", 45, some "const/art19/1", some "const/art19"⟩,
  ⟨"const-rbe87bec1ba4ffc2f", "const/art19/4", "39bd876ef892a6312e5ba1d949b92c4d3ee0b66ee0d2372926c4af4de5372eb3", 45, some "const/art19/2", some "const/art19"⟩,
  ⟨"const-r6bd6404ae95838ae", "const/art19/4", "50f75345a9b7c48c500025f672fdb2808ff08d17fc927eeaf8f3d3c644b46837", 45, some "const/art19/2", some "const/art19"⟩,
  ⟨"const-r5a1e00e0aa8d4cb0", "const/schedule1", "c325f70a350e0257303860b18f5a946d3f5c0b11ed2993bac38822ec70e66e5d", 333, some "const/art19/9", some "const/art19"⟩
]
theorem refs_Const_art19_0_checked : allLive Const_art19 refs_Const_art19_0 = true := by decide

def refs_Const_art2_0 : List Ref := [
  ⟨"const-r3ba9993fffaa57fe", "const/art22", "00e1ebd2119bd95d47f815ec131c98491cde6109941fd490bfa40b032a147f1f", 48, some "const/art2", some "const/art2"⟩,
  ⟨"const-rb326282318b3cf6c", "const/art113/3", "00e1ebd2119bd95d47f815ec131c98491cde6109941fd490bfa40b032a147f1f", 199, some "const/art2", some "const/art2"⟩,
  ⟨"const-rc89d17358cda996f", "const/art159/6", "bdd0ab0a82a2ea5c1a4dfe3520b0e08093018178952dafcd1008e1b26390c786", 291, some "const/art2/a", some "const/art2"⟩,
  ⟨"const-r76cc3cec2eb89328", "const/schedule8/parti/item19/5/aa", "f20b8e9eae9aac1848c6c2f6e497e2ef4cca5b58622b2908054783ebb3fd00e1", 379, some "const/art2", some "const/art2"⟩
]
theorem refs_Const_art2_0_checked : allLive Const_art2 refs_Const_art2_0 = true := by decide

def refs_Const_art23_0 : List Ref := [
  ⟨"const-re9d6fc377aa26722", "const/art23/2", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 48, some "const/art23", some "const/art23"⟩,
  ⟨"const-r96ac68175fa3e05c", "const/art23/3", "2ba2c7e6efdcc880a5c6b353f55e41f204d7f70bd7851411c3c50e9ba65c4ed3", 48, some "const/art23", some "const/art23"⟩
]
theorem refs_Const_art23_0_checked : allLive Const_art23 refs_Const_art23_0 = true := by decide

def refs_Const_art24_0 : List Ref := [
  ⟨"const-r0f52b266c0640dcb", "const/art24/3a", "50f75345a9b7c48c500025f672fdb2808ff08d17fc927eeaf8f3d3c644b46837", 50, some "const/art24/2", some "const/art24"⟩,
  ⟨"const-r9d09cf91330c8f7f", "const/art24/3a", "50f75345a9b7c48c500025f672fdb2808ff08d17fc927eeaf8f3d3c644b46837", 50, some "const/art24/2", some "const/art24"⟩,
  ⟨"const-r2370c90fc29f7565", "const/art24/3a", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 50, some "const/art24/3a", some "const/art24"⟩,
  ⟨"const-r2e663ec983a5e54a", "const/art26a", "022f59c09d92fb2783fd308ac4c39942793cc1feece3932361ee7f0fd16bbafb", 54, some "const/art24/1", some "const/art24"⟩,
  ⟨"const-r0f22c33b6dc81e59", "const/art27/1", "0b18b77c673c2e6b595534275dff04ade77a38b88374adee1fcce9c72f348a96", 57, some "const/art24", some "const/art24"⟩,
  ⟨"const-rd43c6a091857f86b", "const/art28/3", "2e46da331459e2dc6309f257c7b50f9288203f4d10a0d9f76788dd29e2c72452", 59, some "const/art24/1", some "const/art24"⟩,
  ⟨"const-rc9ba5d6bbdcc3eed", "const/art28/3", "2e46da331459e2dc6309f257c7b50f9288203f4d10a0d9f76788dd29e2c72452", 59, some "const/art24/2", some "const/art24"⟩,
  ⟨"const-r4286799068925895", "const/art28a/2", "99fc070824ac41dd13090d7c27711d4d46a5a44b8776c842bae02beb74eb4e32", 59, some "const/art24", some "const/art24"⟩,
  ⟨"const-r8f2cb696614f2f7c", "const/art28a/3", "08793272d23935930d509c531dbe500e0ff8f5a1a49358d1802606dee9c493d8", 61, some "const/art24/4", some "const/art24"⟩
]
theorem refs_Const_art24_0_checked : allLive Const_art24 refs_Const_art24_0 = true := by decide

def refs_Const_art16a_0 : List Ref := [
  ⟨"const-r62d90669a192e7da", "const/art25/1", "d63d9b54a880eba8320d0240c977228c24d40e4158f6a68f1869cb5f1f5a992f", 50, some "const/art16a", some "const/art16a"⟩,
  ⟨"const-r1fc998780b461b34", "const/art25/1a", "d63d9b54a880eba8320d0240c977228c24d40e4158f6a68f1869cb5f1f5a992f", 52, some "const/art16a", some "const/art16a"⟩,
  ⟨"const-r92ed336ccc429342", "const/art25/2", "d63d9b54a880eba8320d0240c977228c24d40e4158f6a68f1869cb5f1f5a992f", 52, some "const/art16a", some "const/art16a"⟩,
  ⟨"const-rdb07b4db724b34a9", "const/art28a/4", "d63d9b54a880eba8320d0240c977228c24d40e4158f6a68f1869cb5f1f5a992f", 61, some "const/art16a", some "const/art16a"⟩
]
theorem refs_Const_art16a_0_checked : allLive Const_art16a refs_Const_art16a_0 = true := by decide

def refs_Const_art25_0 : List Ref := [
  ⟨"const-rfbbffb42da48f840", "const/art25/1a/proviso1", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 52, some "const/art25/1a", some "const/art25"⟩,
  ⟨"const-r12f47f01af8236c4", "const/art25/2/proviso1", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 52, some "const/art25/2", some "const/art25"⟩,
  ⟨"const-r4ca0bba13d803ff7", "const/art26b/2", "2304f12dbef45f5d22477454f2d2981a63a777ea8700776c1b3dd89a48745476", 54, some "const/art25", some "const/art25"⟩,
  ⟨"const-r238ddd1d3cc4b9b0", "const/art26b/2", "49d0f74c8c5d86fba5258a0904da8afa5b260b9602a2f99ed43720ec00d5d13a", 57, some "const/art25", some "const/art25"⟩,
  ⟨"const-r89a4a0ad032f6d53", "const/art27/1", "0b18b77c673c2e6b595534275dff04ade77a38b88374adee1fcce9c72f348a96", 57, some "const/art25", some "const/art25"⟩,
  ⟨"const-rec4f4d2ac4e0710b", "const/art28/2", "49d0f74c8c5d86fba5258a0904da8afa5b260b9602a2f99ed43720ec00d5d13a", 59, some "const/art25", some "const/art25"⟩,
  ⟨"const-rcd1c7345b27c8a22", "const/art28/3", "98db9ff2a7cb1b03fcda42832fad3eabcef1b25089db4d945823c4387706b1fb", 59, some "const/art25/2", some "const/art25"⟩,
  ⟨"const-r1e4ade0906af223e", "const/art28a/2", "99fc070824ac41dd13090d7c27711d4d46a5a44b8776c842bae02beb74eb4e32", 59, some "const/art25", some "const/art25"⟩,
  ⟨"const-r382d4cd0ed56fd45", "const/art28a/4", "49d0f74c8c5d86fba5258a0904da8afa5b260b9602a2f99ed43720ec00d5d13a", 61, some "const/art25", some "const/art25"⟩,
  ⟨"const-r467b4266e3136761", "const/art28a/5", "49d0f74c8c5d86fba5258a0904da8afa5b260b9602a2f99ed43720ec00d5d13a", 61, some "const/art25", some "const/art25"⟩,
  ⟨"const-r2c90643fc5c4a42d", "const/art28a/6", "49d0f74c8c5d86fba5258a0904da8afa5b260b9602a2f99ed43720ec00d5d13a", 61, some "const/art25", some "const/art25"⟩,
  ⟨"const-r8d3f93a61eb50320", "const/schedule2/partiii/item4/1", "d0e5ec01708858f3e6acb55c8d328fcf454b8459b3afd2e9d5b1023b1ddab281", 338, some "const/art25/1/c", some "const/art25"⟩
]
theorem refs_Const_art25_0_checked : allLive Const_art25 refs_Const_art25_0 = true := by decide

def refs_Const_art26_0 : List Ref := [
  ⟨"const-r8830f396ce4c4e41", "const/art26a", "47a7c18ed10df355357e6c91e3c59a5472ca6ae09bba49414135e58ecc481fee", 54, some "const/art26/1/a", some "const/art26"⟩,
  ⟨"const-redb5fc71083569b0", "const/art26b/2", "2304f12dbef45f5d22477454f2d2981a63a777ea8700776c1b3dd89a48745476", 54, some "const/art26", some "const/art26"⟩,
  ⟨"const-ra13299fb6fce08e6", "const/art26b/2", "e99d33201fa33d278ec4549a05c17c186b5a445f8d97be5e1771470dfab884d5", 57, some "const/art26/1/b", some "const/art26"⟩,
  ⟨"const-r3c9df7c2d4c1283c", "const/art27/1", "0b18b77c673c2e6b595534275dff04ade77a38b88374adee1fcce9c72f348a96", 57, some "const/art26", some "const/art26"⟩,
  ⟨"const-r0c3d5bfc18abf9c2", "const/art28a/2", "99fc070824ac41dd13090d7c27711d4d46a5a44b8776c842bae02beb74eb4e32", 59, some "const/art26", some "const/art26"⟩,
  ⟨"const-r271394136ca1695b", "const/art28a/3", "5951167bdd9e38f667779c84349027e42878d729ddc4e84b8e427c5965a5292a", 61, some "const/art26/2", some "const/art26"⟩,
  ⟨"const-r092ca880bb36e930", "const/schedule2/partiii/item4/1", "2fd3314455c1d4657662d24c866c6711f9f797934eed7ee1b30c719efb90d122", 338, some "const/art26", some "const/art26"⟩,
  ⟨"const-ra3dd8f8d8c788948", "const/schedule2/partiii/item4/3", "2fd3314455c1d4657662d24c866c6711f9f797934eed7ee1b30c719efb90d122", 338, some "const/art26", some "const/art26"⟩
]
theorem refs_Const_art26_0_checked : allLive Const_art26 refs_Const_art26_0 = true := by decide

def refs_Const_art26a_0 : List Ref := [
  ⟨"const-rcaa5b063152297cf", "const/art26b/2", "2304f12dbef45f5d22477454f2d2981a63a777ea8700776c1b3dd89a48745476", 54, some "const/art26a", some "const/art26a"⟩,
  ⟨"const-r46c4b7756a490cf3", "const/art26b/2", "288fa2731caed3fe20d1e73028a6db6325d73e8bd9d90bf29d5a625df65113fd", 57, some "const/art26a", some "const/art26a"⟩,
  ⟨"const-r809073dbc4aa0536", "const/art28a/2", "99fc070824ac41dd13090d7c27711d4d46a5a44b8776c842bae02beb74eb4e32", 59, some "const/art26a", some "const/art26a"⟩
]
theorem refs_Const_art26a_0_checked : allLive Const_art26a refs_Const_art26a_0 = true := by decide

def refs_Const_art27_0 : List Ref := [
  ⟨"const-r17dfd82a6c5c7199", "const/art27/1", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 57, some "const/art27", some "const/art27"⟩,
  ⟨"const-r0c4ac87315d0afdc", "const/art28a/6", "221a53ff9bda0aaab9beaf2627048aaaeb9b2d3ceb29d9c3ac45788c09c86c18", 61, some "const/art27", some "const/art27"⟩,
  ⟨"const-r8eb32a56998a4725", "const/schedule2/partiii/item4/1", "221a53ff9bda0aaab9beaf2627048aaaeb9b2d3ceb29d9c3ac45788c09c86c18", 338, some "const/art27", some "const/art27"⟩,
  ⟨"const-rdf0aeeada8e2d26b", "const/schedule2/partiii/item9", "221a53ff9bda0aaab9beaf2627048aaaeb9b2d3ceb29d9c3ac45788c09c86c18", 340, some "const/art27", some "const/art27"⟩
]
theorem refs_Const_art27_0_checked : allLive Const_art27 refs_Const_art27_0 = true := by decide

def refs_Const_art28_0 : List Ref := [
  ⟨"const-r4aa9243a9868364f", "const/art28/1/c", "50f75345a9b7c48c500025f672fdb2808ff08d17fc927eeaf8f3d3c644b46837", 59, some "const/art28/2", some "const/art28"⟩,
  ⟨"const-rdcbdc22a4ba6040a", "const/art28/2", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 59, some "const/art28", some "const/art28"⟩,
  ⟨"const-rd81878eae4e7f64f", "const/schedule2/partiii/item10/2", "7826de74215d2a2bbd0cd43978116ae94ddf8cd6eaacfb8e213d269b245e37c2", 340, some "const/art28", some "const/art28"⟩
]
theorem refs_Const_art28_0_checked : allLive Const_art28 refs_Const_art28_0 = true := by decide

def refs_Const_art28a_0 : List Ref := [
  ⟨"const-r6e69640d76710493", "const/art28a/3", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 61, some "const/art28a", some "const/art28a"⟩,
  ⟨"const-re1c49fa64a1ccf83", "const/art28a/4", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 61, some "const/art28a", some "const/art28a"⟩,
  ⟨"const-rbfbaf649d99414b8", "const/art28a/5", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 61, some "const/art28a", some "const/art28a"⟩,
  ⟨"const-rc407fcad62d44e66", "const/art28a/6", "c928d4ca1d72dd6eb57049ddbd7e7ebfc3b940945abdf19a5b29dddbce3bf297", 61, some "const/art28a/7", some "const/art28a"⟩,
  ⟨"const-racdfcc8ddeec6b75", "const/art28a/6", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 61, some "const/art28a/6", some "const/art28a"⟩,
  ⟨"const-r107883be50a30df8", "const/art28a/7", "8a7881b31bb409b590cb137bde48d4d207405a1cbabd73817fac12aa44e071e4", 61, some "const/art28a/6", some "const/art28a"⟩,
  ⟨"const-rce28eaeacf9914ee", "const/schedule2/partiii/item4/2", "7ecd0ef0fcf5fd925743318a15d923aad0821ae0915db36b987e2c743363783e", 338, some "const/art28a/6", some "const/art28a"⟩
]
theorem refs_Const_art28a_0_checked : allLive Const_art28a refs_Const_art28a_0 = true := by decide

def refs_Const_art26b_0 : List Ref := [
  ⟨"const-r4f5c3fc2d61a1d41", "const/art28a/6", "7560da54913748819a4dd0eece4969f87ac4dfcf3902de28c8052bde4f0353c8", 61, some "const/art26b/2", some "const/art26b"⟩
]
theorem refs_Const_art26b_0_checked : allLive Const_art26b refs_Const_art26b_0 = true := by decide

def refs_Const_art30_0 : List Ref := [
  ⟨"const-r233569bc5d431e5d", "const/art30/2", "efb6f05c02a00ca2397479b94ff9f7d53059b6cb223bf856255668c930bc56fa", 63, some "const/art30/1", some "const/art30"⟩,
  ⟨"const-ra281b5bf6e7f3b5e", "const/schedule2/partiii/item10/1/c", "e4a57f81323f19c9fbcb344996601e6372e9e6063c40c2673971b9e2c178a5fc", 340, some "const/art30/1", some "const/art30"⟩,
  ⟨"const-r667a40f5b82e8870", "const/schedule2/partiii/item16/2/c", "6eac94204e1731ed40721b96286f4d8323f0761286b785c2fa08eb7bad5bff0e", 343, some "const/art30", some "const/art30"⟩
]
theorem refs_Const_art30_0_checked : allLive Const_art30 refs_Const_art30_0 = true := by decide

def refs_Const_partxv_0 : List Ref := [
  ⟨"const-r1e37e70234c983e4", "const/art32/1", "90f7bb1cba66270ae8728bdb694147efd0b1ca2fe03612d59cdf3d4e955757e2", 65, some "const/partxv", some "const/partxv"⟩,
  ⟨"const-rda7a9e9eab1f27cb", "const/art33a/1", "90f7bb1cba66270ae8728bdb694147efd0b1ca2fe03612d59cdf3d4e955757e2", 67, some "const/partxv", some "const/partxv"⟩,
  ⟨"const-rd91d981a0e5a6d6a", "const/art181/2", "90f7bb1cba66270ae8728bdb694147efd0b1ca2fe03612d59cdf3d4e955757e2", 327, some "const/partxv", some "const/partxv"⟩,
  ⟨"const-rea3e73b773ef566e", "const/schedule8/parti/item1a/1", "e9bcc476ad990ffbb8dc8cadf9c532cf01266a366c0529346222e79206e54ed4", 361, some "const/partxv", some "const/partxv"⟩
]
theorem refs_Const_partxv_0_checked : allLive Const_partxv refs_Const_partxv_0 = true := by decide

def refs_Const_schedule3_0 : List Ref := [
  ⟨"const-r0a254bab8cc043f6", "const/art32/4", "9b1fb980d94278903602d339c0387044cbefbbf58540c1f8e7f4a1f1baf9468c", 65, some "const/schedule3/parti", some "const/schedule3"⟩,
  ⟨"const-r3bd0a6ac8cebe281", "const/art32/4", "9b1fb980d94278903602d339c0387044cbefbbf58540c1f8e7f4a1f1baf9468c", 65, some "const/schedule3/partiii", some "const/schedule3"⟩,
  ⟨"const-r6747bdbd415720bd", "const/art33/4", "5db9d0fea0dd3abca15a6bc70339b38e7fd46d313dbdafbb5aaa7676881bc2b4", 67, some "const/schedule3/partii", some "const/schedule3"⟩,
  ⟨"const-r35cd491248229b4a", "const/art38/2/a", "fecea029e42390d5ffba6e4f508ddbb22f7467fdac79a9ca0600f69f1c31a015", 73, some "const/schedule3", some "const/schedule3"⟩,
  ⟨"const-refaa81e556f56f3f", "const/art160/2/def-ruler/b", "1396f83c4f34c6df0857bc55fb71773d9eafb1bb0b98f84099880a6cf5c90276", 299, some "const/schedule3", some "const/schedule3"⟩,
  ⟨"const-r8cec06b667a08e50", "const/schedule3/parti/item1/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 347, some "const/schedule3/parti/item1", some "const/schedule3"⟩,
  ⟨"const-r4963953cf008dee2", "const/schedule3/parti/item2", "392b19828a456086a6d00e4d652e3b61060182cd3780011632e1cdd9fc2c77ff", 347, some "const/schedule3/parti/item4", some "const/schedule3"⟩,
  ⟨"const-r4f324f3c45807d9b", "const/schedule3/parti/item3", "1143ba57494ab8bf80e682431bf81e424b6a53f23f58c0b73d90b6b73f32f4b0", 347, some "const/schedule3/parti/item2", some "const/schedule3"⟩,
  ⟨"const-re41ea4984c2f6dce", "const/schedule3/parti/item4/1/b", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 349, some "const/schedule3/parti/item4/2", some "const/schedule3"⟩,
  ⟨"const-r1eacdf28e63b7a09", "const/schedule3/parti/item4/1/b", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 349, some "const/schedule3/parti/item4/3", some "const/schedule3"⟩,
  ⟨"const-rededec51cef0200b", "const/schedule3/parti/item4/1/b", "609bf75c1f65cd9b27a9e2b45dd2e68658190ece21673cfd4e6cd787a0752201", 349, some "const/schedule3/parti/item4/4", some "const/schedule3"⟩,
  ⟨"const-rb3885ed631952699", "const/schedule3/parti/item4/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 349, some "const/schedule3/parti/item4/2", some "const/schedule3"⟩,
  ⟨"const-re90c42528a2a7e3e", "const/schedule3/partiv/item10", "b00eaa8fe38d486f1fa5d99a1fa5d4f03eeb89fa344462d1dbe11d7958e0063f", 351, some "const/schedule3/parti/item4/3", some "const/schedule3"⟩,
  ⟨"const-rb7f9ae7c4d8287b8", "const/schedule5/item8", "fecea029e42390d5ffba6e4f508ddbb22f7467fdac79a9ca0600f69f1c31a015", 355, some "const/schedule3", some "const/schedule3"⟩
]
theorem refs_Const_schedule3_0_checked : allLive Const_schedule3 refs_Const_schedule3_0 = true := by decide

def refs_Const_art33_0 : List Ref := [
  ⟨"const-rf41e7cb80ef4ce37", "const/art33/5", "efb6f05c02a00ca2397479b94ff9f7d53059b6cb223bf856255668c930bc56fa", 67, some "const/art33/1", some "const/art33"⟩,
  ⟨"const-rb1f4a0f48278a506", "const/art37/4", "0d9bd9e0f70a64cd18c92a3b2342c405fcb30fcd8d0f613d00f340b1146a2313", 71, some "const/art33/5", some "const/art33"⟩,
  ⟨"const-r8fb6ccbe17b4cd30", "const/schedule3", "64b2ccfb90c367e6b4fbea000be9b38de2d608d840829e673a8ed21fac721d4e", 347, some "const/art33", some "const/art33"⟩
]
theorem refs_Const_art33_0_checked : allLive Const_art33 refs_Const_art33_0 = true := by decide

def refs_Const_art33a_0 : List Ref := [
  ⟨"const-r1888aa2d211bda63", "const/art33a/2", "efb6f05c02a00ca2397479b94ff9f7d53059b6cb223bf856255668c930bc56fa", 67, some "const/art33a/1", some "const/art33a"⟩
]
theorem refs_Const_art33a_0_checked : allLive Const_art33a refs_Const_art33a_0 = true := by decide

def refs_Const_art32_0 : List Ref := [
  ⟨"const-rae4339d8dc45dfa2", "const/art33a/2", "4f6889fac92ba64245932f908fe4bbd82336499975ede16b81b7ed70ce57bc37", 67, some "const/art32/3", some "const/art32"⟩,
  ⟨"const-rdff41222139056b8", "const/schedule3", "64b2ccfb90c367e6b4fbea000be9b38de2d608d840829e673a8ed21fac721d4e", 347, some "const/art32", some "const/art32"⟩
]
theorem refs_Const_art32_0_checked : allLive Const_art32 refs_Const_art32_0 = true := by decide

def refs_Const_art34_0 : List Ref := [
  ⟨"const-r8ecad35bd1a2a470", "const/art34/6", "34688b0c11ebc1beacb889ace3a9d16865456e8a4c74e64f3c809f2ef5d41606", 69, some "const/art34/2", some "const/art34"⟩,
  ⟨"const-rfd84f26756a9a810", "const/art34/6", "34688b0c11ebc1beacb889ace3a9d16865456e8a4c74e64f3c809f2ef5d41606", 69, some "const/art34/3", some "const/art34"⟩,
  ⟨"const-rc7d9bbb9b7a3fa7a", "const/art34/7", "3cdbb5e7f8e2cb45a4dd59720987f228a5dface07a7f433a5eddbfaac44631d2", 69, some "const/art34/1", some "const/art34"⟩,
  ⟨"const-r9ba6513564519a18", "const/art34/7", "3cdbb5e7f8e2cb45a4dd59720987f228a5dface07a7f433a5eddbfaac44631d2", 69, some "const/art34/2", some "const/art34"⟩,
  ⟨"const-rcc51c26319d60f8d", "const/art34/7", "3cdbb5e7f8e2cb45a4dd59720987f228a5dface07a7f433a5eddbfaac44631d2", 69, some "const/art34/3", some "const/art34"⟩,
  ⟨"const-rfe37440ee3450356", "const/art34/7", "3cdbb5e7f8e2cb45a4dd59720987f228a5dface07a7f433a5eddbfaac44631d2", 69, some "const/art34/4", some "const/art34"⟩,
  ⟨"const-r1cf9fef13032357e", "const/art34/7", "3cdbb5e7f8e2cb45a4dd59720987f228a5dface07a7f433a5eddbfaac44631d2", 69, some "const/art34/5", some "const/art34"⟩,
  ⟨"const-r607748587c0903df", "const/art34/8", "efb6f05c02a00ca2397479b94ff9f7d53059b6cb223bf856255668c930bc56fa", 69, some "const/art34/1", some "const/art34"⟩
]
theorem refs_Const_art34_0_checked : allLive Const_art34 refs_Const_art34_0 = true := by decide

def refs_Const_art35_0 : List Ref := [
  ⟨"const-r47fcf40b34090969", "const/art35/2", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 71, some "const/art35/2", some "const/art35"⟩
]
theorem refs_Const_art35_0_checked : allLive Const_art35 refs_Const_art35_0 = true := by decide

def refs_Const_schedule4_0 : List Ref := [
  ⟨"const-rbcf04985e5c9b5f3", "const/art37/1", "50cc887c4698603479f8cb5c441fe376f8da3d2b2745fcf296803919e853069a", 71, some "const/schedule4/parti", some "const/schedule4"⟩,
  ⟨"const-rd02c6b9510a78323", "const/art37/2", "1df5171dc0c3b61df6a769d9eacde2dc93ca9adfaf5d41c0b7df905b840baa98", 71, some "const/schedule4/partii", some "const/schedule4"⟩,
  ⟨"const-rf4fb723cd5c45c5e", "const/art37/3", "bd668882b44ea38c8f5dac2ff6285e2c80dd7ef8a9df0d3ce543b9ee7b99c61a", 71, some "const/schedule4/partiii", some "const/schedule4"⟩
]
theorem refs_Const_schedule4_0_checked : allLive Const_schedule4 refs_Const_schedule4_0 = true := by decide

def refs_Const_art37_0 : List Ref := [
  ⟨"const-r68a19bf67f8457f8", "const/art37/4", "50f75345a9b7c48c500025f672fdb2808ff08d17fc927eeaf8f3d3c644b46837", 71, some "const/art37/2", some "const/art37"⟩,
  ⟨"const-r5adb50f3c74b2775", "const/schedule4", "e05b134d6e0feb0df74abb967b7e8ed497b68805a15ebcd48ca931dbcf25894c", 351, some "const/art37", some "const/art37"⟩
]
theorem refs_Const_art37_0_checked : allLive Const_art37 refs_Const_art37_0 = true := by decide

def refs_Const_schedule5_0 : List Ref := [
  ⟨"const-r6ee1c72bf21968d3", "const/art38/1", "f60fcb9a253270daa0c867ac3a660abd39b2a2ff8a409ef4af0e05a4b3776f56", 71, some "const/schedule5", some "const/schedule5"⟩,
  ⟨"const-r930d26eb46823b9d", "const/art160/2/def-ruler/b", "1396f83c4f34c6df0857bc55fb71773d9eafb1bb0b98f84099880a6cf5c90276", 299, some "const/schedule5", some "const/schedule5"⟩,
  ⟨"const-r25f4464edc792777", "const/schedule5/item1", "31abcca7b2b8c8a7e7ef06fb0df4facc75aafd0659ea8ab21acb7aa3903e6311", 355, some "const/schedule5", some "const/schedule5"⟩,
  ⟨"const-r606d2ce7b457d29c", "const/schedule5/item4", "e98df2d41b757f18af357777b620faaf904b60e4d3b35a57969cbf19730a5389", 355, some "const/schedule5/item3", some "const/schedule5"⟩
]
theorem refs_Const_schedule5_0_checked : allLive Const_schedule5 refs_Const_schedule5_0 = true := by decide

def refs_Const_art182_0 : List Ref := [
  ⟨"const-r1dc788efc22ad2d6", "const/art38/2/d", "72aecd68d60b3e7a58273eab5e3755f0a7ad01df87b005900b63783ef50423ec", 73, some "const/art182/1", some "const/art182"⟩,
  ⟨"const-rab218d96e475923c", "const/art38/6/e", "72aecd68d60b3e7a58273eab5e3755f0a7ad01df87b005900b63783ef50423ec", 75, some "const/art182/1", some "const/art182"⟩,
  ⟨"const-rfedb09b19051dc55", "const/art182/2", "efb6f05c02a00ca2397479b94ff9f7d53059b6cb223bf856255668c930bc56fa", 327, some "const/art182/1", some "const/art182"⟩,
  ⟨"const-rd2990734962f9fab", "const/art182/7", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 329, some "const/art182", some "const/art182"⟩
]
theorem refs_Const_art182_0_checked : allLive Const_art182 refs_Const_art182_0 = true := by decide

def refs_Const_art42_0 : List Ref := [
  ⟨"const-r770d499c0da37b71", "const/art38/2/e", "57a8a9f2ee39753e39279fed76d1b888c619925200d3ff221e7ad29f72d5489f", 73, some "const/art42/12", some "const/art42"⟩,
  ⟨"const-r4a32988d36fabbab", "const/art38/6/f", "57a8a9f2ee39753e39279fed76d1b888c619925200d3ff221e7ad29f72d5489f", 75, some "const/art42/12", some "const/art42"⟩,
  ⟨"const-rcae5f8d726c1e74e", "const/art42/2", "b173c5143630bc5adf58b4d657000b1b5170f0efefa996f55df05715452dd5c8", 79, some "const/art42/10", some "const/art42"⟩,
  ⟨"const-r96213dbebd98a146", "const/art42/3", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 79, some "const/art42", some "const/art42"⟩,
  ⟨"const-rfbcb80bbd5330251", "const/art42/3", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 79, some "const/art42/3", some "const/art42"⟩,
  ⟨"const-r71142779495d4d40", "const/art42/4", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 79, some "const/art42", some "const/art42"⟩,
  ⟨"const-rb1fb3ab7470ce961", "const/art42/4/b", "e3b880fedf74323915617783fe77e0232024196d3f870ff7568b188e5b6399fd", 79, some "const/art42/5", some "const/art42"⟩,
  ⟨"const-ra8dd0cc4597809d3", "const/art42/10", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 81, some "const/art42", some "const/art42"⟩,
  ⟨"const-rfcf0241697656df4", "const/art42/11", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 81, some "const/art42", some "const/art42"⟩,
  ⟨"const-r06b2d8f316a1d09a", "const/art42/11", "08289597cc83b3291df737f893e3db394e0ae2b24cf856dc1c638497a1b46170", 81, some "const/art42/5", some "const/art42"⟩,
  ⟨"const-re749c12f5aa1d5e5", "const/art42/11", "08289597cc83b3291df737f893e3db394e0ae2b24cf856dc1c638497a1b46170", 81, some "const/art42/6", some "const/art42"⟩,
  ⟨"const-r865ce9189b04108e", "const/art42/11", "08289597cc83b3291df737f893e3db394e0ae2b24cf856dc1c638497a1b46170", 81, some "const/art42/7", some "const/art42"⟩,
  ⟨"const-rfff6b3ccbac8e638", "const/art42/11", "08289597cc83b3291df737f893e3db394e0ae2b24cf856dc1c638497a1b46170", 81, some "const/art42/8", some "const/art42"⟩,
  ⟨"const-r494ffa4e9ed3fb0a", "const/art42/11", "08289597cc83b3291df737f893e3db394e0ae2b24cf856dc1c638497a1b46170", 81, some "const/art42/9", some "const/art42"⟩,
  ⟨"const-rfe24fed6a6fc1035", "const/art42/11", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 81, some "const/art42/11", some "const/art42"⟩,
  ⟨"const-rf5ac43dfecb130bd", "const/art42/12", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 81, some "const/art42", some "const/art42"⟩,
  ⟨"const-rd86e00559574d3ad", "const/art42/12/a", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 81, some "const/art42", some "const/art42"⟩,
  ⟨"const-r65b02eb62b90718a", "const/art42/12/b/i", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 83, some "const/art42/12", some "const/art42"⟩,
  ⟨"const-re0dac202c27b8059", "const/art42/12/b/ii", "1a37b38d8a7fccc56f2c0c2a56f3b69e5ebea30481915e22f12177db53dd09e6", 83, some "const/art42/12", some "const/art42"⟩,
  ⟨"const-r5d38196057215009", "const/art42/12/c", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 83, some "const/art42", some "const/art42"⟩
]
theorem refs_Const_art42_0_checked : allLive Const_art42 refs_Const_art42_0 = true := by decide

def refs_Const_art42_1 : List Ref := [
  ⟨"const-r491b467ddfe379a4", "const/art42/13", "a42d2e04804577f608c097cafcfaadaf6018e18121cfe3df39464813974eea21", 83, some "const/art42/12/b", some "const/art42"⟩,
  ⟨"const-r3201a730756b18c9", "const/art42/13", "a42d2e04804577f608c097cafcfaadaf6018e18121cfe3df39464813974eea21", 83, some "const/art42/12/c", some "const/art42"⟩
]
theorem refs_Const_art42_1_checked : allLive Const_art42 refs_Const_art42_1 = true := by decide

def refs_Const_art40_0 : List Ref := [
  ⟨"const-r6952bdf4d22d803c", "const/art42/4/a", "ca2227a7685a4153f222f6f068cfd41ef02cbb3b220c2516a5b4b5ee3c208c16", 79, some "const/art40/3", some "const/art40"⟩,
  ⟨"const-r4767a9a17fa64979", "const/art153/2", "fd40d507a5840d2379ef8f8133948b8286be17dbe800e3f3f7223fc927123ac4", 283, some "const/art40", some "const/art40"⟩
]
theorem refs_Const_art40_0_checked : allLive Const_art40 refs_Const_art40_0 = true := by decide

def refs_Const_art43_0 : List Ref := [
  ⟨"const-r5f670aee55df6ada", "const/art43/5", "82f05e38016bf0e26fc8c16b17016215337fb585cf229d410ca944b566374727", 85, some "const/art43/4", some "const/art43"⟩,
  ⟨"const-r244d9aa6f02dee55", "const/art43/7", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 85, some "const/art43", some "const/art43"⟩,
  ⟨"const-rbf413bfe3b82b241", "const/art43a/3", "36df499ab667e8b53a9288e22b1ac1e7fd8eac3300bbf14ac32d399ce8b8e002", 87, some "const/art43/5", some "const/art43"⟩,
  ⟨"const-r6c195d7a4129b43e", "const/art43a/3", "36df499ab667e8b53a9288e22b1ac1e7fd8eac3300bbf14ac32d399ce8b8e002", 87, some "const/art43/6", some "const/art43"⟩,
  ⟨"const-rc07aefd9177edbab", "const/art57/1a/proviso1", "a84b63236673632021221f6171032e740af02a8ed3c90cf283c836a3848cfd23", 109, some "const/art43", some "const/art43"⟩,
  ⟨"const-r2d52fe40921536f1", "const/schedule6", "755abe0cc10bbf464bf781a8947cf550b2be1f99059c6e6869453f150d50481f", 357, some "const/art43/6", some "const/art43"⟩
]
theorem refs_Const_art43_0_checked : allLive Const_art43 refs_Const_art43_0 = true := by decide

def refs_Const_schedule6_0 : List Ref := [
  ⟨"const-r0b874d0486aa0cf9", "const/art43/6", "1658f557be333556145ef8174c2e4e2f0d6c69ff6e3d6597dc264f0fe5d070d6", 85, some "const/schedule6", some "const/schedule6"⟩,
  ⟨"const-rd7b8626b384fe1bf", "const/art43b/4", "1658f557be333556145ef8174c2e4e2f0d6c69ff6e3d6597dc264f0fe5d070d6", 87, some "const/schedule6", some "const/schedule6"⟩,
  ⟨"const-rbe3877f6f1d1e131", "const/art57/1a/a", "1658f557be333556145ef8174c2e4e2f0d6c69ff6e3d6597dc264f0fe5d070d6", 109, some "const/schedule6", some "const/schedule6"⟩,
  ⟨"const-r516bb44ca48bcfd4", "const/art59/1", "1658f557be333556145ef8174c2e4e2f0d6c69ff6e3d6597dc264f0fe5d070d6", 113, some "const/schedule6", some "const/schedule6"⟩,
  ⟨"const-r55f6365e6c96f175", "const/art124/1", "1658f557be333556145ef8174c2e4e2f0d6c69ff6e3d6597dc264f0fe5d070d6", 221, some "const/schedule6", some "const/schedule6"⟩,
  ⟨"const-rf88060093b032621", "const/art124/2", "1658f557be333556145ef8174c2e4e2f0d6c69ff6e3d6597dc264f0fe5d070d6", 221, some "const/schedule6", some "const/schedule6"⟩,
  ⟨"const-re3d8184a68339b56", "const/art142/6", "1658f557be333556145ef8174c2e4e2f0d6c69ff6e3d6597dc264f0fe5d070d6", 255, some "const/schedule6", some "const/schedule6"⟩,
  ⟨"const-ree8e0c4ae36c8be8", "const/art159/4/a", "245609ec5fdc95ef751d473c4682b9781a3a9ad887660c3f8a7df07c8d7cbc71", 291, some "const/schedule6", some "const/schedule6"⟩
]
theorem refs_Const_schedule6_0_checked : allLive Const_schedule6 refs_Const_schedule6_0 = true := by decide

def refs_Const_art43c_0 : List Ref := [
  ⟨"const-r22b6a69287eac755", "const/art43c/2", "d4e09d8f46f00202347a6430cf67cbfb63913a27d1b19e0888d5bcd77977a76d", 87, some "const/art43c", some "const/art43c"⟩,
  ⟨"const-rbb5abdfbf235da45", "const/art43c/2/c", "a04fb98f6bea532ab4a9f9b663d3c8842e8e67058d632b62bbc2781f0cad4f9b", 89, some "const/art43c/2/b", some "const/art43c"⟩
]
theorem refs_Const_art43c_0_checked : allLive Const_art43c refs_Const_art43c_0 = true := by decide

end MyLaw.Refs.Const
