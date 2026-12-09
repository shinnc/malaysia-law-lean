import MyLaw.Kernel.Unique
import MyLaw.Data.Act265_0
import MyLaw.Data.Act265_1
import MyLaw.Data.Act265_2
import MyLaw.Data.Act265_3

namespace MyLaw.Data
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def Act265_tables : List RootGroup := [
  Act265_act265,
  Act265_parti,
  Act265_partii,
  Act265_partiii,
  Act265_partiv,
  Act265_partix,
  Act265_partv,
  Act265_partvi,
  Act265_partvii,
  Act265_partviii,
  Act265_partx,
  Act265_partxi,
  Act265_partxii,
  Act265_partxiia,
  Act265_partxiib,
  Act265_partxiic,
  Act265_partxiii,
  Act265_partxiv,
  Act265_partxix,
  Act265_partxv,
  Act265_partxva,
  Act265_partxvi,
  Act265_partxvii,
  Act265_partxviii,
  Act265_s1,
  Act265_s10,
  Act265_s100,
  Act265_s101,
  Act265_s101a,
  Act265_s101b,
  Act265_s101c,
  Act265_s102,
  Act265_s103,
  Act265_s11,
  Act265_s12,
  Act265_s13,
  Act265_s14,
  Act265_s15,
  Act265_s16,
  Act265_s17,
  Act265_s17a,
  Act265_s18,
  Act265_s18a,
  Act265_s19,
  Act265_s2,
  Act265_s20,
  Act265_s21,
  Act265_s22,
  Act265_s23,
  Act265_s24,
  Act265_s25,
  Act265_s25a,
  Act265_s26,
  Act265_s27,
  Act265_s28,
  Act265_s29,
  Act265_s2a,
  Act265_s2b,
  Act265_s3,
  Act265_s30,
  Act265_s31,
  Act265_s32,
  Act265_s33,
  Act265_s33a,
  Act265_s34,
  Act265_s35,
  Act265_s36,
  Act265_s37,
  Act265_s38,
  Act265_s39,
  Act265_s4,
  Act265_s40,
  Act265_s41,
  Act265_s41a,
  Act265_s42,
  Act265_s43,
  Act265_s44,
  Act265_s44a,
  Act265_s45,
  Act265_s46,
  Act265_s47,
  Act265_s48,
  Act265_s49,
  Act265_s5,
  Act265_s50,
  Act265_s51,
  Act265_s52,
  Act265_s53,
  Act265_s54,
  Act265_s55,
  Act265_s56,
  Act265_s57,
  Act265_s57a,
  Act265_s57b,
  Act265_s58,
  Act265_s58a,
  Act265_s59,
  Act265_s6,
  Act265_s60,
  Act265_s60a,
  Act265_s60b,
  Act265_s60c,
  Act265_s60d,
  Act265_s60e,
  Act265_s60f,
  Act265_s60fa,
  Act265_s60g,
  Act265_s60h,
  Act265_s60i,
  Act265_s60j,
  Act265_s60k,
  Act265_s60ka,
  Act265_s60l,
  Act265_s60m,
  Act265_s60n,
  Act265_s60o,
  Act265_s60p,
  Act265_s60q,
  Act265_s61,
  Act265_s62,
  Act265_s63,
  Act265_s63a,
  Act265_s64,
  Act265_s65,
  Act265_s66,
  Act265_s67,
  Act265_s68,
  Act265_s69,
  Act265_s69a,
  Act265_s69b,
  Act265_s69c,
  Act265_s69d,
  Act265_s69e,
  Act265_s69f,
  Act265_s7,
  Act265_s70,
  Act265_s71,
  Act265_s72,
  Act265_s73,
  Act265_s74,
  Act265_s75,
  Act265_s76,
  Act265_s77,
  Act265_s78,
  Act265_s79,
  Act265_s7a,
  Act265_s7b,
  Act265_s8,
  Act265_s80,
  Act265_s81,
  Act265_s81a,
  Act265_s81b,
  Act265_s81c,
  Act265_s81d,
  Act265_s81e,
  Act265_s81f,
  Act265_s81g,
  Act265_s81h,
  Act265_s82,
  Act265_s83,
  Act265_s84,
  Act265_s85,
  Act265_s85a,
  Act265_s86,
  Act265_s87,
  Act265_s87a,
  Act265_s88,
  Act265_s89,
  Act265_s9,
  Act265_s90,
  Act265_s90a,
  Act265_s90b,
  Act265_s91,
  Act265_s92,
  Act265_s93,
  Act265_s94,
  Act265_s95,
  Act265_s96,
  Act265_s97,
  Act265_s98,
  Act265_s99,
  Act265_s99a,
  Act265_schedule1,
  Act265_schedule2
]

def Act265_roots : List String := Act265_tables.map RootGroup.name

def Act265_ids := Act265_tables.flatMap (fun table => table.provisions.map Provision.id)

