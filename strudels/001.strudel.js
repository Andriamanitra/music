setCpm(45)
$: s("bd*2 bd ~ ~").n("7 5 ~ ~").attack("0.02")
$: s("gm_guitar_harmonics*2").n("<4 [2 5] 4 [6 3] [4 2] 3 1 [0 2] 0>").scale("c:minor").distort("1.1:.8").lpf("[1337:5 1744:5]").delay("[0.25 0.5]")
$: s("gm_melodic_tom*2").n("15 <15 15 <17 17 ~>>").distort("<0 0 0 0 0 0 1 2:.5 4:.6>")
