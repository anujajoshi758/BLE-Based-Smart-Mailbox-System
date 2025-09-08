####################################################################
# Automatically-generated file. Do not edit!                       #
# Makefile Version 16                                              #
####################################################################

BASE_SDK_PATH = C:/Users/ANUJA/SimplicityStudio/SDKs/gecko_sdk
BASE_PKG_PATH = C:/Users/ANUJA/.silabs/slt/installs
UNAME:=$(shell $(POSIX_TOOL_PATH)uname -s | $(POSIX_TOOL_PATH)sed -e 's/^\(CYGWIN\).*/\1/' | $(POSIX_TOOL_PATH)sed -e 's/^\(MINGW\).*/\1/')
ifeq ($(UNAME),MINGW)
# Translate "C:/super" into "/C/super" for MinGW make.
SDK_PATH := /$(shell $(POSIX_TOOL_PATH)echo $(BASE_SDK_PATH) | sed s/://)
PKG_PATH := /$(shell $(POSIX_TOOL_PATH)echo $(BASE_PKG_PATH) | sed s/://)
endif
SDK_PATH ?= $(BASE_SDK_PATH)
PKG_PATH ?= $(BASE_PKG_PATH)
COPIED_SDK_PATH ?= gecko_sdk_4.3.2

# This uses the explicit build rules below
PROJECT_SOURCE_FILES =

C_SOURCE_FILES   += $(filter %.c, $(PROJECT_SOURCE_FILES))
CXX_SOURCE_FILES += $(filter %.cpp, $(PROJECT_SOURCE_FILES))
CXX_SOURCE_FILES += $(filter %.cc, $(PROJECT_SOURCE_FILES))
ASM_SOURCE_FILES += $(filter %.s, $(PROJECT_SOURCE_FILES))
ASM_SOURCE_FILES += $(filter %.S, $(PROJECT_SOURCE_FILES))
LIB_FILES        += $(filter %.a, $(PROJECT_SOURCE_FILES))

C_DEFS += \
 '-DEFR32BG13P632F512GM48=1' \
 '-DSL_APP_PROPERTIES=1' \
 '-DSL_BOARD_NAME="BRD4104A"' \
 '-DSL_BOARD_REV="A02"' \
 '-DHARDWARE_BOARD_DEFAULT_RF_BAND_2400=1' \
 '-DHARDWARE_BOARD_SUPPORTS_1_RF_BAND=1' \
 '-DHARDWARE_BOARD_SUPPORTS_RF_BAND_2400=1' \
 '-DSL_COMPONENT_CATALOG_PRESENT=1' \
 '-DMBEDTLS_CONFIG_FILE=<sl_mbedtls_config.h>' \
 '-DMBEDTLS_PSA_CRYPTO_CLIENT=1' \
 '-DMBEDTLS_PSA_CRYPTO_CONFIG_FILE=<psa_crypto_config.h>' \
 '-DSL_RAIL_LIB_MULTIPROTOCOL_SUPPORT=0' \
 '-DSL_RAIL_UTIL_PA_CONFIG_HEADER=<sl_rail_util_pa_config.h>'

ASM_DEFS += \
 '-DEFR32BG13P632F512GM48=1' \
 '-DSL_APP_PROPERTIES=1' \
 '-DSL_BOARD_NAME="BRD4104A"' \
 '-DSL_BOARD_REV="A02"' \
 '-DHARDWARE_BOARD_DEFAULT_RF_BAND_2400=1' \
 '-DHARDWARE_BOARD_SUPPORTS_1_RF_BAND=1' \
 '-DHARDWARE_BOARD_SUPPORTS_RF_BAND_2400=1' \
 '-DSL_COMPONENT_CATALOG_PRESENT=1' \
 '-DMBEDTLS_CONFIG_FILE=<sl_mbedtls_config.h>' \
 '-DMBEDTLS_PSA_CRYPTO_CLIENT=1' \
 '-DMBEDTLS_PSA_CRYPTO_CONFIG_FILE=<psa_crypto_config.h>' \
 '-DSL_RAIL_LIB_MULTIPROTOCOL_SUPPORT=0' \
 '-DSL_RAIL_UTIL_PA_CONFIG_HEADER=<sl_rail_util_pa_config.h>'

INCLUDES += \
 -Iconfig \
 -Iconfig/btconf \
 -Iautogen \
 -I. \
 -I$(SDK_PATH)/platform/Device/SiliconLabs/EFR32BG13P/Include \
 -I$(SDK_PATH)/app/common/util/app_assert \
 -I$(SDK_PATH)/app/common/util/app_log \
 -I$(SDK_PATH)/platform/common/inc \
 -I$(SDK_PATH)/protocol/bluetooth/inc \
 -I$(SDK_PATH)/protocol/bluetooth/bgstack/ll/inc \
 -I$(SDK_PATH)/hardware/board/inc \
 -I$(SDK_PATH)/platform/bootloader \
 -I$(SDK_PATH)/platform/bootloader/api \
 -I$(SDK_PATH)/platform/CMSIS/Core/Include \
 -I$(SDK_PATH)/util/third_party/cmsis_dsp/DSP/Include \
 -I$(SDK_PATH)/util/third_party/cmsis_dsp/DSP/Include/dsp \
 -I$(SDK_PATH)/hardware/driver/configuration_over_swo/inc \
 -I$(SDK_PATH)/platform/driver/debug/inc \
 -I$(SDK_PATH)/platform/service/device_init/inc \
 -I$(SDK_PATH)/platform/emdrv/dmadrv/inc \
 -I$(SDK_PATH)/platform/middleware/glib/dmd \
 -I$(SDK_PATH)/platform/middleware/glib \
 -I$(SDK_PATH)/platform/emdrv/common/inc \
 -I$(SDK_PATH)/platform/emlib/inc \
 -I$(SDK_PATH)/platform/middleware/glib/glib \
 -I$(SDK_PATH)/platform/driver/i2cspm/inc \
 -I$(SDK_PATH)/platform/service/iostream/inc \
 -I$(SDK_PATH)/hardware/driver/memlcd/src/ls013b7dh03 \
 -I$(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/config \
 -I$(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/config/preset \
 -I$(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/inc \
 -I$(SDK_PATH)/util/third_party/mbedtls/include \
 -I$(SDK_PATH)/util/third_party/mbedtls/library \
 -I$(SDK_PATH)/hardware/driver/memlcd/inc \
 -I$(SDK_PATH)/hardware/driver/memlcd/inc/memlcd_usart \
 -I$(SDK_PATH)/platform/service/mpu/inc \
 -I$(SDK_PATH)/hardware/driver/mx25_flash_shutdown/inc/sl_mx25_flash_shutdown_usart \
 -I$(SDK_PATH)/platform/service/power_manager/inc \
 -I$(SDK_PATH)/platform/security/sl_component/sl_psa_driver/inc \
 -I$(SDK_PATH)/platform/radio/rail_lib/common \
 -I$(SDK_PATH)/platform/radio/rail_lib/protocol/ble \
 -I$(SDK_PATH)/platform/radio/rail_lib/protocol/ieee802154 \
 -I$(SDK_PATH)/platform/radio/rail_lib/protocol/wmbus \
 -I$(SDK_PATH)/platform/radio/rail_lib/protocol/zwave \
 -I$(SDK_PATH)/platform/radio/rail_lib/chip/efr32/efr32xg1x \
 -I$(SDK_PATH)/platform/radio/rail_lib/protocol/sidewalk \
 -I$(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions \
 -I$(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/efr32xg1x \
 -I$(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_power_manager_init \
 -I$(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_pti \
 -I$(SDK_PATH)/util/silicon_labs/silabs_core/memory_manager \
 -I$(SDK_PATH)/platform/common/toolchain/inc \
 -I$(SDK_PATH)/platform/service/system/inc \
 -I$(SDK_PATH)/platform/service/sleeptimer/inc \
 -I$(SDK_PATH)/platform/security/sl_component/sl_protocol_crypto/src \
 -I$(SDK_PATH)/platform/service/udelay/inc

GROUP_START =-Wl,--start-group
GROUP_END =-Wl,--end-group

PROJECT_LIBS = \
 -lgcc \
 -lc \
 -lm \
 -lnosys \
 $(SDK_PATH)/protocol/bluetooth/lib/EFR32XG13/GCC/libbluetooth.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPBasicMath.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPBayes.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPCommon.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPComplexMath.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPController.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPDistance.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPFastMath.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPFiltering.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPInterpolation.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPMatrix.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPQuaternionMath.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPStatistics.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPSupport.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPSVM.a \
 $(SDK_PATH)/util/third_party/cmsis_dsp/libs/GCC/cortex-m4/libCMSISDSPTransform.a \
 $(SDK_PATH)/protocol/bluetooth/lib/EFR32XG13/GCC/libpsstore.a \
 $(SDK_PATH)/platform/radio/rail_lib/autogen/librail_release/librail_efr32xg13_gcc_release.a

LIBS += $(GROUP_START) $(PROJECT_LIBS) $(GROUP_END)

LIB_FILES += $(filter %.a, $(PROJECT_LIBS))

C_FLAGS += \
 -mcpu=cortex-m4 \
 -mthumb \
 -mfpu=fpv4-sp-d16 \
 -mfloat-abi=softfp \
 -std=c99 \
 -Wall \
 -Wextra \
 -Os \
 -fdata-sections \
 -ffunction-sections \
 -fomit-frame-pointer \
 -imacros sl_gcc_preinclude.h \
 --specs=nano.specs \
 -g

CXX_FLAGS += \
 -mcpu=cortex-m4 \
 -mthumb \
 -mfpu=fpv4-sp-d16 \
 -mfloat-abi=softfp \
 -std=c++11 \
 -fno-rtti \
 -fno-exceptions \
 -Wall \
 -Wextra \
 -Os \
 -fdata-sections \
 -ffunction-sections \
 -fomit-frame-pointer \
 -imacros sl_gcc_preinclude.h \
 --specs=nano.specs \
 -g

ASM_FLAGS += \
 -mcpu=cortex-m4 \
 -mthumb \
 -mfpu=fpv4-sp-d16 \
 -mfloat-abi=softfp \
 -imacros sl_gcc_preinclude.h \
 -x assembler-with-cpp

LD_FLAGS += \
 -mcpu=cortex-m4 \
 -mthumb \
 -mfpu=fpv4-sp-d16 \
 -mfloat-abi=softfp \
 -T"autogen/linkerfile.ld" \
 --specs=nano.specs \
 -Xlinker -Map=$(OUTPUT_DIR)/$(PROJECTNAME).map \
 -Wl,--gc-sections


####################################################################
# Pre/Post Build Rules                                             #
####################################################################
pre-build:
	# No pre-build defined

post-build: $(OUTPUT_DIR)/$(PROJECTNAME).out
	# No post-build defined

####################################################################
# SDK Build Rules                                                  #
####################################################################
$(OUTPUT_DIR)/sdk/app/common/util/app_log/app_log.o: $(SDK_PATH)/app/common/util/app_log/app_log.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/app/common/util/app_log/app_log.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/app/common/util/app_log/app_log.c
CDEPS += $(OUTPUT_DIR)/sdk/app/common/util/app_log/app_log.d
OBJS += $(OUTPUT_DIR)/sdk/app/common/util/app_log/app_log.o

$(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_control_gpio.o: $(SDK_PATH)/hardware/board/src/sl_board_control_gpio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/board/src/sl_board_control_gpio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/board/src/sl_board_control_gpio.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_control_gpio.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_control_gpio.o

$(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_init.o: $(SDK_PATH)/hardware/board/src/sl_board_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/board/src/sl_board_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/board/src/sl_board_init.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_init.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_init.o

$(OUTPUT_DIR)/sdk/hardware/driver/configuration_over_swo/src/sl_cos.o: $(SDK_PATH)/hardware/driver/configuration_over_swo/src/sl_cos.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/driver/configuration_over_swo/src/sl_cos.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/driver/configuration_over_swo/src/sl_cos.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/driver/configuration_over_swo/src/sl_cos.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/driver/configuration_over_swo/src/sl_cos.o

$(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.o: $(SDK_PATH)/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.o

$(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd.o: $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd.o

$(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd_display.o: $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd_display.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd_display.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd_display.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd_display.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd_display.o

$(OUTPUT_DIR)/sdk/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_usart/sl_mx25_flash_shutdown.o: $(SDK_PATH)/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_usart/sl_mx25_flash_shutdown.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_usart/sl_mx25_flash_shutdown.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_usart/sl_mx25_flash_shutdown.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_usart/sl_mx25_flash_shutdown.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_usart/sl_mx25_flash_shutdown.o

$(OUTPUT_DIR)/sdk/platform/bootloader/api/btl_interface.o: $(SDK_PATH)/platform/bootloader/api/btl_interface.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/bootloader/api/btl_interface.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/bootloader/api/btl_interface.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/bootloader/api/btl_interface.d
OBJS += $(OUTPUT_DIR)/sdk/platform/bootloader/api/btl_interface.o

$(OUTPUT_DIR)/sdk/platform/bootloader/api/btl_interface_storage.o: $(SDK_PATH)/platform/bootloader/api/btl_interface_storage.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/bootloader/api/btl_interface_storage.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/bootloader/api/btl_interface_storage.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/bootloader/api/btl_interface_storage.d
OBJS += $(OUTPUT_DIR)/sdk/platform/bootloader/api/btl_interface_storage.o

$(OUTPUT_DIR)/sdk/platform/bootloader/app_properties/app_properties.o: $(SDK_PATH)/platform/bootloader/app_properties/app_properties.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/bootloader/app_properties/app_properties.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/bootloader/app_properties/app_properties.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/bootloader/app_properties/app_properties.d
OBJS += $(OUTPUT_DIR)/sdk/platform/bootloader/app_properties/app_properties.o

$(OUTPUT_DIR)/sdk/platform/common/src/sl_assert.o: $(SDK_PATH)/platform/common/src/sl_assert.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/common/src/sl_assert.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/common/src/sl_assert.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_assert.d
OBJS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_assert.o

$(OUTPUT_DIR)/sdk/platform/common/src/sl_slist.o: $(SDK_PATH)/platform/common/src/sl_slist.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/common/src/sl_slist.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/common/src/sl_slist.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_slist.d
OBJS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_slist.o

$(OUTPUT_DIR)/sdk/platform/common/src/sl_status.o: $(SDK_PATH)/platform/common/src/sl_status.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/common/src/sl_status.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/common/src/sl_status.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_status.d
OBJS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_status.o

$(OUTPUT_DIR)/sdk/platform/common/src/sl_string.o: $(SDK_PATH)/platform/common/src/sl_string.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/common/src/sl_string.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/common/src/sl_string.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_string.d
OBJS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_string.o

$(OUTPUT_DIR)/sdk/platform/common/toolchain/src/sl_memory.o: $(SDK_PATH)/platform/common/toolchain/src/sl_memory.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/common/toolchain/src/sl_memory.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/common/toolchain/src/sl_memory.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/common/toolchain/src/sl_memory.d
OBJS += $(OUTPUT_DIR)/sdk/platform/common/toolchain/src/sl_memory.o

$(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32BG13P/Source/startup_efr32bg13p.o: $(SDK_PATH)/platform/Device/SiliconLabs/EFR32BG13P/Source/startup_efr32bg13p.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/Device/SiliconLabs/EFR32BG13P/Source/startup_efr32bg13p.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/Device/SiliconLabs/EFR32BG13P/Source/startup_efr32bg13p.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32BG13P/Source/startup_efr32bg13p.d
OBJS += $(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32BG13P/Source/startup_efr32bg13p.o

$(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32BG13P/Source/system_efr32bg13p.o: $(SDK_PATH)/platform/Device/SiliconLabs/EFR32BG13P/Source/system_efr32bg13p.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/Device/SiliconLabs/EFR32BG13P/Source/system_efr32bg13p.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/Device/SiliconLabs/EFR32BG13P/Source/system_efr32bg13p.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32BG13P/Source/system_efr32bg13p.d
OBJS += $(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32BG13P/Source/system_efr32bg13p.o

$(OUTPUT_DIR)/sdk/platform/driver/debug/src/sl_debug_swo.o: $(SDK_PATH)/platform/driver/debug/src/sl_debug_swo.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/driver/debug/src/sl_debug_swo.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/driver/debug/src/sl_debug_swo.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/driver/debug/src/sl_debug_swo.d
OBJS += $(OUTPUT_DIR)/sdk/platform/driver/debug/src/sl_debug_swo.o

$(OUTPUT_DIR)/sdk/platform/driver/i2cspm/src/sl_i2cspm.o: $(SDK_PATH)/platform/driver/i2cspm/src/sl_i2cspm.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/driver/i2cspm/src/sl_i2cspm.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/driver/i2cspm/src/sl_i2cspm.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/driver/i2cspm/src/sl_i2cspm.d
OBJS += $(OUTPUT_DIR)/sdk/platform/driver/i2cspm/src/sl_i2cspm.o

$(OUTPUT_DIR)/sdk/platform/emdrv/dmadrv/src/dmadrv.o: $(SDK_PATH)/platform/emdrv/dmadrv/src/dmadrv.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emdrv/dmadrv/src/dmadrv.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emdrv/dmadrv/src/dmadrv.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emdrv/dmadrv/src/dmadrv.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emdrv/dmadrv/src/dmadrv.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_cmu.o: $(SDK_PATH)/platform/emlib/src/em_cmu.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_cmu.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_cmu.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_cmu.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_cmu.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_core.o: $(SDK_PATH)/platform/emlib/src/em_core.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_core.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_core.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_core.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_core.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_crypto.o: $(SDK_PATH)/platform/emlib/src/em_crypto.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_crypto.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_crypto.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_crypto.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_crypto.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_emu.o: $(SDK_PATH)/platform/emlib/src/em_emu.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_emu.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_emu.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_emu.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_emu.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_gpio.o: $(SDK_PATH)/platform/emlib/src/em_gpio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_gpio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_gpio.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_gpio.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_gpio.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_i2c.o: $(SDK_PATH)/platform/emlib/src/em_i2c.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_i2c.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_i2c.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_i2c.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_i2c.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_ldma.o: $(SDK_PATH)/platform/emlib/src/em_ldma.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_ldma.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_ldma.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_ldma.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_ldma.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_letimer.o: $(SDK_PATH)/platform/emlib/src/em_letimer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_letimer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_letimer.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_letimer.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_letimer.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_msc.o: $(SDK_PATH)/platform/emlib/src/em_msc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_msc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_msc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_msc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_msc.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_prs.o: $(SDK_PATH)/platform/emlib/src/em_prs.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_prs.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_prs.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_prs.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_prs.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_rtcc.o: $(SDK_PATH)/platform/emlib/src/em_rtcc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_rtcc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_rtcc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_rtcc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_rtcc.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_system.o: $(SDK_PATH)/platform/emlib/src/em_system.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_system.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_system.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_system.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_system.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_timer.o: $(SDK_PATH)/platform/emlib/src/em_timer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_timer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_timer.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_timer.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_timer.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_usart.o: $(SDK_PATH)/platform/emlib/src/em_usart.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_usart.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_usart.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_usart.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_usart.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/dmd/display/dmd_memlcd.o: $(SDK_PATH)/platform/middleware/glib/dmd/display/dmd_memlcd.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/dmd/display/dmd_memlcd.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/dmd/display/dmd_memlcd.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/dmd/display/dmd_memlcd.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/dmd/display/dmd_memlcd.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_narrow_6x8.o: $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_narrow_6x8.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_narrow_6x8.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_narrow_6x8.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_narrow_6x8.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_narrow_6x8.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_normal_8x8.o: $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_normal_8x8.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_normal_8x8.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_normal_8x8.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_normal_8x8.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_normal_8x8.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_number_16x20.o: $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_number_16x20.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_number_16x20.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_number_16x20.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_number_16x20.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_number_16x20.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/bmp.o: $(SDK_PATH)/platform/middleware/glib/glib/bmp.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/bmp.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/bmp.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/bmp.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/bmp.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib.o: $(SDK_PATH)/platform/middleware/glib/glib/glib.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_bitmap.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_bitmap.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_bitmap.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_bitmap.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_bitmap.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_bitmap.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_circle.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_circle.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_circle.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_circle.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_circle.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_circle.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_line.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_line.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_line.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_line.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_line.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_line.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_polygon.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_polygon.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_polygon.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_polygon.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_polygon.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_polygon.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_rectangle.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_rectangle.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_rectangle.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_rectangle.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_rectangle.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_rectangle.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_string.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_string.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_string.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_string.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_string.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_string.o

$(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.o: $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.d
OBJS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.o

$(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.o: $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.d
OBJS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.o

$(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.o: $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.d
OBJS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.o

$(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_pti/sl_rail_util_pti.o: $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_pti/sl_rail_util_pti.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_pti/sl_rail_util_pti.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_pti/sl_rail_util_pti.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_pti/sl_rail_util_pti.d
OBJS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_pti/sl_rail_util_pti.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/crypto_aes.o: $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/crypto_aes.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/crypto_aes.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/crypto_aes.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/crypto_aes.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/crypto_aes.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/crypto_ecp.o: $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/crypto_ecp.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/crypto_ecp.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/crypto_ecp.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/crypto_ecp.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/crypto_ecp.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_cmac.o: $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_cmac.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_cmac.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_cmac.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_cmac.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_cmac.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_sha.o: $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_sha.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_sha.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_sha.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_sha.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/mbedtls_sha.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_entropy_hardware.o: $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_entropy_hardware.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_entropy_hardware.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_entropy_hardware.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_entropy_hardware.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_entropy_hardware.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.o: $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_crypto.o: $(SDK_PATH)/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_crypto.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_crypto.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_crypto.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_crypto.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_crypto.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/crypto_management.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/crypto_management.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/crypto_management.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/crypto_management.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/crypto_management.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/crypto_management.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_aead.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_aead.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_aead.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_aead.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_aead.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_aead.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_cipher.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_cipher.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_cipher.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_cipher.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_cipher.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_cipher.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_hash.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_hash.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_hash.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_hash.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_hash.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_hash.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_mac.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_mac.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_mac.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_mac.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_mac.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_transparent_driver_mac.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_trng_driver.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_trng_driver.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_trng_driver.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_crypto_trng_driver.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_trng_driver.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_crypto_trng_driver.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.o

$(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_dcdc_s1.o: $(SDK_PATH)/platform/service/device_init/src/sl_device_init_dcdc_s1.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/device_init/src/sl_device_init_dcdc_s1.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/device_init/src/sl_device_init_dcdc_s1.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_dcdc_s1.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_dcdc_s1.o

$(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_emu_s1.o: $(SDK_PATH)/platform/service/device_init/src/sl_device_init_emu_s1.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/device_init/src/sl_device_init_emu_s1.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/device_init/src/sl_device_init_emu_s1.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_emu_s1.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_emu_s1.o

$(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_hfxo_s1.o: $(SDK_PATH)/platform/service/device_init/src/sl_device_init_hfxo_s1.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/device_init/src/sl_device_init_hfxo_s1.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/device_init/src/sl_device_init_hfxo_s1.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_hfxo_s1.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_hfxo_s1.o

$(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_lfxo_s1.o: $(SDK_PATH)/platform/service/device_init/src/sl_device_init_lfxo_s1.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/device_init/src/sl_device_init_lfxo_s1.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/device_init/src/sl_device_init_lfxo_s1.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_lfxo_s1.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_lfxo_s1.o

$(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_nvic.o: $(SDK_PATH)/platform/service/device_init/src/sl_device_init_nvic.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/device_init/src/sl_device_init_nvic.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/device_init/src/sl_device_init_nvic.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_nvic.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_nvic.o

$(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream.o: $(SDK_PATH)/platform/service/iostream/src/sl_iostream.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/iostream/src/sl_iostream.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/iostream/src/sl_iostream.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream.o

$(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_retarget_stdio.o: $(SDK_PATH)/platform/service/iostream/src/sl_iostream_retarget_stdio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/iostream/src/sl_iostream_retarget_stdio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/iostream/src/sl_iostream_retarget_stdio.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_retarget_stdio.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_retarget_stdio.o

$(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_stdlib_config.o: $(SDK_PATH)/platform/service/iostream/src/sl_iostream_stdlib_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/iostream/src/sl_iostream_stdlib_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/iostream/src/sl_iostream_stdlib_config.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_stdlib_config.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_stdlib_config.o

$(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_uart.o: $(SDK_PATH)/platform/service/iostream/src/sl_iostream_uart.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/iostream/src/sl_iostream_uart.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/iostream/src/sl_iostream_uart.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_uart.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_uart.o

$(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_usart.o: $(SDK_PATH)/platform/service/iostream/src/sl_iostream_usart.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/iostream/src/sl_iostream_usart.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/iostream/src/sl_iostream_usart.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_usart.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_usart.o

$(OUTPUT_DIR)/sdk/platform/service/mpu/src/sl_mpu.o: $(SDK_PATH)/platform/service/mpu/src/sl_mpu.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/mpu/src/sl_mpu.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/mpu/src/sl_mpu.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/mpu/src/sl_mpu.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/mpu/src/sl_mpu.o

$(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager.o: $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager.o

$(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_debug.o: $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_debug.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_debug.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_debug.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_debug.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_debug.o

$(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_hal_s0_s1.o: $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_hal_s0_s1.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_hal_s0_s1.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_hal_s0_s1.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_hal_s0_s1.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_hal_s0_s1.o

$(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer.o: $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer.o

$(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.o: $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.o

$(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.o: $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.o

$(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.o: $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.o

$(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_init.o: $(SDK_PATH)/platform/service/system/src/sl_system_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/system/src/sl_system_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/system/src/sl_system_init.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_init.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_init.o

$(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_process_action.o: $(SDK_PATH)/platform/service/system/src/sl_system_process_action.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/system/src/sl_system_process_action.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/system/src/sl_system_process_action.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_process_action.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_process_action.o

$(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay.o: $(SDK_PATH)/platform/service/udelay/src/sl_udelay.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/udelay/src/sl_udelay.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/udelay/src/sl_udelay.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay.o

$(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay_armv6m_gcc.o: $(SDK_PATH)/platform/service/udelay/src/sl_udelay_armv6m_gcc.S
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/udelay/src/sl_udelay_armv6m_gcc.S'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(ASMFLAGS) -c -o $@ $(SDK_PATH)/platform/service/udelay/src/sl_udelay_armv6m_gcc.S
ASMDEPS_S += $(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay_armv6m_gcc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay_armv6m_gcc.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sl_bt_mbedtls_context.o: $(SDK_PATH)/protocol/bluetooth/src/sl_bt_mbedtls_context.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sl_bt_mbedtls_context.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sl_bt_mbedtls_context.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sl_bt_mbedtls_context.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sl_bt_mbedtls_context.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sl_bt_stack_init.o: $(SDK_PATH)/protocol/bluetooth/src/sl_bt_stack_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sl_bt_stack_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sl_bt_stack_init.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sl_bt_stack_init.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sl_bt_stack_init.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_accept_list_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_accept_list_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_accept_list_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_accept_list_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_accept_list_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_accept_list_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_advertiser_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_advertiser_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_advertiser_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_advertiser_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_advertiser_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_advertiser_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_connection_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_connection_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_connection_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_connection_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_connection_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_connection_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_l2cap_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_l2cap_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_l2cap_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_l2cap_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_l2cap_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_l2cap_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_adv_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_adv_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_adv_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_adv_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_adv_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_adv_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_sync_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_sync_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_sync_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_sync_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_sync_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_sync_config.o

$(OUTPUT_DIR)/sdk/util/silicon_labs/silabs_core/memory_manager/sl_malloc.o: $(SDK_PATH)/util/silicon_labs/silabs_core/memory_manager/sl_malloc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/silicon_labs/silabs_core/memory_manager/sl_malloc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/silicon_labs/silabs_core/memory_manager/sl_malloc.c
CDEPS += $(OUTPUT_DIR)/sdk/util/silicon_labs/silabs_core/memory_manager/sl_malloc.d
OBJS += $(OUTPUT_DIR)/sdk/util/silicon_labs/silabs_core/memory_manager/sl_malloc.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/aes.o: $(SDK_PATH)/util/third_party/mbedtls/library/aes.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/aes.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/aes.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/aes.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/aes.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/bignum.o: $(SDK_PATH)/util/third_party/mbedtls/library/bignum.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/bignum.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/bignum.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/bignum.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/bignum.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher.o: $(SDK_PATH)/util/third_party/mbedtls/library/cipher.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/cipher.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/cipher.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher_wrap.o: $(SDK_PATH)/util/third_party/mbedtls/library/cipher_wrap.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/cipher_wrap.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/cipher_wrap.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher_wrap.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher_wrap.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cmac.o: $(SDK_PATH)/util/third_party/mbedtls/library/cmac.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/cmac.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/cmac.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cmac.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cmac.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/constant_time.o: $(SDK_PATH)/util/third_party/mbedtls/library/constant_time.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/constant_time.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/constant_time.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/constant_time.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/constant_time.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ctr_drbg.o: $(SDK_PATH)/util/third_party/mbedtls/library/ctr_drbg.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/ctr_drbg.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/ctr_drbg.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ctr_drbg.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ctr_drbg.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ecdh.o: $(SDK_PATH)/util/third_party/mbedtls/library/ecdh.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/ecdh.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/ecdh.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ecdh.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ecdh.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ecp.o: $(SDK_PATH)/util/third_party/mbedtls/library/ecp.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/ecp.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/ecp.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ecp.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ecp.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ecp_curves.o: $(SDK_PATH)/util/third_party/mbedtls/library/ecp_curves.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/ecp_curves.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/ecp_curves.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ecp_curves.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/ecp_curves.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/entropy.o: $(SDK_PATH)/util/third_party/mbedtls/library/entropy.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/entropy.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/entropy.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/entropy.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/entropy.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/entropy_poll.o: $(SDK_PATH)/util/third_party/mbedtls/library/entropy_poll.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/entropy_poll.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/entropy_poll.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/entropy_poll.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/entropy_poll.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/hmac_drbg.o: $(SDK_PATH)/util/third_party/mbedtls/library/hmac_drbg.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/hmac_drbg.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/hmac_drbg.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/hmac_drbg.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/hmac_drbg.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/md.o: $(SDK_PATH)/util/third_party/mbedtls/library/md.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/md.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/md.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/md.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/md.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform.o: $(SDK_PATH)/util/third_party/mbedtls/library/platform.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/platform.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/platform.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform_util.o: $(SDK_PATH)/util/third_party/mbedtls/library/platform_util.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/platform_util.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/platform_util.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform_util.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform_util.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_client.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_client.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_client.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_client.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_client.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_client.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/sha256.o: $(SDK_PATH)/util/third_party/mbedtls/library/sha256.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/sha256.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/sha256.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/sha256.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/sha256.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/threading.o: $(SDK_PATH)/util/third_party/mbedtls/library/threading.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/threading.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/threading.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/threading.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/threading.o

$(OUTPUT_DIR)/project/app.o: app.c
	@$(POSIX_TOOL_PATH)echo 'Building app.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ app.c
CDEPS += $(OUTPUT_DIR)/project/app.d
OBJS += $(OUTPUT_DIR)/project/app.o

$(OUTPUT_DIR)/project/app_properties.o: app_properties.c
	@$(POSIX_TOOL_PATH)echo 'Building app_properties.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ app_properties.c
CDEPS += $(OUTPUT_DIR)/project/app_properties.d
OBJS += $(OUTPUT_DIR)/project/app_properties.o

$(OUTPUT_DIR)/project/autogen/sl_bluetooth.o: autogen/sl_bluetooth.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_bluetooth.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_bluetooth.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_bluetooth.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_bluetooth.o

$(OUTPUT_DIR)/project/autogen/sl_board_default_init.o: autogen/sl_board_default_init.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_board_default_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_board_default_init.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_board_default_init.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_board_default_init.o

$(OUTPUT_DIR)/project/autogen/sl_device_init_clocks.o: autogen/sl_device_init_clocks.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_device_init_clocks.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_device_init_clocks.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_device_init_clocks.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_device_init_clocks.o

$(OUTPUT_DIR)/project/autogen/sl_event_handler.o: autogen/sl_event_handler.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_event_handler.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_event_handler.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_event_handler.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_event_handler.o

$(OUTPUT_DIR)/project/autogen/sl_i2cspm_init.o: autogen/sl_i2cspm_init.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_i2cspm_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_i2cspm_init.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_i2cspm_init.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_i2cspm_init.o

$(OUTPUT_DIR)/project/autogen/sl_iostream_handles.o: autogen/sl_iostream_handles.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_iostream_handles.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_iostream_handles.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_iostream_handles.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_iostream_handles.o

$(OUTPUT_DIR)/project/autogen/sl_iostream_init_usart_instances.o: autogen/sl_iostream_init_usart_instances.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_iostream_init_usart_instances.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_iostream_init_usart_instances.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_iostream_init_usart_instances.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_iostream_init_usart_instances.o

$(OUTPUT_DIR)/project/autogen/sl_power_manager_handler.o: autogen/sl_power_manager_handler.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_power_manager_handler.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_power_manager_handler.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_power_manager_handler.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_power_manager_handler.o

$(OUTPUT_DIR)/project/main.o: main.c
	@$(POSIX_TOOL_PATH)echo 'Building main.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ main.c
CDEPS += $(OUTPUT_DIR)/project/main.d
OBJS += $(OUTPUT_DIR)/project/main.o

# Automatically-generated Simplicity Studio Metadata
# Please do not edit or delete these lines!
# SIMPLICITY_STUDIO_METADATA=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END_SIMPLICITY_STUDIO_METADATA
# END OF METADATA