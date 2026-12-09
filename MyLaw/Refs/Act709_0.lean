import MyLaw.Data.Act709_0
import MyLaw.Data.Act709_1
import MyLaw.Data.Act709_2
import MyLaw.Data.Act709_3

namespace MyLaw.Refs.Act709
open MyLaw.Data
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096

def refs_Act709_act709_0 : List Ref := [
  ⟨"act709-r406378571f6df3bc", "act709/s1/1", "507ad839e08f66546cc0a95472db7160248fd4e45fdc83dfcb2bcddbb2877930", 11, some "act709", some "act709"⟩,
  ⟨"act709-ra1ac2e5b69dfa1ae", "act709/s1/1", "ff0b7d123ea774fb4e6c91afb648695e2c319127b4b36d6fa5a3eb9dc31d8155", 11, some "act709", some "act709"⟩,
  ⟨"act709-r77e337c7c2a29da3", "act709/s1/2", "507ad839e08f66546cc0a95472db7160248fd4e45fdc83dfcb2bcddbb2877930", 11, some "act709", some "act709"⟩,
  ⟨"act709-r7a5f290543e007cb", "act709/s1/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 11, some "act709", some "act709"⟩,
  ⟨"act709-r745facbc9c8b4d66", "act709/s2/1", "507ad839e08f66546cc0a95472db7160248fd4e45fdc83dfcb2bcddbb2877930", 11, some "act709", some "act709"⟩,
  ⟨"act709-r32f4294d28fb9728", "act709/s2/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 12, some "act709", some "act709"⟩,
  ⟨"act709-r7aa7407b0f1245bf", "act709/s2/3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 12, some "act709", some "act709"⟩,
  ⟨"act709-r3f9585bd8bc451e8", "act709/s3/1", "507ad839e08f66546cc0a95472db7160248fd4e45fdc83dfcb2bcddbb2877930", 13, some "act709", some "act709"⟩,
  ⟨"act709-r78f1a041acc25f3b", "act709/s3/2", "507ad839e08f66546cc0a95472db7160248fd4e45fdc83dfcb2bcddbb2877930", 13, some "act709", some "act709"⟩,
  ⟨"act709-r687dcaa9bd104e56", "act709/s4", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 13, some "act709", some "act709"⟩,
  ⟨"act709-r416b9aa0b99f60d7", "act709/s4/def-this-act", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 13, some "act709", some "act709"⟩,
  ⟨"act709-r130573c72d043705", "act709/s4/def-this-act", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 13, some "act709", some "act709"⟩,
  ⟨"act709-r23ad1419f636b4fc", "act709/s4/def-prescribed", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 14, some "act709", some "act709"⟩,
  ⟨"act709-r73fea0b2f5197c5a", "act709/s4/def-appointed-date", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 17, some "act709", some "act709"⟩,
  ⟨"act709-r912a9cb56db5d095", "act709/s12", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 22, some "act709", some "act709"⟩,
  ⟨"act709-r2076acfa076bc45b", "act709/s12a/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 23, some "act709", some "act709"⟩,
  ⟨"act709-rd6c3261b7a28bd3f", "act709/s12a/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 23, some "act709", some "act709"⟩,
  ⟨"act709-rd873ffc6860e9caf", "act709/s12a/4", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 23, some "act709", some "act709"⟩,
  ⟨"act709-r82fdcab9b89a0bcc", "act709/s13/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 24, some "act709", some "act709"⟩,
  ⟨"act709-r7c535c353c4bf364", "act709/s14/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 24, some "act709", some "act709"⟩
]
theorem refs_Act709_act709_0_checked : allLive Act709_act709 refs_Act709_act709_0 = true := by decide

def refs_Act709_act709_1 : List Ref := [
  ⟨"act709-r14b1bd0bf4cc1623", "act709/s17/3/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 26, some "act709", some "act709"⟩,
  ⟨"act709-rde5952ea78604bd0", "act709/s17/3/c", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 26, some "act709", some "act709"⟩,
  ⟨"act709-r43008b56ae15f987", "act709/s18/1/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 26, some "act709", some "act709"⟩,
  ⟨"act709-r2e8a2bb3b3fcef35", "act709/s21/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 28, some "act709", some "act709"⟩,
  ⟨"act709-ra6e9678a6402ae33", "act709/s21/1/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 28, some "act709", some "act709"⟩,
  ⟨"act709-rc357b4c86f8d757a", "act709/s21/3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 28, some "act709", some "act709"⟩,
  ⟨"act709-r9b04b1df4b5b3407", "act709/s21/4", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 28, some "act709", some "act709"⟩,
  ⟨"act709-r78bbe75ca8e05a32", "act709/s23/3/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 30, some "act709", some "act709"⟩,
  ⟨"act709-r7ee1059ac61cf405", "act709/s25/3/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 32, some "act709", some "act709"⟩,
  ⟨"act709-ref7a1c7ed36c4036", "act709/s26/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 32, some "act709", some "act709"⟩,
  ⟨"act709-r88a4a02b239ce76e", "act709/s30/5", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 35, some "act709", some "act709"⟩,
  ⟨"act709-reb03ef0c9ac019c7", "act709/s34/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 38, some "act709", some "act709"⟩,
  ⟨"act709-r4489ba57958d6144", "act709/s45/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 49, some "act709", some "act709"⟩,
  ⟨"act709-r23951a44399900ad", "act709/s45/2/a/iii", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 49, some "act709", some "act709"⟩,
  ⟨"act709-rd1508c31393b7771", "act709/s45/2/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 49, some "act709", some "act709"⟩,
  ⟨"act709-r633b20884a9ae0e1", "act709/s45/2/c", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 49, some "act709", some "act709"⟩,
  ⟨"act709-r025bf648bd7c4d97", "act709/s45/2/d", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 50, some "act709", some "act709"⟩,
  ⟨"act709-rfcc55398da1a8196", "act709/s45/2/e", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 50, some "act709", some "act709"⟩,
  ⟨"act709-rdfe7104fc64b070f", "act709/s45/2/f", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 50, some "act709", some "act709"⟩,
  ⟨"act709-r6c3d749e75e4a15f", "act709/s46/1/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 50, some "act709", some "act709"⟩
]
theorem refs_Act709_act709_1_checked : allLive Act709_act709 refs_Act709_act709_1 = true := by decide

def refs_Act709_act709_2 : List Ref := [
  ⟨"act709-rbdf0c1c5c3957d28", "act709/s46/1/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 50, some "act709", some "act709"⟩,
  ⟨"act709-r7f5638b2c73ed4c7", "act709/s47/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 51, some "act709", some "act709"⟩,
  ⟨"act709-r9659259c052107c9", "act709/s48/c", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 51, some "act709", some "act709"⟩,
  ⟨"act709-r52cede8a17e4f6a1", "act709/s48/g", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 52, some "act709", some "act709"⟩,
  ⟨"act709-r661cd93ec01f7e05", "act709/s48/h", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 52, some "act709", some "act709"⟩,
  ⟨"act709-r22b0f236b4757128", "act709/s48/k", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 52, some "act709", some "act709"⟩,
  ⟨"act709-rc851d0fd62191795", "act709/s48/k", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 52, some "act709", some "act709"⟩,
  ⟨"act709-r77eedf884ce1e637", "act709/s49/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 52, some "act709", some "act709"⟩,
  ⟨"act709-r33dac79e3b9a5488", "act709/s50/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 53, some "act709", some "act709"⟩,
  ⟨"act709-r180ec8afc0be6c6d", "act709/s51", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 54, some "act709", some "act709"⟩,
  ⟨"act709-rd7f05511e49e59a9", "act709/s58/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 56, some "act709", some "act709"⟩,
  ⟨"act709-r99a54ec89d69135b", "act709/s59/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 56, some "act709", some "act709"⟩,
  ⟨"act709-r3ac51c6ee6935b91", "act709/s61/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 57, some "act709", some "act709"⟩,
  ⟨"act709-r892edea040cda954", "act709/s61/3/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 57, some "act709", some "act709"⟩,
  ⟨"act709-r523ec959872aa7c1", "act709/s61/3/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 57, some "act709", some "act709"⟩,
  ⟨"act709-rccbd2177540cd66e", "act709/s62/f", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 58, some "act709", some "act709"⟩,
  ⟨"act709-rc940b70f5b1d4134", "act709/s63", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 58, some "act709", some "act709"⟩,
  ⟨"act709-ree1d3cd7586823d2", "act709/s71/1/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 60, some "act709", some "act709"⟩,
  ⟨"act709-rfab88016a5638711", "act709/s86/5", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 65, some "act709", some "act709"⟩,
  ⟨"act709-rcf34606b47527c66", "act709/s93/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 68, some "act709", some "act709"⟩
]
theorem refs_Act709_act709_2_checked : allLive Act709_act709 refs_Act709_act709_2 = true := by decide

