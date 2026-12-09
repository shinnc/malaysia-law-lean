import MyLaw.Data.Act265_0
import MyLaw.Data.Act265_1
import MyLaw.Data.Act265_2
import MyLaw.Data.Act265_3
import MyLaw.Data.Act388_1

namespace MyLaw.Refs.Act265
open MyLaw.Data
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096

def refs_Act265_act265_0 : List Ref := [
  ⟨"act265-r9b9a4ca123a60d90", "act265/s1/1", "507ad839e08f66546cc0a95472db7160248fd4e45fdc83dfcb2bcddbb2877930", 11, some "act265", some "act265"⟩,
  ⟨"act265-rcb1f146888d83f09", "act265/s1/1", "ea03caf4b52c5ffc1431fc3e8f3a888ed9bc9c1bd739a8beeb6c762071be1e7f", 11, some "act265", some "act265"⟩,
  ⟨"act265-r503c3dc42afe9530", "act265/s1/2", "507ad839e08f66546cc0a95472db7160248fd4e45fdc83dfcb2bcddbb2877930", 11, some "act265", some "act265"⟩,
  ⟨"act265-rf0a647c35c2944b5", "act265/s2/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 11, some "act265", some "act265"⟩,
  ⟨"act265-r7ad030ae008cbe13", "act265/s2/1/def-confinement", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 12, some "act265", some "act265"⟩,
  ⟨"act265-r50132bf59d3334a7", "act265/s2/3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 17, some "act265", some "act265"⟩,
  ⟨"act265-rb43698abe45efa5f", "act265/s2/3/e", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 18, some "act265", some "act265"⟩,
  ⟨"act265-rf7070ad07edeaed0", "act265/s2/4a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 18, some "act265", some "act265"⟩,
  ⟨"act265-rc1dbb0abfb7361e7", "act265/s2/5", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 18, some "act265", some "act265"⟩,
  ⟨"act265-ra47aa01e05f5a61a", "act265/s2a/2/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 19, some "act265", some "act265"⟩,
  ⟨"act265-r5b91f32c5e367e64", "act265/s2b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 20, some "act265", some "act265"⟩,
  ⟨"act265-r024d338f3dd0ab3c", "act265/s3/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 20, some "act265", some "act265"⟩,
  ⟨"act265-r831ad8aa0a320419", "act265/s3/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 20, some "act265", some "act265"⟩,
  ⟨"act265-r5d3927bd04999399", "act265/s3/3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 20, some "act265", some "act265"⟩,
  ⟨"act265-r58154f3017d384df", "act265/s3/3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 20, some "act265", some "act265"⟩,
  ⟨"act265-rbcce856e259e0148", "act265/s3/3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 20, some "act265", some "act265"⟩,
  ⟨"act265-ra30ee76934121060", "act265/s5", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 21, some "act265", some "act265"⟩,
  ⟨"act265-r7c11f8dfc5f657ac", "act265/s6", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 21, some "act265", some "act265"⟩,
  ⟨"act265-rf2195cb3e18613f3", "act265/s6", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 21, some "act265", some "act265"⟩,
  ⟨"act265-r554219b09531ce38", "act265/s7", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 21, some "act265", some "act265"⟩
]
theorem refs_Act265_act265_0_checked : allLive Act265_act265 refs_Act265_act265_0 = true := by decide

def refs_Act265_act265_1 : List Ref := [
  ⟨"act265-r4bef2bff91855064", "act265/s7", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 21, some "act265", some "act265"⟩,
  ⟨"act265-rd8237ff21c4734d7", "act265/s7", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 21, some "act265", some "act265"⟩,
  ⟨"act265-r88bb9b94e0275901", "act265/s7a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 22, some "act265", some "act265"⟩,
  ⟨"act265-r32966e5cdc18770c", "act265/s7a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 22, some "act265", some "act265"⟩,
  ⟨"act265-r421f7d40506debd5", "act265/s7b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 22, some "act265", some "act265"⟩,
  ⟨"act265-r1f0dc0079d9aa2f6", "act265/s7b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 22, some "act265", some "act265"⟩,
  ⟨"act265-rf07f480047366d0f", "act265/s24/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 31, some "act265", some "act265"⟩,
  ⟨"act265-re2b33ab9c18749eb", "act265/s31/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 37, some "act265", some "act265"⟩,
  ⟨"act265-r661051a45c95e1b1", "act265/s41", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 46, some "act265", some "act265"⟩,
  ⟨"act265-rf08e2cfbb17f9cfc", "act265/s44", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 47, some "act265", some "act265"⟩,
  ⟨"act265-r0f9a35c2f8b53e73", "act265/s60a/4/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 54, some "act265", some "act265"⟩,
  ⟨"act265-r623db11401148a90", "act265/s60d/1b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 58, some "act265", some "act265"⟩,
  ⟨"act265-r7a84cb70cfe3f02b", "act265/s60j/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 66, some "act265", some "act265"⟩,
  ⟨"act265-r185e81e069d18899", "act265/s60k/4/a/i", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 67, some "act265", some "act265"⟩,
  ⟨"act265-r3af53873343c26a0", "act265/s60k/4/a/ii", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 67, some "act265", some "act265"⟩,
  ⟨"act265-r0fbfd5655f858dd0", "act265/s61/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 70, some "act265", some "act265"⟩,
  ⟨"act265-r6c72fee2c072f418", "act265/s62", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 70, some "act265", some "act265"⟩,
  ⟨"act265-rfd3222faf47f44a0", "act265/s63/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 71, some "act265", some "act265"⟩,
  ⟨"act265-rba361f306ae3ede0", "act265/s65", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 73, some "act265", some "act265"⟩,
  ⟨"act265-r599bd8983315d682", "act265/s67/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 73, some "act265", some "act265"⟩
]
theorem refs_Act265_act265_1_checked : allLive Act265_act265 refs_Act265_act265_1 = true := by decide

def refs_Act265_act265_2 : List Ref := [
  ⟨"act265-rdac7c27de6e3247a", "act265/s67/3/c/iii", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 74, some "act265", some "act265"⟩,
  ⟨"act265-r7aa4b8e45760a3b1", "act265/s69/1/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 75, some "act265", some "act265"⟩,
  ⟨"act265-rcd5148de0be00721", "act265/s79/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 84, some "act265", some "act265"⟩,
  ⟨"act265-rab7deb38e9560bce", "act265/s79/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 84, some "act265", some "act265"⟩,
  ⟨"act265-rf8241c3a9bb2a89b", "act265/s79/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 84, some "act265", some "act265"⟩,
  ⟨"act265-r69836579189fa1b3", "act265/s82/11", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 92, some "act265", some "act265"⟩,
  ⟨"act265-r6d6dfeaf09372b3b", "act265/s83", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 92, some "act265", some "act265"⟩,
  ⟨"act265-rd6b8585cd98e74b7", "act265/s83", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 92, some "act265", some "act265"⟩,
  ⟨"act265-r2524a04299f24da5", "act265/s84/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 92, some "act265", some "act265"⟩,
  ⟨"act265-ra7fd86aff5843f72", "act265/s84/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 93, some "act265", some "act265"⟩,
  ⟨"act265-r6c40749cde5595bb", "act265/s85", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 93, some "act265", some "act265"⟩,
  ⟨"act265-r2ed189e4cbe5d692", "act265/s85", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 93, some "act265", some "act265"⟩,
  ⟨"act265-rb4efc79315db8857", "act265/s85a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 93, some "act265", some "act265"⟩,
  ⟨"act265-r0959ede86655d0d3", "act265/s85a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 93, some "act265", some "act265"⟩,
  ⟨"act265-r0a53a3044ececffa", "act265/s86", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 93, some "act265", some "act265"⟩,
  ⟨"act265-r84a533fee26816a6", "act265/s87", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 93, some "act265", some "act265"⟩,
  ⟨"act265-r572dbae53117f002", "act265/s87a/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 94, some "act265", some "act265"⟩,
  ⟨"act265-r99df02b8730d5080", "act265/s88", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 94, some "act265", some "act265"⟩,
  ⟨"act265-r6ff13e5ca0056161", "act265/s89", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 94, some "act265", some "act265"⟩,
  ⟨"act265-r42b53d9fd55c6bc0", "act265/s90", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 95, some "act265", some "act265"⟩
]
theorem refs_Act265_act265_2_checked : allLive Act265_act265 refs_Act265_act265_2 = true := by decide

def refs_Act265_act265_3 : List Ref := [
  ⟨"act265-rfbf47c1ba5799031", "act265/s90", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 95, some "act265", some "act265"⟩,
  ⟨"act265-rab82e46d549b68d8", "act265/s90a/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 95, some "act265", some "act265"⟩,
  ⟨"act265-r739611f941707d10", "act265/s90a/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 95, some "act265", some "act265"⟩,
  ⟨"act265-rbad296e857eee061", "act265/s90a/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 95, some "act265", some "act265"⟩,
  ⟨"act265-r63fd492320a98d7d", "act265/s99a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 99, some "act265", some "act265"⟩,
  ⟨"act265-rfe52e4b1ce3c6bab", "act265/s100/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 99, some "act265", some "act265"⟩,
  ⟨"act265-r262f2a3354c264f6", "act265/s101", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 100, some "act265", some "act265"⟩,
  ⟨"act265-r5dfdac6033c28707", "act265/s101a/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 101, some "act265", some "act265"⟩,
  ⟨"act265-r0f4b77040a536611", "act265/s101a/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 101, some "act265", some "act265"⟩,
  ⟨"act265-r4911e304d23b1825", "act265/s101b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 102, some "act265", some "act265"⟩,
  ⟨"act265-r41c2077745bb354b", "act265/s101c/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 102, some "act265", some "act265"⟩,
  ⟨"act265-rcb994fd834217766", "act265/s102/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 103, some "act265", some "act265"⟩,
  ⟨"act265-r27010845ed8b0623", "act265/s102/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 103, some "act265", some "act265"⟩,
  ⟨"act265-r94dc7b9df5bdf4c5", "act265/s102/2/g", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 104, some "act265", some "act265"⟩,
  ⟨"act265-r53e721f168849d3b", "act265/s102/2/h", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 104, some "act265", some "act265"⟩,
  ⟨"act265-r922b006f99229c7f", "act265/s103/proviso1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 105, some "act265", some "act265"⟩,
  ⟨"act265-r0acf3fe203700d5b", "act265/s103/proviso2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 105, some "act265", some "act265"⟩
]
theorem refs_Act265_act265_3_checked : allLive Act265_act265 refs_Act265_act265_3 = true := by decide

