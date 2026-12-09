import MyLaw

open MyLaw MyLaw.Data

-- Act 265, PDF p.74, "subsection (1)" in section 67(2).
example : live Act265_s67 MyLaw.Refs.Act265.act265_r24634cca7365acda = false := by decide
example : missing Act265_s67 MyLaw.Refs.Act265.act265_r24634cca7365acda = true := by decide

-- Constitution, PDF p.338, "Clause (2) of Article 19a".
example : live Const_art19a MyLaw.Refs.Const.const_r3dbe944259c3f893 = false := by decide
example : inactive Const_art19a MyLaw.Refs.Const.const_r3dbe944259c3f893 .repealed = true := by decide
