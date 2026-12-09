import MyLaw.Data.Act265_1
import MyLaw.Data.Act265_2

namespace MyLaw.Refs.Act265
open MyLaw.Data
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096

def act265_rbe6d9b7790a2851b : Ref := ⟨"act265-rbe6d9b7790a2851b", "act265/s25/4", "1a8dc3b3d0cb289b57aebfad3530eae4a7782994657cd831fd0b8a37ee4ae98b", 35, some "act265/s3/a", some "act265/s3"⟩
theorem act265_rbe6d9b7790a2851b_absent : missing Act265_s3 act265_rbe6d9b7790a2851b = true := by decide

def act265_rb86c6f487160125a : Ref := ⟨"act265-rb86c6f487160125a", "act265/s25/4", "1a8dc3b3d0cb289b57aebfad3530eae4a7782994657cd831fd0b8a37ee4ae98b", 35, some "act265/s3/b", some "act265/s3"⟩
theorem act265_rb86c6f487160125a_absent : missing Act265_s3 act265_rb86c6f487160125a = true := by decide

def act265_r19cd999ac3d02fc4 : Ref := ⟨"act265-r19cd999ac3d02fc4", "act265/s60c/1a", "61931ad6578b76c7a5c31014970d0fdd6d8987f5e5c8f9eb54f5575daea82bb2", 56, some "act265/s60c/l", some "act265/s60c"⟩
theorem act265_r19cd999ac3d02fc4_absent : missing Act265_s60c act265_r19cd999ac3d02fc4 = true := by decide

def act265_r24634cca7365acda : Ref := ⟨"act265-r24634cca7365acda", "act265/s67/2", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 74, some "act265/s67/1", some "act265/s67"⟩
theorem act265_r24634cca7365acda_absent : missing Act265_s67 act265_r24634cca7365acda = true := by decide

def act265_rc1b1153da88fa732 : Ref := ⟨"act265-rc1b1153da88fa732", "act265/s67/3", "682f28e8f718789c363bf682fe7f3b1afab60c49e35ad9eea6e08678c0cb080b", 74, some "act265/s67/1", some "act265/s67"⟩
theorem act265_rc1b1153da88fa732_absent : missing Act265_s67 act265_rc1b1153da88fa732 = true := by decide

end MyLaw.Refs.Act265