def refs_Act265_s29_0 : List Ref := [
  ⟨"act265-rf10d519e5f9b9a5d", "act265/s2/1/def-approved-amenity-or-approved-service/a", "651d7431c754e93c72566598cac3e2a9986c61b5a687705137378ed08d3508d1", 12, some "act265/s29/2", some "act265/s29"⟩,
  ⟨"act265-r62fd88720995c420", "act265/s29/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 37, some "act265/s29/2", some "act265/s29"⟩,
  ⟨"act265-r7e87ce457322c4bc", "act265/s29/4", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 37, some "act265/s29/3", some "act265/s29"⟩,
  ⟨"act265-r634b648846f14dab", "act265/s92/b", "cf05c133f2968096b899cc6fc29aa9f7f22ad3898c0a4a147236fafc44382a65", 96, some "act265/s29", some "act265/s29"⟩
]
theorem refs_Act265_s29_0_checked : allLive Act265_s29 refs_Act265_s29_0 = true := by decide

def refs_Act265_s60i_0 : List Ref := [
  ⟨"act265-r7bb53e16ccf99f16", "act265/s2/1/def-approved-incentive-payment-scheme", "5a37a7da07ce30957614f46054c017bd00433b8f385905085317b85d7d11baf6", 12, some "act265/s60i", some "act265/s60i"⟩,
  ⟨"act265-r585ed5915817f1b8", "act265/s18a", "5a37a7da07ce30957614f46054c017bd00433b8f385905085317b85d7d11baf6", 28, some "act265/s60i", some "act265/s60i"⟩,
  ⟨"act265-r068925c6f66e9846", "act265/s60a/3/c", "5a37a7da07ce30957614f46054c017bd00433b8f385905085317b85d7d11baf6", 54, some "act265/s60i", some "act265/s60i"⟩,
  ⟨"act265-r76050fb4741deb89", "act265/s60i/1d", "5c209c2a86d48e71f69176d52fba5777fcfb5a2dcf6837d8384113215b78797c", 65, some "act265/s60i/1c", some "act265/s60i"⟩,
  ⟨"act265-r51828dd05a36c97a", "act265/s60i/2", "ced1a558bd580db3e64051fc2ac23996c5ab9eedc5c217c194532514b1d14861", 65, some "act265/s60i/1a", some "act265/s60i"⟩,
  ⟨"act265-r4258a471ef89706f", "act265/s60i/2", "ced1a558bd580db3e64051fc2ac23996c5ab9eedc5c217c194532514b1d14861", 65, some "act265/s60i/1b", some "act265/s60i"⟩,
  ⟨"act265-re9ada2546bf81a52", "act265/s60i/2", "ced1a558bd580db3e64051fc2ac23996c5ab9eedc5c217c194532514b1d14861", 65, some "act265/s60i/1c", some "act265/s60i"⟩,
  ⟨"act265-ra3af3da7faa583d7", "act265/s60i/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 65, some "act265/s60i", some "act265/s60i"⟩,
  ⟨"act265-r102d8ae0b38d5f00", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s60i", some "act265/s60i"⟩
]
theorem refs_Act265_s60i_0_checked : allLive Act265_s60i refs_Act265_s60i_0 = true := by decide

def refs_Act265_partxii_0 : List Ref := [
  ⟨"act265-rbc1ff98b1114a830", "act265/s2/1/def-day/b", "db96a19b2b94446791c84bc175e05ac523c9472cc8030402a453c47abb9c8884", 13, some "act265/partxii", some "act265/partxii"⟩,
  ⟨"act265-rac2839f39685bbaf", "act265/s58a", "0fdb86c1b57a873153ee897ea527a4630dbfce6818fcbacc0560f7bae0af7080", 49, some "act265/partxii", some "act265/partxii"⟩,
  ⟨"act265-r7b94ba729777f3f0", "act265/s58a", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 49, some "act265/partxii", some "act265/partxii"⟩,
  ⟨"act265-r29004748b5d0d8d4", "act265/s59/1", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 50, some "act265/partxii", some "act265/partxii"⟩,
  ⟨"act265-rb5775ddd6a97f5d9", "act265/s60a/9", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 55, some "act265/partxii", some "act265/partxii"⟩,
  ⟨"act265-r16f0272422559cd2", "act265/s60b", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 56, some "act265/partxii", some "act265/partxii"⟩,
  ⟨"act265-r7fe680ca15959263", "act265/s60i/1", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 64, some "act265/partxii", some "act265/partxii"⟩,
  ⟨"act265-r779c71441580b168", "act265/s60p/1", "db96a19b2b94446791c84bc175e05ac523c9472cc8030402a453c47abb9c8884", 69, some "act265/partxii", some "act265/partxii"⟩,
  ⟨"act265-r2679857599040c58", "act265/schedule1/item2/4", "db96a19b2b94446791c84bc175e05ac523c9472cc8030402a453c47abb9c8884", 107, some "act265/partxii", some "act265/partxii"⟩
]
theorem refs_Act265_partxii_0_checked : allLive Act265_partxii refs_Act265_partxii_0 = true := by decide

def refs_Act265_s3_0 : List Ref := [
  ⟨"act265-r60d768f5c33f4160", "act265/s2/1/def-director-general", "3eab91baeac2f3b6db6971afae384cecd1f0e3e94cd187b56b59b2cf07cafa0e", 13, some "act265/s3/1", some "act265/s3"⟩,
  ⟨"act265-r657d43d6230929a0", "act265/s3/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 20, some "act265/s3/2", some "act265/s3"⟩,
  ⟨"act265-r79b4a5c10b530b18", "act265/s4", "192cde0e60c90056376143193909bcf09ca59ac26083c8590478be65deff6330", 20, some "act265/s3/2", some "act265/s3"⟩,
  ⟨"act265-rac033cc0adc131ed", "act265/s68", "192cde0e60c90056376143193909bcf09ca59ac26083c8590478be65deff6330", 75, some "act265/s3/2", some "act265/s3"⟩,
  ⟨"act265-r72f838502565af20", "act265/s102/2/a", "192cde0e60c90056376143193909bcf09ca59ac26083c8590478be65deff6330", 104, some "act265/s3/2", some "act265/s3"⟩
]
theorem refs_Act265_s3_0_checked : allLive Act265_s3 refs_Act265_s3_0 = true := by decide

def refs_Act265_schedule1_0 : List Ref := [
  ⟨"act265-r1afbd36eeee98c03", "act265/s2/1/def-employee/a", "4e6a8d187a549d6cd95f7ad07ba74a490bfc71f1384c4cba508dea21e55fff26", 14, some "act265/schedule1", some "act265/schedule1"⟩,
  ⟨"act265-r163aa1b8b2584823", "act265/s2/1/def-part-time-employee", "4e6a8d187a549d6cd95f7ad07ba74a490bfc71f1384c4cba508dea21e55fff26", 15, some "act265/schedule1", some "act265/schedule1"⟩,
  ⟨"act265-ra96d65c1b5955bd9", "act265/s2/2", "4e6a8d187a549d6cd95f7ad07ba74a490bfc71f1384c4cba508dea21e55fff26", 17, some "act265/schedule1", some "act265/schedule1"⟩,
  ⟨"act265-r317b688b7ca5a0f6", "act265/s101c/1", "4e6a8d187a549d6cd95f7ad07ba74a490bfc71f1384c4cba508dea21e55fff26", 102, some "act265/schedule1", some "act265/schedule1"⟩,
  ⟨"act265-ra978fb1ace4cec3c", "act265/schedule1/item1a", "19fa5b4e8ae1cc4dbdb417d71b73254da326939cab9f8b53733d5bb49d3fe959", 107, some "act265/schedule1/item1", some "act265/schedule1"⟩,
  ⟨"act265-rc3ef55070578ce25", "act265/schedule1/item3", "31abcca7b2b8c8a7e7ef06fb0df4facc75aafd0659ea8ab21acb7aa3903e6311", 108, some "act265/schedule1", some "act265/schedule1"⟩
]
theorem refs_Act265_schedule1_0_checked : allLive Act265_schedule1 refs_Act265_schedule1_0 = true := by decide

def refs_Act265_s2_0 : List Ref := [
  ⟨"act265-r9f102f1cb06005d3", "act265/s2/1/def-employee/b", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 14, some "act265/s2/3", some "act265/s2"⟩,
  ⟨"act265-r8ad6c853bdc460e2", "act265/s2/1/def-industrial-undertaking/e", "84950422bd4614cc865f0da3749ea3670eb322a793184d24131e89e9d287a7e9", 15, some "act265/s2/5", some "act265/s2"⟩,
  ⟨"act265-r1eb90d7e56bf0bce", "act265/s2/4", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 18, some "act265/s2/3", some "act265/s2"⟩,
  ⟨"act265-r1830657d076b0cae", "act265/s59/1a", "1396a13e25371054109b59f444e7b561927aafabe72f731dba0ece7a0931b7d5", 50, some "act265/s2/1", some "act265/s2"⟩,
  ⟨"act265-r10ec8bfc636c5ce9", "act265/s60i/1/a", "1143ba57494ab8bf80e682431bf81e424b6a53f23f58c0b73d90b6b73f32f4b0", 64, some "act265/s2", some "act265/s2"⟩,
  ⟨"act265-r3f5458890fc725c0", "act265/schedule1", "aeafa5406a0c8148d4b0af46730ba9a879d4e6d8ae51728bd8fe5f7f49fdcd56", 107, some "act265/s2/1", some "act265/s2"⟩,
  ⟨"act265-r678c0e624fd541f8", "act265/schedule1/item3", "1143ba57494ab8bf80e682431bf81e424b6a53f23f58c0b73d90b6b73f32f4b0", 108, some "act265/s2", some "act265/s2"⟩
]
theorem refs_Act265_s2_0_checked : allLive Act265_s2 refs_Act265_s2_0 = true := by decide

def refs_Act265_s2a_0 : List Ref := [
  ⟨"act265-r70052c02323b588f", "act265/s2/1/def-employee/b", "6190cd8aee8c0327f92b51506fb756f01d6446f2c3cdfaaeb48af34f0c93bd2f", 14, some "act265/s2a", some "act265/s2a"⟩,
  ⟨"act265-r1bca9554b6f57475", "act265/s2a/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 19, some "act265/s2a/1", some "act265/s2a"⟩,
  ⟨"act265-r018ceb4691881b93", "act265/s2a/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 19, some "act265/s2a", some "act265/s2a"⟩
]
theorem refs_Act265_s2a_0_checked : allLive Act265_s2a refs_Act265_s2a_0 = true := by decide

