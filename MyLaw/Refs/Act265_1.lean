import MyLaw.Data.Act265_0
import MyLaw.Data.Act265_1
import MyLaw.Data.Act265_2
import MyLaw.Data.Act265_3
import MyLaw.Data.Act574_0

namespace MyLaw.Refs.Act265
open MyLaw.Data
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096

def refs_Act265_s60f_0 : List Ref := [
  ⟨"act265-re3fbbb1511aa6fec", "act265/s59/1/proviso1", "5d0d9a3c6ba2810d5e5a19a094f665549f8a8a51da08098adc5b87b5a12aa4f4", 50, some "act265/s60f", some "act265/s60f"⟩,
  ⟨"act265-ra39e9c9459456ed3", "act265/s60f/1/proviso1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 62, some "act265/s60f", some "act265/s60f"⟩,
  ⟨"act265-raddd8f121fc3a2f6", "act265/s60f/1a", "8d5d68aeccbcfe921ea89c99d7628f46631cb0155b0dfd51886b49d4170277d1", 62, some "act265/s60f/1/aa", some "act265/s60f"⟩,
  ⟨"act265-r98aa1426ace1e524", "act265/s60f/1a", "8d5d68aeccbcfe921ea89c99d7628f46631cb0155b0dfd51886b49d4170277d1", 62, some "act265/s60f/1/bb", some "act265/s60f"⟩,
  ⟨"act265-r8ab9eac0ad00d117", "act265/s60f/1a/proviso1", "8d5d68aeccbcfe921ea89c99d7628f46631cb0155b0dfd51886b49d4170277d1", 62, some "act265/s60f/1/aa", some "act265/s60f"⟩,
  ⟨"act265-r0317bf9e61642678", "act265/s60f/1a/proviso1", "8d5d68aeccbcfe921ea89c99d7628f46631cb0155b0dfd51886b49d4170277d1", 62, some "act265/s60f/1/bb", some "act265/s60f"⟩,
  ⟨"act265-r42150b03877b5e11", "act265/s60f/2/a", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 63, some "act265/s60f/1", some "act265/s60f"⟩,
  ⟨"act265-r0e3a504b7ed75fd4", "act265/s60f/2/a", "426977185c9bf95a6cc7535a1ad4c661b9de9d85e58f01ff6263b5d5529d9b11", 63, some "act265/s60f/1a", some "act265/s60f"⟩,
  ⟨"act265-r87475faf4741014a", "act265/s60i/1d", "5d0d9a3c6ba2810d5e5a19a094f665549f8a8a51da08098adc5b87b5a12aa4f4", 65, some "act265/s60f", some "act265/s60f"⟩,
  ⟨"act265-r9052480dc30d02fe", "act265/s100/5", "5d0d9a3c6ba2810d5e5a19a094f665549f8a8a51da08098adc5b87b5a12aa4f4", 100, some "act265/s60f", some "act265/s60f"⟩,
  ⟨"act265-r35a3c7406623b8ff", "act265/s100/5", "5d0d9a3c6ba2810d5e5a19a094f665549f8a8a51da08098adc5b87b5a12aa4f4", 100, some "act265/s60f", some "act265/s60f"⟩,
  ⟨"act265-r725d48cda09eafa2", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s60f", some "act265/s60f"⟩
]
theorem refs_Act265_s60f_0_checked : allLive Act265_s60f refs_Act265_s60f_0 = true := by decide

