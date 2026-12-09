import MyLaw.Kernel.Unique
import MyLaw.Data.Const_0
import MyLaw.Data.Const_1
import MyLaw.Data.Const_2
import MyLaw.Data.Const_3
import MyLaw.Data.Const_4
import MyLaw.Data.Const_5

namespace MyLaw.Data
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000

def Const_tables : List RootGroup := [
  Const_const,
  Const_art1,
  Const_art10,
  Const_art100,
  Const_art101,
  Const_art102,
  Const_art103,
  Const_art104,
  Const_art105,
  Const_art106,
  Const_art107,
  Const_art108,
  Const_art109,
  Const_art11,
  Const_art110,
  Const_art111,
  Const_art112,
  Const_art112a,
  Const_art112b,
  Const_art112c,
  Const_art112d,
  Const_art112e,
  Const_art113,
  Const_art114,
  Const_art115,
  Const_art116,
  Const_art117,
  Const_art118,
  Const_art118a,
  Const_art119,
  Const_art119a,
  Const_art12,
  Const_art120,
  Const_art121,
  Const_art122,
  Const_art122a,
  Const_art122aa,
  Const_art122ab,
  Const_art122b,
  Const_art122c,
  Const_art123,
  Const_art124,
  Const_art125,
  Const_art125a,
  Const_art126,
  Const_art127,
  Const_art128,
  Const_art129,
  Const_art13,
  Const_art130,
  Const_art131,
  Const_art131a,
  Const_art132,
  Const_art133,
  Const_art134,
  Const_art135,
  Const_art136,
  Const_art137,
  Const_art138,
  Const_art139,
  Const_art14,
  Const_art140,
  Const_art141,
  Const_art141a,
  Const_art142,
  Const_art143,
  Const_art144,
  Const_art145,
  Const_art146,
  Const_art146a,
  Const_art146b,
  Const_art146c,
  Const_art146d,
  Const_art147,
  Const_art148,
  Const_art149,
  Const_art15,
  Const_art150,
  Const_art151,
  Const_art152,
  Const_art153,
  Const_art154,
  Const_art155,
  Const_art156,
  Const_art157,
  Const_art158,
  Const_art159,
  Const_art159a,
  Const_art15a,
  Const_art16,
  Const_art160,
  Const_art160a,
  Const_art160b,
  Const_art161,
  Const_art161a,
  Const_art161b,
  Const_art161c,
  Const_art161d,
  Const_art161e,
  Const_art161f,
  Const_art161g,
  Const_art161h,
  Const_art162,
  Const_art163,
  Const_art164,
  Const_art165,
  Const_art166,
  Const_art167,
  Const_art168,
  Const_art169,
  Const_art16a,
  Const_art17,
  Const_art170,
  Const_art171,
  Const_art172,
  Const_art173,
  Const_art174,
  Const_art175,
  Const_art176,
  Const_art177,
  Const_art178,
  Const_art179,
  Const_art18,
  Const_art180,
  Const_art181,
  Const_art182,
  Const_art183,
  Const_art19,
  Const_art19a,
  Const_art2,
  Const_art20,
  Const_art21,
  Const_art22,
  Const_art23,
  Const_art24,
  Const_art25,
  Const_art26,
  Const_art26a,
  Const_art26b,
  Const_art27,
  Const_art28,
  Const_art28a,
  Const_art29,
  Const_art3,
  Const_art30,
  Const_art30a,
  Const_art30b,
  Const_art31,
  Const_art32,
  Const_art33,
  Const_art33a,
  Const_art34,
  Const_art35,
  Const_art36,
  Const_art37,
  Const_art38,
  Const_art39,
  Const_art4,
  Const_art40,
  Const_art41,
  Const_art42,
  Const_art43,
  Const_art43a,
  Const_art43b,
  Const_art43c,
  Const_art44,
  Const_art45,
  Const_art46,
  Const_art47,
  Const_art48,
  Const_art49,
  Const_art49a,
  Const_art5,
  Const_art50,
  Const_art51,
  Const_art52,
  Const_art53,
  Const_art54,
  Const_art55,
  Const_art56,
  Const_art57,
  Const_art58,
  Const_art59,
  Const_art6,
  Const_art60,
  Const_art61,
  Const_art62,
  Const_art63,
  Const_art64,
  Const_art65,
  Const_art66,
  Const_art67,
  Const_art68,
  Const_art69,
  Const_art7,
  Const_art70,
  Const_art71,
  Const_art72,
  Const_art73,
  Const_art74,
  Const_art75,
  Const_art76,
  Const_art76a,
  Const_art77,
  Const_art78,
  Const_art79,
  Const_art8,
  Const_art80,
  Const_art81,
  Const_art82,
  Const_art83,
  Const_art84,
  Const_art85,
  Const_art86,
  Const_art87,
  Const_art88,
  Const_art89,
  Const_art9,
  Const_art90,
  Const_art91,
  Const_art92,
  Const_art93,
  Const_art94,
  Const_art95,
  Const_art95a,
  Const_art95b,
  Const_art95c,
  Const_art95d,
  Const_art95e,
  Const_art96,
  Const_art97,
  Const_art98,
  Const_art99,
  Const_parti,
  Const_partii,
  Const_partiii,
  Const_partiv,
  Const_partix,
  Const_partv,
  Const_partvi,
  Const_partvii,
  Const_partviii,
  Const_partx,
  Const_partxi,
  Const_partxii,
  Const_partxiia,
  Const_partxiii,
  Const_partxiv,
  Const_partxv,
  Const_schedule1,
  Const_schedule10,
  Const_schedule11,
  Const_schedule12,
  Const_schedule13,
  Const_schedule2,
  Const_schedule3,
  Const_schedule4,
  Const_schedule5,
  Const_schedule6,
  Const_schedule7,
  Const_schedule8,
  Const_schedule9
]