def refs_Act388_s3_0 : List Ref := [
  ⟨"act265-re5b6849e5cd17174", "act265/s2/1/def-peninsular-malaysia", "577417fc063aa221a1ad4d02a0a3905f76b462431c9f5978ea36de88fc14db18", 15, some "act388/s3", some "act388/s3"⟩
]
theorem refs_Act388_s3_0_checked : allLive Act388_s3 refs_Act388_s3_0 = true := by decide

def refs_Act265_s69_0 : List Ref := [
  ⟨"act265-rd91cea35d61ab037", "act265/s4", "8ca156921a571cbf5a07bb5d3bf51e570b795309dcd8fe2dba8794fe27fffe22", 20, some "act265/s69", some "act265/s69"⟩,
  ⟨"act265-r0dbdaca8f7d77fa4", "act265/s25a/7", "f34b27be01278f000edab319ea2e8528b738e95fe5c1d5d4338560f3fb3fbabc", 35, some "act265/s69", some "act265/s69"⟩,
  ⟨"act265-r8a590a0374041834", "act265/s32/2", "6e0dcfd5ad5e7b525df137a28643d1fe6bfdf6b1b7be2b0844589498de40bcf8", 39, some "act265/s69", some "act265/s69"⟩,
  ⟨"act265-r27369ada193b7820", "act265/s40/6/proviso1", "6e0dcfd5ad5e7b525df137a28643d1fe6bfdf6b1b7be2b0844589498de40bcf8", 45, some "act265/s69", some "act265/s69"⟩,
  ⟨"act265-r1654e84dc3fbcece", "act265/s69/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 76, some "act265/s69/1", some "act265/s69"⟩,
  ⟨"act265-r399b0d45df400d88", "act265/s69/3", "ba8507b8ffa8415b36cdc05cf7c0b2c7cce9cfbfbc24da6ff74e913ed3296fb7", 76, some "act265/s69/1", some "act265/s69"⟩,
  ⟨"act265-rf64b7b00840af9bd", "act265/s69/3", "ba8507b8ffa8415b36cdc05cf7c0b2c7cce9cfbfbc24da6ff74e913ed3296fb7", 76, some "act265/s69/2", some "act265/s69"⟩,
  ⟨"act265-r3dbdbc41467b6c7c", "act265/s69/3/proviso2", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 76, some "act265/s69/3", some "act265/s69"⟩,
  ⟨"act265-re2d59d16b875fa6b", "act265/s69/3a", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 77, some "act265/s69", some "act265/s69"⟩,
  ⟨"act265-rf695b08056c8ab44", "act265/s69/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 77, some "act265/s69", some "act265/s69"⟩,
  ⟨"act265-r991cce4cdf69b97a", "act265/s69a/1", "6e0dcfd5ad5e7b525df137a28643d1fe6bfdf6b1b7be2b0844589498de40bcf8", 77, some "act265/s69", some "act265/s69"⟩,
  ⟨"act265-r2cf98dc30c53f017", "act265/s70", "c276aafa005dd985f3a9f1f8480d3c353c3341165c8ed68623c9efbbba16617f", 78, some "act265/s69", some "act265/s69"⟩,
  ⟨"act265-r70e57b3c84aa1fc4", "act265/s73/1", "7bdee500eb97cfbefc7ee4b27470acb4b8ebfe96ea365b41bff6ccf9710fe64f", 81, some "act265/s69", some "act265/s69"⟩,
  ⟨"act265-rf20018bfe4b67256", "act265/s77/1", "5526c8f6487f5e5948b79e578d81cd6ea35d350f556846c3b82b65d05f34cdd0", 83, some "act265/s69", some "act265/s69"⟩,
  ⟨"act265-r2f8d573adb98076d", "act265/s86", "7bdee500eb97cfbefc7ee4b27470acb4b8ebfe96ea365b41bff6ccf9710fe64f", 93, some "act265/s69", some "act265/s69"⟩,
  ⟨"act265-r689a5e1f0ef91403", "act265/s102/2/i", "b8bb5c3e275535f103b3d82a3f41c3d07ddd0fe4ce9d91f4fb5432cd7906fb96", 105, some "act265/s69", some "act265/s69"⟩
]
theorem refs_Act265_s69_0_checked : allLive Act265_s69 refs_Act265_s69_0 = true := by decide

def refs_Act265_s73_0 : List Ref := [
  ⟨"act265-r9b6483a6204190d7", "act265/s4", "8ca156921a571cbf5a07bb5d3bf51e570b795309dcd8fe2dba8794fe27fffe22", 20, some "act265/s73", some "act265/s73"⟩,
  ⟨"act265-r9b322805877c01af", "act265/s73/1/proviso2", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 81, some "act265/s73/1", some "act265/s73"⟩,
  ⟨"act265-re26b33529bf58b1e", "act265/s73/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 82, some "act265/s73/1", some "act265/s73"⟩,
  ⟨"act265-r593756a71281c80c", "act265/s77/1", "5526c8f6487f5e5948b79e578d81cd6ea35d350f556846c3b82b65d05f34cdd0", 83, some "act265/s73", some "act265/s73"⟩
]
theorem refs_Act265_s73_0_checked : allLive Act265_s73 refs_Act265_s73_0 = true := by decide

def refs_Act265_s81d_0 : List Ref := [
  ⟨"act265-rcf20c4b34b4939f5", "act265/s4", "75f24cc1d8095bb857033b38f2a7a7e790ff517075b4e8528797e337dae6ab67", 20, some "act265/s81d/4", some "act265/s81d"⟩,
  ⟨"act265-r3e593cb628153aaa", "act265/s77/1", "75f24cc1d8095bb857033b38f2a7a7e790ff517075b4e8528797e337dae6ab67", 83, some "act265/s81d/4", some "act265/s81d"⟩,
  ⟨"act265-r7c92b44100dfdbee", "act265/s81d/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 87, some "act265/s81d/1", some "act265/s81d"⟩,
  ⟨"act265-r47a65ac6f7a49157", "act265/s81d/4", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 87, some "act265/s81d/3", some "act265/s81d"⟩,
  ⟨"act265-r3d56a738de5c5618", "act265/s81d/5", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 87, some "act265/s81d/3", some "act265/s81d"⟩,
  ⟨"act265-r2df989bfb34d4e7a", "act265/s81d/5", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 87, some "act265/s81d/3", some "act265/s81d"⟩,
  ⟨"act265-rb613b2bec5d3e402", "act265/s81d/6", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 88, some "act265/s81d/3", some "act265/s81d"⟩,
  ⟨"act265-rf6391d4ad0a9cad9", "act265/s81e/1", "75f24cc1d8095bb857033b38f2a7a7e790ff517075b4e8528797e337dae6ab67", 88, some "act265/s81d/4", some "act265/s81d"⟩,
  ⟨"act265-rd534f3a0b5421c58", "act265/s81f/c", "9d170fab9ba1a830fd910e608f011377822e8b71e41090382f54df623c399037", 88, some "act265/s81d/2", some "act265/s81d"⟩,
  ⟨"act265-r16c5ae9cbf6305d9", "act265/s81f/d", "9d170fab9ba1a830fd910e608f011377822e8b71e41090382f54df623c399037", 89, some "act265/s81d/2", some "act265/s81d"⟩,
  ⟨"act265-re6897b45ba9a610d", "act265/s86", "75f24cc1d8095bb857033b38f2a7a7e790ff517075b4e8528797e337dae6ab67", 93, some "act265/s81d/4", some "act265/s81d"⟩
]
theorem refs_Act265_s81d_0_checked : allLive Act265_s81d refs_Act265_s81d_0 = true := by decide

def refs_Act265_s7a_0 : List Ref := [
  ⟨"act265-r9e027a87a1b35636", "act265/s7", "62309f3707cbf7157d79eee8590c901e2489151557dd4a5220b14d8b56a9a60e", 21, some "act265/s7a", some "act265/s7a"⟩
]
theorem refs_Act265_s7a_0_checked : allLive Act265_s7a refs_Act265_s7a_0 = true := by decide

def refs_Act265_s7_0 : List Ref := [
  ⟨"act265-r214df7b586ef4169", "act265/s7a", "28f5bb7d4b325f950aff65a2815359bf6aa334ddc0a376911f880c702b49db95", 22, some "act265/s7", some "act265/s7"⟩
]
theorem refs_Act265_s7_0_checked : allLive Act265_s7 refs_Act265_s7_0 = true := by decide

def refs_Act265_partii_0 : List Ref := [
  ⟨"act265-re244bb9ebcddb6bc", "act265/s10/2", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 23, some "act265/partii", some "act265/partii"⟩,
  ⟨"act265-r32b4667d271781d8", "act265/s11/1", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 23, some "act265/partii", some "act265/partii"⟩,
  ⟨"act265-rb76ab01cea68e12f", "act265/s11/2", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 23, some "act265/partii", some "act265/partii"⟩
]
theorem refs_Act265_partii_0_checked : allLive Act265_partii refs_Act265_partii_0 = true := by decide

def refs_Act265_s12_0 : List Ref := [
  ⟨"act265-re80e62b6d95b3819", "act265/s12/2/proviso1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 24, some "act265/s12", some "act265/s12"⟩,
  ⟨"act265-rfa9218e813612e97", "act265/s12/2/proviso1", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 24, some "act265/s12/2", some "act265/s12"⟩,
  ⟨"act265-rd96ab36fca679f1b", "act265/s12/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 24, some "act265/s12/2", some "act265/s12"⟩,
  ⟨"act265-r82493e3d29656c49", "act265/s12/3/f", "aee313d6fe2a858a12f7688ae7375e89c6f6b3fa78684b3dd82891ceaa9d7424", 25, some "act265/s12/2/a", some "act265/s12"⟩,
  ⟨"act265-rc352758984866fd7", "act265/s12/3/f", "aee313d6fe2a858a12f7688ae7375e89c6f6b3fa78684b3dd82891ceaa9d7424", 25, some "act265/s12/2/b", some "act265/s12"⟩,
  ⟨"act265-rb3d1b39aac6eebac", "act265/s12/3/f", "aee313d6fe2a858a12f7688ae7375e89c6f6b3fa78684b3dd82891ceaa9d7424", 25, some "act265/s12/2/c", some "act265/s12"⟩,
  ⟨"act265-r7ef171c1010d6db7", "act265/s13/1", "e4b869cb69b403d5a2bc605acb922cd43a6dbe77a7785efb3166364a3b2917dc", 25, some "act265/s12", some "act265/s12"⟩,
  ⟨"act265-r7b3c7f8bb02aef42", "act265/s17a", "7e9f0d6586e4c3ab7ff137bba0969ec458ec27f44d25b71f7975306ec598ae80", 27, some "act265/s12", some "act265/s12"⟩,
  ⟨"act265-r2bdfba62ed2e02a5", "act265/s20", "e4b869cb69b403d5a2bc605acb922cd43a6dbe77a7785efb3166364a3b2917dc", 29, some "act265/s12", some "act265/s12"⟩,
  ⟨"act265-r1f5c4855495fc1d0", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s12", some "act265/s12"⟩
]
theorem refs_Act265_s12_0_checked : allLive Act265_s12 refs_Act265_s12_0 = true := by decide