def refs_Act709_act709_3 : List Ref := [
  ⟨"act709-r58a32c4f95d24aac", "act709/s101/1/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 71, some "act709", some "act709"⟩,
  ⟨"act709-r5c309c1ebd10ee9e", "act709/s101/1/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 71, some "act709", some "act709"⟩,
  ⟨"act709-rfd16d8a264092b22", "act709/s102/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 72, some "act709", some "act709"⟩,
  ⟨"act709-rb00c32d677d05f07", "act709/s103/1/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 72, some "act709", some "act709"⟩,
  ⟨"act709-r564f9f12e33abe72", "act709/s104/d", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 73, some "act709", some "act709"⟩,
  ⟨"act709-r0dbf5ec516f60183", "act709/s105/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 73, some "act709", some "act709"⟩,
  ⟨"act709-r45436eb2e84b35b7", "act709/s105/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 73, some "act709", some "act709"⟩,
  ⟨"act709-re6dd0f89d25827a3", "act709/s105/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 73, some "act709", some "act709"⟩,
  ⟨"act709-rf3b7e150e473d2be", "act709/s106/1/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 74, some "act709", some "act709"⟩,
  ⟨"act709-rdb98ac4082bc2faf", "act709/s106/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 74, some "act709", some "act709"⟩,
  ⟨"act709-r7e4194a93cbf2f62", "act709/s107", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 75, some "act709", some "act709"⟩,
  ⟨"act709-r19b13c8cf1806ef2", "act709/s108/1/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 75, some "act709", some "act709"⟩,
  ⟨"act709-r35e71c04bb9126f2", "act709/s108/1/B", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 76, some "act709", some "act709"⟩,
  ⟨"act709-rd6aaee1d0e140625", "act709/s108/7/B", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 77, some "act709", some "act709"⟩,
  ⟨"act709-r02711fb5bbd4bfdf", "act709/s110", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 78, some "act709", some "act709"⟩,
  ⟨"act709-r10e5e8eb52ad1b53", "act709/s111/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 78, some "act709", some "act709"⟩,
  ⟨"act709-r5a554c90a880a905", "act709/s112/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 78, some "act709", some "act709"⟩,
  ⟨"act709-raa87c050c7a00356", "act709/s112/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 78, some "act709", some "act709"⟩,
  ⟨"act709-rd4d09da51231d455", "act709/s112/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 78, some "act709", some "act709"⟩,
  ⟨"act709-r054b78857575732b", "act709/s113/1/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 79, some "act709", some "act709"⟩
]
theorem refs_Act709_act709_3_checked : allLive Act709_act709 refs_Act709_act709_3 = true := by decide

def refs_Act709_act709_4 : List Ref := [
  ⟨"act709-rab14194200147c10", "act709/s113/2/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 79, some "act709", some "act709"⟩,
  ⟨"act709-r3a605ea440e418bb", "act709/s116", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 81, some "act709", some "act709"⟩,
  ⟨"act709-r63cfb35557905ed6", "act709/s116", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 81, some "act709", some "act709"⟩,
  ⟨"act709-ra8eabefcde9a2184", "act709/s117/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 81, some "act709", some "act709"⟩,
  ⟨"act709-r4b0917acaa4f5ac2", "act709/s117/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 82, some "act709", some "act709"⟩,
  ⟨"act709-r65f9e893a8cfbb3e", "act709/s118/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 82, some "act709", some "act709"⟩,
  ⟨"act709-r108197436e3b1235", "act709/s118/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 82, some "act709", some "act709"⟩,
  ⟨"act709-r1e6567eb23308dda", "act709/s118/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 82, some "act709", some "act709"⟩,
  ⟨"act709-re4c950b48bbb305c", "act709/s119", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 83, some "act709", some "act709"⟩,
  ⟨"act709-r1ba7397105e1ae40", "act709/s120/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 83, some "act709", some "act709"⟩,
  ⟨"act709-rabe48871d4a3c711", "act709/s120/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 83, some "act709", some "act709"⟩,
  ⟨"act709-rad7faef751afcac0", "act709/s120/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 83, some "act709", some "act709"⟩,
  ⟨"act709-rc96e323d927e8429", "act709/s120/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 83, some "act709", some "act709"⟩,
  ⟨"act709-r875dc87f14d38c6e", "act709/s120/c", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 83, some "act709", some "act709"⟩,
  ⟨"act709-r6d37e7ed289339d7", "act709/s121", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 84, some "act709", some "act709"⟩,
  ⟨"act709-rfd62cf108885863c", "act709/s121/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 84, some "act709", some "act709"⟩,
  ⟨"act709-r375fec412d0eb665", "act709/s121/c", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 84, some "act709", some "act709"⟩,
  ⟨"act709-r5f673f2ab9fb66d1", "act709/s122/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 84, some "act709", some "act709"⟩,
  ⟨"act709-r3da263cbb1f19bdb", "act709/s123/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 84, some "act709", some "act709"⟩,
  ⟨"act709-r73baf068468fbf72", "act709/s124/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 85, some "act709", some "act709"⟩
]
theorem refs_Act709_act709_4_checked : allLive Act709_act709 refs_Act709_act709_4 = true := by decide

def refs_Act709_act709_5 : List Ref := [
  ⟨"act709-rbc8256dc24adf51e", "act709/s124/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 85, some "act709", some "act709"⟩,
  ⟨"act709-r85206d93ba0809d2", "act709/s124/5/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 86, some "act709", some "act709"⟩,
  ⟨"act709-r2202a44c67a4c345", "act709/s125/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 86, some "act709", some "act709"⟩,
  ⟨"act709-r021ecd9572386a11", "act709/s125/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 86, some "act709", some "act709"⟩,
  ⟨"act709-r3797b67141d7aaf6", "act709/s125/3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 86, some "act709", some "act709"⟩,
  ⟨"act709-rf59e7f0ce0d5e204", "act709/s125/6", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 87, some "act709", some "act709"⟩,
  ⟨"act709-r3fce63d6a6539667", "act709/s126", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 88, some "act709", some "act709"⟩,
  ⟨"act709-r05746fe2ae4dcaee", "act709/s127/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 88, some "act709", some "act709"⟩,
  ⟨"act709-r6f64abb195c1e6c7", "act709/s128/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 88, some "act709", some "act709"⟩,
  ⟨"act709-r85b4ff3172acab89", "act709/s129/2/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 89, some "act709", some "act709"⟩,
  ⟨"act709-r8d3a658a65ecd7b5", "act709/s129/2/b", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 89, some "act709", some "act709"⟩,
  ⟨"act709-r716c0be995f1218c", "act709/s129/3/f", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 90, some "act709", some "act709"⟩,
  ⟨"act709-rbc9313bc894a9a48", "act709/s131/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 92, some "act709", some "act709"⟩,
  ⟨"act709-rf30ef8fe097fc6ac", "act709/s131/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 92, some "act709", some "act709"⟩,
  ⟨"act709-rf3c7d1237bc7eafa", "act709/s132/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 92, some "act709", some "act709"⟩,
  ⟨"act709-rfb9983c8df15b43d", "act709/s133/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 93, some "act709", some "act709"⟩,
  ⟨"act709-r36519bf4179d8b59", "act709/s133/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 94, some "act709", some "act709"⟩,
  ⟨"act709-r1bdbec79ad707f64", "act709/s134", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 94, some "act709", some "act709"⟩,
  ⟨"act709-r91458556a5f370c8", "act709/s135", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 94, some "act709", some "act709"⟩,
  ⟨"act709-rf91932517ef4e1df", "act709/s135", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 94, some "act709", some "act709"⟩
]
theorem refs_Act709_act709_5_checked : allLive Act709_act709 refs_Act709_act709_5 = true := by decide