def refs_Act265_s60_0 : List Ref := [
  ⟨"act265-r35378d41cbc380d3", "act265/s60/3/c", "e841409909ef78d92b6c717f8a394af3f4bdb888285f09883a84b819e604f5a4", 51, some "act265/s60/3/a", some "act265/s60"⟩,
  ⟨"act265-rdeab880be9a348b3", "act265/s60/3/c", "e841409909ef78d92b6c717f8a394af3f4bdb888285f09883a84b819e604f5a4", 51, some "act265/s60/3/b", some "act265/s60"⟩,
  ⟨"act265-re21b0bd6d90ca8e7", "act265/s60a/3/c", "b6d310694f391f85b34c7ad2f61b727a65e34c5062d490ca1527b8ceb770d7ce", 54, some "act265/s60", some "act265/s60"⟩,
  ⟨"act265-rd8cb38682afe5b9b", "act265/s100/1", "b6d310694f391f85b34c7ad2f61b727a65e34c5062d490ca1527b8ceb770d7ce", 99, some "act265/s60", some "act265/s60"⟩,
  ⟨"act265-r6d81c21e4a74e410", "act265/s100/1", "b6d310694f391f85b34c7ad2f61b727a65e34c5062d490ca1527b8ceb770d7ce", 99, some "act265/s60", some "act265/s60"⟩,
  ⟨"act265-redd7799f80b16b7d", "act265/schedule1/item1a", "00290e67941ae102ab67cf9edabd0d5cf66f4ad7dcbcf7f1de3b6660728a3989", 107, some "act265/s60/3", some "act265/s60"⟩,
  ⟨"act265-r7490a304ddec1615", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s60", some "act265/s60"⟩
]
theorem refs_Act265_s60_0_checked : allLive Act265_s60 refs_Act265_s60_0 = true := by decide

def refs_Act265_s60c_0 : List Ref := [
  ⟨"act265-r2335968d8b5c0668", "act265/s60c/1b", "426977185c9bf95a6cc7535a1ad4c661b9de9d85e58f01ff6263b5d5529d9b11", 56, some "act265/s60c/1a", some "act265/s60c"⟩,
  ⟨"act265-ra864ac2bcf6dd8ba", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s60c", some "act265/s60c"⟩
]
theorem refs_Act265_s60c_0_checked : allLive Act265_s60c refs_Act265_s60c_0 = true := by decide

def refs_Act265_s60e_0 : List Ref := [
  ⟨"act265-r183376b82f32f5bf", "act265/s60e/1a", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 60, some "act265/s60e/1", some "act265/s60e"⟩,
  ⟨"act265-r7536a3c1872fb7ca", "act265/s60e/2a", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 61, some "act265/s60e/2", some "act265/s60e"⟩,
  ⟨"act265-r9e860e4a3a79c1cc", "act265/s60e/3a", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 61, some "act265/s60e", some "act265/s60e"⟩,
  ⟨"act265-r572daba3e58a2a29", "act265/s60e/3a/proviso1", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 61, some "act265/s60e/3a", some "act265/s60e"⟩,
  ⟨"act265-r3573aaa8e2f5d4c7", "act265/s60e/3b", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 61, some "act265/s60e", some "act265/s60e"⟩,
  ⟨"act265-rafbd0f53c292402d", "act265/s100/4", "e9a0921ef507a9d23a829ad2d703096256d8401b3b58f675a62a1fa98fd280eb", 100, some "act265/s60e", some "act265/s60e"⟩,
  ⟨"act265-r5c36ae32a07220ea", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s60e", some "act265/s60e"⟩
]
theorem refs_Act265_s60e_0_checked : allLive Act265_s60e refs_Act265_s60e_0 = true := by decide

def refs_Act265_s60fa_0 : List Ref := [
  ⟨"act265-r92c7b882f585bd3b", "act265/s60fa/1", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 63, some "act265/s60fa/3", some "act265/s60fa"⟩,
  ⟨"act265-r3e62a8bca6b11f8f", "act265/s60fa/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 63, some "act265/s60fa/1", some "act265/s60fa"⟩,
  ⟨"act265-rb91d575ad9f7c9d5", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s60fa", some "act265/s60fa"⟩
]
theorem refs_Act265_s60fa_0_checked : allLive Act265_s60fa refs_Act265_s60fa_0 = true := by decide

