import MyLaw.Kernel.Unique
import MyLaw.Data.Act709_0
import MyLaw.Data.Act709_1
import MyLaw.Data.Act709_2
import MyLaw.Data.Act709_3

namespace MyLaw.Data
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def Act709_tables : List RootGroup := [
  Act709_act709,
  Act709_parti,
  Act709_partii,
  Act709_partiii,
  Act709_partiv,
  Act709_partix,
  Act709_partv,
  Act709_partvi,
  Act709_partvii,
  Act709_partviii,
  Act709_partx,
  Act709_partxi,
  Act709_s1,
  Act709_s10,
  Act709_s100,
  Act709_s101,
  Act709_s102,
  Act709_s103,
  Act709_s104,
  Act709_s105,
  Act709_s106,
  Act709_s107,
  Act709_s108,
  Act709_s109,
  Act709_s11,
  Act709_s110,
  Act709_s111,
  Act709_s112,
  Act709_s113,
  Act709_s114,
  Act709_s115,
  Act709_s116,
  Act709_s117,
  Act709_s118,
  Act709_s119,
  Act709_s12,
  Act709_s120,
  Act709_s121,
  Act709_s122,
  Act709_s123,
  Act709_s124,
  Act709_s125,
  Act709_s126,
  Act709_s127,
  Act709_s128,
  Act709_s129,
  Act709_s12a,
  Act709_s12b,
  Act709_s13,
  Act709_s130,
  Act709_s131,
  Act709_s132,
  Act709_s133,
  Act709_s134,
  Act709_s135,
  Act709_s136,
  Act709_s137,
  Act709_s138,
  Act709_s139,
  Act709_s14,
  Act709_s140,
  Act709_s141,
  Act709_s142,
  Act709_s143,
  Act709_s144,
  Act709_s145,
  Act709_s146,
  Act709_s15,
  Act709_s16,
  Act709_s17,
  Act709_s18,
  Act709_s19,
  Act709_s2,
  Act709_s20,
  Act709_s21,
  Act709_s22,
  Act709_s23,
  Act709_s24,
  Act709_s25,
  Act709_s26,
  Act709_s27,
  Act709_s28,
  Act709_s29,
  Act709_s3,
  Act709_s30,
  Act709_s31,
  Act709_s32,
  Act709_s33,
  Act709_s34,
  Act709_s35,
  Act709_s36,
  Act709_s37,
  Act709_s38,
  Act709_s39,
  Act709_s4,
  Act709_s40,
  Act709_s41,
  Act709_s42,
  Act709_s43,
  Act709_s43a,
  Act709_s44,
  Act709_s45,
  Act709_s46,
  Act709_s47,
  Act709_s48,
  Act709_s49,
  Act709_s5,
  Act709_s50,
  Act709_s51,
  Act709_s52,
  Act709_s53,
  Act709_s54,
  Act709_s55,
  Act709_s56,
  Act709_s57,
  Act709_s58,
  Act709_s59,
  Act709_s6,
  Act709_s60,
  Act709_s61,
  Act709_s62,
  Act709_s63,
  Act709_s64,
  Act709_s65,
  Act709_s66,
  Act709_s67,
  Act709_s68,
  Act709_s69,
  Act709_s7,
  Act709_s70,
  Act709_s71,
  Act709_s72,
  Act709_s73,
  Act709_s74,
  Act709_s75,
  Act709_s76,
  Act709_s77,
  Act709_s78,
  Act709_s79,
  Act709_s8,
  Act709_s80,
  Act709_s81,
  Act709_s82,
  Act709_s83,
  Act709_s84,
  Act709_s85,
  Act709_s86,
  Act709_s87,
  Act709_s88,
  Act709_s89,
  Act709_s9,
  Act709_s90,
  Act709_s91,
  Act709_s92,
  Act709_s93,
  Act709_s94,
  Act709_s95,
  Act709_s96,
  Act709_s97,
  Act709_s98,
  Act709_s99
]

def Act709_roots : List String := Act709_tables.map RootGroup.name

def Act709_ids := Act709_tables.flatMap (fun table => table.provisions.map Provision.id)