def refs_Act709_act709_6 : List Ref := [
  ⟨"act709-r143b6efc06c0e2e1", "act709/s136/2", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 95, some "act709", some "act709"⟩,
  ⟨"act709-r6c1ce13e30af1090", "act709/s138", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 95, some "act709", some "act709"⟩,
  ⟨"act709-rc18da1e2ef512099", "act709/s140/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 96, some "act709", some "act709"⟩,
  ⟨"act709-rbb6f62965b412266", "act709/s140/3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 96, some "act709", some "act709"⟩,
  ⟨"act709-r5b06dd7c4dd73b6d", "act709/s141/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 96, some "act709", some "act709"⟩,
  ⟨"act709-rf024d05105dff0c3", "act709/s142", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 97, some "act709", some "act709"⟩,
  ⟨"act709-r9eba138c20cd1271", "act709/s142", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 97, some "act709", some "act709"⟩,
  ⟨"act709-r6dbab9a9adee7be9", "act709/s142", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 97, some "act709", some "act709"⟩,
  ⟨"act709-rbb6c7675bfe75501", "act709/s142", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 97, some "act709", some "act709"⟩,
  ⟨"act709-r031259de64dad30e", "act709/s143/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 97, some "act709", some "act709"⟩,
  ⟨"act709-r336c0bd75050955c", "act709/s143/2/a", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 97, some "act709", some "act709"⟩,
  ⟨"act709-re4c033ada914ab69", "act709/s143/2/e", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 98, some "act709", some "act709"⟩,
  ⟨"act709-r04229541457cd970", "act709/s143/2/f", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 98, some "act709", some "act709"⟩,
  ⟨"act709-ra40cb325a3a35b33", "act709/s143/2/g", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 98, some "act709", some "act709"⟩,
  ⟨"act709-r4567d08d7a62d361", "act709/s143/3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 98, some "act709", some "act709"⟩,
  ⟨"act709-r391d0dd2d3350f7c", "act709/s144/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 98, some "act709", some "act709"⟩,
  ⟨"act709-rd28431920a91f6de", "act709/s144/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 98, some "act709", some "act709"⟩,
  ⟨"act709-rd65cb1daaca8b8b9", "act709/s144/3", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 98, some "act709", some "act709"⟩,
  ⟨"act709-r92a1929ffa2f9e05", "act709/s145", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 99, some "act709", some "act709"⟩,
  ⟨"act709-ra8ebf3358f68cbc0", "act709/s145", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 99, some "act709", some "act709"⟩
]
theorem refs_Act709_act709_6_checked : allLive Act709_act709 refs_Act709_act709_6 = true := by decide

def refs_Act709_act709_7 : List Ref := [
  ⟨"act709-rf0e269c688bb2916", "act709/s145", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 99, some "act709", some "act709"⟩,
  ⟨"act709-rb258c5682f49a567", "act709/s146/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 99, some "act709", some "act709"⟩,
  ⟨"act709-r34c22617c3c2ad47", "act709/s146/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 99, some "act709", some "act709"⟩,
  ⟨"act709-r3dc75d0708315d69", "act709/s146/1", "b3ab3d8df72f9335840dab62235de506fb2306d04727956e34fae6ba9601c1e7", 99, some "act709", some "act709"⟩
]
theorem refs_Act709_act709_7_checked : allLive Act709_act709 refs_Act709_act709_7 = true := by decide

def refs_Act709_s2_0 : List Ref := [
  ⟨"act709-r6b0b698f2eb24eb5", "act709/s2/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 12, some "act709/s2/1", some "act709/s2"⟩,
  ⟨"act709-r90fbc4a6ec065923", "act709/s2/3", "32fda88d32cfdec5afa6df5e17153c37361b79f86b25981ff8d7cbe16ee38cae", 12, some "act709/s2/2/b", some "act709/s2"⟩,
  ⟨"act709-r186323b72a8a5ffb", "act709/s2/4", "323b7d71beb777102e09b58c941852c6d0519f1baf8463925aeeecf74e01d6de", 12, some "act709/s2/2", some "act709/s2"⟩,
  ⟨"act709-rb924c392a082308c", "act709/s2/4", "323b7d71beb777102e09b58c941852c6d0519f1baf8463925aeeecf74e01d6de", 12, some "act709/s2/3", some "act709/s2"⟩,
  ⟨"act709-ree8436ef427b81e1", "act709/s2/4/d", "d3764a18d44678f7711f25aec307b2a509f41abb5ef1bafa579b04a2aa440296", 12, some "act709/s2/4/a", some "act709/s2"⟩,
  ⟨"act709-rf8f94eb72e966aeb", "act709/s2/4/d", "d3764a18d44678f7711f25aec307b2a509f41abb5ef1bafa579b04a2aa440296", 12, some "act709/s2/4/b", some "act709/s2"⟩,
  ⟨"act709-ra28fb54dd71ae818", "act709/s2/4/d", "d3764a18d44678f7711f25aec307b2a509f41abb5ef1bafa579b04a2aa440296", 12, some "act709/s2/4/c", some "act709/s2"⟩
]
theorem refs_Act709_s2_0_checked : allLive Act709_s2 refs_Act709_s2_0 = true := by decide

def refs_Act709_s70_0 : List Ref := [
  ⟨"act709-ra0e2124e44c9987c", "act709/s4/def-advisory-committee", "4252d6aff5bd27ab181f44134572044965c308a85cfff9214453ba53f9dad8f6", 14, some "act709/s70", some "act709/s70"⟩
]
theorem refs_Act709_s70_0_checked : allLive Act709_s70 refs_Act709_s70_0 = true := by decide

def refs_Act709_s61_0 : List Ref := [
  ⟨"act709-rd9d4a8d80ae8197d", "act709/s4/def-fund", "6de61a94e99efc2b725edefb5542fa1f7090c91eb683385040b39d88e54cc0e3", 14, some "act709/s61", some "act709/s61"⟩
]
theorem refs_Act709_s61_0_checked : allLive Act709_s61 refs_Act709_s61_0 = true := by decide

def refs_Act709_s110_0 : List Ref := [
  ⟨"act709-r94d1a5754b884a8e", "act709/s4/def-authorized-officer", "f3e4d1161c4c1da6469a5f3f252052698515611303d7681f4f0cf37728872a5e", 15, some "act709/s110", some "act709/s110"⟩
]
theorem refs_Act709_s110_0_checked : allLive Act709_s110 refs_Act709_s110_0 = true := by decide

def refs_Act709_s16_0 : List Ref := [
  ⟨"act709-r5aa46c14f83a33a2", "act709/s4/def-registration", "892a1cde2f60e439afa2137b9157f551ff716802193f79cc64a2e1d350259f7a", 15, some "act709/s16", some "act709/s16"⟩,
  ⟨"act709-rf89333afd05bf31a", "act709/s16/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 25, some "act709/s16/1", some "act709/s16"⟩,
  ⟨"act709-r249a7da457dcff37", "act709/s16/4", "1105405c6885a66ab716d9aa1e44296d611e116f2d881bc120415b264ce4f08b", 25, some "act709/s16/1/a", some "act709/s16"⟩
]
theorem refs_Act709_s16_0_checked : allLive Act709_s16 refs_Act709_s16_0 = true := by decide

def refs_Act709_s47_0 : List Ref := [
  ⟨"act709-r79fdfe98cba9da1f", "act709/s4/def-commissioner", "7a95c929a085325f64965785435f9dacafd920414face7879b6d4bb9b2c59cde", 16, some "act709/s47", some "act709/s47"⟩,
  ⟨"act709-ra6e9f26216953025", "act709/s47/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 51, some "act709/s47/1", some "act709/s47"⟩
]
theorem refs_Act709_s47_0_checked : allLive Act709_s47 refs_Act709_s47_0 = true := by decide

