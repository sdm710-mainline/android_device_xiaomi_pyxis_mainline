#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

PYXIS_DTBO_DIR := $(patsubst %/,%,$(dir $(lastword $(MAKEFILE_LIST))))
PYXIS_DTBO_OUT := $(TARGET_OUT_INTERMEDIATES)/PYXIS_DTBO_OBJ
PYXIS_DTBOS := $(patsubst $(PYXIS_DTBO_DIR)/%.dts,$(PYXIS_DTBO_OUT)/%.dtbo, \
    $(wildcard $(PYXIS_DTBO_DIR)/*.dts))

MKDTBOIMG := $(HOST_OUT_EXECUTABLES)/mkdtboimg$(HOST_EXECUTABLE_SUFFIX)

$(PYXIS_DTBOS): $(PYXIS_DTBO_OUT)/%.dtbo: $(PYXIS_DTBO_DIR)/%.dts $(DTC)
	@mkdir -p $(dir $@)
	$(DTC) -q -I dts -O dtb -o $@ $<

$(BOARD_PREBUILT_DTBOIMAGE): $(PYXIS_DTBOS) $(MKDTBOIMG)
	@echo "Building dtbo.img"
	@mkdir -p $(dir $@)
	$(MKDTBOIMG) create $@ --page_size=$(BOARD_KERNEL_PAGESIZE) $(PYXIS_DTBOS)
