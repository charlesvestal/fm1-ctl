# Setup's Knobs page: the knobs' controllers absolute, or relative in three encodings
wait 100
expect cc_mode 0
spin K1 3
expect_out USB B0 4A 43
tap GLO
turn SELECT 3
wait 50
expect setup_pg 3
shot knobs-abs.png
spin K1 1
expect cc_mode 1
wait 50
shot knobs-rel.png
tap HOME
wait 50
shot play-rel0.png
# two's complement: +1 = 1, -1 = 127; the value kept for Absolute does not move
out
spin K1 1
expect_out USB B0 4A 01
spin K1 -1
expect_out USB B0 4A 7F
spin K1 -3
expect_out USB B0 4A 7D
expect val0 67
wait 50
shot play-rel.png
# every turn sends: no end to stop at (volume is at 100)
out
spin K4 40
expect_out USB B0 07 28
spin K4 40
expect_out USB B0 07 28
# more than an encoding holds: the most it can
out
spin K4 100
expect_out USB B0 07 3F
spin K4 -100
expect_out USB B0 07 41
# a controller coming in does not change the kept value
midi USB B0 4A 05
wait 20
expect val0 67
# FX held: still the controller's number
press FX
spin K1 1
expect cc0 75
spin K1 -1
release FX
# sign bit
tap GLO
spin K1 1
expect cc_mode 2
tap HOME
out
spin K1 1
expect_out USB B0 4A 01
spin K1 -1
expect_out USB B0 4A 41
spin K1 -100
expect_out USB B0 4A 7F
# offset 64, kept over a restart
tap GLO
spin K1 5
expect cc_mode 3
tap SAVE
reboot
expect cc_mode 3
wait 1500
out
spin K1 1
expect_out USB B0 4A 41
spin K1 -1
expect_out USB B0 4A 3F
spin K1 -100
expect_out USB B0 4A 01
# the screen reader
wait 200
listen
wait 100
said CC 74 cutoff
tap SEL
wait 300
tap HOME
wait 300
said Play page, bank A: CC 74 cutoff relative, CC 71 resonance relative
spin K1 2
wait 300
said CC 74 cutoff up 2
spin K1 -1
wait 300
said CC 74 cutoff down 1
tap GLO
turn SELECT 3
wait 300
said Knobs page: CC mode relative, offset 64
spin K1 -3
wait 300
said CC mode absolute
# Absolute again: on from the kept value
tap HOME
out
spin K1 1
expect_out USB B0 4A 44