def refs_Act265_s14_0 : List Ref := [
  ⟨"act265-r22f33a5d685ca4c3", "act265/s14/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 26, some "act265/s14/1", some "act265/s14"⟩,
  ⟨"act265-rb79faf67e4fbfae1", "act265/s17a", "7e9f0d6586e4c3ab7ff137bba0969ec458ec27f44d25b71f7975306ec598ae80", 27, some "act265/s14", some "act265/s14"⟩,
  ⟨"act265-r3488b73ab380e5e7", "act265/s21/1", "7ac822fbc54d2b4dde5bd8a7f2d8cfb8f6e799ab1268b88d0a3497daf25722fc", 29, some "act265/s14/1/a", some "act265/s14"⟩,
  ⟨"act265-re0012223bee3b405", "act265/s21/2", "73df65c7a2ae72c2084f6797e7e4b735497db15a62a7cf085bc2f706bc176fab", 29, some "act265/s14/3", some "act265/s14"⟩,
  ⟨"act265-ra6c2fc80319c52a0", "act265/s41a/1/b", "a03855c3780a164e03721eb0637d2df08c0902222b890c5474d5c02e37848944", 46, some "act265/s14/1", some "act265/s14"⟩,
  ⟨"act265-r358e0de86e1b8ad5", "act265/s60e/3a/proviso1", "7ac822fbc54d2b4dde5bd8a7f2d8cfb8f6e799ab1268b88d0a3497daf25722fc", 61, some "act265/s14/1/a", some "act265/s14"⟩,
  ⟨"act265-r62eaea363f8d6710", "act265/s69/3", "a03855c3780a164e03721eb0637d2df08c0902222b890c5474d5c02e37848944", 76, some "act265/s14/1", some "act265/s14"⟩,
  ⟨"act265-r3d88d67e26707498", "act265/s69/3/proviso1", "7ac822fbc54d2b4dde5bd8a7f2d8cfb8f6e799ab1268b88d0a3497daf25722fc", 76, some "act265/s14/1/a", some "act265/s14"⟩,
  ⟨"act265-r5529e07decd85d65", "act265/s69/3/proviso2", "71b893964097846ef65424c6a077810c91be5dfe488db19a67097eb2b77dfd1d", 76, some "act265/s14/1/c", some "act265/s14"⟩,
  ⟨"act265-r68839a9a4e76798d", "act265/s69/3/proviso2", "08f7a8a4682568290ae926f9bd51a12af708181b5c3c0dfc1cc2a327b2aed248", 76, some "act265/s14", some "act265/s14"⟩,
  ⟨"act265-r170951886baf97f3", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s14", some "act265/s14"⟩
]
theorem refs_Act265_s14_0_checked : allLive Act265_s14 refs_Act265_s14_0 = true := by decide

def refs_Act265_partiii_0 : List Ref := [
  ⟨"act265-rd0a55099cbc4c772", "act265/s15/1", "90042264c40322f32695570a8b1e8adfd5e96ca93226df6f546741bd6b8995b2", 26, some "act265/partiii", some "act265/partiii"⟩,
  ⟨"act265-r1d80118510fa06e5", "act265/s33/1/proviso1/c", "90042264c40322f32695570a8b1e8adfd5e96ca93226df6f546741bd6b8995b2", 40, some "act265/partiii", some "act265/partiii"⟩
]
theorem refs_Act265_partiii_0_checked : allLive Act265_partiii refs_Act265_partiii_0 = true := by decide

def refs_Act265_s16_0 : List Ref := [
  ⟨"act265-r31306c38ee029abf", "act265/s16/1/proviso2", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 27, some "act265/s16/1", some "act265/s16"⟩,
  ⟨"act265-r7fbd8503eee32dfa", "act265/s16/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 27, some "act265/s16/1", some "act265/s16"⟩,
  ⟨"act265-rae41eeb8a832401d", "act265/s17a", "7e9f0d6586e4c3ab7ff137bba0969ec458ec27f44d25b71f7975306ec598ae80", 27, some "act265/s16", some "act265/s16"⟩,
  ⟨"act265-rce29ec6b667d66dd", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s16", some "act265/s16"⟩
]
theorem refs_Act265_s16_0_checked : allLive Act265_s16 refs_Act265_s16_0 = true := by decide

def refs_Act265_s10_0 : List Ref := [
  ⟨"act265-raa894016105ee624", "act265/s17a", "7e9f0d6586e4c3ab7ff137bba0969ec458ec27f44d25b71f7975306ec598ae80", 27, some "act265/s10", some "act265/s10"⟩
]
theorem refs_Act265_s10_0_checked : allLive Act265_s10 refs_Act265_s10_0 = true := by decide

def refs_Act265_s11_0 : List Ref := [
  ⟨"act265-ra006b6fc4c90dc12", "act265/s17a", "7e9f0d6586e4c3ab7ff137bba0969ec458ec27f44d25b71f7975306ec598ae80", 27, some "act265/s11", some "act265/s11"⟩,
  ⟨"act265-r330b85a47c74156e", "act265/s20", "7edaf1a736908e4e02e32c7ac5821b69bf2213964c82733e9b0b721d10bbde39", 29, some "act265/s11/1", some "act265/s11"⟩
]
theorem refs_Act265_s11_0_checked : allLive Act265_s11 refs_Act265_s11_0 = true := by decide

def refs_Act265_s13_0 : List Ref := [
  ⟨"act265-r700f55f91043aec3", "act265/s17a", "7e9f0d6586e4c3ab7ff137bba0969ec458ec27f44d25b71f7975306ec598ae80", 27, some "act265/s13", some "act265/s13"⟩,
  ⟨"act265-r9fa9bba816e22720", "act265/s21/1", "c1537b3797b25bf1c851f8263201cf2b4a6d0faa71e27b4ceeb70b606c6d1151", 29, some "act265/s13/1", some "act265/s13"⟩,
  ⟨"act265-rf031ab369606a57f", "act265/s21/1", "c1537b3797b25bf1c851f8263201cf2b4a6d0faa71e27b4ceeb70b606c6d1151", 29, some "act265/s13/2", some "act265/s13"⟩,
  ⟨"act265-rfe817ca40dc0ecce", "act265/s21/1/b", "7d16b0046f904921c11c4a9b83952b095dd92975cf043b99b23467cc8d0447b1", 29, some "act265/s13/1", some "act265/s13"⟩,
  ⟨"act265-r5f0f223172fbd559", "act265/s21/2", "73df65c7a2ae72c2084f6797e7e4b735497db15a62a7cf085bc2f706bc176fab", 29, some "act265/s13/1", some "act265/s13"⟩,
  ⟨"act265-rd4a02c1d188893bd", "act265/s21/2", "73df65c7a2ae72c2084f6797e7e4b735497db15a62a7cf085bc2f706bc176fab", 29, some "act265/s13/2", some "act265/s13"⟩,
  ⟨"act265-r682bee3dd828d77c", "act265/s24/2/b", "7d16b0046f904921c11c4a9b83952b095dd92975cf043b99b23467cc8d0447b1", 32, some "act265/s13/1", some "act265/s13"⟩,
  ⟨"act265-r8d36f5357d585851", "act265/s24/9/a", "7d16b0046f904921c11c4a9b83952b095dd92975cf043b99b23467cc8d0447b1", 33, some "act265/s13/1", some "act265/s13"⟩,
  ⟨"act265-r0a2559b542c364b0", "act265/s41a/1/a", "981afc438c76aad391b3852c9f2c075f1fbf177d0d4d76034605b593f48b5a05", 46, some "act265/s13/2", some "act265/s13"⟩,
  ⟨"act265-rcd5a79789ca122a2", "act265/s69/2/iii", "7d16b0046f904921c11c4a9b83952b095dd92975cf043b99b23467cc8d0447b1", 76, some "act265/s13/1", some "act265/s13"⟩
]
theorem refs_Act265_s13_0_checked : allLive Act265_s13 refs_Act265_s13_0 = true := by decide

def refs_Act265_s15_0 : List Ref := [
  ⟨"act265-r0f383dd2bb375205", "act265/s17a", "7e9f0d6586e4c3ab7ff137bba0969ec458ec27f44d25b71f7975306ec598ae80", 27, some "act265/s15", some "act265/s15"⟩
]
theorem refs_Act265_s15_0_checked : allLive Act265_s15 refs_Act265_s15_0 = true := by decide

def refs_Act265_s19_0 : List Ref := [
  ⟨"act265-rbbd9fc8d2281a003", "act265/s19/1", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 28, some "act265/s19/2", some "act265/s19"⟩,
  ⟨"act265-r5748d3893438d8f6", "act265/s19/3", "ba8507b8ffa8415b36cdc05cf7c0b2c7cce9cfbfbc24da6ff74e913ed3296fb7", 29, some "act265/s19/1", some "act265/s19"⟩,
  ⟨"act265-r81e0b32c9b8e7477", "act265/s19/3", "ba8507b8ffa8415b36cdc05cf7c0b2c7cce9cfbfbc24da6ff74e913ed3296fb7", 29, some "act265/s19/2", some "act265/s19"⟩,
  ⟨"act265-r46c054b6a3f36b44", "act265/s38", "8b5037d2a57e79d0f604a421610c7066e6226909af7b622e7db425409ab1585e", 44, some "act265/s19", some "act265/s19"⟩,
  ⟨"act265-rbb56500ee815081c", "act265/s91/a", "be3b208c9a94751a7e3ae1401e12fdd53b8e5b359e32cd4db3d86a62332cbd30", 96, some "act265/s19", some "act265/s19"⟩
]
theorem refs_Act265_s19_0_checked : allLive Act265_s19 refs_Act265_s19_0 = true := by decide

