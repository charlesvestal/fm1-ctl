# the build without Bluetooth: the Knobs page comes straight after Touch
wait 100
tap GLO
turn SELECT 3
expect setup_pg 2
spin K1 1
expect cc_mode 1
tap HOME
out
spin K1 -1
expect_out USB B0 4A 7F