def refs_Act265_s60j_0 : List Ref := [
  ⟨"act265-r24b14a0a14b6013e", "act265/s60j/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 66, some "act265/s60j/1", some "act265/s60j"⟩,
  ⟨"act265-r15643b6dac909ed5", "act265/s60j/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 66, some "act265/s60j/1", some "act265/s60j"⟩,
  ⟨"act265-r0c713187f3de1c5e", "act265/schedule1/item1a", "c9153caad11d02fd63895ddf3f0c5046167aa10b455d480a4af15669eca596b3", 107, some "act265/s60j", some "act265/s60j"⟩
]
theorem refs_Act265_s60j_0_checked : allLive Act265_s60j refs_Act265_s60j_0 = true := by decide

def refs_Act265_s60k_0 : List Ref := [
  ⟨"act265-r5357b0ca30921c83", "act265/s60k/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 67, some "act265/s60k/1", some "act265/s60k"⟩,
  ⟨"act265-rb83da33947da78ee", "act265/s60k/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 67, some "act265/s60k", some "act265/s60k"⟩,
  ⟨"act265-ra04eb190d6b767cd", "act265/s60k/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 67, some "act265/s60k", some "act265/s60k"⟩,
  ⟨"act265-rd301f20c1c483884", "act265/s60k/5", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 67, some "act265/s60k/1", some "act265/s60k"⟩
]
theorem refs_Act265_s60k_0_checked : allLive Act265_s60k refs_Act265_s60k_0 = true := by decide

def refs_Act265_partxiib_0 : List Ref := [
  ⟨"act265-ra7d2451e4808e7f3", "act265/s60o", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 69, some "act265/partxiib", some "act265/partxiib"⟩
]
theorem refs_Act265_partxiib_0_checked : allLive Act265_partxiib refs_Act265_partxiib_0 = true := by decide

def refs_Act265_s60p_0 : List Ref := [
  ⟨"act265-r66a78abb0e769df2", "act265/s60p/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 69, some "act265/s60p/1", some "act265/s60p"⟩,
  ⟨"act265-r2de403d11fa82d39", "act265/s60q/1", "aa7989b59320a14da9f87e7ee2327edd2dc154115610fdbd04f6762b7eb22374", 69, some "act265/s60p", some "act265/s60p"⟩
]
theorem refs_Act265_s60p_0_checked : allLive Act265_s60p refs_Act265_s60p_0 = true := by decide

def refs_Act265_s60q_0 : List Ref := [
  ⟨"act265-r286ac8167d54a041", "act265/s60q/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 69, some "act265/s60q/1", some "act265/s60q"⟩,
  ⟨"act265-r5aca0a30e77108c9", "act265/s60q/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 69, some "act265/s60q/1", some "act265/s60q"⟩
]
theorem refs_Act265_s60q_0_checked : allLive Act265_s60q refs_Act265_s60q_0 = true := by decide

def refs_Act265_s61_0 : List Ref := [
  ⟨"act265-rbe60a4bb53ee10d5", "act265/s61/3", "ba8507b8ffa8415b36cdc05cf7c0b2c7cce9cfbfbc24da6ff74e913ed3296fb7", 70, some "act265/s61/1", some "act265/s61"⟩,
  ⟨"act265-r87b8603391302ebf", "act265/s61/3", "ba8507b8ffa8415b36cdc05cf7c0b2c7cce9cfbfbc24da6ff74e913ed3296fb7", 70, some "act265/s61/2", some "act265/s61"⟩,
  ⟨"act265-r816e469e73db3b66", "act265/s61/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 70, some "act265/s61/1", some "act265/s61"⟩,
  ⟨"act265-re26c9dbd75cefb51", "act265/s97/a", "6de61a94e99efc2b725edefb5542fa1f7090c91eb683385040b39d88e54cc0e3", 98, some "act265/s61", some "act265/s61"⟩,
  ⟨"act265-rc8f2f958277e7fae", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s61", some "act265/s61"⟩
]
theorem refs_Act265_s61_0_checked : allLive Act265_s61 refs_Act265_s61_0 = true := by decide

