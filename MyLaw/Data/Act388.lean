import MyLaw.Kernel.Unique
import MyLaw.Data.Act388_0
import MyLaw.Data.Act388_1
import MyLaw.Data.Act388_2

namespace MyLaw.Data
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def Act388_tables : List RootGroup := [
  Act388_act388,
  Act388_parti,
  Act388_partii,
  Act388_partiii,
  Act388_s1,
  Act388_s10,
  Act388_s100,
  Act388_s101,
  Act388_s102,
  Act388_s103,
  Act388_s104,
  Act388_s105,
  Act388_s106,
  Act388_s107,
  Act388_s108,
  Act388_s109,
  Act388_s11,
  Act388_s110,
  Act388_s111,
  Act388_s112,
  Act388_s113,
  Act388_s114,
  Act388_s115,
  Act388_s116,
  Act388_s117,
  Act388_s118,
  Act388_s119,
  Act388_s12,
  Act388_s120,
  Act388_s121,
  Act388_s122,
  Act388_s123,
  Act388_s124,
  Act388_s125,
  Act388_s126,
  Act388_s127,
  Act388_s128,
  Act388_s129,
  Act388_s13,
  Act388_s130,
  Act388_s131,
  Act388_s132,
  Act388_s14,
  Act388_s15,
  Act388_s16,
  Act388_s17,
  Act388_s17a,
  Act388_s18,
  Act388_s19,
  Act388_s2,
  Act388_s20,
  Act388_s21,
  Act388_s22,
  Act388_s23,
  Act388_s24,
  Act388_s25,
  Act388_s26,
  Act388_s27,
  Act388_s28,
  Act388_s29,
  Act388_s3,
  Act388_s30,
  Act388_s31,
  Act388_s32,
  Act388_s33,
  Act388_s34,
  Act388_s35,
  Act388_s36,
  Act388_s37,
  Act388_s38,
  Act388_s39,
  Act388_s4,
  Act388_s40,
  Act388_s41,
  Act388_s42,
  Act388_s43,
  Act388_s44,
  Act388_s45,
  Act388_s46,
  Act388_s47,
  Act388_s48,
  Act388_s49,
  Act388_s5,
  Act388_s50,
  Act388_s51,
  Act388_s52,
  Act388_s53,
  Act388_s54,
  Act388_s55,
  Act388_s56,
  Act388_s57,
  Act388_s58,
  Act388_s59,
  Act388_s6,
  Act388_s60,
  Act388_s61,
  Act388_s62,
  Act388_s62a,
  Act388_s63,
  Act388_s64,
  Act388_s65,
  Act388_s66,
  Act388_s67,
  Act388_s68,
  Act388_s69,
  Act388_s7,
  Act388_s70,
  Act388_s71,
  Act388_s72,
  Act388_s73,
  Act388_s74,
  Act388_s75,
  Act388_s76,
  Act388_s77,
  Act388_s78,
  Act388_s79,
  Act388_s8,
  Act388_s80,
  Act388_s81,
  Act388_s82,
  Act388_s83,
  Act388_s84,
  Act388_s85,
  Act388_s86,
  Act388_s87,
  Act388_s88,
  Act388_s89,
  Act388_s9,
  Act388_s90,
  Act388_s91,
  Act388_s92,
  Act388_s93,
  Act388_s94,
  Act388_s95,
  Act388_s96,
  Act388_s97,
  Act388_s98,
  Act388_s99,
  Act388_schedule1,
  Act388_schedule2
]

def Act388_roots : List String := Act388_tables.map RootGroup.name

def Act388_ids := Act388_tables.flatMap (fun table => table.provisions.map Provision.id)

