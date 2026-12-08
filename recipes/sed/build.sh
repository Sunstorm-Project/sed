PKG_CODE="SSTsed"
VERSION="4.10"
URL="https://ftpmirror.gnu.org/gnu/sed/sed-4.10.tar.xz"
SHA256="b8e72182b2ec96a3574e2998c47b7aaa64cc20ce000d8e9ac313cc07cecf28c7"

build_sed() {
    banner "Building: sed ${VERSION}"
    local dest="${STAGING}/sed"
    rm -rf "$dest" "${WORK}/sed-${VERSION}"

    download "${URL}" "${SOURCES}/sed-${VERSION}.tar.xz" || return 1
    verify_sha256 "${SOURCES}/sed-${VERSION}.tar.xz" "${SHA256}" || return 1
    cd "$WORK" && tar xf "${SOURCES}/sed-${VERSION}.tar.xz"

    std_cross_build sed "${WORK}/sed-${VERSION}" "$dest" \
        --disable-nls

    pkg_staging "${PKG_CODE}" "${VERSION}" "${dest}" "${PACKAGES_DIR}/sed"
}