def refs_Act265_s63_0 : List Ref := [
  ⟨"act265-rd5dd43346c713e86", "act265/s63/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 71, some "act265/s63/1", some "act265/s63"⟩,
  ⟨"act265-ra8f9cdf02a90f6ec", "act265/s97/d", "6f249fb0a6cf5a511ecb428c859e5f83b59067851e2c6e4464b96a3d2259b9b1", 98, some "act265/s63", some "act265/s63"⟩
]
theorem refs_Act265_s63_0_checked : allLive Act265_s63 refs_Act265_s63_0 = true := by decide

def refs_Act265_s63a_0 : List Ref := [
  ⟨"act265-r401f259ee1d0329d", "act265/s63a/1a", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 71, some "act265/s63a", some "act265/s63a"⟩,
  ⟨"act265-rbcdb8e4ea6e7938c", "act265/s63a/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 72, some "act265/s63a/1", some "act265/s63a"⟩,
  ⟨"act265-r300995119725f4aa", "act265/s63a/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 72, some "act265/s63a", some "act265/s63a"⟩,
  ⟨"act265-rf99186522a4b3e1b", "act265/s63a/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 72, some "act265/s63a", some "act265/s63a"⟩
]
theorem refs_Act265_s63a_0_checked : allLive Act265_s63a refs_Act265_s63a_0 = true := by decide

def refs_Act265_partxiv_0 : List Ref := [
  ⟨"act265-rd49d11e0675e2282", "act265/s66", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 73, some "act265/partxiv", some "act265/partxiv"⟩,
  ⟨"act265-r1c15920076873cd7", "act265/s67", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 73, some "act265/partxiv", some "act265/partxiv"⟩,
  ⟨"act265-rfe482ce208cb1d39", "act265/s68", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 75, some "act265/partxiv", some "act265/partxiv"⟩,
  ⟨"act265-rbfe5240c005845b7", "act265/s98/a", "17b598e1acdce5aa6210ddda41f4ae2817e494f49c55d756ff3db36803f9e142", 98, some "act265/partxiv", some "act265/partxiv"⟩,
  ⟨"act265-r22cbcef6d6b70693", "act265/s98/d", "17b598e1acdce5aa6210ddda41f4ae2817e494f49c55d756ff3db36803f9e142", 99, some "act265/partxiv", some "act265/partxiv"⟩
]
theorem refs_Act265_partxiv_0_checked : allLive Act265_partxiv refs_Act265_partxiv_0 = true := by decide

def refs_Act265_s67_0 : List Ref := [
  ⟨"act265-r02d8d401ab5c174e", "act265/s67/c", "306b48314577259f715783d1c78d9f32b37fb6e6e3dfb03e4864d1e431a3413c", 73, some "act265/s67/a", some "act265/s67"⟩,
  ⟨"act265-r9953156d2df4e3bb", "act265/s67/c", "a04fb98f6bea532ab4a9f9b663d3c8842e8e67058d632b62bbc2781f0cad4f9b", 73, some "act265/s67/b", some "act265/s67"⟩,
  ⟨"act265-r7ea53f994a186401", "act265/s67/d", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 73, some "act265/s67", some "act265/s67"⟩,
  ⟨"act265-r9750f93edda6660e", "act265/s67/e", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 73, some "act265/s67", some "act265/s67"⟩,
  ⟨"act265-r0e816c232bb3b734", "act265/s67/4", "1214b6515e68ea06a8b8515e38230bc112a15c640bca5519fee864d639ce116f", 75, some "act265/s67/3/a", some "act265/s67"⟩
]
theorem refs_Act265_s67_0_checked : allLive Act265_s67 refs_Act265_s67_0 = true := by decide

