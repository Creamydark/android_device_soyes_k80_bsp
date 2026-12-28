FDEVICE="k80_bsp"

add_lunch_combo omni_${FDEVICE}-eng
add_lunch_combo omni_${FDEVICE}-userdebug

if [ -f "$(dirname "${BASH_SOURCE[0]}")/fox_k80_bsp.sh" ]; then
    source "$(dirname "${BASH_SOURCE[0]}")/fox_k80_bsp.sh"
fi
