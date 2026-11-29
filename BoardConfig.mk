#
# Copyright (C) 2014 The CyanogenMod Project
# Copyright (C) 2017 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# inherit from common v4xx
-include device/lge/v4xx-common/BoardConfigCommon.mk

TARGET_OTA_ASSERT_DEVICE := v400,e7,e7wifi

# Kernel
TARGET_KERNEL_CONFIG := lineageos_e7wifi_defconfig
# Deadboot §11 Track 1: keep Iris/WCNSS APPS vote (no modem XO on wifi).
BOARD_KERNEL_CMDLINE += wcnsscore.do_not_cancel_vote=1

# inherit from the proprietary version
-include vendor/lge/v400/BoardConfigVendor.mk
