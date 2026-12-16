do_install:append() {
    # Same header is installed by libgsthailotools; without this, populate_sdk
    # fails because the complementary -dev packages both ship it:
    # 'trying to overwrite /usr/include/gsthailometa/gst_hailo_meta.hpp'
    rm -rf ${D}${includedir}/gsthailometa
}