private def idBlock_0 : List String := [Act388_act388, Act388_parti, Act388_partii, Act388_partiii, Act388_s1, Act388_s10, Act388_s100, Act388_s101, Act388_s102, Act388_s103, Act388_s104, Act388_s105].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_0_ordered : increasingIds idBlock_0 = true := by decide
private def idBlock_1 : List String := [Act388_s106, Act388_s107, Act388_s108, Act388_s109, Act388_s11, Act388_s110, Act388_s111, Act388_s112, Act388_s113, Act388_s114, Act388_s115, Act388_s116].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_1_ordered : increasingIds idBlock_1 = true := by decide
private def idBlock_2 : List String := [Act388_s117, Act388_s118, Act388_s119, Act388_s12, Act388_s120, Act388_s121, Act388_s122, Act388_s123, Act388_s124, Act388_s125, Act388_s126, Act388_s127].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_2_ordered : increasingIds idBlock_2 = true := by decide
private def idBlock_3 : List String := [Act388_s128, Act388_s129, Act388_s13, Act388_s130, Act388_s131, Act388_s132, Act388_s14, Act388_s15, Act388_s16, Act388_s17, Act388_s17a, Act388_s18].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_3_ordered : increasingIds idBlock_3 = true := by decide
private def idBlock_4 : List String := [Act388_s19, Act388_s2, Act388_s20, Act388_s21, Act388_s22, Act388_s23, Act388_s24, Act388_s25, Act388_s26, Act388_s27, Act388_s28, Act388_s29].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_4_ordered : increasingIds idBlock_4 = true := by decide
private def idBlock_5 : List String := [Act388_s3, Act388_s30, Act388_s31, Act388_s32, Act388_s33, Act388_s34, Act388_s35, Act388_s36, Act388_s37, Act388_s38, Act388_s39, Act388_s4].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_5_ordered : increasingIds idBlock_5 = true := by decide
private def idBlock_6 : List String := [Act388_s40, Act388_s41, Act388_s42, Act388_s43, Act388_s44, Act388_s45, Act388_s46, Act388_s47, Act388_s48, Act388_s49, Act388_s5, Act388_s50].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_6_ordered : increasingIds idBlock_6 = true := by decide
private def idBlock_7 : List String := [Act388_s51, Act388_s52, Act388_s53, Act388_s54, Act388_s55, Act388_s56, Act388_s57, Act388_s58, Act388_s59, Act388_s6, Act388_s60, Act388_s61].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_7_ordered : increasingIds idBlock_7 = true := by decide
private def idBlock_8 : List String := [Act388_s62, Act388_s62a, Act388_s63, Act388_s64, Act388_s65, Act388_s66, Act388_s67, Act388_s68, Act388_s69, Act388_s7, Act388_s70, Act388_s71].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_8_ordered : increasingIds idBlock_8 = true := by decide
private def idBlock_9 : List String := [Act388_s72, Act388_s73, Act388_s74, Act388_s75, Act388_s76, Act388_s77, Act388_s78, Act388_s79, Act388_s8, Act388_s80, Act388_s81, Act388_s82].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_9_ordered : increasingIds idBlock_9 = true := by decide
private def idBlock_10 : List String := [Act388_s83, Act388_s84, Act388_s85, Act388_s86, Act388_s87, Act388_s88, Act388_s89, Act388_s9, Act388_s90, Act388_s91, Act388_s92, Act388_s93].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_10_ordered : increasingIds idBlock_10 = true := by decide
private def idBlock_11 : List String := [Act388_s94, Act388_s95, Act388_s96, Act388_s97, Act388_s98, Act388_s99, Act388_schedule1, Act388_schedule2].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_11_ordered : increasingIds idBlock_11 = true := by decide

theorem Act388_nodup : Act388_ids.Nodup :=
  nodupOfIncreasing _ (increasingAppend idBlock_0 _ idBlock_0_ordered (increasingAppend idBlock_1 _ idBlock_1_ordered (increasingAppend idBlock_2 _ idBlock_2_ordered (increasingAppend idBlock_3 _ idBlock_3_ordered (increasingAppend idBlock_4 _ idBlock_4_ordered (increasingAppend idBlock_5 _ idBlock_5_ordered (increasingAppend idBlock_6 _ idBlock_6_ordered (increasingAppend idBlock_7 _ idBlock_7_ordered (increasingAppend idBlock_8 _ idBlock_8_ordered (increasingAppend idBlock_9 _ idBlock_9_ordered (increasingAppend idBlock_10 _ idBlock_10_ordered (idBlock_11_ordered) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end MyLaw.Data
