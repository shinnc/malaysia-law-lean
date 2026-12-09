import MyLaw.Kernel.Unique
import MyLaw.Data.Act136_0
import MyLaw.Data.Act136_1
import MyLaw.Data.Act136_2
import MyLaw.Data.Act136_3
import MyLaw.Data.Act136_4

namespace MyLaw.Data
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def Act136_tables : List RootGroup := [
  Act136_act136,
  Act136_parti,
  Act136_partii,
  Act136_partiii,
  Act136_partiv,
  Act136_partix,
  Act136_partv,
  Act136_partvi,
  Act136_partvii,
  Act136_partviii,
  Act136_partx,
  Act136_s1,
  Act136_s10,
  Act136_s100,
  Act136_s101,
  Act136_s102,
  Act136_s103,
  Act136_s104,
  Act136_s105,
  Act136_s106,
  Act136_s107,
  Act136_s108,
  Act136_s109,
  Act136_s11,
  Act136_s110,
  Act136_s111,
  Act136_s112,
  Act136_s113,
  Act136_s114,
  Act136_s115,
  Act136_s116,
  Act136_s117,
  Act136_s118,
  Act136_s119,
  Act136_s12,
  Act136_s120,
  Act136_s121,
  Act136_s122,
  Act136_s123,
  Act136_s124,
  Act136_s125,
  Act136_s126,
  Act136_s127,
  Act136_s128,
  Act136_s129,
  Act136_s13,
  Act136_s130,
  Act136_s131,
  Act136_s132,
  Act136_s133,
  Act136_s134,
  Act136_s135,
  Act136_s136,
  Act136_s137,
  Act136_s138,
  Act136_s139,
  Act136_s14,
  Act136_s140,
  Act136_s141,
  Act136_s142,
  Act136_s143,
  Act136_s144,
  Act136_s145,
  Act136_s146,
  Act136_s147,
  Act136_s148,
  Act136_s149,
  Act136_s15,
  Act136_s150,
  Act136_s151,
  Act136_s152,
  Act136_s153,
  Act136_s154,
  Act136_s155,
  Act136_s156,
  Act136_s157,
  Act136_s158,
  Act136_s159,
  Act136_s16,
  Act136_s160,
  Act136_s161,
  Act136_s162,
  Act136_s163,
  Act136_s164,
  Act136_s165,
  Act136_s166,
  Act136_s167,
  Act136_s168,
  Act136_s169,
  Act136_s17,
  Act136_s170,
  Act136_s171,
  Act136_s172,
  Act136_s173,
  Act136_s174,
  Act136_s175,
  Act136_s176,
  Act136_s177,
  Act136_s178,
  Act136_s179,
  Act136_s18,
  Act136_s180,
  Act136_s181,
  Act136_s182,
  Act136_s183,
  Act136_s184,
  Act136_s185,
  Act136_s186,
  Act136_s187,
  Act136_s188,
  Act136_s189,
  Act136_s19,
  Act136_s190,
  Act136_s191,
  Act136_s2,
  Act136_s20,
  Act136_s21,
  Act136_s22,
  Act136_s23,
  Act136_s24,
  Act136_s25,
  Act136_s26,
  Act136_s27,
  Act136_s28,
  Act136_s29,
  Act136_s3,
  Act136_s30,
  Act136_s31,
  Act136_s32,
  Act136_s33,
  Act136_s34,
  Act136_s35,
  Act136_s36,
  Act136_s37,
  Act136_s38,
  Act136_s39,
  Act136_s4,
  Act136_s40,
  Act136_s41,
  Act136_s42,
  Act136_s43,
  Act136_s44,
  Act136_s45,
  Act136_s46,
  Act136_s47,
  Act136_s48,
  Act136_s49,
  Act136_s5,
  Act136_s50,
  Act136_s51,
  Act136_s52,
  Act136_s53,
  Act136_s54,
  Act136_s55,
  Act136_s56,
  Act136_s57,
  Act136_s58,
  Act136_s59,
  Act136_s6,
  Act136_s60,
  Act136_s61,
  Act136_s62,
  Act136_s63,
  Act136_s64,
  Act136_s65,
  Act136_s66,
  Act136_s67,
  Act136_s68,
  Act136_s69,
  Act136_s7,
  Act136_s70,
  Act136_s71,
  Act136_s72,
  Act136_s73,
  Act136_s74,
  Act136_s75,
  Act136_s76,
  Act136_s77,
  Act136_s78,
  Act136_s79,
  Act136_s8,
  Act136_s80,
  Act136_s81,
  Act136_s82,
  Act136_s83,
  Act136_s84,
  Act136_s85,
  Act136_s86,
  Act136_s87,
  Act136_s88,
  Act136_s89,
  Act136_s9,
  Act136_s90,
  Act136_s91,
  Act136_s92,
  Act136_s93,
  Act136_s94,
  Act136_s95,
  Act136_s96,
  Act136_s97,
  Act136_s98,
  Act136_s99
]