def refs_Act709_s23_0 : List Ref := [
  ⟨"act709-r4bcb389f7cf7cf41", "act709/s4/def-code-of-practice", "e153483443256c8ed6b03747ddd5670e262f1daaa89594d4819b9a17ee8b0b61", 17, some "act709/s23", some "act709/s23"⟩,
  ⟨"act709-r63ecd8c5033728a7", "act709/s23/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 29, some "act709/s23/1", some "act709/s23"⟩,
  ⟨"act709-r7da4d227cc368b71", "act709/s23/2/d", "1ab721198b73d83bc84b77418e28e64ef9f75a07b9d133df9edffba4fa38ee54", 29, some "act709/s23/2/a", some "act709/s23"⟩,
  ⟨"act709-r904aca038b65f0de", "act709/s23/2/d", "1ab721198b73d83bc84b77418e28e64ef9f75a07b9d133df9edffba4fa38ee54", 29, some "act709/s23/2/b", some "act709/s23"⟩,
  ⟨"act709-r09beb019e4d10dc6", "act709/s23/2/d", "1ab721198b73d83bc84b77418e28e64ef9f75a07b9d133df9edffba4fa38ee54", 29, some "act709/s23/2/c", some "act709/s23"⟩,
  ⟨"act709-rc4cd143a90624488", "act709/s23/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 30, some "act709/s23/1", some "act709/s23"⟩,
  ⟨"act709-reb986d8bb3c5530a", "act709/s23/3/b", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 30, some "act709/s23/2", some "act709/s23"⟩,
  ⟨"act709-r1fb854d756e71309", "act709/s23/4", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 30, some "act709/s23/1", some "act709/s23"⟩,
  ⟨"act709-r7a5c810cd4a629f3", "act709/s23/8", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 30, some "act709/s23/3", some "act709/s23"⟩,
  ⟨"act709-r784c3b901cd09936", "act709/s24/1/a", "fea7667d8132f38e84cfee9e34b8f688fa08773a7787a29dc3f322bd95da1c25", 30, some "act709/s23/1/a", some "act709/s23"⟩,
  ⟨"act709-r184f3b646ed956fb", "act709/s25/3", "7efad77cb5476720f6c4f08389c1959702028909cdc93b069facd4af753846e9", 32, some "act709/s23", some "act709/s23"⟩,
  ⟨"act709-r29fcd1681c454077", "act709/s28/2/a", "7efad77cb5476720f6c4f08389c1959702028909cdc93b069facd4af753846e9", 34, some "act709/s23", some "act709/s23"⟩,
  ⟨"act709-rd1b9bc2716e79b55", "act709/s93/1/b", "d143691440b217a08ca24e3d0d9274c628f96a7f59e2293fbad8313536f35902", 68, some "act709/s23/5", some "act709/s23"⟩
]
theorem refs_Act709_s23_0_checked : allLive Act709_s23 refs_Act709_s23_0 = true := by decide

def refs_Act709_s24_0 : List Ref := [
  ⟨"act709-r9d8f5ba398166ee6", "act709/s4/def-code-of-practice", "78c7b2d07c36df062576f6a18d78f213270443baeaaab679583fa91151079229", 17, some "act709/s24", some "act709/s24"⟩,
  ⟨"act709-r6c8fde7205787d8b", "act709/s24/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 31, some "act709/s24/1", some "act709/s24"⟩,
  ⟨"act709-rabc747073ec4f1ab", "act709/s24/2/e", "1ab721198b73d83bc84b77418e28e64ef9f75a07b9d133df9edffba4fa38ee54", 31, some "act709/s24/2/a", some "act709/s24"⟩,
  ⟨"act709-r920527e64e905a63", "act709/s24/2/e", "1ab721198b73d83bc84b77418e28e64ef9f75a07b9d133df9edffba4fa38ee54", 31, some "act709/s24/2/b", some "act709/s24"⟩,
  ⟨"act709-rbff05f7bca728884", "act709/s24/2/e", "1ab721198b73d83bc84b77418e28e64ef9f75a07b9d133df9edffba4fa38ee54", 31, some "act709/s24/2/c", some "act709/s24"⟩,
  ⟨"act709-r64561eeebc0f5235", "act709/s24/4", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 31, some "act709/s24/1", some "act709/s24"⟩,
  ⟨"act709-r8faf993af1e8a027", "act709/s24/5", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 31, some "act709/s24/1", some "act709/s24"⟩,
  ⟨"act709-rc7b958bb9c6586e6", "act709/s24/6", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 31, some "act709/s24/1", some "act709/s24"⟩,
  ⟨"act709-rb92e3fa73b7a343e", "act709/s25/3", "7efad77cb5476720f6c4f08389c1959702028909cdc93b069facd4af753846e9", 32, some "act709/s24", some "act709/s24"⟩,
  ⟨"act709-rba19234b846d2e9e", "act709/s28/2/a", "7efad77cb5476720f6c4f08389c1959702028909cdc93b069facd4af753846e9", 34, some "act709/s24", some "act709/s24"⟩
]
theorem refs_Act709_s24_0_checked : allLive Act709_s24 refs_Act709_s24_0 = true := by decide

def refs_Act709_s6_0 : List Ref := [
  ⟨"act709-r04081607dd3d8a8e", "act709/s5/1/g", "a2b462ff38f9fbd7e04b03030c9bc0bd82a7c3f45d6a2c8a6b1ada8f86b3c0fd", 18, some "act709/s6", some "act709/s6"⟩,
  ⟨"act709-r0fbbecf1655acb90", "act709/s6/2", "ee68985a569b54cfe41e4f03478b664fbd689a6ce67fd847179559299fca4a87", 18, some "act709/s6/1/a", some "act709/s6"⟩
]
theorem refs_Act709_s6_0_checked : allLive Act709_s6 refs_Act709_s6_0 = true := by decide

def refs_Act709_s7_0 : List Ref := [
  ⟨"act709-rab8301973bb02abc", "act709/s5/1/g", "a2b462ff38f9fbd7e04b03030c9bc0bd82a7c3f45d6a2c8a6b1ada8f86b3c0fd", 18, some "act709/s7", some "act709/s7"⟩,
  ⟨"act709-rd4dfba8272230dc5", "act709/s7/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 20, some "act709/s7/1", some "act709/s7"⟩,
  ⟨"act709-r4ba1accb604ac1ea", "act709/s7/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 20, some "act709/s7/1", some "act709/s7"⟩,
  ⟨"act709-rc38bb560921e6f6e", "act709/s8/b", "aeb4b96bf4eab08706853ac3bb4304e493d05516e927fb8152f2ed6fabae7da3", 21, some "act709/s7/1/e", some "act709/s7"⟩,
  ⟨"act709-r15921863503479c3", "act709/s41/1/a", "28f5bb7d4b325f950aff65a2815359bf6aa334ddc0a376911f880c702b49db95", 45, some "act709/s7", some "act709/s7"⟩
]
theorem refs_Act709_s7_0_checked : allLive Act709_s7 refs_Act709_s7_0 = true := by decide

def refs_Act709_s8_0 : List Ref := [
  ⟨"act709-r7662359e6e55d53e", "act709/s5/1/g", "a2b462ff38f9fbd7e04b03030c9bc0bd82a7c3f45d6a2c8a6b1ada8f86b3c0fd", 18, some "act709/s8", some "act709/s8"⟩,
  ⟨"act709-r3d3b10c02dbe7534", "act709/s8/a/ii", "c177fb698b8334774722201e649ae61cde1ed99df70cc85db4ce352d70479ddf", 21, some "act709/s8/a/i", some "act709/s8"⟩,
  ⟨"act709-r5c2c34984d0df657", "act709/s39", "dbd4926edb8d6b11a4d1dc7b4fac29d322802053997a2301f605d72e6d15ba31", 42, some "act709/s8", some "act709/s8"⟩
]
theorem refs_Act709_s8_0_checked : allLive Act709_s8 refs_Act709_s8_0 = true := by decide

def refs_Act709_s9_0 : List Ref := [
  ⟨"act709-ra105860366f199d4", "act709/s5/1/g", "a2b462ff38f9fbd7e04b03030c9bc0bd82a7c3f45d6a2c8a6b1ada8f86b3c0fd", 18, some "act709/s9", some "act709/s9"⟩,
  ⟨"act709-r86046200a05b8dc5", "act709/s5/1a", "063f116122d5538f1f3b72b9e4caad53c5fd543a6265ae9b85247765b8e4a97f", 18, some "act709/s9", some "act709/s9"⟩
]
theorem refs_Act709_s9_0_checked : allLive Act709_s9 refs_Act709_s9_0 = true := by decide

def refs_Act709_s10_0 : List Ref := [
  ⟨"act709-r32c425cee011c9e4", "act709/s5/1/g", "a2b462ff38f9fbd7e04b03030c9bc0bd82a7c3f45d6a2c8a6b1ada8f86b3c0fd", 18, some "act709/s10", some "act709/s10"⟩
]
theorem refs_Act709_s10_0_checked : allLive Act709_s10 refs_Act709_s10_0 = true := by decide

