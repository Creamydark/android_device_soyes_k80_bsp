# OrangeFox Recovery Device Tree — SOYES XS18 Pro (`k80_bsp` / MT6580)

Device tree and GitHub Actions workflow for building **OrangeFox Recovery (`fox_9.0`)** from source for the **SOYES XS18 Pro** (`k80_bsp`, MediaTek MT6580, 32-bit `armeabi-v7a`, Android 9.0, A-only SAR).

## Before Running the GitHub Workflow

1. **Extract prebuilts** from your local stock backup (`x18pro backup/recovery.bin`):
   ```bash
   python3 scripts/extract_prebuilts.py "x18pro backup/recovery.bin" -o prebuilt
   ```
   This produces:
   - `prebuilt/zImage-dtb` (`7,113,916` bytes)
   - `prebuilt/dtbo.img` (`27,304` bytes, magic `0xd7b7ab1e`)

2. **Push this entire folder** (including `prebuilt/zImage-dtb`, `prebuilt/dtbo.img`, and `.github/workflows/build_ofox.yml`) to a GitHub repository.

3. **Run the workflow**:
   - Go to **Actions → Build OrangeFox Recovery (k80_bsp) → Run workflow**
   - Defaults:
     - `fox_branch`: `fox_9.0`
     - `lunch_variant`: `eng`
     - `use_lzma`: `false` *(safer first build; only enable if your kernel supports LZMA)*
     - `disable_fbe_crypto`: `false` *(flip to `true` if `recovery.img` exceeds 16 MB)*

4. **Check the size limit**:
   - The `recovery` partition is strictly **`16,777,216` bytes (`16 MB`)**.
   - With the `~6.78 MB` kernel, the compressed ramdisk must stay under `~9.1 MB`.
   - The workflow prints the exact byte count and warns you if it overflows **before** you flash.

## Key Hardware Notes Included

- **Display**: `360×640` physical LCD centered inside `480×640` framebuffer (`60 px` cropped on each side). Configured via `TW_X_OFFSET := 60`, `OF_SCREEN_H=640`, `OF_STATUS_INDENT_LEFT=64`, `OF_STATUS_INDENT_RIGHT=64`.
- **USB**: Working ConfigFS `musb-hdrc` setup in `recovery/root/init.recovery.usb.rc` with the three mandatory MT6580 sysfs writes (`kernel_init_done 1`, `musb_force_on 1`, `cmode 1`).
- **Storage**: `recovery.fstab` matches stock partitions including `f2fs` + Adiantum FBE on `/data`.
- **Flashing**: Flash `vbmeta_disabled.img` (AVB flags `3`) along with `recovery.img` via `mtkclient`, and hold the patched `lk.bin` recovery key combo on first reboot so stock Android does not overwrite recovery.