def refs_Act265_s60d_0 : List Ref := [
  ⟨"act265-r12ff51ec1be49080", "act265/s19/2", "8e76374aebdc73f009aedfa9c65998feebd70531fd5a4047218a6c4f75f6e8af", 28, some "act265/s60d/1/a", some "act265/s60d"⟩,
  ⟨"act265-r26f21048ff43cc64", "act265/s19/2", "8e76374aebdc73f009aedfa9c65998feebd70531fd5a4047218a6c4f75f6e8af", 28, some "act265/s60d/1/b", some "act265/s60d"⟩,
  ⟨"act265-r66965b0fbc1dfb4f", "act265/s60a/3/c", "56e237e878a38340c7b629f9a0f352b395676f14f82869519e7ce17413ddd5c4", 54, some "act265/s60d/3/a", some "act265/s60d"⟩,
  ⟨"act265-r1338d7a310258c6c", "act265/s60a/4/a/proviso1", "05980397466c6c302ada210d3ddfb037aa4b53e78f12abbd63c2d40b2c20a6a9", 54, some "act265/s60d/1", some "act265/s60d"⟩,
  ⟨"act265-r87754dbe08d7c2e3", "act265/s60a/4/a/proviso1", "6355bcf34b4fae7b2ada513cebbfccacc290f74dbb4dde3312fd2281690df025", 54, some "act265/s60d", some "act265/s60d"⟩,
  ⟨"act265-rd0ada4d380eaf2da", "act265/s60d/1/proviso1", "d206b0af1a8c2c8823a165a7f491acd327f381fc8a878f66971d397cd849ce57", 57, some "act265/s60d/1/a", some "act265/s60d"⟩,
  ⟨"act265-ra05ec9d4fae61aa5", "act265/s60d/1/proviso1", "d206b0af1a8c2c8823a165a7f491acd327f381fc8a878f66971d397cd849ce57", 57, some "act265/s60d/1/b", some "act265/s60d"⟩,
  ⟨"act265-rce7bb40940884dba", "act265/s60d/1/proviso1/ii", "d206b0af1a8c2c8823a165a7f491acd327f381fc8a878f66971d397cd849ce57", 57, some "act265/s60d/1/a", some "act265/s60d"⟩,
  ⟨"act265-r10273b3de2b048eb", "act265/s60d/1/proviso1/ii", "d206b0af1a8c2c8823a165a7f491acd327f381fc8a878f66971d397cd849ce57", 57, some "act265/s60d/1/b", some "act265/s60d"⟩,
  ⟨"act265-r8a072f494b0e60ba", "act265/s60d/1a", "ee68985a569b54cfe41e4f03478b664fbd689a6ce67fd847179559299fca4a87", 58, some "act265/s60d/1/a", some "act265/s60d"⟩,
  ⟨"act265-r6ffc1265153c9e61", "act265/s60d/1a", "ee68985a569b54cfe41e4f03478b664fbd689a6ce67fd847179559299fca4a87", 58, some "act265/s60d/1/a", some "act265/s60d"⟩,
  ⟨"act265-r154f5fc9a6ec86f1", "act265/s60d/1a/proviso1", "ee68985a569b54cfe41e4f03478b664fbd689a6ce67fd847179559299fca4a87", 58, some "act265/s60d/1/a", some "act265/s60d"⟩,
  ⟨"act265-r5d0eb7512cb70c6e", "act265/s60d/1a/proviso1", "018877edf686a1c2c29941ee200f475587f4bff72c78e464c18c32a56378cb16", 58, some "act265/s60d/1/b", some "act265/s60d"⟩,
  ⟨"act265-rd7111b8e8b4b8170", "act265/s60d/1b", "dc34cb87c0753ccb29bf8a6438bd6d2bf27583ea57f04a165583a6f157a8275f", 58, some "act265/s60d/1", some "act265/s60d"⟩,
  ⟨"act265-r9cec18f7348e75fb", "act265/s60d/1b", "dc34cb87c0753ccb29bf8a6438bd6d2bf27583ea57f04a165583a6f157a8275f", 58, some "act265/s60d/1a", some "act265/s60d"⟩,
  ⟨"act265-re51bc84f43f16dc1", "act265/s60d/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 58, some "act265/s60d", some "act265/s60d"⟩,
  ⟨"act265-r44f40fc6dbfa0e73", "act265/s60d/2a", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 58, some "act265/s60d/2", some "act265/s60d"⟩,
  ⟨"act265-r3fdb483319181e5f", "act265/s60d/3/a", "a25df157b9fb3df305e0897b29ba891ad5cc187ddae4c348791c864d4d010f58", 59, some "act265/s60d/1", some "act265/s60d"⟩,
  ⟨"act265-ra45e3fa66ff5ebdf", "act265/s60d/3/a", "a25df157b9fb3df305e0897b29ba891ad5cc187ddae4c348791c864d4d010f58", 59, some "act265/s60d/1a", some "act265/s60d"⟩,
  ⟨"act265-r3522701deb87b9e7", "act265/s60d/3/a", "a25df157b9fb3df305e0897b29ba891ad5cc187ddae4c348791c864d4d010f58", 59, some "act265/s60d/1b", some "act265/s60d"⟩
]
theorem refs_Act265_s60d_0_checked : allLive Act265_s60d refs_Act265_s60d_0 = true := by decide

def refs_Act265_s60d_1 : List Ref := [
  ⟨"act265-r2ff825b3dd3a20b8", "act265/s60d/3/aa", "1a6a2b4380dc5efbf25d3644794b9587a237be7092b62d074d0b7cd38e91f317", 59, some "act265/s60d/3/a/i", some "act265/s60d"⟩,
  ⟨"act265-r9b54e2664fc4936c", "act265/s60d/3/aaa", "ef91a15f5fbc5a9c1bf9cc4cc1e9180592a926e5961e1af0caaa145efcb2587c", 59, some "act265/s60d/3/a/ii", some "act265/s60d"⟩,
  ⟨"act265-rf784e9e6e074ce03", "act265/s60d/3/b", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 59, some "act265/s60d/3", some "act265/s60d"⟩,
  ⟨"act265-r903683398cb22ebb", "act265/s60d/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 59, some "act265/s60d", some "act265/s60d"⟩,
  ⟨"act265-r2c064ea62f1a3499", "act265/s100/3", "6355bcf34b4fae7b2ada513cebbfccacc290f74dbb4dde3312fd2281690df025", 100, some "act265/s60d", some "act265/s60d"⟩,
  ⟨"act265-rf331d66ee66de4c4", "act265/s100/3", "6355bcf34b4fae7b2ada513cebbfccacc290f74dbb4dde3312fd2281690df025", 100, some "act265/s60d", some "act265/s60d"⟩,
  ⟨"act265-r92e134590051764a", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s60d", some "act265/s60d"⟩
]
theorem refs_Act265_s60d_1_checked : allLive Act265_s60d refs_Act265_s60d_1 = true := by decide

def refs_Act265_s60a_0 : List Ref := [
  ⟨"act265-re18164329e3253e5", "act265/s19/2", "b1990b3c71bd4fcd6d88490633c5de7cf5ff16ca4e76180e25d7fcd644112cbd", 28, some "act265/s60a", some "act265/s60a"⟩,
  ⟨"act265-r8a1d03d2be23a4f6", "act265/s60/1", "460d85ef49824b3933c4325fd7a88ffb57dfc7a5c04c34fc9e09f5646a8871a9", 51, some "act265/s60a/2", some "act265/s60a"⟩,
  ⟨"act265-r75ed6b8414ee2613", "act265/s60a/1/proviso1/i", "ee68985a569b54cfe41e4f03478b664fbd689a6ce67fd847179559299fca4a87", 52, some "act265/s60a/1/a", some "act265/s60a"⟩,
  ⟨"act265-re975f737e0fc1b6a", "act265/s60a/1a", "32c6801c4b73ee86cf45f5b7952125c183bcc96ce4687412b73631ecc4a1565f", 52, some "act265/s60a/1/a", some "act265/s60a"⟩,
  ⟨"act265-rc53e832af90403ea", "act265/s60a/1a", "32c6801c4b73ee86cf45f5b7952125c183bcc96ce4687412b73631ecc4a1565f", 52, some "act265/s60a/1/b", some "act265/s60a"⟩,
  ⟨"act265-r501c8dc2b4da9438", "act265/s60a/1a", "32c6801c4b73ee86cf45f5b7952125c183bcc96ce4687412b73631ecc4a1565f", 52, some "act265/s60a/1/c", some "act265/s60a"⟩,
  ⟨"act265-r067128116143cb3b", "act265/s60a/1a", "32c6801c4b73ee86cf45f5b7952125c183bcc96ce4687412b73631ecc4a1565f", 52, some "act265/s60a/1/d", some "act265/s60a"⟩,
  ⟨"act265-r791f336e4bc83669", "act265/s60a/1a/proviso1", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 53, some "act265/s60a/1a", some "act265/s60a"⟩,
  ⟨"act265-r6f6aca2a87a85345", "act265/s60a/1b", "426977185c9bf95a6cc7535a1ad4c661b9de9d85e58f01ff6263b5d5529d9b11", 53, some "act265/s60a/1a", some "act265/s60a"⟩,
  ⟨"act265-r831b35196cfc6de5", "act265/s60a/1c", "7cf034c5f41269733fd4e617501b5ed34e78b902d165f39ab6a0043a160bc9d5", 53, some "act265/s60a/1b", some "act265/s60a"⟩,
  ⟨"act265-re7058e5dea1b4f06", "act265/s60a/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 53, some "act265/s60a/1", some "act265/s60a"⟩,
  ⟨"act265-rda9a61c1f991f1c7", "act265/s60a/2/proviso1", "180f26bc1a20313cc4a4c6b9911d0836ea8226254a4c342b80c409679e74fab8", 53, some "act265/s60a/2/a", some "act265/s60a"⟩,
  ⟨"act265-racfb7d03da6f5c82", "act265/s60a/2/proviso1", "180f26bc1a20313cc4a4c6b9911d0836ea8226254a4c342b80c409679e74fab8", 53, some "act265/s60a/2/b", some "act265/s60a"⟩,
  ⟨"act265-r5971f92df04a7fad", "act265/s60a/2/proviso1", "180f26bc1a20313cc4a4c6b9911d0836ea8226254a4c342b80c409679e74fab8", 53, some "act265/s60a/2/c", some "act265/s60a"⟩,
  ⟨"act265-re003625923717bd8", "act265/s60a/2/proviso1", "180f26bc1a20313cc4a4c6b9911d0836ea8226254a4c342b80c409679e74fab8", 53, some "act265/s60a/2/d", some "act265/s60a"⟩,
  ⟨"act265-re7197061707d52c9", "act265/s60a/2/proviso1", "180f26bc1a20313cc4a4c6b9911d0836ea8226254a4c342b80c409679e74fab8", 53, some "act265/s60a/2/e", some "act265/s60a"⟩,
  ⟨"act265-r75e288915f29ea50", "act265/s60a/2/proviso1", "180f26bc1a20313cc4a4c6b9911d0836ea8226254a4c342b80c409679e74fab8", 53, some "act265/s60a/2/f", some "act265/s60a"⟩,
  ⟨"act265-r6fe4c54e4d752c59", "act265/s60a/3/b", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 54, some "act265/s60a", some "act265/s60a"⟩,
  ⟨"act265-r7c29b8b0b940dd0e", "act265/s60a/3/c", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 54, some "act265/s60a", some "act265/s60a"⟩,
  ⟨"act265-r12aed8f3ea9a55a5", "act265/s60a/3/c", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 54, some "act265/s60a/1", some "act265/s60a"⟩
]
theorem refs_Act265_s60a_0_checked : allLive Act265_s60a refs_Act265_s60a_0 = true := by decide

