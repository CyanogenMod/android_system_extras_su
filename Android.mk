# Root AOSP source makefile
# su is built here, and 
LOCAL_PATH := $(call my-dir)

common_src_files := utils.c pts.c su.c binder/appops-wrapper.cpp binder/pm-wrapper.c

# server
include $(CLEAR_VARS)

LOCAL_MODULE := su-daemon
LOCAL_MODULE_TAGS := optional
LOCAL_WHOLE_STATIC_LIBRARIES := libcutils libutils libbinder liblog
LOCAL_SRC_FILES := $(common_src_files) daemon.c
LOCAL_CFLAGS += -DDAEMON -Werror
LOCAL_MODULE_PATH := $(TARGET_OUT_OPTIONAL_EXECUTABLES)
LOCAL_SANITIZE := unsigned-integer-overflow signed-integer-overflow
LOCAL_INIT_RC := superuser.rc

include $(BUILD_EXECUTABLE)


# client
include $(CLEAR_VARS)

LOCAL_MODULE := su
LOCAL_MODULE_TAGS := optional
LOCAL_SHARED_LIBRARIES := libcutils libutils libbinder liblog
LOCAL_SRC_FILES := $(common_src_files) client.c
LOCAL_CFLAGS += -Werror
LOCAL_MODULE_PATH := $(TARGET_OUT_OPTIONAL_EXECUTABLES)
LOCAL_SANITIZE := unsigned-integer-overflow signed-integer-overflow

include $(BUILD_EXECUTABLE)

SYMLINKS := $(addprefix $(TARGET_OUT)/bin/,su)
$(SYMLINKS):
	@echo "Symlink: $@ -> /system/xbin/su"
	@mkdir -p $(dir $@)
	@rm -rf $@
	$(hide) ln -sf ../xbin/su $@

# We need this so that the installed files could be picked up based on the
# local module name
ALL_MODULES.$(LOCAL_MODULE).INSTALLED := \
    $(ALL_MODULES.$(LOCAL_MODULE).INSTALLED) $(SYMLINKS)