def refs_Act265_s69f_0 : List Ref := [
  ⟨"act265-r60da304f4fe1f4bc", "act265/s69f/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 78, some "act265/s69f/1", some "act265/s69f"⟩,
  ⟨"act265-r936f62d9c919dab7", "act265/s70", "c276aafa005dd985f3a9f1f8480d3c353c3341165c8ed68623c9efbbba16617f", 78, some "act265/s69f", some "act265/s69f"⟩,
  ⟨"act265-r3a3bbe5fad7d1502", "act265/s73/1", "7bdee500eb97cfbefc7ee4b27470acb4b8ebfe96ea365b41bff6ccf9710fe64f", 81, some "act265/s69f", some "act265/s69f"⟩,
  ⟨"act265-rf6e7e2efd80df88b", "act265/s77/1", "5526c8f6487f5e5948b79e578d81cd6ea35d350f556846c3b82b65d05f34cdd0", 83, some "act265/s69f", some "act265/s69f"⟩,
  ⟨"act265-rf9f2f05674d69ef9", "act265/s86", "7bdee500eb97cfbefc7ee4b27470acb4b8ebfe96ea365b41bff6ccf9710fe64f", 93, some "act265/s69f", some "act265/s69f"⟩,
  ⟨"act265-r1db740fcedc20074", "act265/s102/2/i", "b8bb5c3e275535f103b3d82a3f41c3d07ddd0fe4ce9d91f4fb5432cd7906fb96", 105, some "act265/s69f", some "act265/s69f"⟩
]
theorem refs_Act265_s69f_0_checked : allLive Act265_s69f refs_Act265_s69f_0 = true := by decide

def refs_Act265_s76_0 : List Ref := [
  ⟨"act265-r5738df535f8e8c98", "act265/s76/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 82, some "act265/s76/1", some "act265/s76"⟩
]
theorem refs_Act265_s76_0_checked : allLive Act265_s76 refs_Act265_s76_0 = true := by decide

def refs_Act265_s78_0 : List Ref := [
  ⟨"act265-r560f18df51aa1ee6", "act265/s78/4", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 84, some "act265/s78/1", some "act265/s78"⟩,
  ⟨"act265-r8602918e816fe614", "act265/s78/5", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 84, some "act265/s78", some "act265/s78"⟩
]
theorem refs_Act265_s78_0_checked : allLive Act265_s78 refs_Act265_s78_0 = true := by decide

def refs_Act265_s79_0 : List Ref := [
  ⟨"act265-rda1aca00c14e20fe", "act265/s79/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 85, some "act265/s79", some "act265/s79"⟩
]
theorem refs_Act265_s79_0_checked : allLive Act265_s79 refs_Act265_s79_0 = true := by decide

def refs_Act265_partxva_0 : List Ref := [
  ⟨"act265-r5cbd3d979a9c8e5c", "act265/s81a", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 85, some "act265/partxva", some "act265/partxva"⟩,
  ⟨"act265-r25de058877b325d2", "act265/s102/2/i", "f7c6cf5fa2ab966152ec08a703603ace4ce8dacbe3208fdcaf0f276e20bfde8e", 105, some "act265/partxva", some "act265/partxva"⟩,
  ⟨"act265-r20017467f4f17e7f", "act265/s102/2/l", "95e9e33a75797811bf7c677183d6ad01193c00fb38b92edc9fd23162369a006c", 105, some "act265/partxva", some "act265/partxva"⟩
]
theorem refs_Act265_partxva_0_checked : allLive Act265_partxva refs_Act265_partxva_0 = true := by decide