private def idBlock_0 : List String := [Act265_act265, Act265_parti, Act265_partii, Act265_partiii, Act265_partiv, Act265_partix, Act265_partv, Act265_partvi, Act265_partvii, Act265_partviii, Act265_partx, Act265_partxi].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_0_ordered : increasingIds idBlock_0 = true := by decide
private def idBlock_1 : List String := [Act265_partxii, Act265_partxiia, Act265_partxiib, Act265_partxiic, Act265_partxiii, Act265_partxiv, Act265_partxix, Act265_partxv, Act265_partxva, Act265_partxvi, Act265_partxvii, Act265_partxviii].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_1_ordered : increasingIds idBlock_1 = true := by decide
private def idBlock_2 : List String := [Act265_s1, Act265_s10, Act265_s100, Act265_s101, Act265_s101a, Act265_s101b, Act265_s101c, Act265_s102, Act265_s103, Act265_s11, Act265_s12, Act265_s13].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_2_ordered : increasingIds idBlock_2 = true := by decide
private def idBlock_3 : List String := [Act265_s14, Act265_s15, Act265_s16, Act265_s17, Act265_s17a, Act265_s18, Act265_s18a, Act265_s19, Act265_s2, Act265_s20, Act265_s21, Act265_s22].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_3_ordered : increasingIds idBlock_3 = true := by decide
private def idBlock_4 : List String := [Act265_s23, Act265_s24, Act265_s25, Act265_s25a, Act265_s26, Act265_s27, Act265_s28, Act265_s29, Act265_s2a, Act265_s2b, Act265_s3, Act265_s30].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_4_ordered : increasingIds idBlock_4 = true := by decide
private def idBlock_5 : List String := [Act265_s31, Act265_s32, Act265_s33, Act265_s33a, Act265_s34, Act265_s35, Act265_s36, Act265_s37, Act265_s38, Act265_s39, Act265_s4, Act265_s40].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_5_ordered : increasingIds idBlock_5 = true := by decide
private def idBlock_6 : List String := [Act265_s41, Act265_s41a, Act265_s42, Act265_s43, Act265_s44, Act265_s44a, Act265_s45, Act265_s46, Act265_s47, Act265_s48, Act265_s49, Act265_s5].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_6_ordered : increasingIds idBlock_6 = true := by decide
private def idBlock_7 : List String := [Act265_s50, Act265_s51, Act265_s52, Act265_s53, Act265_s54, Act265_s55, Act265_s56, Act265_s57, Act265_s57a, Act265_s57b, Act265_s58, Act265_s58a].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_7_ordered : increasingIds idBlock_7 = true := by decide
private def idBlock_8 : List String := [Act265_s59, Act265_s6, Act265_s60, Act265_s60a, Act265_s60b, Act265_s60c, Act265_s60d, Act265_s60e, Act265_s60f, Act265_s60fa, Act265_s60g, Act265_s60h].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_8_ordered : increasingIds idBlock_8 = true := by decide
private def idBlock_9 : List String := [Act265_s60i, Act265_s60j, Act265_s60k, Act265_s60ka, Act265_s60l, Act265_s60m, Act265_s60n, Act265_s60o, Act265_s60p, Act265_s60q, Act265_s61, Act265_s62].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_9_ordered : increasingIds idBlock_9 = true := by decide
private def idBlock_10 : List String := [Act265_s63, Act265_s63a, Act265_s64, Act265_s65, Act265_s66, Act265_s67, Act265_s68, Act265_s69, Act265_s69a, Act265_s69b, Act265_s69c, Act265_s69d].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_10_ordered : increasingIds idBlock_10 = true := by decide
private def idBlock_11 : List String := [Act265_s69e, Act265_s69f, Act265_s7, Act265_s70, Act265_s71, Act265_s72, Act265_s73, Act265_s74, Act265_s75, Act265_s76, Act265_s77, Act265_s78].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_11_ordered : increasingIds idBlock_11 = true := by decide
private def idBlock_12 : List String := [Act265_s79, Act265_s7a, Act265_s7b, Act265_s8, Act265_s80, Act265_s81, Act265_s81a, Act265_s81b, Act265_s81c, Act265_s81d, Act265_s81e, Act265_s81f].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_12_ordered : increasingIds idBlock_12 = true := by decide
private def idBlock_13 : List String := [Act265_s81g, Act265_s81h, Act265_s82, Act265_s83, Act265_s84, Act265_s85, Act265_s85a, Act265_s86, Act265_s87, Act265_s87a, Act265_s88, Act265_s89].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_13_ordered : increasingIds idBlock_13 = true := by decide
private def idBlock_14 : List String := [Act265_s9, Act265_s90, Act265_s90a, Act265_s90b, Act265_s91, Act265_s92, Act265_s93, Act265_s94, Act265_s95, Act265_s96, Act265_s97, Act265_s98].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_14_ordered : increasingIds idBlock_14 = true := by decide
private def idBlock_15 : List String := [Act265_s99, Act265_s99a, Act265_schedule1, Act265_schedule2].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_15_ordered : increasingIds idBlock_15 = true := by decide

theorem Act265_nodup : Act265_ids.Nodup :=
  nodupOfIncreasing _ (increasingAppend idBlock_0 _ idBlock_0_ordered (increasingAppend idBlock_1 _ idBlock_1_ordered (increasingAppend idBlock_2 _ idBlock_2_ordered (increasingAppend idBlock_3 _ idBlock_3_ordered (increasingAppend idBlock_4 _ idBlock_4_ordered (increasingAppend idBlock_5 _ idBlock_5_ordered (increasingAppend idBlock_6 _ idBlock_6_ordered (increasingAppend idBlock_7 _ idBlock_7_ordered (increasingAppend idBlock_8 _ idBlock_8_ordered (increasingAppend idBlock_9 _ idBlock_9_ordered (increasingAppend idBlock_10 _ idBlock_10_ordered (increasingAppend idBlock_11 _ idBlock_11_ordered (increasingAppend idBlock_12 _ idBlock_12_ordered (increasingAppend idBlock_13 _ idBlock_13_ordered (increasingAppend idBlock_14 _ idBlock_14_ordered (idBlock_15_ordered) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end MyLaw.Data
