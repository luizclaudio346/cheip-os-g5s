#!/bin/sh
# The kernel's device tree gives the SD card reader no power supply, so
# a system on the card is not found. Same supplies as the Moto E4
# (perry): l11 and l12. Run by boot-deploy before it copies the files,
# so a kernel update gets it too
R=/remoteproc/smd-edge/rpm-requests/regulators-0
M=/soc@0/mmc@7864900
for f in /boot/dtbs*/qcom/msm8937-motorola-montana.dtb /boot/dtbs*/msm8937-motorola-montana.dtb; do
	[ -f "$f" ] || continue
	fdtget "$f" $M vmmc-supply >/dev/null 2>&1 && continue
	# numbers no other node uses
	fdtput -t x "$f" $R/l11 phandle 7f11 &&
		fdtput -t x "$f" $R/l12 phandle 7f12 &&
		fdtput -t x "$f" $M vmmc-supply 7f11 &&
		fdtput -t x "$f" $M vqmmc-supply 7f12 || exit 1
done
exit 0
