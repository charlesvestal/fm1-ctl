# relative controllers: KNOB 5-8 follow the mode; the faders stay absolute
wait 300
tap GLO
tap RIGHT
tap RIGHT
tap RIGHT
spin K1 1
expect cc_mode 1
tap HOME
out
spin K5 1
expect_out USB B0 18 01
spin K8 -2
expect_out USB B0 1B 7E
expect smk_val0 64
fader 0 90
expect_out USB B0 4A 5A
wait 50
shot play.png
