PKG_CODE="SSTsed"
VERSION="4.9"
URL="https://ftpmirror.gnu.org/gnu/sed/sed-4.9.tar.xz"
SHA256=""

build_sed() {
    banner "Building: sed ${VERSION}"
    local dest="${STAGING}/sed"
    rm -rf "$dest" "${WORK}/sed-${VERSION}"

    download "${URL}" "${SOURCES}/sed-${VERSION}.tar.xz"
    cd "$WORK" && tar xf "${SOURCES}/sed-${VERSION}.tar.xz"

    std_cross_build sed "${WORK}/sed-${VERSION}" "$dest" \
        --disable-nls

    pkg_staging "${PKG_CODE}" "${VERSION}" "${dest}" "${PACKAGES_DIR}/sed"
}
