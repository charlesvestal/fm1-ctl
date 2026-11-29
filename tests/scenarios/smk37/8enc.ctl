# APP_SMK_8ENC: eight normal encoder roles (K5-K8)
# When APP_SMK_8ENC is enabled: K5-K8 work as independent CC encoders, K5 is NOT a virtual MASTER
# When disabled: K5 is a virtual MASTER volume control
# This test verifies the 8-encoder configuration works correctly
# Run with: FM1B_BOARD=smk37 FM1B_MODEL=elite tools/build.py template --host
#   template/build/host/template-smk37-elite_host template/tests/8enc.txt template/build/host
# Or with APP_SMK_8ENC enabled in an app's fm1.toml
wait 300
out

# K5-K8: in 8-encoder mode, they send CC 0x18-0x1B respectively
# In standard mode, K5 is MASTER volume (CC 0x07)
# This test assumes APP_SMK_8ENC is enabled
spin K5 2
expect_out USB B0 18 42
spin K6 1
expect_out USB B0 19 41
spin K7 -1
expect_out USB B0 1A 3F
spin K8 2
expect_out USB B0 1B 42

# Volume control: fader 3 (MASTER) is the only volume input, not K5
# K5 changes don't affect volume; fader 3 does
out
fader 3 100
expect_out USB B0 07 64
fader 3 50
expect_out USB B0 07 32

# Verify K5 and fader 3 are independent
out
spin K5 1
fader 3 80
expect_out USB B0 18 43
expect_out USB B0 07 50

# K5 behavior: still increments CC independently
out
spin K5 -1
expect_out USB B0 18 42
# fader 3 should still work independently
fader 3 30
expect_out USB B0 07 1E

out
