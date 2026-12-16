do_install:append() {
    # Same header and pkg-config file are installed by libgsthailotools;
    # without this, populate_sdk fails because the complementary -dev
    # packages both ship them, e.g.:
    # 'trying to overwrite /usr/include/gsthailometa/gst_hailo_meta.hpp'
    rm -rf ${D}${includedir}/gsthailometa
    rm -f ${D}${libdir}/pkgconfig/gsthailometa.pc
}