def refs_Act709_s11_0 : List Ref := [
  ⟨"act709-ree0aef5d889af199", "act709/s5/1/g", "a2b462ff38f9fbd7e04b03030c9bc0bd82a7c3f45d6a2c8a6b1ada8f86b3c0fd", 18, some "act709/s11", some "act709/s11"⟩
]
theorem refs_Act709_s11_0_checked : allLive Act709_s11 refs_Act709_s11_0 = true := by decide

def refs_Act709_s12_0 : List Ref := [
  ⟨"act709-r8d8bf424a01c201f", "act709/s5/1/g", "a2b462ff38f9fbd7e04b03030c9bc0bd82a7c3f45d6a2c8a6b1ada8f86b3c0fd", 18, some "act709/s12", some "act709/s12"⟩
]
theorem refs_Act709_s12_0_checked : allLive Act709_s12 refs_Act709_s12_0 = true := by decide

def refs_Act709_s45_0 : List Ref := [
  ⟨"act709-rdd89e86e8ae7e427", "act709/s5/2", "01e7c277a287953b6ec740b8febdb0d90b7ce967a560872bfe9ceece59211bd3", 18, some "act709/s45", some "act709/s45"⟩
]
theorem refs_Act709_s45_0_checked : allLive Act709_s45 refs_Act709_s45_0 = true := by decide

def refs_Act709_s46_0 : List Ref := [
  ⟨"act709-rd23436742694f967", "act709/s5/2", "01e7c277a287953b6ec740b8febdb0d90b7ce967a560872bfe9ceece59211bd3", 18, some "act709/s46", some "act709/s46"⟩,
  ⟨"act709-rbcccbdd75f7d6b2b", "act709/s45/2", "836b40688b81289e5dcb5f0196399a72daa5fee9ce6a4740e80bed6ac3c44f0f", 49, some "act709/s46", some "act709/s46"⟩,
  ⟨"act709-re4f23d9b8a811775", "act709/s46/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 51, some "act709/s46/1", some "act709/s46"⟩,
  ⟨"act709-rc1a625a32e63042f", "act709/s46/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 51, some "act709/s46/1", some "act709/s46"⟩
]
theorem refs_Act709_s46_0_checked : allLive Act709_s46 refs_Act709_s46_0 = true := by decide

def refs_Act709_s5_0 : List Ref := [
  ⟨"act709-r2bf00fcb75d345f4", "act709/s5/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 18, some "act709/s5/1", some "act709/s5"⟩,
  ⟨"act709-rca28e1276ad7fdb0", "act709/s5/2", "426977185c9bf95a6cc7535a1ad4c661b9de9d85e58f01ff6263b5d5529d9b11", 18, some "act709/s5/1a", some "act709/s5"⟩,
  ⟨"act709-rd48bbf251dccf0da", "act709/s40/1", "c78910f62af57da8aa153eb6799061f6a7eba78c4de4d9870e26a4b8739111e3", 43, some "act709/s5", some "act709/s5"⟩
]
theorem refs_Act709_s5_0_checked : allLive Act709_s5 refs_Act709_s5_0 = true := by decide

def refs_Act709_s40_0 : List Ref := [
  ⟨"act709-r46211620d7a2d906", "act709/s6/1/b", "c6406b3613277b4a979ad40dd9379c9756bc6f13bd9d0c8620121c78cacd4d6d", 18, some "act709/s40", some "act709/s40"⟩,
  ⟨"act709-r37ba019c3232f5e8", "act709/s40/1", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 43, some "act709/s40/2", some "act709/s40"⟩,
  ⟨"act709-re306b9b83fb1558f", "act709/s40/2", "5de96cbbdc9ad3a3cd464b4c1f60d836e796cce196cf614d5311b5fa2622077b", 44, some "act709/s40/1/b/i", some "act709/s40"⟩,
  ⟨"act709-r81c7d070f4e9d8f6", "act709/s40/2", "5de96cbbdc9ad3a3cd464b4c1f60d836e796cce196cf614d5311b5fa2622077b", 44, some "act709/s40/1/b/viii", some "act709/s40"⟩,
  ⟨"act709-re6ac14e18a69f4d9", "act709/s40/2", "5de96cbbdc9ad3a3cd464b4c1f60d836e796cce196cf614d5311b5fa2622077b", 44, some "act709/s40/1/b/ix", some "act709/s40"⟩,
  ⟨"act709-r8a2f848d187e1744", "act709/s40/2", "5de96cbbdc9ad3a3cd464b4c1f60d836e796cce196cf614d5311b5fa2622077b", 44, some "act709/s40/1/b/i", some "act709/s40"⟩,
  ⟨"act709-r424ed6cfa65a662e", "act709/s40/2", "5de96cbbdc9ad3a3cd464b4c1f60d836e796cce196cf614d5311b5fa2622077b", 44, some "act709/s40/1/b/viii", some "act709/s40"⟩,
  ⟨"act709-ra39b7a8d2a5e5ac4", "act709/s40/2", "5de96cbbdc9ad3a3cd464b4c1f60d836e796cce196cf614d5311b5fa2622077b", 44, some "act709/s40/1/b/ix", some "act709/s40"⟩,
  ⟨"act709-r2d940af093930a2b", "act709/s40/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 44, some "act709/s40/1", some "act709/s40"⟩,
  ⟨"act709-r1fa4f18687a4327a", "act709/s40/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 45, some "act709/s40", some "act709/s40"⟩
]
theorem refs_Act709_s40_0_checked : allLive Act709_s40 refs_Act709_s40_0 = true := by decide

def refs_Act709_s39_0 : List Ref := [
  ⟨"act709-r3ea94c39c09a44e0", "act709/s8", "6624853ac77e10f5188a32c559dade5cd5338bc7a462a66d8791c498611dc957", 21, some "act709/s39", some "act709/s39"⟩
]
theorem refs_Act709_s39_0_checked : allLive Act709_s39 refs_Act709_s39_0 = true := by decide

def refs_Act709_s12a_0 : List Ref := [
  ⟨"act709-r96d85ef1ab52459f", "act709/s12a/4", "ba8507b8ffa8415b36cdc05cf7c0b2c7cce9cfbfbc24da6ff74e913ed3296fb7", 23, some "act709/s12a/1", some "act709/s12a"⟩,
  ⟨"act709-r9197a826af416598", "act709/s12a/4", "ba8507b8ffa8415b36cdc05cf7c0b2c7cce9cfbfbc24da6ff74e913ed3296fb7", 23, some "act709/s12a/2", some "act709/s12a"⟩
]
theorem refs_Act709_s12a_0_checked : allLive Act709_s12a refs_Act709_s12a_0 = true := by decide

def refs_Act709_s12b_0 : List Ref := [
  ⟨"act709-rf0b8fd1ee4898afc", "act709/s12b/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 23, some "act709/s12b/1", some "act709/s12b"⟩,
  ⟨"act709-r22b4e6040561fb98", "act709/s12b/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 23, some "act709/s12b/1", some "act709/s12b"⟩
]
theorem refs_Act709_s12b_0_checked : allLive Act709_s12b refs_Act709_s12b_0 = true := by decide