def refs_Act265_s60a_1 : List Ref := [
  ⟨"act265-r32f07a666285385d", "act265/s60a/4/a/proviso1", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 54, some "act265/s60a/4", some "act265/s60a"⟩,
  ⟨"act265-rfa27cc50cb496a6b", "act265/s60a/4/aa", "306b48314577259f715783d1c78d9f32b37fb6e6e3dfb03e4864d1e431a3413c", 55, some "act265/s60a/4/a", some "act265/s60a"⟩,
  ⟨"act265-r7e8c789b3379ca36", "act265/s60a/4/ab", "7a00d7f3a462955430e76928c9cd951db35a9e367c5c012e869925748d02b9df", 55, some "act265/s60a/4/aa", some "act265/s60a"⟩,
  ⟨"act265-rf65e5edc746ff49e", "act265/s60a/4/b", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 55, some "act265/s60a/4", some "act265/s60a"⟩,
  ⟨"act265-r91cf4a595743e39a", "act265/s60a/4/b", "a742df3ab02fbb252c2b1d6c593246bfdd89ab8c09feb170c98b3feec3d996ee", 55, some "act265/s60a/3/b", some "act265/s60a"⟩,
  ⟨"act265-rda532ae03c374b15", "act265/s60a/7", "4b091952e8573a00f33305518f4f4e3b13d0e2b431c95a9154e3ceec19cae186", 55, some "act265/s60a/2/a", some "act265/s60a"⟩,
  ⟨"act265-re82a0b9accc82d84", "act265/s60a/7", "4b091952e8573a00f33305518f4f4e3b13d0e2b431c95a9154e3ceec19cae186", 55, some "act265/s60a/2/b", some "act265/s60a"⟩,
  ⟨"act265-r4b80773f99fb826e", "act265/s60a/7", "4b091952e8573a00f33305518f4f4e3b13d0e2b431c95a9154e3ceec19cae186", 55, some "act265/s60a/2/c", some "act265/s60a"⟩,
  ⟨"act265-rebcf882d80416ed9", "act265/s60a/7", "4b091952e8573a00f33305518f4f4e3b13d0e2b431c95a9154e3ceec19cae186", 55, some "act265/s60a/2/d", some "act265/s60a"⟩,
  ⟨"act265-r6677eea4988cc38f", "act265/s60a/7", "4b091952e8573a00f33305518f4f4e3b13d0e2b431c95a9154e3ceec19cae186", 55, some "act265/s60a/2/e", some "act265/s60a"⟩,
  ⟨"act265-rc9d3f7124bc0c3db", "act265/s60a/8", "b03b2a01509ee72f8e58ca5b57b1644acff98ead10928e406dfc940e2bea5bbf", 55, some "act265/s60a", some "act265/s60a"⟩,
  ⟨"act265-r3ccceed6b270ee0b", "act265/s60c/1", "85bcf47911cdc577481299a9c2aecfe14bd32e8e6b19cebe423129d665a32fba", 56, some "act265/s60a/1/b", some "act265/s60a"⟩,
  ⟨"act265-rfe33116e052fe598", "act265/s60c/1", "85bcf47911cdc577481299a9c2aecfe14bd32e8e6b19cebe423129d665a32fba", 56, some "act265/s60a/1/c", some "act265/s60a"⟩,
  ⟨"act265-r78051f17d2cf4bca", "act265/s60c/1", "85bcf47911cdc577481299a9c2aecfe14bd32e8e6b19cebe423129d665a32fba", 56, some "act265/s60a/1/d", some "act265/s60a"⟩,
  ⟨"act265-r11a037d2849178d6", "act265/s60c/1", "fcf4caf04510a975c8f9b70bf01edc76d48a5cca65ad516793d6149ab79c4ae8", 56, some "act265/s60a/1/a", some "act265/s60a"⟩,
  ⟨"act265-r24e0dd30e2c77c31", "act265/s60c/2", "9b14d1d3299f84ca945ab4b32b6b60a4f8911b8cb1d41e83b2430f48dcdfb593", 56, some "act265/s60a/2/a", some "act265/s60a"⟩,
  ⟨"act265-rcf4f66468224cb60", "act265/s60c/2", "9b14d1d3299f84ca945ab4b32b6b60a4f8911b8cb1d41e83b2430f48dcdfb593", 56, some "act265/s60a/2/b", some "act265/s60a"⟩,
  ⟨"act265-re47b8320b1547399", "act265/s60c/2", "9b14d1d3299f84ca945ab4b32b6b60a4f8911b8cb1d41e83b2430f48dcdfb593", 56, some "act265/s60a/2/c", some "act265/s60a"⟩,
  ⟨"act265-r7a7d6ded7cebe2c0", "act265/s60c/2", "9b14d1d3299f84ca945ab4b32b6b60a4f8911b8cb1d41e83b2430f48dcdfb593", 56, some "act265/s60a/2/d", some "act265/s60a"⟩,
  ⟨"act265-r23fb1ebf120bd91b", "act265/s60c/2", "9b14d1d3299f84ca945ab4b32b6b60a4f8911b8cb1d41e83b2430f48dcdfb593", 56, some "act265/s60a/2/e", some "act265/s60a"⟩
]
theorem refs_Act265_s60a_1_checked : allLive Act265_s60a refs_Act265_s60a_1 = true := by decide

def refs_Act265_s60a_2 : List Ref := [
  ⟨"act265-r8e0ec5596b1c7305", "act265/schedule1/item1a", "00290e67941ae102ab67cf9edabd0d5cf66f4ad7dcbcf7f1de3b6660728a3989", 107, some "act265/s60a/3", some "act265/s60a"⟩,
  ⟨"act265-r4c91a47bcb3654b2", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s60a", some "act265/s60a"⟩
]
theorem refs_Act265_s60a_2_checked : allLive Act265_s60a refs_Act265_s60a_2 = true := by decide

def refs_Act265_s24_0 : List Ref := [
  ⟨"act265-r764963f879716832", "act265/s21/1/a", "78c7b2d07c36df062576f6a18d78f213270443baeaaab679583fa91151079229", 29, some "act265/s24", some "act265/s24"⟩,
  ⟨"act265-rf25a6f50c2a78948", "act265/s21/2", "78c7b2d07c36df062576f6a18d78f213270443baeaaab679583fa91151079229", 29, some "act265/s24", some "act265/s24"⟩,
  ⟨"act265-re3bf7fb167bf327f", "act265/s24/5", "ce8a7047fbe52c76fcb1b121676cdc602af3ed5647cc170dfad6f954b96a7be6", 33, some "act265/s24/4/e", some "act265/s24"⟩,
  ⟨"act265-r2c680b21b093a80b", "act265/s24/7", "8be1c7a4254c0945131faaedb623bbd69595a084d5c4e8f3592637ae337b9154", 33, some "act265/s24/2", some "act265/s24"⟩,
  ⟨"act265-r81752fcc570ccc04", "act265/s24/7", "8be1c7a4254c0945131faaedb623bbd69595a084d5c4e8f3592637ae337b9154", 33, some "act265/s24/3", some "act265/s24"⟩,
  ⟨"act265-r1941a4557b079530", "act265/s24/7", "8be1c7a4254c0945131faaedb623bbd69595a084d5c4e8f3592637ae337b9154", 33, some "act265/s24/4", some "act265/s24"⟩,
  ⟨"act265-rbc82efb91b47333e", "act265/s24/7", "8be1c7a4254c0945131faaedb623bbd69595a084d5c4e8f3592637ae337b9154", 33, some "act265/s24/6", some "act265/s24"⟩,
  ⟨"act265-ref97551a0ba9a3c3", "act265/s24/8", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 33, some "act265/s24", some "act265/s24"⟩,
  ⟨"act265-r975fa71299fe9007", "act265/s24/9", "aa26b314d5e77820403dd746b5a7b574fd2d14dc1d905c6568db26fdec2e1489", 33, some "act265/s24/8", some "act265/s24"⟩,
  ⟨"act265-r58d902663b14fbd2", "act265/s91/c", "78c7b2d07c36df062576f6a18d78f213270443baeaaab679583fa91151079229", 96, some "act265/s24", some "act265/s24"⟩
]
theorem refs_Act265_s24_0_checked : allLive Act265_s24 refs_Act265_s24_0 = true := by decide

def refs_Act265_s22_0 : List Ref := [
  ⟨"act265-r26076b1dfb60a675", "act265/s22/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 31, some "act265/s22", some "act265/s22"⟩,
  ⟨"act265-r9a36761eab426caa", "act265/s24/2/c", "64361aeef735706d4e12913c622b970494179edeff53a9b55f8c2a7c52f379d9", 32, some "act265/s22", some "act265/s22"⟩,
  ⟨"act265-r9a350b3a0e835517", "act265/s24/4/b", "64361aeef735706d4e12913c622b970494179edeff53a9b55f8c2a7c52f379d9", 32, some "act265/s22", some "act265/s22"⟩,
  ⟨"act265-r9122c5ecbbd35a13", "act265/s91/b", "64361aeef735706d4e12913c622b970494179edeff53a9b55f8c2a7c52f379d9", 96, some "act265/s22", some "act265/s22"⟩,
  ⟨"act265-r1018e0bed39ace2c", "act265/schedule1/item2/5", "f57110f73a64793c26d15569d699d2e239d2dcb75f99cbbe4b6b47a63fd9287e", 108, some "act265/s22", some "act265/s22"⟩
]
theorem refs_Act265_s22_0_checked : allLive Act265_s22 refs_Act265_s22_0 = true := by decide

def refs_Act265_partiv_0 : List Ref := [
  ⟨"act265-r45e8f139f32de9f6", "act265/s25/2", "2a9822f9129317a5b483f78310bb94a2c99fda540dc8e49f1acc17588be2e54f", 34, some "act265/partiv", some "act265/partiv"⟩
]
theorem refs_Act265_partiv_0_checked : allLive Act265_partiv refs_Act265_partiv_0 = true := by decide