def refs_Act265_s81b_0 : List Ref := [
  ⟨"act265-r270ddab8a7db03b4", "act265/s81b/2", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 86, some "act265/s81b/3", some "act265/s81b"⟩,
  ⟨"act265-rb0d320b12b927b51", "act265/s81b/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 86, some "act265/s81b/1", some "act265/s81b"⟩,
  ⟨"act265-rb47e95e188712809", "act265/s81b/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 86, some "act265/s81b/2", some "act265/s81b"⟩,
  ⟨"act265-rcbba739d88f46321", "act265/s81b/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 86, some "act265/s81b/1", some "act265/s81b"⟩,
  ⟨"act265-rb52f6daa62b874e9", "act265/s81b/5", "609bf75c1f65cd9b27a9e2b45dd2e68658190ece21673cfd4e6cd787a0752201", 86, some "act265/s81b/4", some "act265/s81b"⟩,
  ⟨"act265-reabfdc8eb4c336e4", "act265/s81c", "16e78fc5ada7ab5f0b158f869ab405f61ae4fd38eb308ed0dae24e77f083fffe", 86, some "act265/s81b/1", some "act265/s81b"⟩,
  ⟨"act265-rb40803bbade351ce", "act265/s81f/a", "16e78fc5ada7ab5f0b158f869ab405f61ae4fd38eb308ed0dae24e77f083fffe", 88, some "act265/s81b/1", some "act265/s81b"⟩,
  ⟨"act265-r6bb4f6f29f107d83", "act265/s81f/b", "1fd441fee527261f64353e1c1197fb3cb975af0ad0f0e8c6894b1c8908ad9a7f", 88, some "act265/s81b/2", some "act265/s81b"⟩,
  ⟨"act265-r9f6bc7ccdbe2c90f", "act265/s81f/c", "df2d8ccefd1baf68ae2d1f8ee348ac3b6e9b5e9e2eb9133bcdba261b1315b73c", 88, some "act265/s81b/5/a", some "act265/s81b"⟩
]
theorem refs_Act265_s81b_0_checked : allLive Act265_s81b refs_Act265_s81b_0 = true := by decide

def refs_Act265_s81e_0 : List Ref := [
  ⟨"act265-re1b30c0a7c9a4428", "act265/s81e/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 88, some "act265/s81e/1", some "act265/s81e"⟩
]
theorem refs_Act265_s81e_0_checked : allLive Act265_s81e refs_Act265_s81e_0 = true := by decide

def refs_Act265_s82_0 : List Ref := [
  ⟨"act265-rce15564bcfbb2af9", "act265/s82/6", "609bf75c1f65cd9b27a9e2b45dd2e68658190ece21673cfd4e6cd787a0752201", 91, some "act265/s82/4", some "act265/s82"⟩,
  ⟨"act265-r3358bc186ebf1dd9", "act265/s82/7", "84950422bd4614cc865f0da3749ea3670eb322a793184d24131e89e9d287a7e9", 91, some "act265/s82/5", some "act265/s82"⟩,
  ⟨"act265-r001c92261f2f07e8", "act265/s82/11", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 92, some "act265/s82", some "act265/s82"⟩,
  ⟨"act265-r891d1d553888ebb7", "act265/s82/11", "b840c8c45f15456b0f6ed4c857ca14bd0936eb0be57ba5a9f88adf20817f1123", 92, some "act265/s82/10", some "act265/s82"⟩
]
theorem refs_Act265_s82_0_checked : allLive Act265_s82 refs_Act265_s82_0 = true := by decide

def refs_Act265_s87a_0 : List Ref := [
  ⟨"act265-r7b649238e3c29fdd", "act265/s87a/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 94, some "act265/s87a/1", some "act265/s87a"⟩
]
theorem refs_Act265_s87a_0_checked : allLive Act265_s87a refs_Act265_s87a_0 = true := by decide

def refs_Act574_act574_0 : List Ref := [
  ⟨"act265-rdd3c8273c3260aa5", "act265/s90", "0cb16c7a1597f901aba16c533e1cd05eee0772660903e6011da2d6b536b1f250", 95, some "act574", some "act574"⟩,
  ⟨"act265-rfb5edd1e9eedefb3", "act265/s90", "ff727b726df4fae7e5ab6d17bd827280e61aa4d0926296b8e86b38720b59267e", 95, some "act574", some "act574"⟩
]
theorem refs_Act574_act574_0_checked : allLive Act574_act574 refs_Act574_act574_0 = true := by decide