def refs_Act709_partii_0 : List Ref := [
  ⟨"act709-r5b75028481b6ee81", "act709/s13/1", "008bdde83df5b5ca60eda74605f138c5460f3b9adc7487e79f96d9bbfc173989", 24, some "act709/partii/division2", some "act709/partii"⟩,
  ⟨"act709-rfe478895f70d81d1", "act709/s13/2", "ee60f740f624497c33b2e963ca41ba5e049dde8672e71e34215accbafec525b1", 24, some "act709/partii/division2", some "act709/partii"⟩,
  ⟨"act709-r2c61c0d0230431a9", "act709/s20/2", "ee60f740f624497c33b2e963ca41ba5e049dde8672e71e34215accbafec525b1", 28, some "act709/partii/division2", some "act709/partii"⟩,
  ⟨"act709-rba3be9149a51054d", "act709/s22/2", "ee60f740f624497c33b2e963ca41ba5e049dde8672e71e34215accbafec525b1", 29, some "act709/partii/division3", some "act709/partii"⟩,
  ⟨"act709-r204834b3ca50b53d", "act709/s27/2", "ee60f740f624497c33b2e963ca41ba5e049dde8672e71e34215accbafec525b1", 33, some "act709/partii/division3", some "act709/partii"⟩,
  ⟨"act709-r8e5a653736d4faed", "act709/s38/3", "df3a53128f130b56a7a0cfae1c2e47a98c7521a9571da698bc3a6bac7d7174fb", 42, some "act709/partii", some "act709/partii"⟩,
  ⟨"act709-re3051a14b4a6b9cb", "act709/s93/1/a", "74dbcbb8af889df8149bc55f17766321996bc2a9ab808f38b44360a5e6d76f5b", 68, some "act709/partii/division2", some "act709/partii"⟩,
  ⟨"act709-r181cb9310e1d5c5c", "act709/s93/1/c", "8d9505b100214d38d9a500f6f7406bf32c96349e10611ceb006a34a1272fff42", 68, some "act709/partii/division4", some "act709/partii"⟩,
  ⟨"act709-r34e5fc862049e861", "act709/s146/2", "74dbcbb8af889df8149bc55f17766321996bc2a9ab808f38b44360a5e6d76f5b", 99, some "act709/partii/division2", some "act709/partii"⟩
]
theorem refs_Act709_partii_0_checked : allLive Act709_partii refs_Act709_partii_0 = true := by decide

def refs_Act709_s14_0 : List Ref := [
  ⟨"act709-r4c3620d476402661", "act709/s13/1", "a03855c3780a164e03721eb0637d2df08c0902222b890c5474d5c02e37848944", 24, some "act709/s14/1", some "act709/s14"⟩,
  ⟨"act709-r5d168fb3deae7f39", "act709/s13/2", "a03855c3780a164e03721eb0637d2df08c0902222b890c5474d5c02e37848944", 24, some "act709/s14/1", some "act709/s14"⟩,
  ⟨"act709-r1400db013bd161ec", "act709/s14/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 24, some "act709/s14/1", some "act709/s14"⟩,
  ⟨"act709-r33f82de77d9d201b", "act709/s15/1", "a03855c3780a164e03721eb0637d2df08c0902222b890c5474d5c02e37848944", 24, some "act709/s14/1", some "act709/s14"⟩,
  ⟨"act709-re0325e48b1bc1c6d", "act709/s16/4", "a03855c3780a164e03721eb0637d2df08c0902222b890c5474d5c02e37848944", 25, some "act709/s14/1", some "act709/s14"⟩
]
theorem refs_Act709_s14_0_checked : allLive Act709_s14 refs_Act709_s14_0 = true := by decide

def refs_Act709_s15_0 : List Ref := [
  ⟨"act709-r1d5bfa1d9f31d522", "act709/s15/4", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 25, some "act709/s15/3", some "act709/s15"⟩,
  ⟨"act709-r41113972990fbc54", "act709/s16/1", "e918412e35c55d03d358fe456f0c4089d6696e78fe51baf7837438cbc11aa4ec", 25, some "act709/s15/1", some "act709/s15"⟩
]
theorem refs_Act709_s15_0_checked : allLive Act709_s15 refs_Act709_s15_0 = true := by decide

def refs_Act709_s18_0 : List Ref := [
  ⟨"act709-rfc91685a0ad7ba8e", "act709/s18/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 27, some "act709/s18/1", some "act709/s18"⟩,
  ⟨"act709-r8468ed927a0aab33", "act709/s18/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 27, some "act709/s18", some "act709/s18"⟩,
  ⟨"act709-r93f40079a8673de5", "act709/s19/1", "bfe92c5e96adcd593644c1c8b9809e07fafdda5a2e97f5052dcd997c5f6c858e", 27, some "act709/s18", some "act709/s18"⟩
]
theorem refs_Act709_s18_0_checked : allLive Act709_s18 refs_Act709_s18_0 = true := by decide

def refs_Act709_s19_0 : List Ref := [
  ⟨"act709-rd020209f6280ed30", "act709/s19/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 27, some "act709/s19/1", some "act709/s19"⟩
]
theorem refs_Act709_s19_0_checked : allLive Act709_s19 refs_Act709_s19_0 = true := by decide

def refs_Act709_s128_0 : List Ref := [
  ⟨"act709-r5face786c0219e95", "act709/s20/1", "aa843a62cc61a382250bc8616388b3b438c8e179b7f21420206141cbbae97d84", 27, some "act709/s128", some "act709/s128"⟩,
  ⟨"act709-r287f692f9016d595", "act709/s22/1", "aa843a62cc61a382250bc8616388b3b438c8e179b7f21420206141cbbae97d84", 29, some "act709/s128", some "act709/s128"⟩,
  ⟨"act709-r1d06cd54838e2207", "act709/s28/1", "aa843a62cc61a382250bc8616388b3b438c8e179b7f21420206141cbbae97d84", 33, some "act709/s128", some "act709/s128"⟩
]
theorem refs_Act709_s128_0_checked : allLive Act709_s128 refs_Act709_s128_0 = true := by decide

def refs_Act709_s21_0 : List Ref := [
  ⟨"act709-r5ea90f2f2a967a25", "act709/s21/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 28, some "act709/s21/1", some "act709/s21"⟩,
  ⟨"act709-r7246d22d99850c6e", "act709/s21/5", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 29, some "act709/s21", some "act709/s21"⟩
]
theorem refs_Act709_s21_0_checked : allLive Act709_s21 refs_Act709_s21_0 = true := by decide

def refs_Act709_s25_0 : List Ref := [
  ⟨"act709-r598ff303935f60a5", "act709/s25/5", "609bf75c1f65cd9b27a9e2b45dd2e68658190ece21673cfd4e6cd787a0752201", 32, some "act709/s25/4", some "act709/s25"⟩,
  ⟨"act709-r85c810c17fa5575c", "act709/s25/6", "84950422bd4614cc865f0da3749ea3670eb322a793184d24131e89e9d287a7e9", 32, some "act709/s25/5", some "act709/s25"⟩,
  ⟨"act709-r0636686985fc0736", "act709/s25/7", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 32, some "act709/s25", some "act709/s25"⟩,
  ⟨"act709-r93749e2cb5ced1d5", "act709/s28/2/b", "1b1607c018251117e66ef48ad6b62790e5ec00f322ceb5d80dd9fd235c0da7b9", 34, some "act709/s25", some "act709/s25"⟩
]
theorem refs_Act709_s25_0_checked : allLive Act709_s25 refs_Act709_s25_0 = true := by decide

def refs_Act709_s26_0 : List Ref := [
  ⟨"act709-r9648c15a79ebfb61", "act709/s26/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 33, some "act709/s26/1", some "act709/s26"⟩,
  ⟨"act709-rf2f58bba96576598", "act709/s26/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 33, some "act709/s26/1", some "act709/s26"⟩,
  ⟨"act709-rd86b5624d81afee6", "act709/s26/4", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 33, some "act709/s26", some "act709/s26"⟩,
  ⟨"act709-rde560fdf12a413fc", "act709/s28/2/a", "0bbd0752a8b03104152794c5f1de2e8d3ea8ad4a65eea77b3ef966b89e920a2f", 34, some "act709/s26", some "act709/s26"⟩
]
theorem refs_Act709_s26_0_checked : allLive Act709_s26 refs_Act709_s26_0 = true := by decide

def refs_Act709_s27_0 : List Ref := [
  ⟨"act709-rc355cfc227e80dcf", "act709/s27/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 33, some "act709/s27/1", some "act709/s27"⟩,
  ⟨"act709-r1fb467d22d042e71", "act709/s124/4", "ef66a0d0c0c9c35b91fdd5ab0ed81116099cb54e362123ee9afc92cd9b6450dd", 86, some "act709/s27", some "act709/s27"⟩
]
theorem refs_Act709_s27_0_checked : allLive Act709_s27 refs_Act709_s27_0 = true := by decide

