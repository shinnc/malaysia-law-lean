import MyLaw.Kernel.Unique
import MyLaw.Data.Act56_0
import MyLaw.Data.Act56_1
import MyLaw.Data.Act56_2
import MyLaw.Data.Act56_3

namespace MyLaw.Data
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def Act56_tables : List RootGroup := [
  Act56_act56,
  Act56_parti,
  Act56_partii,
  Act56_partiii,
  Act56_s1,
  Act56_s10,
  Act56_s100,
  Act56_s101,
  Act56_s102,
  Act56_s103,
  Act56_s104,
  Act56_s105,
  Act56_s106,
  Act56_s107,
  Act56_s108,
  Act56_s109,
  Act56_s11,
  Act56_s110,
  Act56_s111,
  Act56_s112,
  Act56_s113,
  Act56_s114,
  Act56_s114a,
  Act56_s115,
  Act56_s116,
  Act56_s117,
  Act56_s118,
  Act56_s119,
  Act56_s12,
  Act56_s120,
  Act56_s121,
  Act56_s122,
  Act56_s123,
  Act56_s124,
  Act56_s125,
  Act56_s126,
  Act56_s127,
  Act56_s128,
  Act56_s129,
  Act56_s13,
  Act56_s130,
  Act56_s131,
  Act56_s132,
  Act56_s133,
  Act56_s133a,
  Act56_s134,
  Act56_s135,
  Act56_s136,
  Act56_s137,
  Act56_s138,
  Act56_s139,
  Act56_s14,
  Act56_s140,
  Act56_s141,
  Act56_s142,
  Act56_s143,
  Act56_s144,
  Act56_s145,
  Act56_s146,
  Act56_s146a,
  Act56_s147,
  Act56_s148,
  Act56_s149,
  Act56_s15,
  Act56_s150,
  Act56_s151,
  Act56_s152,
  Act56_s153,
  Act56_s154,
  Act56_s155,
  Act56_s156,
  Act56_s157,
  Act56_s158,
  Act56_s159,
  Act56_s16,
  Act56_s160,
  Act56_s161,
  Act56_s162,
  Act56_s163,
  Act56_s164,
  Act56_s165,
  Act56_s166,
  Act56_s167,
  Act56_s17,
  Act56_s18,
  Act56_s19,
  Act56_s2,
  Act56_s20,
  Act56_s21,
  Act56_s22,
  Act56_s23,
  Act56_s24,
  Act56_s25,
  Act56_s26,
  Act56_s27,
  Act56_s28,
  Act56_s29,
  Act56_s3,
  Act56_s30,
  Act56_s31,
  Act56_s31a,
  Act56_s32,
  Act56_s32a,
  Act56_s33,
  Act56_s34,
  Act56_s35,
  Act56_s36,
  Act56_s37,
  Act56_s38,
  Act56_s39,
  Act56_s4,
  Act56_s40,
  Act56_s41,
  Act56_s42,
  Act56_s43,
  Act56_s44,
  Act56_s45,
  Act56_s46,
  Act56_s47,
  Act56_s48,
  Act56_s49,
  Act56_s5,
  Act56_s50,
  Act56_s51,
  Act56_s52,
  Act56_s53,
  Act56_s54,
  Act56_s55,
  Act56_s56,
  Act56_s57,
  Act56_s58,
  Act56_s59,
  Act56_s6,
  Act56_s60,
  Act56_s61,
  Act56_s62,
  Act56_s63,
  Act56_s64,
  Act56_s65,
  Act56_s66,
  Act56_s67,
  Act56_s68,
  Act56_s69,
  Act56_s7,
  Act56_s70,
  Act56_s71,
  Act56_s72,
  Act56_s73,
  Act56_s73a,
  Act56_s73aa,
  Act56_s74,
  Act56_s75,
  Act56_s76,
  Act56_s77,
  Act56_s78,
  Act56_s78a,
  Act56_s79,
  Act56_s8,
  Act56_s80,
  Act56_s81,
  Act56_s82,
  Act56_s83,
  Act56_s84,
  Act56_s85,
  Act56_s86,
  Act56_s87,
  Act56_s88,
  Act56_s89,
  Act56_s9,
  Act56_s90,
  Act56_s90a,
  Act56_s90b,
  Act56_s90c,
  Act56_s90d,
  Act56_s90e,
  Act56_s90f,
  Act56_s91,
  Act56_s92,
  Act56_s93,
  Act56_s94,
  Act56_s95,
  Act56_s96,
  Act56_s97,
  Act56_s98,
  Act56_s99
]

def Act56_roots : List String := Act56_tables.map RootGroup.name

def Act56_ids := Act56_tables.flatMap (fun table => table.provisions.map Provision.id)