def Const_roots : List String := Const_tables.map RootGroup.name

def Const_ids := Const_tables.flatMap (fun table => table.provisions.map Provision.id)

private def idBlock_0 : List String := [Const_const, Const_art1, Const_art10, Const_art100, Const_art101, Const_art102, Const_art103, Const_art104, Const_art105, Const_art106, Const_art107, Const_art108].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_0_ordered : increasingIds idBlock_0 = true := by decide
private def idBlock_1 : List String := [Const_art109, Const_art11, Const_art110, Const_art111, Const_art112, Const_art112a, Const_art112b, Const_art112c, Const_art112d, Const_art112e, Const_art113, Const_art114].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_1_ordered : increasingIds idBlock_1 = true := by decide
private def idBlock_2 : List String := [Const_art115, Const_art116, Const_art117, Const_art118, Const_art118a, Const_art119, Const_art119a, Const_art12, Const_art120, Const_art121, Const_art122, Const_art122a].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_2_ordered : increasingIds idBlock_2 = true := by decide
private def idBlock_3 : List String := [Const_art122aa, Const_art122ab, Const_art122b, Const_art122c, Const_art123, Const_art124, Const_art125, Const_art125a, Const_art126, Const_art127, Const_art128, Const_art129].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_3_ordered : increasingIds idBlock_3 = true := by decide
private def idBlock_4 : List String := [Const_art13, Const_art130, Const_art131, Const_art131a, Const_art132, Const_art133, Const_art134, Const_art135, Const_art136, Const_art137, Const_art138, Const_art139].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_4_ordered : increasingIds idBlock_4 = true := by decide
private def idBlock_5 : List String := [Const_art14, Const_art140, Const_art141, Const_art141a, Const_art142, Const_art143, Const_art144, Const_art145, Const_art146, Const_art146a, Const_art146b, Const_art146c].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_5_ordered : increasingIds idBlock_5 = true := by decide
private def idBlock_6 : List String := [Const_art146d, Const_art147, Const_art148, Const_art149, Const_art15, Const_art150, Const_art151, Const_art152, Const_art153, Const_art154, Const_art155, Const_art156].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_6_ordered : increasingIds idBlock_6 = true := by decide
private def idBlock_7 : List String := [Const_art157, Const_art158, Const_art159, Const_art159a, Const_art15a, Const_art16, Const_art160, Const_art160a, Const_art160b, Const_art161, Const_art161a, Const_art161b].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_7_ordered : increasingIds idBlock_7 = true := by decide
private def idBlock_8 : List String := [Const_art161c, Const_art161d, Const_art161e, Const_art161f, Const_art161g, Const_art161h, Const_art162, Const_art163, Const_art164, Const_art165, Const_art166, Const_art167].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_8_ordered : increasingIds idBlock_8 = true := by decide
private def idBlock_9 : List String := [Const_art168, Const_art169, Const_art16a, Const_art17, Const_art170, Const_art171, Const_art172, Const_art173, Const_art174, Const_art175, Const_art176, Const_art177].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_9_ordered : increasingIds idBlock_9 = true := by decide
private def idBlock_10 : List String := [Const_art178, Const_art179, Const_art18, Const_art180, Const_art181, Const_art182, Const_art183, Const_art19, Const_art19a, Const_art2, Const_art20, Const_art21].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_10_ordered : increasingIds idBlock_10 = true := by decide
private def idBlock_11 : List String := [Const_art22, Const_art23, Const_art24, Const_art25, Const_art26, Const_art26a, Const_art26b, Const_art27, Const_art28, Const_art28a, Const_art29, Const_art3].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_11_ordered : increasingIds idBlock_11 = true := by decide
private def idBlock_12 : List String := [Const_art30, Const_art30a, Const_art30b, Const_art31, Const_art32, Const_art33, Const_art33a, Const_art34, Const_art35, Const_art36, Const_art37, Const_art38].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_12_ordered : increasingIds idBlock_12 = true := by decide
private def idBlock_13 : List String := [Const_art39, Const_art4, Const_art40, Const_art41, Const_art42, Const_art43, Const_art43a, Const_art43b, Const_art43c, Const_art44, Const_art45, Const_art46].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_13_ordered : increasingIds idBlock_13 = true := by decide
private def idBlock_14 : List String := [Const_art47, Const_art48, Const_art49, Const_art49a, Const_art5, Const_art50, Const_art51, Const_art52, Const_art53, Const_art54, Const_art55, Const_art56].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_14_ordered : increasingIds idBlock_14 = true := by decide
private def idBlock_15 : List String := [Const_art57, Const_art58, Const_art59, Const_art6, Const_art60, Const_art61, Const_art62, Const_art63, Const_art64, Const_art65, Const_art66, Const_art67].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_15_ordered : increasingIds idBlock_15 = true := by decide
private def idBlock_16 : List String := [Const_art68, Const_art69, Const_art7, Const_art70, Const_art71, Const_art72, Const_art73, Const_art74, Const_art75, Const_art76, Const_art76a, Const_art77].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_16_ordered : increasingIds idBlock_16 = true := by decide
private def idBlock_17 : List String := [Const_art78, Const_art79, Const_art8, Const_art80, Const_art81, Const_art82, Const_art83, Const_art84, Const_art85, Const_art86, Const_art87, Const_art88].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_17_ordered : increasingIds idBlock_17 = true := by decide
private def idBlock_18 : List String := [Const_art89, Const_art9, Const_art90, Const_art91, Const_art92, Const_art93, Const_art94, Const_art95, Const_art95a, Const_art95b, Const_art95c, Const_art95d].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_18_ordered : increasingIds idBlock_18 = true := by decide
private def idBlock_19 : List String := [Const_art95e, Const_art96, Const_art97, Const_art98, Const_art99, Const_parti, Const_partii, Const_partiii, Const_partiv, Const_partix, Const_partv, Const_partvi].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_19_ordered : increasingIds idBlock_19 = true := by decide
private def idBlock_20 : List String := [Const_partvii, Const_partviii, Const_partx, Const_partxi, Const_partxii, Const_partxiia, Const_partxiii, Const_partxiv, Const_partxv, Const_schedule1, Const_schedule10, Const_schedule11].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_20_ordered : increasingIds idBlock_20 = true := by decide
private def idBlock_21 : List String := [Const_schedule12, Const_schedule13, Const_schedule2, Const_schedule3, Const_schedule4, Const_schedule5, Const_schedule6, Const_schedule7, Const_schedule8, Const_schedule9].flatMap (fun table => table.provisions.map Provision.id)
private theorem idBlock_21_ordered : increasingIds idBlock_21 = true := by decide