def refs_Act265_s25_0 : List Ref := [
  ⟨"act265-rd058fa3225b22a38", "act265/s25/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 34, some "act265/s25/1", some "act265/s25"⟩,
  ⟨"act265-ra8940139ac8da0cd", "act265/s25a/1", "302e9d8df26561303f8f0c958fd5cfa580acd0dca58f7c90237e60e8380e33a4", 35, some "act265/s25/1", some "act265/s25"⟩,
  ⟨"act265-r5044e90f0f1d8240", "act265/s92/a", "f64df7bb7bf355696045ae1cdd665529fa57e8b1b89737c30c5c9efc676e12e8", 96, some "act265/s25", some "act265/s25"⟩
]
theorem refs_Act265_s25_0_checked : allLive Act265_s25 refs_Act265_s25_0 = true := by decide

def refs_Act265_partv_0 : List Ref := [
  ⟨"act265-rf90aceb1a2efe25a", "act265/s25/3", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 34, some "act265/partv", some "act265/partv"⟩,
  ⟨"act265-r17ab11ecf4991792", "act265/s25/4", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 35, some "act265/partv", some "act265/partv"⟩,
  ⟨"act265-r37e984517b7af587", "act265/s29/1", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 36, some "act265/partv", some "act265/partv"⟩
]
theorem refs_Act265_partv_0_checked : allLive Act265_partv refs_Act265_partv_0 = true := by decide

def refs_Act265_s25a_0 : List Ref := [
  ⟨"act265-r5644dd09a9f7404d", "act265/s25a/1", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 35, some "act265/s25a/2", some "act265/s25a"⟩,
  ⟨"act265-r7df8102aecd7f0b7", "act265/s25a/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 35, some "act265/s25a/1", some "act265/s25a"⟩,
  ⟨"act265-rc95b4bbb0d42ef41", "act265/s25a/2a", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 35, some "act265/s25a/2", some "act265/s25a"⟩,
  ⟨"act265-r55d0181eb81811c2", "act265/s25a/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 35, some "act265/s25a/1", some "act265/s25a"⟩,
  ⟨"act265-rfd62b105d686fb7b", "act265/s25a/4", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 35, some "act265/s25a/3", some "act265/s25a"⟩,
  ⟨"act265-r016313a251906992", "act265/s25a/5", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 35, some "act265/s25a/1", some "act265/s25a"⟩,
  ⟨"act265-rcffa4d09fe002ef0", "act265/s25a/5", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 35, some "act265/s25a/2", some "act265/s25a"⟩,
  ⟨"act265-r42ddd5596f13e5d3", "act265/s25a/6", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 35, some "act265/s25a/1", some "act265/s25a"⟩,
  ⟨"act265-r9d8b7e60524cb87e", "act265/s25a/7", "ed15bde95fc9ec017dd6adafc9303e6ae3cc5e6f7d824ee04a2b3ea80c86d4b2", 35, some "act265/s25a/6", some "act265/s25a"⟩,
  ⟨"act265-rd5e4bfd76f651183", "act265/s92/a", "f64df7bb7bf355696045ae1cdd665529fa57e8b1b89737c30c5c9efc676e12e8", 96, some "act265/s25a", some "act265/s25a"⟩
]
theorem refs_Act265_s25a_0_checked : allLive Act265_s25a refs_Act265_s25a_0 = true := by decide

def refs_Act265_s31_0 : List Ref := [
  ⟨"act265-r10cdc2650f3e7807", "act265/s31/1/proviso1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 38, some "act265/s31", some "act265/s31"⟩,
  ⟨"act265-r280eedd580e088c3", "act265/s31/1/proviso2/a", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 38, some "act265/s31", some "act265/s31"⟩,
  ⟨"act265-r6f2e8b0164af0015", "act265/s31/1/proviso2/b", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 38, some "act265/s31", some "act265/s31"⟩,
  ⟨"act265-r7972b39e723cfaa4", "act265/s31/1/proviso2/c", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 38, some "act265/s31", some "act265/s31"⟩,
  ⟨"act265-r4eeb0ec9316124fd", "act265/s31/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 39, some "act265/s31", some "act265/s31"⟩,
  ⟨"act265-r68badbcfd19711ef", "act265/s32/1", "605372723de9524e080050bb70181aecea1a034277c97fb63a8efd84d1a9a821", 39, some "act265/s31", some "act265/s31"⟩
]
theorem refs_Act265_s31_0_checked : allLive Act265_s31 refs_Act265_s31_0 = true := by decide

def refs_Act265_s33_0 : List Ref := [
  ⟨"act265-refdc2b61eadf70d2", "act265/s31/1/proviso2/b", "9f5975fe9731647a19e175fca38ccb570c6227fa0e82d503977fbf8c00dbf773", 38, some "act265/s33", some "act265/s33"⟩,
  ⟨"act265-r16b35252831bb461", "act265/s33/1/proviso1/a", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 40, some "act265/s33/1", some "act265/s33"⟩,
  ⟨"act265-rfe60584b67a10933", "act265/s33/1/proviso1/b", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 40, some "act265/s33/1", some "act265/s33"⟩,
  ⟨"act265-r7f4434b5580b0b42", "act265/s33/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 40, some "act265/s33", some "act265/s33"⟩,
  ⟨"act265-r877a4251e1d684d1", "act265/s69/2/i", "9f5975fe9731647a19e175fca38ccb570c6227fa0e82d503977fbf8c00dbf773", 76, some "act265/s33", some "act265/s33"⟩,
  ⟨"act265-rfe3de25e109fbfbe", "act265/s73/1/proviso2", "db2a5eb8320a2963b9c4e2d06dd43e4353e58764dc8dceb3b4d83a4e0e41005a", 81, some "act265/s33/1", some "act265/s33"⟩
]
theorem refs_Act265_s33_0_checked : allLive Act265_s33 refs_Act265_s33_0 = true := by decide

def refs_Act265_s32_0 : List Ref := [
  ⟨"act265-r7aec0119e174adfd", "act265/s32/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 39, some "act265/s32/1", some "act265/s32"⟩
]
theorem refs_Act265_s32_0_checked : allLive Act265_s32 refs_Act265_s32_0 = true := by decide

def refs_Act265_s70_0 : List Ref := [
  ⟨"act265-r0d21b1612a0d4ff8", "act265/s32/2", "7db716a87172bb9ee93481cfdd4d831d540f236a9f46fbf653b97cd12efed5a0", 39, some "act265/s70/f", some "act265/s70"⟩
]
theorem refs_Act265_s70_0_checked : allLive Act265_s70 refs_Act265_s70_0 = true := by decide

def refs_Act265_s80_0 : List Ref := [
  ⟨"act265-r1c5d78300e6cb44c", "act265/s32/2", "6f31c7ef44fd7bf0bceac7e92f4dd84f87ecb4815b800d3d44b113fef75ad872", 39, some "act265/s80", some "act265/s80"⟩
]
theorem refs_Act265_s80_0_checked : allLive Act265_s80 refs_Act265_s80_0 = true := by decide

def refs_Act265_partxv_0 : List Ref := [
  ⟨"act265-r89ceb612136b2641", "act265/s33/1/proviso1/c", "90f7bb1cba66270ae8728bdb694147efd0b1ca2fe03612d59cdf3d4e955757e2", 40, some "act265/partxv", some "act265/partxv"⟩,
  ⟨"act265-rcd707393f53bf3b4", "act265/s69/2", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 76, some "act265/partxv", some "act265/partxv"⟩,
  ⟨"act265-r66deb14910b2b72e", "act265/s69/3/proviso2", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 76, some "act265/partxv", some "act265/partxv"⟩,
  ⟨"act265-r14ee3bd11ec2b8a9", "act265/s72", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 80, some "act265/partxv", some "act265/partxv"⟩,
  ⟨"act265-r59039c5896af8e8a", "act265/s72", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 80, some "act265/partxv", some "act265/partxv"⟩,
  ⟨"act265-r1dc0849564388408", "act265/s74/1", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 82, some "act265/partxv", some "act265/partxv"⟩,
  ⟨"act265-rd763a0200a466b93", "act265/s75", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 82, some "act265/partxv", some "act265/partxv"⟩,
  ⟨"act265-r8e49911085a46426", "act265/s76/1", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 82, some "act265/partxv", some "act265/partxv"⟩,
  ⟨"act265-rfa53a6760da29657", "act265/s80", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 85, some "act265/partxv", some "act265/partxv"⟩,
  ⟨"act265-r55c110d2cf533c7b", "act265/s81", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 85, some "act265/partxv", some "act265/partxv"⟩,
  ⟨"act265-r72d273c3f1ba8828", "act265/s99", "90f7bb1cba66270ae8728bdb694147efd0b1ca2fe03612d59cdf3d4e955757e2", 99, some "act265/partxv", some "act265/partxv"⟩,
  ⟨"act265-r93ee5bac193388ba", "act265/s102/2/i", "f7c6cf5fa2ab966152ec08a703603ace4ce8dacbe3208fdcaf0f276e20bfde8e", 105, some "act265/partxv", some "act265/partxv"⟩
]
theorem refs_Act265_partxv_0_checked : allLive Act265_partxv refs_Act265_partxv_0 = true := by decide

def refs_Act265_s33a_0 : List Ref := [
  ⟨"act265-r0b4f6e55d833ccb3", "act265/s33a/1a", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 40, some "act265/s33a/1", some "act265/s33a"⟩,
  ⟨"act265-r59c348b37fe303e2", "act265/s33a/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 40, some "act265/s33a/1", some "act265/s33a"⟩,
  ⟨"act265-r57c2a42602150474", "act265/s33a/3/a", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 41, some "act265/s33a/1", some "act265/s33a"⟩,
  ⟨"act265-rcd30b143351c3015", "act265/s33a/3/aa", "426977185c9bf95a6cc7535a1ad4c661b9de9d85e58f01ff6263b5d5529d9b11", 41, some "act265/s33a/1a", some "act265/s33a"⟩,
  ⟨"act265-r7c22008f8e209780", "act265/s33a/3/b", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 41, some "act265/s33a/2", some "act265/s33a"⟩
]
theorem refs_Act265_s33a_0_checked : allLive Act265_s33a refs_Act265_s33a_0 = true := by decide

