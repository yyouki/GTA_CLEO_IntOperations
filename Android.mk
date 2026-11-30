LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_CPP_EXTENSION := .cpp .cc
LOCAL_MODULE := CLEO_IntOperations
LOCAL_SRC_FILES := main.cpp mod/logger.cpp

LOCAL_CPPFLAGS += -O2 -DNDEBUG -std=c++17

# softfp is only valid for ARM32.
ifeq ($(TARGET_ARCH_ABI),armeabi-v7a)
    LOCAL_CPPFLAGS += -mfloat-abi=softfp
endif

LOCAL_C_INCLUDES += $(LOCAL_PATH)
LOCAL_LDLIBS += -llog

include $(BUILD_SHARED_LIBRARY)
