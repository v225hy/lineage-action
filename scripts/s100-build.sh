#!/usr/bin/env bash
set -eo pipefail
: "${BUILD_ROOT:?}" "${VENDOR_REPOSITORY:?}" "${VENDOR_REF:?}" "${DEVICE_REF:?}"
mkdir -p "$BUILD_ROOT" "$HOME/bin"
export PATH="$HOME/bin:$PATH"
git config --global user.name "github-actions[bot]"
git config --global user.email "41898282+github-actions[bot]@users.noreply.github.com"
curl --fail --location --retry 3 https://storage.googleapis.com/git-repo-downloads/repo -o "$HOME/bin/repo"
chmod +x "$HOME/bin/repo"
# Android 9 build scripts still expect Python 2; modern repo uses Python 3.
mkdir -p "$HOME/android9-bin"
ln -sf /usr/bin/python2 "$HOME/android9-bin/python"
export PATH="$HOME/android9-bin:$PATH"
cd "$BUILD_ROOT"
python3 "$HOME/bin/repo" init -u https://github.com/LineageOS/android.git \
  -b lineage-16.0 --depth=1 --no-clone-bundle
python3 "$HOME/bin/repo" sync -c -j4 --no-tags --no-clone-bundle --fail-fast 2>&1 | tee repo-sync.log
mkdir -p device/sprd vendor/sprd
git clone --depth=1 --branch "$DEVICE_REF" \
  https://github.com/v225hy/xintaiqi_s100_aosp_devicetree.git device/sprd/uws6152_1h10_go
git clone --depth=1 --branch "$VENDOR_REF" \
  "$VENDOR_REPOSITORY" vendor/sprd/uws6152_1h10_go
test -s vendor/sprd/uws6152_1h10_go/BoardConfigVendor.mk
test -s vendor/sprd/uws6152_1h10_go/uws6152_1h10_go-vendor.mk
ccache -M "${CCACHE_MAXSIZE:-10G}"
# Keep envsetup, lunch and mka in this shell so functions and variables persist.
source build/envsetup.sh
lunch lineage_uws6152_1h10_go-userdebug
mka bacon -j"$(nproc)" 2>&1 | tee build.log
ccache -s
