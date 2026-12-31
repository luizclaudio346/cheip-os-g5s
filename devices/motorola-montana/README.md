# Motorola Moto G5S (`motorola-montana`)

Unofficial port, in testing. Snapdragon 430 (MSM8937), Adreno 505, 1080x1920
panel. Generic postmarketOS port `qcom-msm89x7`, kernel
`linux-postmarketos-qcom-msm89x7` 7.1.3, started by lk2nd (`msm8952` build).
Based on the Redmi 4A port (`xiaomi-rolex`) of Cheip OS.

## What's here

- [`device.json`](device.json): status and what works.
- [`pkg/`](pkg): the `cheip-device-motorola-montana` package, installed next to
  `postmarketos-ui-cheip`:
  - `shell.env`: the panel is on the msm DRM driver. The interface uses
    `linuxkms-femtovg` with `FD_MESA_DEBUG=noblit,inorder,noubwc`, the CPU
    after two GPU failures, scale factor 3 (360 points wide). It also turns
    the camera's pictures by 180 degrees.
  - `10-montana-sd.sh`: a boot-deploy hook that completes the device tree
    before the boot files are copied, so a kernel update gets it too.
  - `montana-audio.start`: turns on the sound card's UCM profile at boot.
  - the post-install script: the services Cheip OS needs, and no extra
    restart on the first start.

## Status

Works: display, touch (Synaptics S3603R), Wi-Fi, USB network, GPU rendering.
The rear camera opens, with low quality: its sensor has no calibration and the
kernel has no driver for the lens.

Not recognised: fingerprint reader (not in the device tree).

Not tested: audio, Bluetooth, modem, front camera, sensors, vibration,
flashlight, suspend, Android apps.

## Open points

- With Skia (`linuxkms-skia-opengl`) the shell starts and says it draws at 60
  frames a second, but the picture on the panel stays the kernel console's.
  The cause is not known yet. `echo skia > /var/lib/cheip/renderer` tries it.
- The UCM profile of the card (`moto-montana`) has no Speaker device, only
  Earpiece and Headphones.
- A colour calibration for the rear sensor.
