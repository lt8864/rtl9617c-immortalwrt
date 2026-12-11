# PT1570-R10 ImmortalWrt + Honk + Doona

This branch adds a GitHub Actions build for the Youhua PT1570-R10 (RTL9617C)
using the board support in `lyq1996/rtl9617c-openwrt@refactor`.

## Build target

- Target: Realtek RTL9617C / generic
- Profile: `youhua_pt1570_r10_4ge`
- Kernel line: 6.18
- Honk: `v0.1.0-beta.7`
- Doona: embedded in Honk via `native-ui`
- LuCI: `luci-app-honk`, shared LuCI library and Simplified Chinese translation
- BTF: kernel-built `.BTF` section plus `vmlinux-btf-builtin`

## Run

Open **Actions → PT1570-R10 ImmortalWrt + Honk + Doona → Run workflow**.
The workflow also runs when its own files are pushed to this branch.

The output is uploaded as a GitHub Actions artifact. It contains the firmware
images, manifest, SHA256 checksums, build metadata and build log.

## Important BTF requirement

Honk uses eBPF CO-RE and requires kernel BTF. The build enables
`CONFIG_DEBUG_INFO_BTF=y` for the RTL9617C 6.18 kernel and checks that the
built `vmlinux` contains a `.BTF` ELF section before reporting success.
The `vmlinux-btf-builtin` package only satisfies Honk's package dependency;
it does not generate BTF. Do not replace it with a BTF blob from another
kernel or target.

## Flash safety

Use only the image whose profile is `youhua_pt1570_r10_4ge`. Keep a backup
of the original flash partitions and verify the generated image format and
upgrade path for your bootloader before flashing. A successful CI build does
not prove that a device-specific U-Boot environment or partition layout is
safe to overwrite.