theorem Const_nodup : Const_ids.Nodup :=
  nodupOfIncreasing _ (increasingAppend idBlock_0 _ idBlock_0_ordered (increasingAppend idBlock_1 _ idBlock_1_ordered (increasingAppend idBlock_2 _ idBlock_2_ordered (increasingAppend idBlock_3 _ idBlock_3_ordered (increasingAppend idBlock_4 _ idBlock_4_ordered (increasingAppend idBlock_5 _ idBlock_5_ordered (increasingAppend idBlock_6 _ idBlock_6_ordered (increasingAppend idBlock_7 _ idBlock_7_ordered (increasingAppend idBlock_8 _ idBlock_8_ordered (increasingAppend idBlock_9 _ idBlock_9_ordered (increasingAppend idBlock_10 _ idBlock_10_ordered (increasingAppend idBlock_11 _ idBlock_11_ordered (increasingAppend idBlock_12 _ idBlock_12_ordered (increasingAppend idBlock_13 _ idBlock_13_ordered (increasingAppend idBlock_14 _ idBlock_14_ordered (increasingAppend idBlock_15 _ idBlock_15_ordered (increasingAppend idBlock_16 _ idBlock_16_ordered (increasingAppend idBlock_17 _ idBlock_17_ordered (increasingAppend idBlock_18 _ idBlock_18_ordered (increasingAppend idBlock_19 _ idBlock_19_ordered (increasingAppend idBlock_20 _ idBlock_20_ordered (idBlock_21_ordered) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end MyLaw.Data