def refs_Act709_s30_0 : List Ref := [
  ⟨"act709-r4d54e18db3e43823", "act709/s30/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 34, some "act709/s30/2", some "act709/s30"⟩,
  ⟨"act709-ra9e2bacc22ae6601", "act709/s30/3", "980e9b494205c6ed3cf21d1fb56b79696f88d6c8bd4482c52bd40ab3f4944f22", 34, some "act709/s30/2/a", some "act709/s30"⟩,
  ⟨"act709-rbc65ef1239cd24e6", "act709/s30/3", "32fda88d32cfdec5afa6df5e17153c37361b79f86b25981ff8d7cbe16ee38cae", 34, some "act709/s30/2/b", some "act709/s30"⟩,
  ⟨"act709-rf810b97f5c394f54", "act709/s30/5", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 35, some "act709/s30/2", some "act709/s30"⟩,
  ⟨"act709-raab3721e71df00bc", "act709/s31/1", "404a55fe362c2779b54e49034807d80ab1b776e803bf1909b348e2d30dc72502", 35, some "act709/s30", some "act709/s30"⟩,
  ⟨"act709-r98310b5d7b5c9343", "act709/s32/1", "404a55fe362c2779b54e49034807d80ab1b776e803bf1909b348e2d30dc72502", 35, some "act709/s30", some "act709/s30"⟩,
  ⟨"act709-ref6a5b6bc932fbdd", "act709/s32/3", "a77a0a4e0f0463a34104b3d183571297ead2bda9796f557705e420699d7b9cce", 37, some "act709/s30/2", some "act709/s30"⟩,
  ⟨"act709-r9dbc5bf2fb0b705e", "act709/s33", "404a55fe362c2779b54e49034807d80ab1b776e803bf1909b348e2d30dc72502", 37, some "act709/s30", some "act709/s30"⟩,
  ⟨"act709-r23dd128ed07805a2", "act709/s34/1/a", "404a55fe362c2779b54e49034807d80ab1b776e803bf1909b348e2d30dc72502", 37, some "act709/s30", some "act709/s30"⟩
]
theorem refs_Act709_s30_0_checked : allLive Act709_s30 refs_Act709_s30_0 = true := by decide

def refs_Act709_s31_0 : List Ref := [
  ⟨"act709-ra9c3ffcfdb15d08b", "act709/s31/1", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 35, some "act709/s31/2", some "act709/s31"⟩,
  ⟨"act709-ra5ded76701cfb212", "act709/s31/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 35, some "act709/s31/1", some "act709/s31"⟩,
  ⟨"act709-r7bc90217d06738a0", "act709/s31/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 35, some "act709/s31/2", some "act709/s31"⟩,
  ⟨"act709-r667343cc203097cf", "act709/s31/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 35, some "act709/s31/1", some "act709/s31"⟩
]
theorem refs_Act709_s31_0_checked : allLive Act709_s31 refs_Act709_s31_0 = true := by decide

def refs_Act709_s32_0 : List Ref := [
  ⟨"act709-r13f86d839765bcdb", "act709/s31/1", "390bc7b5f0ac08e0f53abee6e1956747d63931e682ba939b17f2bb14f44ed43f", 35, some "act709/s32", some "act709/s32"⟩,
  ⟨"act709-r5eb3fa0c0f032f12", "act709/s32/1/e", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 36, some "act709/s32/3", some "act709/s32"⟩,
  ⟨"act709-rc711e80b41464e0b", "act709/s32/2", "8b1184ebe710219bf420c5c5ac2cf61fbc03c0c9528edd6715e53c8f6f333aad", 37, some "act709/s32/1/d/ii", some "act709/s32"⟩,
  ⟨"act709-r1ec1b36ca110a085", "act709/s32/3", "d880a98757cfd50a300a3c2a52e1999750df0047ed38f82110a14d25ed1f0ca1", 37, some "act709/s32/1/e", some "act709/s32"⟩,
  ⟨"act709-r193a1f2a366e42d3", "act709/s33", "390bc7b5f0ac08e0f53abee6e1956747d63931e682ba939b17f2bb14f44ed43f", 37, some "act709/s32", some "act709/s32"⟩,
  ⟨"act709-r64119292626629bb", "act709/s33/b", "23b83e6ed9e7cb77d4a79fc8fa5769356b6edd8838068bda5dae768acfab427b", 37, some "act709/s32/1/e", some "act709/s32"⟩
]
theorem refs_Act709_s32_0_checked : allLive Act709_s32 refs_Act709_s32_0 = true := by decide

def refs_Act709_s34_0 : List Ref := [
  ⟨"act709-rf7eeaf1d6edd745c", "act709/s34/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 38, some "act709/s34/1", some "act709/s34"⟩,
  ⟨"act709-ra654533b049bc3e0", "act709/s35/5", "9b185391aac7f00806eddeaa78193620cc0b6bb65f1cddbaafa8e4211248c49c", 39, some "act709/s34/1", some "act709/s34"⟩,
  ⟨"act709-r05d0795bc2544af6", "act709/s35/5/b", "fbd42b0e1b3a1147e953ccff1e76c4d0c96fd8eb18da2dd1740a6bd4fa3a7f05", 39, some "act709/s34", some "act709/s34"⟩,
  ⟨"act709-r293b21dc81684f2a", "act709/s36/1", "939f57bc7e7ecc128051fd42a0979ec7909b3392e7f3c7f30b2223110f2ca2d9", 40, some "act709/s34", some "act709/s34"⟩,
  ⟨"act709-rb4b1f1c125e2e05d", "act709/s37/1", "939f57bc7e7ecc128051fd42a0979ec7909b3392e7f3c7f30b2223110f2ca2d9", 41, some "act709/s34", some "act709/s34"⟩
]
theorem refs_Act709_s34_0_checked : allLive Act709_s34 refs_Act709_s34_0 = true := by decide

def refs_Act709_s35_0 : List Ref := [
  ⟨"act709-r4cf176923cdc0d79", "act709/s35/1", "338356c8ebc4135e1007da1cf6c6e5992ed0343377b9255590dd42bf9e5c65ed", 38, some "act709/s35/2", some "act709/s35"⟩,
  ⟨"act709-r9c9ee7700c0962a8", "act709/s35/1", "338356c8ebc4135e1007da1cf6c6e5992ed0343377b9255590dd42bf9e5c65ed", 38, some "act709/s35/3", some "act709/s35"⟩,
  ⟨"act709-re8d88b8c31fd7418", "act709/s35/1", "338356c8ebc4135e1007da1cf6c6e5992ed0343377b9255590dd42bf9e5c65ed", 38, some "act709/s35/5", some "act709/s35"⟩,
  ⟨"act709-r34fa62d3e7b8e0c6", "act709/s35/1/c", "609bf75c1f65cd9b27a9e2b45dd2e68658190ece21673cfd4e6cd787a0752201", 38, some "act709/s35/4", some "act709/s35"⟩,
  ⟨"act709-r4ffb0ea2a4d24ad2", "act709/s35/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 39, some "act709/s35/1", some "act709/s35"⟩,
  ⟨"act709-rc80a3df67b95ec3a", "act709/s35/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 39, some "act709/s35/2", some "act709/s35"⟩,
  ⟨"act709-re77e052d56313e05", "act709/s35/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 39, some "act709/s35/1", some "act709/s35"⟩,
  ⟨"act709-r7e1a95fa4ce5c8ec", "act709/s35/4", "3a50af9666dc9c0b95ad7504fd51377f600cefdfc069109cbbf4cb806266271d", 39, some "act709/s35/1/c", some "act709/s35"⟩,
  ⟨"act709-r4e62042f79d7193c", "act709/s35/5/b", "fbd42b0e1b3a1147e953ccff1e76c4d0c96fd8eb18da2dd1740a6bd4fa3a7f05", 39, some "act709/s35", some "act709/s35"⟩,
  ⟨"act709-r8340c2688a35ba1d", "act709/s36/2", "a64b459e94b9d5726a4be2dde105ac62bd0cd415e610b4d4db52f21db15fc222", 41, some "act709/s35/1", some "act709/s35"⟩
]
theorem refs_Act709_s35_0_checked : allLive Act709_s35 refs_Act709_s35_0 = true := by decide