private def idBlock_0 : List String := [Act56_act56, Act56_parti, Act56_partii, Act56_partiii, Act56_s1, Act56_s10, Act56_s100, Act56_s101, Act56_s102, Act56_s103, Act56_s104, Act56_s105].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_0_ordered : increasingIds idBlock_0 = true := by decide
private def idBlock_1 : List String := [Act56_s106, Act56_s107, Act56_s108, Act56_s109, Act56_s11, Act56_s110, Act56_s111, Act56_s112, Act56_s113, Act56_s114, Act56_s114a, Act56_s115].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_1_ordered : increasingIds idBlock_1 = true := by decide
private def idBlock_2 : List String := [Act56_s116, Act56_s117, Act56_s118, Act56_s119, Act56_s12, Act56_s120, Act56_s121, Act56_s122, Act56_s123, Act56_s124, Act56_s125, Act56_s126].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_2_ordered : increasingIds idBlock_2 = true := by decide
private def idBlock_3 : List String := [Act56_s127, Act56_s128, Act56_s129, Act56_s13, Act56_s130, Act56_s131, Act56_s132, Act56_s133, Act56_s133a, Act56_s134, Act56_s135, Act56_s136].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_3_ordered : increasingIds idBlock_3 = true := by decide
private def idBlock_4 : List String := [Act56_s137, Act56_s138, Act56_s139, Act56_s14, Act56_s140, Act56_s141, Act56_s142, Act56_s143, Act56_s144, Act56_s145, Act56_s146, Act56_s146a].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_4_ordered : increasingIds idBlock_4 = true := by decide
private def idBlock_5 : List String := [Act56_s147, Act56_s148, Act56_s149, Act56_s15, Act56_s150, Act56_s151, Act56_s152, Act56_s153, Act56_s154, Act56_s155, Act56_s156, Act56_s157].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_5_ordered : increasingIds idBlock_5 = true := by decide
private def idBlock_6 : List String := [Act56_s158, Act56_s159, Act56_s16, Act56_s160, Act56_s161, Act56_s162, Act56_s163, Act56_s164, Act56_s165, Act56_s166, Act56_s167, Act56_s17].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_6_ordered : increasingIds idBlock_6 = true := by decide
private def idBlock_7 : List String := [Act56_s18, Act56_s19, Act56_s2, Act56_s20, Act56_s21, Act56_s22, Act56_s23, Act56_s24, Act56_s25, Act56_s26, Act56_s27, Act56_s28].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_7_ordered : increasingIds idBlock_7 = true := by decide
private def idBlock_8 : List String := [Act56_s29, Act56_s3, Act56_s30, Act56_s31, Act56_s31a, Act56_s32, Act56_s32a, Act56_s33, Act56_s34, Act56_s35, Act56_s36, Act56_s37].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_8_ordered : increasingIds idBlock_8 = true := by decide
private def idBlock_9 : List String := [Act56_s38, Act56_s39, Act56_s4, Act56_s40, Act56_s41, Act56_s42, Act56_s43, Act56_s44, Act56_s45, Act56_s46, Act56_s47, Act56_s48].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_9_ordered : increasingIds idBlock_9 = true := by decide
private def idBlock_10 : List String := [Act56_s49, Act56_s5, Act56_s50, Act56_s51, Act56_s52, Act56_s53, Act56_s54, Act56_s55, Act56_s56, Act56_s57, Act56_s58, Act56_s59].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_10_ordered : increasingIds idBlock_10 = true := by decide
private def idBlock_11 : List String := [Act56_s6, Act56_s60, Act56_s61, Act56_s62, Act56_s63, Act56_s64, Act56_s65, Act56_s66, Act56_s67, Act56_s68, Act56_s69, Act56_s7].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_11_ordered : increasingIds idBlock_11 = true := by decide
private def idBlock_12 : List String := [Act56_s70, Act56_s71, Act56_s72, Act56_s73, Act56_s73a, Act56_s73aa, Act56_s74, Act56_s75, Act56_s76, Act56_s77, Act56_s78, Act56_s78a].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_12_ordered : increasingIds idBlock_12 = true := by decide
private def idBlock_13 : List String := [Act56_s79, Act56_s8, Act56_s80, Act56_s81, Act56_s82, Act56_s83, Act56_s84, Act56_s85, Act56_s86, Act56_s87, Act56_s88, Act56_s89].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_13_ordered : increasingIds idBlock_13 = true := by decide
private def idBlock_14 : List String := [Act56_s9, Act56_s90, Act56_s90a, Act56_s90b, Act56_s90c, Act56_s90d, Act56_s90e, Act56_s90f, Act56_s91, Act56_s92, Act56_s93, Act56_s94].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_14_ordered : increasingIds idBlock_14 = true := by decide
private def idBlock_15 : List String := [Act56_s95, Act56_s96, Act56_s97, Act56_s98, Act56_s99].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_15_ordered : increasingIds idBlock_15 = true := by decide

theorem Act56_nodup : Act56_ids.Nodup :=
  nodupOfIncreasing _ (increasingAppend idBlock_0 _ idBlock_0_ordered (increasingAppend idBlock_1 _ idBlock_1_ordered (increasingAppend idBlock_2 _ idBlock_2_ordered (increasingAppend idBlock_3 _ idBlock_3_ordered (increasingAppend idBlock_4 _ idBlock_4_ordered (increasingAppend idBlock_5 _ idBlock_5_ordered (increasingAppend idBlock_6 _ idBlock_6_ordered (increasingAppend idBlock_7 _ idBlock_7_ordered (increasingAppend idBlock_8 _ idBlock_8_ordered (increasingAppend idBlock_9 _ idBlock_9_ordered (increasingAppend idBlock_10 _ idBlock_10_ordered (increasingAppend idBlock_11 _ idBlock_11_ordered (increasingAppend idBlock_12 _ idBlock_12_ordered (increasingAppend idBlock_13 _ idBlock_13_ordered (increasingAppend idBlock_14 _ idBlock_14_ordered (idBlock_15_ordered) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end MyLaw.Data