def Act136_roots : List String := Act136_tables.map RootGroup.name

def Act136_ids := Act136_tables.flatMap (fun table => table.provisions.map Provision.id)

private def idBlock_0 : List String := [Act136_act136, Act136_parti, Act136_partii, Act136_partiii, Act136_partiv, Act136_partix, Act136_partv, Act136_partvi, Act136_partvii, Act136_partviii, Act136_partx, Act136_s1].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_0_ordered : increasingIds idBlock_0 = true := by decide
private def idBlock_1 : List String := [Act136_s10, Act136_s100, Act136_s101, Act136_s102, Act136_s103, Act136_s104, Act136_s105, Act136_s106, Act136_s107, Act136_s108, Act136_s109, Act136_s11].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_1_ordered : increasingIds idBlock_1 = true := by decide
private def idBlock_2 : List String := [Act136_s110, Act136_s111, Act136_s112, Act136_s113, Act136_s114, Act136_s115, Act136_s116, Act136_s117, Act136_s118, Act136_s119, Act136_s12, Act136_s120].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_2_ordered : increasingIds idBlock_2 = true := by decide
private def idBlock_3 : List String := [Act136_s121, Act136_s122, Act136_s123, Act136_s124, Act136_s125, Act136_s126, Act136_s127, Act136_s128, Act136_s129, Act136_s13, Act136_s130, Act136_s131].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_3_ordered : increasingIds idBlock_3 = true := by decide
private def idBlock_4 : List String := [Act136_s132, Act136_s133, Act136_s134, Act136_s135, Act136_s136, Act136_s137, Act136_s138, Act136_s139, Act136_s14, Act136_s140, Act136_s141, Act136_s142].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_4_ordered : increasingIds idBlock_4 = true := by decide
private def idBlock_5 : List String := [Act136_s143, Act136_s144, Act136_s145, Act136_s146, Act136_s147, Act136_s148, Act136_s149, Act136_s15, Act136_s150, Act136_s151, Act136_s152, Act136_s153].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_5_ordered : increasingIds idBlock_5 = true := by decide
private def idBlock_6 : List String := [Act136_s154, Act136_s155, Act136_s156, Act136_s157, Act136_s158, Act136_s159, Act136_s16, Act136_s160, Act136_s161, Act136_s162, Act136_s163, Act136_s164].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_6_ordered : increasingIds idBlock_6 = true := by decide
private def idBlock_7 : List String := [Act136_s165, Act136_s166, Act136_s167, Act136_s168, Act136_s169, Act136_s17, Act136_s170, Act136_s171, Act136_s172, Act136_s173, Act136_s174, Act136_s175].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_7_ordered : increasingIds idBlock_7 = true := by decide
private def idBlock_8 : List String := [Act136_s176, Act136_s177, Act136_s178, Act136_s179, Act136_s18, Act136_s180, Act136_s181, Act136_s182, Act136_s183, Act136_s184, Act136_s185, Act136_s186].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_8_ordered : increasingIds idBlock_8 = true := by decide
private def idBlock_9 : List String := [Act136_s187, Act136_s188, Act136_s189, Act136_s19, Act136_s190, Act136_s191, Act136_s2, Act136_s20, Act136_s21, Act136_s22, Act136_s23, Act136_s24].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_9_ordered : increasingIds idBlock_9 = true := by decide
private def idBlock_10 : List String := [Act136_s25, Act136_s26, Act136_s27, Act136_s28, Act136_s29, Act136_s3, Act136_s30, Act136_s31, Act136_s32, Act136_s33, Act136_s34, Act136_s35].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_10_ordered : increasingIds idBlock_10 = true := by decide
private def idBlock_11 : List String := [Act136_s36, Act136_s37, Act136_s38, Act136_s39, Act136_s4, Act136_s40, Act136_s41, Act136_s42, Act136_s43, Act136_s44, Act136_s45, Act136_s46].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_11_ordered : increasingIds idBlock_11 = true := by decide
private def idBlock_12 : List String := [Act136_s47, Act136_s48, Act136_s49, Act136_s5, Act136_s50, Act136_s51, Act136_s52, Act136_s53, Act136_s54, Act136_s55, Act136_s56, Act136_s57].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_12_ordered : increasingIds idBlock_12 = true := by decide
private def idBlock_13 : List String := [Act136_s58, Act136_s59, Act136_s6, Act136_s60, Act136_s61, Act136_s62, Act136_s63, Act136_s64, Act136_s65, Act136_s66, Act136_s67, Act136_s68].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_13_ordered : increasingIds idBlock_13 = true := by decide
private def idBlock_14 : List String := [Act136_s69, Act136_s7, Act136_s70, Act136_s71, Act136_s72, Act136_s73, Act136_s74, Act136_s75, Act136_s76, Act136_s77, Act136_s78, Act136_s79].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_14_ordered : increasingIds idBlock_14 = true := by decide
private def idBlock_15 : List String := [Act136_s8, Act136_s80, Act136_s81, Act136_s82, Act136_s83, Act136_s84, Act136_s85, Act136_s86, Act136_s87, Act136_s88, Act136_s89, Act136_s9].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_15_ordered : increasingIds idBlock_15 = true := by decide
private def idBlock_16 : List String := [Act136_s90, Act136_s91, Act136_s92, Act136_s93, Act136_s94, Act136_s95, Act136_s96, Act136_s97, Act136_s98, Act136_s99].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_16_ordered : increasingIds idBlock_16 = true := by decide

theorem Act136_nodup : Act136_ids.Nodup :=
  nodupOfIncreasing _ (increasingAppend idBlock_0 _ idBlock_0_ordered (increasingAppend idBlock_1 _ idBlock_1_ordered (increasingAppend idBlock_2 _ idBlock_2_ordered (increasingAppend idBlock_3 _ idBlock_3_ordered (increasingAppend idBlock_4 _ idBlock_4_ordered (increasingAppend idBlock_5 _ idBlock_5_ordered (increasingAppend idBlock_6 _ idBlock_6_ordered (increasingAppend idBlock_7 _ idBlock_7_ordered (increasingAppend idBlock_8 _ idBlock_8_ordered (increasingAppend idBlock_9 _ idBlock_9_ordered (increasingAppend idBlock_10 _ idBlock_10_ordered (increasingAppend idBlock_11 _ idBlock_11_ordered (increasingAppend idBlock_12 _ idBlock_12_ordered (increasingAppend idBlock_13 _ idBlock_13_ordered (increasingAppend idBlock_14 _ idBlock_14_ordered (increasingAppend idBlock_15 _ idBlock_15_ordered (idBlock_16_ordered) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end MyLaw.Data