def refs_Act709_s36_0 : List Ref := [
  ⟨"act709-rc692800b92d8e6a9", "act709/s35/1", "c5fee9ac8b0a1fc2928b8a6421750801a53651dacfe837da39180b529d3b71c6", 38, some "act709/s36", some "act709/s36"⟩,
  ⟨"act709-ra6901cad92feabb9", "act709/s35/5/b", "fbd42b0e1b3a1147e953ccff1e76c4d0c96fd8eb18da2dd1740a6bd4fa3a7f05", 39, some "act709/s36", some "act709/s36"⟩,
  ⟨"act709-r9d1af4e5ec706db1", "act709/s36/1/e", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 40, some "act709/s36/2", some "act709/s36"⟩,
  ⟨"act709-r7d0b5bef3a292e32", "act709/s36/2", "d880a98757cfd50a300a3c2a52e1999750df0047ed38f82110a14d25ed1f0ca1", 41, some "act709/s36/1/e", some "act709/s36"⟩,
  ⟨"act709-r33d3ac3cc244f61d", "act709/s37/1", "c5fee9ac8b0a1fc2928b8a6421750801a53651dacfe837da39180b529d3b71c6", 41, some "act709/s36", some "act709/s36"⟩,
  ⟨"act709-r1a90d0850738b702", "act709/s37/1/b", "50d28675b0b00ad893443f225a3caf073d8094e979c91f6c2aad550279d85ddb", 41, some "act709/s36/1/e", some "act709/s36"⟩
]
theorem refs_Act709_s36_0_checked : allLive Act709_s36 refs_Act709_s36_0 = true := by decide

def refs_Act709_s37_0 : List Ref := [
  ⟨"act709-r7e10c20ecd636785", "act709/s35/5/b", "fbd42b0e1b3a1147e953ccff1e76c4d0c96fd8eb18da2dd1740a6bd4fa3a7f05", 39, some "act709/s37", some "act709/s37"⟩,
  ⟨"act709-ra6fd054b2d6d6759", "act709/s37/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 41, some "act709/s37/1", some "act709/s37"⟩,
  ⟨"act709-rd7a11e81cf271772", "act709/s37/2/b", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 41, some "act709/s37/1", some "act709/s37"⟩,
  ⟨"act709-r3797357a8143d41a", "act709/s37/3", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 41, some "act709/s37", some "act709/s37"⟩,
  ⟨"act709-r06f76d57c2b38110", "act709/s37/4", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 42, some "act709/s37/2", some "act709/s37"⟩
]
theorem refs_Act709_s37_0_checked : allLive Act709_s37 refs_Act709_s37_0 = true := by decide

def refs_Act709_s38_0 : List Ref := [
  ⟨"act709-r575b839c30cee99a", "act709/s38/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 42, some "act709/s38/1", some "act709/s38"⟩,
  ⟨"act709-r00afeb68740bcb2b", "act709/s38/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 42, some "act709/s38/1", some "act709/s38"⟩,
  ⟨"act709-rde094f7ba29e63b4", "act709/s38/4", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 42, some "act709/s38/2", some "act709/s38"⟩
]
theorem refs_Act709_s38_0_checked : allLive Act709_s38 refs_Act709_s38_0 = true := by decide

def refs_Act709_s41_0 : List Ref := [
  ⟨"act709-rd9065a67be835d85", "act709/s41/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 46, some "act709/s41/1", some "act709/s41"⟩
]
theorem refs_Act709_s41_0_checked : allLive Act709_s41 refs_Act709_s41_0 = true := by decide

def refs_Act709_s42_0 : List Ref := [
  ⟨"act709-r0b3cbdea21d114be", "act709/s42/1", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 46, some "act709/s42/2", some "act709/s42"⟩,
  ⟨"act709-rff1d79d8cf1995f3", "act709/s42/2", "c9cfdc30e3d8a286f55499a24cc14730f7c57683b251c44f03b703b8a0de7adc", 46, some "act709/s42/1", some "act709/s42"⟩,
  ⟨"act709-r7dde0506088d7f47", "act709/s42/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 47, some "act709/s42/1", some "act709/s42"⟩,
  ⟨"act709-re4d2274e7d7541de", "act709/s42/4", "a742df3ab02fbb252c2b1d6c593246bfdd89ab8c09feb170c98b3feec3d996ee", 47, some "act709/s42/3/b", some "act709/s42"⟩,
  ⟨"act709-r4f51dd9b5e283389", "act709/s42/5", "609bf75c1f65cd9b27a9e2b45dd2e68658190ece21673cfd4e6cd787a0752201", 47, some "act709/s42/4", some "act709/s42"⟩,
  ⟨"act709-rb0204ed2635608cd", "act709/s42/6", "84950422bd4614cc865f0da3749ea3670eb322a793184d24131e89e9d287a7e9", 47, some "act709/s42/5", some "act709/s42"⟩
]
theorem refs_Act709_s42_0_checked : allLive Act709_s42 refs_Act709_s42_0 = true := by decide

def refs_Act709_s43_0 : List Ref := [
  ⟨"act709-rc08b48a59a8475d0", "act709/s43/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 48, some "act709/s43/1", some "act709/s43"⟩,
  ⟨"act709-rb6fc5fcda9c36777", "act709/s43/3", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 48, some "act709/s43/2", some "act709/s43"⟩,
  ⟨"act709-rbfcb2939e0eee768", "act709/s43/4", "eceb17f3692fe33b17b7d33d0969be61476780cb78decdadfb7e4a2ea81a2859", 48, some "act709/s43/3", some "act709/s43"⟩,
  ⟨"act709-rb1652e79ff67fa37", "act709/s43/5", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 48, some "act709/s43", some "act709/s43"⟩
]
theorem refs_Act709_s43_0_checked : allLive Act709_s43 refs_Act709_s43_0 = true := by decide

def refs_Act709_s43a_0 : List Ref := [
  ⟨"act709-rfe8cda33d48a8a54", "act709/s43a/1", "0c1f3bfbca151b58dd8cf1ffa172e4a29edb0bbb63fd6dfa07f09b20c47b78e3", 48, some "act709/s43a/2", some "act709/s43a"⟩,
  ⟨"act709-raeea6da86ab67482", "act709/s43a/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 48, some "act709/s43a/1", some "act709/s43a"⟩,
  ⟨"act709-r44f76fd42fb28396", "act709/s43a/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 48, some "act709/s43a/1", some "act709/s43a"⟩
]
theorem refs_Act709_s43a_0_checked : allLive Act709_s43a refs_Act709_s43a_0 = true := by decide

def refs_Act709_s49_0 : List Ref := [
  ⟨"act709-rab1a56f064d1baa0", "act709/s49/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 52, some "act709/s49/1", some "act709/s49"⟩
]
theorem refs_Act709_s49_0_checked : allLive Act709_s49 refs_Act709_s49_0 = true := by decide

def refs_Act709_s50_0 : List Ref := [
  ⟨"act709-r7ad082dfcf36173e", "act709/s50/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 53, some "act709/s50/1", some "act709/s50"⟩,
  ⟨"act709-rd6825e59f8f2cc84", "act709/s50/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 53, some "act709/s50/1", some "act709/s50"⟩,
  ⟨"act709-rd339e18baf709bca", "act709/s110", "0be4567942865e61619306e2f430fd1c58df453fe65f4da30e625c7cadb4f173", 78, some "act709/s50", some "act709/s50"⟩
]
theorem refs_Act709_s50_0_checked : allLive Act709_s50 refs_Act709_s50_0 = true := by decide

def refs_Act709_s51_0 : List Ref := [
  ⟨"act709-re239622a6d7b3350", "act709/s52", "20d9c9f9fe69beb44b7103429fd599def2776d8c8618f10bc69bc98f0b2649c5", 54, some "act709/s51", some "act709/s51"⟩,
  ⟨"act709-r65d18e47a019b007", "act709/s110", "0be4567942865e61619306e2f430fd1c58df453fe65f4da30e625c7cadb4f173", 78, some "act709/s51", some "act709/s51"⟩
]
theorem refs_Act709_s51_0_checked : allLive Act709_s51 refs_Act709_s51_0 = true := by decide

def refs_Act709_s55_0 : List Ref := [
  ⟨"act709-r6490cc90136d0590", "act709/s55/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 55, some "act709/s55/1", some "act709/s55"⟩,
  ⟨"act709-r771024208445eac8", "act709/s55/2", "46655c3d072df1042a2de9be6e3c6fe2e8c5f032111fb4eba06f3c2d039c89db", 55, some "act709/s55", some "act709/s55"⟩
]
theorem refs_Act709_s55_0_checked : allLive Act709_s55 refs_Act709_s55_0 = true := by decide

def refs_Act709_s58_0 : List Ref := [
  ⟨"act709-r99d658e203be4856", "act709/s58/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 56, some "act709/s58/1", some "act709/s58"⟩
]
theorem refs_Act709_s58_0_checked : allLive Act709_s58 refs_Act709_s58_0 = true := by decide

end MyLaw.Refs.Act709