def refs_Act265_s20_0 : List Ref := [
  ⟨"act265-r147ac881e154e6c0", "act265/s91/a", "be3b208c9a94751a7e3ae1401e12fdd53b8e5b359e32cd4db3d86a62332cbd30", 96, some "act265/s20", some "act265/s20"⟩
]
theorem refs_Act265_s20_0_checked : allLive Act265_s20 refs_Act265_s20_0 = true := by decide

def refs_Act265_s21_0 : List Ref := [
  ⟨"act265-r1820010c30e5977f", "act265/s91/a", "be3b208c9a94751a7e3ae1401e12fdd53b8e5b359e32cd4db3d86a62332cbd30", 96, some "act265/s21", some "act265/s21"⟩
]
theorem refs_Act265_s21_0_checked : allLive Act265_s21 refs_Act265_s21_0 = true := by decide

def refs_Act265_s26_0 : List Ref := [
  ⟨"act265-r59354b0c9c7ad7c2", "act265/s92/a", "f64df7bb7bf355696045ae1cdd665529fa57e8b1b89737c30c5c9efc676e12e8", 96, some "act265/s26", some "act265/s26"⟩
]
theorem refs_Act265_s26_0_checked : allLive Act265_s26 refs_Act265_s26_0 = true := by decide

def refs_Act265_s27_0 : List Ref := [
  ⟨"act265-r153205c533e05481", "act265/s92/a", "f64df7bb7bf355696045ae1cdd665529fa57e8b1b89737c30c5c9efc676e12e8", 96, some "act265/s27", some "act265/s27"⟩
]
theorem refs_Act265_s27_0_checked : allLive Act265_s27 refs_Act265_s27_0 = true := by decide

def refs_Act265_s28_0 : List Ref := [
  ⟨"act265-re04a7b9fb21b64a6", "act265/s92/a", "f64df7bb7bf355696045ae1cdd665529fa57e8b1b89737c30c5c9efc676e12e8", 96, some "act265/s28", some "act265/s28"⟩
]
theorem refs_Act265_s28_0_checked : allLive Act265_s28 refs_Act265_s28_0 = true := by decide

def refs_Act265_s44_0 : List Ref := [
  ⟨"act265-rb84c23fc6896e3a9", "act265/s94/d", "ea75d62325085ebe79cfe704ca2f878dad0bde1a62a40b8813eb15c071d3b125", 97, some "act265/s44", some "act265/s44"⟩
]
theorem refs_Act265_s44_0_checked : allLive Act265_s44 refs_Act265_s44_0 = true := by decide

def refs_Act265_s94_0 : List Ref := [
  ⟨"act265-r5934a97af0731d33", "act265/s94/aa", "306b48314577259f715783d1c78d9f32b37fb6e6e3dfb03e4864d1e431a3413c", 97, some "act265/s94/a", some "act265/s94"⟩,
  ⟨"act265-r5dab021649f4ba29", "act265/s94/bb", "a04fb98f6bea532ab4a9f9b663d3c8842e8e67058d632b62bbc2781f0cad4f9b", 97, some "act265/s94/b", some "act265/s94"⟩
]
theorem refs_Act265_s94_0_checked : allLive Act265_s94 refs_Act265_s94_0 = true := by decide

def refs_Act265_s97_0 : List Ref := [
  ⟨"act265-r28f1eb8be4cbfba8", "act265/s97/b", "306b48314577259f715783d1c78d9f32b37fb6e6e3dfb03e4864d1e431a3413c", 98, some "act265/s97/a", some "act265/s97"⟩
]
theorem refs_Act265_s97_0_checked : allLive Act265_s97 refs_Act265_s97_0 = true := by decide