def refs_Act265_partix_0 : List Ref := [
  ⟨"act265-r7cac4da631d9688e", "act265/s37/1/a/ii", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 41, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-racee9e3da13113ff", "act265/s37/1/d", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 42, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-r0b2f493739a35932", "act265/s42/2", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 47, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-r9c3a4f1d63e1598f", "act265/s43", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 47, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-r29cc22a3d28dd000", "act265/s43", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 47, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-rc295fae6dd2650f1", "act265/s44", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 47, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-r1bcb960ff3f71ba0", "act265/s60f/4", "74712bd95b0def89454e854f1dbcbabf807876cccb0609332d2e804e6e9634c9", 63, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-r2e5e7fd59b11ca4b", "act265/s60i/1", "74712bd95b0def89454e854f1dbcbabf807876cccb0609332d2e804e6e9634c9", 64, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-rb8ae229459e517a6", "act265/s94/a", "74712bd95b0def89454e854f1dbcbabf807876cccb0609332d2e804e6e9634c9", 96, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-r74ef91e2b5e2b05c", "act265/s94/b", "74712bd95b0def89454e854f1dbcbabf807876cccb0609332d2e804e6e9634c9", 97, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-r6db1cb8788969ada", "act265/s94/aa", "74712bd95b0def89454e854f1dbcbabf807876cccb0609332d2e804e6e9634c9", 97, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-r34ebfeb0e4ee8743", "act265/s94/bb", "74712bd95b0def89454e854f1dbcbabf807876cccb0609332d2e804e6e9634c9", 97, some "act265/partix", some "act265/partix"⟩,
  ⟨"act265-r65c3781b322d982c", "act265/schedule1/item2/5", "4f2bd94d814627b61336264396728c9b0a4b10b5eddd5f785ab6e76f1953203f", 108, some "act265/partix", some "act265/partix"⟩
]
theorem refs_Act265_partix_0_checked : allLive Act265_partix refs_Act265_partix_0 = true := by decide

def refs_Act265_s37_0 : List Ref := [
  ⟨"act265-ra97f5c03ac4bd08e", "act265/s37/1/a/ii", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 41, some "act265/s37/2", some "act265/s37"⟩,
  ⟨"act265-r9547c80bd7b46fa3", "act265/s37/1/aa", "1a6a2b4380dc5efbf25d3644794b9587a237be7092b62d074d0b7cd38e91f317", 42, some "act265/s37/1/a/i", some "act265/s37"⟩,
  ⟨"act265-r3a2f33c62b117238", "act265/s37/1/aa", "5653f986202af59725891a66993567370144d6d3530fca2cfec23fd7b608e23d", 42, some "act265/s37/1/c", some "act265/s37"⟩,
  ⟨"act265-r3605d11d406ad8cc", "act265/s37/1/aa", "980e9b494205c6ed3cf21d1fb56b79696f88d6c8bd4482c52bd40ab3f4944f22", 42, some "act265/s37/2/a", some "act265/s37"⟩,
  ⟨"act265-r273e603d78fad1ee", "act265/s37/1/c", "ef91a15f5fbc5a9c1bf9cc4cc1e9180592a926e5961e1af0caaa145efcb2587c", 42, some "act265/s37/1/a/ii", some "act265/s37"⟩,
  ⟨"act265-rf660e9c6d0cf7634", "act265/s37/2/b", "ee68985a569b54cfe41e4f03478b664fbd689a6ce67fd847179559299fca4a87", 43, some "act265/s37/1/a", some "act265/s37"⟩,
  ⟨"act265-r940683d9c69cd755", "act265/s37/2/d", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 43, some "act265/s37", some "act265/s37"⟩,
  ⟨"act265-rd7da0e8f70d1394d", "act265/s37/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 43, some "act265/s37/2", some "act265/s37"⟩,
  ⟨"act265-rbcb53602f93abceb", "act265/s37/3/proviso1", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 43, some "act265/s37/3", some "act265/s37"⟩,
  ⟨"act265-r91282767bfc71686", "act265/s37/4/proviso1", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 44, some "act265/s37", some "act265/s37"⟩,
  ⟨"act265-r9b836ccce4249b76", "act265/s38", "78c4a1b6be41917c8b89133119920d3be48d2c9aeb743fffff23bf1891547a5c", 44, some "act265/s37/2", some "act265/s37"⟩,
  ⟨"act265-r375052a767ef149d", "act265/s39", "78c4a1b6be41917c8b89133119920d3be48d2c9aeb743fffff23bf1891547a5c", 44, some "act265/s37/2", some "act265/s37"⟩,
  ⟨"act265-r722bc862fb32d014", "act265/s59/1/proviso1", "6088b00d94c1737f210c528a50f5935dcb09aed43be12c40fd44aca4a61f741d", 50, some "act265/s37", some "act265/s37"⟩,
  ⟨"act265-rb2b73bcfc7a28386", "act265/s94/aa", "120fc3b02f6b1112412de4a3e6bfeefb9d08295e122c2db47e1eab5a1602aab2", 97, some "act265/s37/1/a", some "act265/s37"⟩
]
theorem refs_Act265_s37_0_checked : allLive Act265_s37 refs_Act265_s37_0 = true := by decide

def refs_Act265_s40_0 : List Ref := [
  ⟨"act265-r8a5c606a416dd6e2", "act265/s37/1/b", "c6406b3613277b4a979ad40dd9379c9756bc6f13bd9d0c8620121c78cacd4d6d", 42, some "act265/s40", some "act265/s40"⟩,
  ⟨"act265-rccf5ebc23868da27", "act265/s37/3/proviso1", "d69e066429fa263c8bd271fb81843876884344d8052dd3ed322b01f72d80cd7f", 43, some "act265/s40/1", some "act265/s40"⟩,
  ⟨"act265-r246423dfcd607779", "act265/s37/3/proviso1", "d69e066429fa263c8bd271fb81843876884344d8052dd3ed322b01f72d80cd7f", 43, some "act265/s40/2", some "act265/s40"⟩,
  ⟨"act265-rcd6eead33430b325", "act265/s40/5", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 45, some "act265/s40", some "act265/s40"⟩,
  ⟨"act265-r98b175299bfe4ec3", "act265/s40/6", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 45, some "act265/s40", some "act265/s40"⟩
]
theorem refs_Act265_s40_0_checked : allLive Act265_s40 refs_Act265_s40_0 = true := by decide

def refs_Act265_s102_0 : List Ref := [
  ⟨"act265-r2fd67fbdf168796d", "act265/s37/2/b", "6b6f0c5438eccd0f58c4411ad25b5685d41b6863c09c34c10f6355dc57c035b0", 43, some "act265/s102/2/c", some "act265/s102"⟩,
  ⟨"act265-r5744d20f2f11fc69", "act265/s102/2/j", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 105, some "act265/s102", some "act265/s102"⟩
]
theorem refs_Act265_s102_0_checked : allLive Act265_s102 refs_Act265_s102_0 = true := by decide

def refs_Act265_s41_0 : List Ref := [
  ⟨"act265-r771ece4de1fa0478", "act265/s39", "70c1774c9253802b2ed5d2e6aeca3b1c0b20362de2d7e8e4db4a767970e88503", 44, some "act265/s41", some "act265/s41"⟩
]
theorem refs_Act265_s41_0_checked : allLive Act265_s41 refs_Act265_s41_0 = true := by decide

def refs_Act265_s38_0 : List Ref := [
  ⟨"act265-r18e02537f92cba0e", "act265/s40/2", "2df0a1631cf90fd8e98c8971d0c2aeabf162c8a7ecce36810a41528dda96d185", 45, some "act265/s38", some "act265/s38"⟩,
  ⟨"act265-r6b843aa17fe2bc01", "act265/s94/c", "2df0a1631cf90fd8e98c8971d0c2aeabf162c8a7ecce36810a41528dda96d185", 97, some "act265/s38", some "act265/s38"⟩
]
theorem refs_Act265_s38_0_checked : allLive Act265_s38 refs_Act265_s38_0 = true := by decide

def refs_Act265_s41a_0 : List Ref := [
  ⟨"act265-r102674877ffc587f", "act265/s41a/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 46, some "act265/s41a/1", some "act265/s41a"⟩
]
theorem refs_Act265_s41a_0_checked : allLive Act265_s41a refs_Act265_s41a_0 = true := by decide

def refs_Act265_s42_0 : List Ref := [
  ⟨"act265-r0a8eee7d7ebd72d3", "act265/s42/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 47, some "act265/s42/1", some "act265/s42"⟩,
  ⟨"act265-r2d44acd394286a97", "act265/s94/d", "ea75d62325085ebe79cfe704ca2f878dad0bde1a62a40b8813eb15c071d3b125", 97, some "act265/s42", some "act265/s42"⟩
]
theorem refs_Act265_s42_0_checked : allLive Act265_s42 refs_Act265_s42_0 = true := by decide

def refs_Act265_s57a_0 : List Ref := [
  ⟨"act265-rfa8f9b9f4a94c904", "act265/s57a/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 48, some "act265/s57a/1", some "act265/s57a"⟩
]
theorem refs_Act265_s57a_0_checked : allLive Act265_s57a refs_Act265_s57a_0 = true := by decide

def refs_Act265_s57b_0 : List Ref := [
  ⟨"act265-r0281c73a7520c721", "act265/s57b/2", "018877edf686a1c2c29941ee200f475587f4bff72c78e464c18c32a56378cb16", 49, some "act265/s57b/1/b", some "act265/s57b"⟩,
  ⟨"act265-r11ec3afdf46d0f91", "act265/s57b/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 49, some "act265/s57b/1", some "act265/s57b"⟩
]
theorem refs_Act265_s57b_0_checked : allLive Act265_s57b refs_Act265_s57b_0 = true := by decide

def refs_Act265_s59_0 : List Ref := [
  ⟨"act265-r121535dbff8c671e", "act265/s59/1/proviso1", "a857d0d43b7c4fae558883470e2bb1d5a2d8fec0d8725757e9259b7f7429a28f", 50, some "act265/s59/1", some "act265/s59"⟩,
  ⟨"act265-r6997e0eac20b64d1", "act265/s59/1a", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 50, some "act265/s59/1", some "act265/s59"⟩,
  ⟨"act265-rf01ccdb544830875", "act265/s59/1b", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 50, some "act265/s59/1", some "act265/s59"⟩,
  ⟨"act265-r1f5c337acf62f574", "act265/s59/1b", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 50, some "act265/s59", some "act265/s59"⟩,
  ⟨"act265-rd2bee8300048a6d8", "act265/s59/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 50, some "act265/s59", some "act265/s59"⟩
]
theorem refs_Act265_s59_0_checked : allLive Act265_s59 refs_Act265_s59_0 = true := by decide

end MyLaw.Refs.Act265