private def idBlock_0 : List String := [Act709_act709, Act709_parti, Act709_partii, Act709_partiii, Act709_partiv, Act709_partix, Act709_partv, Act709_partvi, Act709_partvii, Act709_partviii, Act709_partx, Act709_partxi].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_0_ordered : increasingIds idBlock_0 = true := by decide
private def idBlock_1 : List String := [Act709_s1, Act709_s10, Act709_s100, Act709_s101, Act709_s102, Act709_s103, Act709_s104, Act709_s105, Act709_s106, Act709_s107, Act709_s108, Act709_s109].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_1_ordered : increasingIds idBlock_1 = true := by decide
private def idBlock_2 : List String := [Act709_s11, Act709_s110, Act709_s111, Act709_s112, Act709_s113, Act709_s114, Act709_s115, Act709_s116, Act709_s117, Act709_s118, Act709_s119, Act709_s12].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_2_ordered : increasingIds idBlock_2 = true := by decide
private def idBlock_3 : List String := [Act709_s120, Act709_s121, Act709_s122, Act709_s123, Act709_s124, Act709_s125, Act709_s126, Act709_s127, Act709_s128, Act709_s129, Act709_s12a, Act709_s12b].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_3_ordered : increasingIds idBlock_3 = true := by decide
private def idBlock_4 : List String := [Act709_s13, Act709_s130, Act709_s131, Act709_s132, Act709_s133, Act709_s134, Act709_s135, Act709_s136, Act709_s137, Act709_s138, Act709_s139, Act709_s14].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_4_ordered : increasingIds idBlock_4 = true := by decide
private def idBlock_5 : List String := [Act709_s140, Act709_s141, Act709_s142, Act709_s143, Act709_s144, Act709_s145, Act709_s146, Act709_s15, Act709_s16, Act709_s17, Act709_s18, Act709_s19].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_5_ordered : increasingIds idBlock_5 = true := by decide
private def idBlock_6 : List String := [Act709_s2, Act709_s20, Act709_s21, Act709_s22, Act709_s23, Act709_s24, Act709_s25, Act709_s26, Act709_s27, Act709_s28, Act709_s29, Act709_s3].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_6_ordered : increasingIds idBlock_6 = true := by decide
private def idBlock_7 : List String := [Act709_s30, Act709_s31, Act709_s32, Act709_s33, Act709_s34, Act709_s35, Act709_s36, Act709_s37, Act709_s38, Act709_s39, Act709_s4, Act709_s40].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_7_ordered : increasingIds idBlock_7 = true := by decide
private def idBlock_8 : List String := [Act709_s41, Act709_s42, Act709_s43, Act709_s43a, Act709_s44, Act709_s45, Act709_s46, Act709_s47, Act709_s48, Act709_s49, Act709_s5, Act709_s50].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_8_ordered : increasingIds idBlock_8 = true := by decide
private def idBlock_9 : List String := [Act709_s51, Act709_s52, Act709_s53, Act709_s54, Act709_s55, Act709_s56, Act709_s57, Act709_s58, Act709_s59, Act709_s6, Act709_s60, Act709_s61].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_9_ordered : increasingIds idBlock_9 = true := by decide
private def idBlock_10 : List String := [Act709_s62, Act709_s63, Act709_s64, Act709_s65, Act709_s66, Act709_s67, Act709_s68, Act709_s69, Act709_s7, Act709_s70, Act709_s71, Act709_s72].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_10_ordered : increasingIds idBlock_10 = true := by decide
private def idBlock_11 : List String := [Act709_s73, Act709_s74, Act709_s75, Act709_s76, Act709_s77, Act709_s78, Act709_s79, Act709_s8, Act709_s80, Act709_s81, Act709_s82, Act709_s83].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_11_ordered : increasingIds idBlock_11 = true := by decide
private def idBlock_12 : List String := [Act709_s84, Act709_s85, Act709_s86, Act709_s87, Act709_s88, Act709_s89, Act709_s9, Act709_s90, Act709_s91, Act709_s92, Act709_s93, Act709_s94].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_12_ordered : increasingIds idBlock_12 = true := by decide
private def idBlock_13 : List String := [Act709_s95, Act709_s96, Act709_s97, Act709_s98, Act709_s99].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_13_ordered : increasingIds idBlock_13 = true := by decide

theorem Act709_nodup : Act709_ids.Nodup :=
  nodupOfIncreasing _ (increasingAppend idBlock_0 _ idBlock_0_ordered (increasingAppend idBlock_1 _ idBlock_1_ordered (increasingAppend idBlock_2 _ idBlock_2_ordered (increasingAppend idBlock_3 _ idBlock_3_ordered (increasingAppend idBlock_4 _ idBlock_4_ordered (increasingAppend idBlock_5 _ idBlock_5_ordered (increasingAppend idBlock_6 _ idBlock_6_ordered (increasingAppend idBlock_7 _ idBlock_7_ordered (increasingAppend idBlock_8 _ idBlock_8_ordered (increasingAppend idBlock_9 _ idBlock_9_ordered (increasingAppend idBlock_10 _ idBlock_10_ordered (increasingAppend idBlock_11 _ idBlock_11_ordered (increasingAppend idBlock_12 _ idBlock_12_ordered (idBlock_13_ordered) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end MyLaw.Data