def refs_Act265_s62_0 : List Ref := [
  ⟨"act265-r1a2e289697d3c061", "act265/s97/c", "8b7c3daf7425d7692e46e1f3c13cc1b2aba0151113b7f6c1b72c6cb72cc6b0a3", 98, some "act265/s62", some "act265/s62"⟩
]
theorem refs_Act265_s62_0_checked : allLive Act265_s62 refs_Act265_s62_0 = true := by decide

def refs_Act265_s64_0 : List Ref := [
  ⟨"act265-r501ed46657467e6b", "act265/s97/e", "1f07811eb54a970a4c52250d885d2972dc6c719f29b625249481894996656336", 98, some "act265/s64", some "act265/s64"⟩,
  ⟨"act265-r514da4efea92b060", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s64", some "act265/s64"⟩
]
theorem refs_Act265_s64_0_checked : allLive Act265_s64 refs_Act265_s64_0 = true := by decide

def refs_Act574_chapterx_0 : List Ref := [
  ⟨"act265-r4be56738903d56ca", "act265/s101", "e3fbea64fee4f823d20777447f7cfdb7ce7772b8e2ea55d9412e8f985fcc7200", 100, some "act574/chapterx", some "act574/chapterx"⟩
]
theorem refs_Act574_chapterx_0_checked : allLive Act574_chapterx refs_Act574_chapterx_0 = true := by decide

def refs_Act265_s101a_0 : List Ref := [
  ⟨"act265-rf5914e5c0d37598b", "act265/s101a/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 101, some "act265/s101a/2", some "act265/s101a"⟩,
  ⟨"act265-r2782390fc6feb94d", "act265/s101a/4", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 101, some "act265/s101a/2", some "act265/s101a"⟩,
  ⟨"act265-r5b27fe528c1bd810", "act265/s101a/5", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 101, some "act265/s101a/2", some "act265/s101a"⟩
]
theorem refs_Act265_s101a_0_checked : allLive Act265_s101a refs_Act265_s101a_0 = true := by decide

def refs_Act265_s101c_0 : List Ref := [
  ⟨"act265-rf137828cec33b166", "act265/s101c/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 103, some "act265/s101c/1", some "act265/s101c"⟩,
  ⟨"act265-r4d9b1225e1f0aecc", "act265/s101c/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 103, some "act265/s101c/2", some "act265/s101c"⟩
]
theorem refs_Act265_s101c_0_checked : allLive Act265_s101c refs_Act265_s101c_0 = true := by decide

def refs_Act265_schedule2_0 : List Ref := [
  ⟨"act265-r954de84d8973043d", "act265/s103", "628b1b7fa96be8fda4f3a743d6872e47c0c0d1d5afe535063574860a6a029ac4", 105, some "act265/schedule2", some "act265/schedule2"⟩
]
theorem refs_Act265_schedule2_0_checked : allLive Act265_schedule2 refs_Act265_schedule2_0 = true := by decide

def refs_Act265_s58a_0 : List Ref := [
  ⟨"act265-r964cd84f2328255d", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s58a", some "act265/s58a"⟩
]
theorem refs_Act265_s58a_0_checked : allLive Act265_s58a refs_Act265_s58a_0 = true := by decide

def refs_Act265_s60b_0 : List Ref := [
  ⟨"act265-r4ad193bd32aaa861", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s60b", some "act265/s60b"⟩
]
theorem refs_Act265_s60b_0_checked : allLive Act265_s60b refs_Act265_s60b_0 = true := by decide

def refs_Act265_partxiia_0 : List Ref := [
  ⟨"act265-r301526e50ca82080", "act265/schedule1/item2/5", "4f2bd94d814627b61336264396728c9b0a4b10b5eddd5f785ab6e76f1953203f", 108, some "act265/partxiia", some "act265/partxiia"⟩
]
theorem refs_Act265_partxiia_0_checked : allLive Act265_partxiia refs_Act265_partxiia_0 = true := by decide

end MyLaw.Refs.Act265
