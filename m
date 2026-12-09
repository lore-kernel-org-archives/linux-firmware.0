Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE66606A334
	for <linux-firmware@archiver.kernel.org>; Wed,  9 Dec 2026 11:42:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id A302D1F00936; Wed,  9 Dec 2026 11:42:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816532;
	b=GZE2BVbsd175UFZvv42wGdQqyLocjXFeIU5LV7UcLQEdTcoUkZgTcrF2O8FUwj/DpVwD
	 lcrBT3mw8q63XqPH78HCtHp5HfVhXz43AFU5fkY4MFxDDJWMGBhomAaVRbmL0vOMc83D7
	 HG7si+mitF8vSR761eZhWTTVuSzKWUZSlzjq8oeVSUd0WTCeZAw9KOXqdEwUy2R80Ryb0
	 FPrUtyZkihpqgJeByYOAjhqgy3toYZUlaEypIZwvgbgzLIlyFnSJk4WT1259uvw2O5eRr
	 1DTVkSnVdgVdjeSlqSFu11j8ZaAN4LOg9k/cm9cxTJ57sIsAGQ1B9NciviVvRszQfaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816532;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yb2b/MA5I9oeGKNAMAc9KZQybrgTixyvod7tIq0mL04=;
	b=OTKN90mHl09+HvvldMi7Kvid+h8MdconUXHey6ZqhPJvSSXBaDa7+r1Y4u1mQtYRHzsI
	 uO/sg8b4po3ueBbYFmwJLn4jZq01R+Ojj774WOZUcEzTtTPg4lZI2BccOt71Su8j2Zotp
	 Wb+AHGoxIA9xBCKZ85l5agE88E9m33vyfpQN9u6WL5Yb2H2gdC29/yXmsOxIoQAC1uB9R
	 mnFD0xQo9jmdwSfM4b212xh70yN+Go2TeMq3gmx6M4gxNZWh65w2wwLqbOqVgo/swauyf
	 64SMFtEETrBGKLyIvWpq4cSm90C+6etIX+cm4CJHyPLy8dYVv80fLGCiQFDxiqA51Qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF3CC1F0092B
	for <linux-firmware@kernel.org>; Wed,  9 Dec 2026 11:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org DF3CC1F0092B
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbESn-000000000ff-0Slt
	for linux-firmware@kernel.org;
	Wed, 09 Dec 2026 11:42:09 +0000
Date: Wed, 9 Dec 2026 11:42:07 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: linux-firmware@kernel.org
Subject: [PATCH 1/3] WHENCE: use valid SPDX LicenseRef identifiers
Message-ID: <af39883ce2f2fcbb1b53e0a1b3cd72810d2535db.1796600803.git.daniel@makrotopia.org>
References: <cover.1796600803.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796600803.git.daniel@makrotopia.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SPDX allows only letters, digits, "-" and "." after "LicenseRef-". 26
of the identifiers in WHENCE contain "_", taken over from the name of
the licence file, and SPDX expression parsers reject them. Replace "_"
with "-" in these identifiers. The licence files keep their names, and
the Licence: lines still name them.

Fixes: 185df4e8a45a ("WHENCE: add SPDX license references for non-standard license texts")
Assisted-by: LLM
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 WHENCE | 148 ++++++++++++++++++++++++++++-----------------------------
 1 file changed, 74 insertions(+), 74 deletions(-)

diff --git a/WHENCE b/WHENCE
index 6b519d11..7910dad0 100644
--- a/WHENCE
+++ b/WHENCE
@@ -303,7 +303,7 @@ File: ar9170-1.fw
 File: ar9170-2.fw
 
 Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -318,7 +318,7 @@ File: htc_7010.fw
 Version: 1.3.1
 
 Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 File: ath9k_htc/htc_7010-1.4.0.fw
 Version: 1.4.0
@@ -409,7 +409,7 @@ Link: cxgb4/t5-config.txt -> configs/t5-config-default.txt
 Link: cxgb4/t6-config.txt -> configs/t6-config-default.txt
 
 Licence: Redistributable. See LICENCE.chelsio_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.chelsio_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.chelsio-firmware
 
 --------------------------------------------------------------------------
 
@@ -1431,7 +1431,7 @@ Link: iwlwifi-sc2-a0-wh-b0-c109.ucode -> intel/iwlwifi/iwlwifi-sc2-a0-wh-b0-c109
 Version: 109.b165461c.0
 
 Licence: Redistributable. See LICENCE.iwlwifi_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.iwlwifi_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.iwlwifi-firmware
 
 Also available from http://wireless.kernel.org/en/users/Drivers/iwlwifi#Firmware
 
@@ -1459,7 +1459,7 @@ Link: intel/ipu3-fw.bin -> ipu/irci_irci_ecr-master_20161208_0213_20170112_1500.
 Link: intel/irci_irci_ecr-master_20161208_0213_20170112_1500.bin -> ipu/irci_irci_ecr-master_20161208_0213_20170112_1500.bin
 
 Licence: Redistributable. See LICENSE.ipu3_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENSE.ipu3_firmware
+SPDX-License-Identifier: LicenseRef-LICENSE.ipu3-firmware
 
 --------------------------------------------------------------------------
 
@@ -1778,7 +1778,7 @@ Version: 34
 Link: mt7601u.bin -> mediatek/mt7601u.bin
 
 Licence: Redistributable. See LICENCE.ralink_a_mediatek_company_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.ralink_a_mediatek_company_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.ralink-a-mediatek-company-firmware
 
 Downloaded from http://www.mediatek.com/en/downloads/
 
@@ -1888,7 +1888,7 @@ Version: 1.0
 Fix EEPROM radio table issue and change PID to 3005
 
 Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -3062,7 +3062,7 @@ File: amdtee/64ad1cf5-14ea-8947-b6ae89ec7a1b8b94.bin
 Link: amdtee/amd_pmf_v4.bin -> 64ad1cf5-14ea-8947-b6ae89ec7a1b8b94.bin
 
 Licence: Redistributable. See LICENSE.amd_pmf for details.
-SPDX-License-Identifier: LicenseRef-LICENSE.amd_pmf
+SPDX-License-Identifier: LicenseRef-LICENSE.amd-pmf
 
 --------------------------------------------------------------------------
 
@@ -3125,7 +3125,7 @@ Driver: ib_qib - QLogic Infiniband
 File: qlogic/sd7220.fw
 
 Licence: Redistributable. See LICENSE.ib_qib for details.
-SPDX-License-Identifier: LicenseRef-LICENSE.ib_qib
+SPDX-License-Identifier: LicenseRef-LICENSE.ib-qib
 
 SPDX-License-Identifier: GPL-2.0-only OR Linux-OpenIB
 
@@ -3191,7 +3191,7 @@ File: brcm/bcm43xx_hdr-0.fw
 Version: 610.812
 
 Licence: Redistributable. See LICENCE.broadcom_bcm43xx for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.broadcom_bcm43xx
+SPDX-License-Identifier: LicenseRef-LICENCE.broadcom-bcm43xx
 
 --------------------------------------------------------------------------
 
@@ -3221,7 +3221,7 @@ File: brcm/brcmfmac4366c-pcie.bin
 File: brcm/brcmfmac4371-pcie.bin
 
 Licence: Redistributable. See LICENCE.broadcom_bcm43xx for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.broadcom_bcm43xx
+SPDX-License-Identifier: LicenseRef-LICENCE.broadcom-bcm43xx
 
 File: brcm/brcmfmac4373.bin
 File: cypress/cyfmac43012-sdio.bin
@@ -3535,7 +3535,7 @@ Info: From Vendor's rtl8712_8188_8191_8192SU_usb_linux_v7_0.20100831
       Reverted rtl8188C_8192C_8192D_usb_linux_v3.4.2_3727.20120404
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3547,7 +3547,7 @@ File: rtlwifi/rtl8192cfwU_B.bin
 Info: From Vendor's realtek/rtlwifi_linux_mac80211_0019.0320.2014V628 driver
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3565,7 +3565,7 @@ Info: From Vendor's rtl8188C_8192C_usb_linux_v4.0.1_6911.20130308 driver
         - rtlwifi/rtl8192cufw_TMSC.bin: Rtl8192CUFwTSMCImgArray
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3575,7 +3575,7 @@ Info: updated from rtl_92ce_92se_92de_linux_mac80211_0004.0816.2011 driver versi
 File: rtlwifi/rtl8192sefw.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3585,7 +3585,7 @@ Info: Updated from Realtek version rtl_92ce_92se_92de_8723ae_linux_mac80211_0007
 File: rtlwifi/rtl8192defw.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3596,7 +3596,7 @@ File: rtlwifi/rtl8192dufw.bin
 Version: 39.0
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3607,7 +3607,7 @@ File: rtlwifi/rtl8723fw.bin
 File: rtlwifi/rtl8723fw_B.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3619,7 +3619,7 @@ Info: Update to version 36 - Sent by Realtek
 File: rtlwifi/rtl8723befw_36.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3629,7 +3629,7 @@ Info: Supplied by Vendor at https://github.com/pkshih/rtlwifi_rtl8723de
 File: rtlwifi/rtl8723defw.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3639,7 +3639,7 @@ Info: Taken from Realtek version rtl_92ce_92se_92de_8723ae_88ee_linux_mac80211_0
 File: rtlwifi/rtl8188efw.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3650,7 +3650,7 @@ File: rtlwifi/rtl8812aefw.bin
 File: rtlwifi/rtl8812aefw_wowlan.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3663,7 +3663,7 @@ Info: Update to version 29 - Sent by Realtek
 File: rtlwifi/rtl8821aefw_29.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3673,7 +3673,7 @@ Info: Sent to Larry Finger by Realtek engineer Ping-Ke Shih <pkshih@realtek.com>
 File: rtlwifi/rtl8822befw.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3694,7 +3694,7 @@ File: rtw88/rtw8812a_fw.bin
 File: rtw88/rtw8814a_fw.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 Info:
     These firmware should be put under /lib/firmware/rtw88/
@@ -3733,7 +3733,7 @@ File: rtw89/rtw8922ds_fw-1.bin
 File: rtw89/board_elm.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
    These firmware support 802.11ax chips including RTL8851B, RTL8852A,
    RTL8852B, RTL8852BT and RTL8852C and 802.11be chip including RTL8922A.
@@ -3750,7 +3750,7 @@ Info: Initial version taken from Realtek version
 Link: rtlwifi/rtl8192eefw.bin -> rtl8192eu_nic.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3764,7 +3764,7 @@ Link: rtlwifi/rtl8723bs_ap_wowlan.bin -> rtl8723bu_ap_wowlan.bin
 Link: rtlwifi/rtl8723bs_wowlan.bin -> rtl8723bu_wowlan.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3823,7 +3823,7 @@ File: rtlwifi/rtl8192fufw.bin
 Version: 7.3
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3941,7 +3941,7 @@ File: rtl_nic/rtl8156a-2.fw
 File: rtl_nic/rtl8156b-2.fw
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3994,7 +3994,7 @@ File: ar3k/AthrBT_0x31010100.dfu
 File: ar3k/ramps_0x31010100_40.dfu
 
 Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4004,7 +4004,7 @@ File: ar3k/AthrBT_0x01020201.dfu
 File: ar3k/1020201coex/ramps_0x01020201_26_HighPriority.dfu
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ar3k for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ar3k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ar3k
 
 --------------------------------------------------------------------------
 
@@ -4023,7 +4023,7 @@ File: ar3k/30000/PS_ASIC.pst
 File: ar3k/30000/RamPatch.txt
 
 Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4060,7 +4060,7 @@ File: ath6k/AR6002/athwlan.bin.z77
 File: ath6k/AR6002/data.patch.hw2_0.bin
 
 Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4134,7 +4134,7 @@ Version: WLAN.HL.3.3.7.c5-00282-QCAHLSWMTPL-1
 File: ath10k/WCN3990/hw1.0/shikra/notice.txt_wlanmdsp
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 File: ath10k/WCN3990/hw1.0/qcm2290/wlanmdsp.mbn
 Version: WLAN.HL.3.3.7.c2-00931-QCAHLSWMTPLZ-1
@@ -4258,7 +4258,7 @@ Version: WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1
 File: ath11k/QCA6698AQ/hw2.1/Notice.txt
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 File: ath11k/WCN6750/hw1.0/qcm6490/wpss.mbn
 Version: WLAN.MSL.2.0.c2-00204-QCAMSLSWPLZ-1
@@ -4298,7 +4298,7 @@ Version: WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
 File: ath12k/QCC2072/hw1.0/Notice.txt
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -4330,7 +4330,7 @@ File: ath6k/AR6003.1/hw2.1.1/endpointping.bin
 File: ath6k/AR6003.1/hw2.1.1/otp.bin
 
 License: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4343,7 +4343,7 @@ File: ar3k/30101coex/PS_ASIC.pst
 File: ar3k/30101coex/RamPatch.txt
 
 License: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4385,7 +4385,7 @@ Driver: ar5523 - Atheros AR5523 based USB Wifi dongles
 File: ar5523.bin
 
 Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4613,7 +4613,7 @@ File: intel/ibt-02a2-01a1.ddc
 Version: BT_Scorpius2_S_REL92087_24.90.26441.92087
 
 Licence: Redistributable. See LICENCE.ibt_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.ibt_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.ibt-firmware
 
 File: rtl_bt/rtl8192ee_fw.bin
 File: rtl_bt/rtl8192eu_fw.bin
@@ -4664,7 +4664,7 @@ File: rtl_bt/rtl8922au_fw.bin
 File: rtl_bt/rtl8922au_config.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 Info:
 Found in vendor driver, linux_bt_usb_2.11.20140423_8723be.rar
@@ -4680,7 +4680,7 @@ File: mediatek/mt7650.bin
 Link: mt7650.bin -> mediatek/mt7650.bin
 
 Licence: Redistributable. See LICENCE.ralink_a_mediatek_company_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.ralink_a_mediatek_company_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.ralink-a-mediatek-company-firmware
 
 --------------------------------------------------------------------------
 
@@ -4849,7 +4849,7 @@ File: intel/qat/qat_420xx_mmp.bin
 Link: qat_420xx_mmp.bin -> intel/qat/qat_420xx_mmp.bin
 
 Licence: Redistributable. See LICENCE.qat_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.qat_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.qat-firmware
 
 --------------------------------------------------------------------------
 
@@ -4884,7 +4884,7 @@ File: r8a779x_usb3_v2.dlmem
 File: r8a779x_usb3_v3.dlmem
 
 Licence: Redistributable. See LICENCE.r8a779x_usb3 for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.r8a779x_usb3
+SPDX-License-Identifier: LicenseRef-LICENCE.r8a779x-usb3
 
 --------------------------------------------------------------------------
 
@@ -4893,7 +4893,7 @@ Driver: snd_soc_sst_acpi
 File: intel/fw_sst_0f28.bin-48kHz_i2s_master
 
 License: Redistributable. See LICENCE.fw_sst_0f28 for details
-SPDX-License-Identifier: LicenseRef-LICENCE.fw_sst_0f28
+SPDX-License-Identifier: LicenseRef-LICENCE.fw-sst-0f28
 
 --------------------------------------------------------------------------
 
@@ -4946,7 +4946,7 @@ File: intel/avs/lkf/dsp_basefw.bin
 Version: 10.28.00.12823
 
 License: Redistributable. See LICENCE.adsp_sst for details
-SPDX-License-Identifier: LicenseRef-LICENCE.adsp_sst
+SPDX-License-Identifier: LicenseRef-LICENCE.adsp-sst
 
 File: intel/avs/da7219-tplg.bin
 File: intel/avs/dmic-tplg.bin
@@ -4977,7 +4977,7 @@ File: intel/fw_sst_0f28.bin
 File: intel/fw_sst_0f28_ssp0.bin
 
 License: Redistributable. See LICENCE.fw_sst_0f28 for details
-SPDX-License-Identifier: LicenseRef-LICENCE.fw_sst_0f28
+SPDX-License-Identifier: LicenseRef-LICENCE.fw-sst-0f28
 
 --------------------------------------------------------------------------
 
@@ -4987,7 +4987,7 @@ File: intel/fw_sst_22a8.bin
 Version: 01.0B.02.02
 
 License: Redistributable. See LICENCE.fw_sst_0f28 for details
-SPDX-License-Identifier: LicenseRef-LICENCE.fw_sst_0f28
+SPDX-License-Identifier: LicenseRef-LICENCE.fw-sst-0f28
 
 --------------------------------------------------------------------------
 
@@ -4999,7 +4999,7 @@ File: intel/dsp_fw_release_v3402.bin
 Version: 9.21.00.3402_161
 
 License: Redistributable. See LICENCE.adsp_sst for details
-SPDX-License-Identifier: LicenseRef-LICENCE.adsp_sst
+SPDX-License-Identifier: LicenseRef-LICENCE.adsp-sst
 
 File: intel/dsp_fw_bxtn_v2219.bin
 Version: 9.22.01.2219_64
@@ -5007,7 +5007,7 @@ File: intel/dsp_fw_bxtn_v3366.bin
 Version: 9.22.01.3366_157
 
 License: Redistributable. See LICENCE.adsp_sst for details
-SPDX-License-Identifier: LicenseRef-LICENCE.adsp_sst
+SPDX-License-Identifier: LicenseRef-LICENCE.adsp-sst
 
 File: intel/dsp_fw_kbl_v701.bin
 Version: 9.21.00.701
@@ -5025,7 +5025,7 @@ File: intel/dsp_fw_kbl_v3402.bin
 Version: 9.21.00.3402_161
 
 License: Redistributable. See LICENCE.adsp_sst for details
-SPDX-License-Identifier: LicenseRef-LICENCE.adsp_sst
+SPDX-License-Identifier: LicenseRef-LICENCE.adsp-sst
 
 File: intel/dsp_fw_glk_v1814.bin
 Version: 9.92.01.1814
@@ -5042,7 +5042,7 @@ File: intel/dsp_fw_cnl_v1858.bin
 Version: 10.23.00.1858
 
 License: Redistributable. See LICENCE.adsp_sst for details
-SPDX-License-Identifier: LicenseRef-LICENCE.adsp_sst
+SPDX-License-Identifier: LicenseRef-LICENCE.adsp-sst
 
 --------------------------------------------------------------------------
 
@@ -5255,7 +5255,7 @@ Link: qca/nvm_usb_00190200_0110.bin -> nvm_usb_00190200.bin
 Link: qca/nvm_usb_00190200_0112.bin -> nvm_usb_00190200.bin
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5324,7 +5324,7 @@ File: qca/nvm_00440302_eu.bin
 File: qca/nvm_00440302_i2s_eu.bin
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5338,7 +5338,7 @@ File: qca/ornbcscal10.bin
 Version: BTFW.ORNE.1.0.1-00155-PATCH-1
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5354,7 +5354,7 @@ File: qca/ornbcscal11.bin
 Version: BTFW.ORNE.1.1.0-00391-PATCH-1
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 -------------------------------------------------------------------------
 
@@ -5399,7 +5399,7 @@ File: qca/crnv32.bin
 File: qca/crnv32u.bin
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5417,7 +5417,7 @@ File: qca/msnv11.b09
 Version: BTFW.MOSELLE.1.1.3-00106-MSL_PATCHZ-1
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5456,7 +5456,7 @@ File: qca/wcnhpnv10.bin
 File: qca/wcnhpnv10.b06
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5499,7 +5499,7 @@ File: qca/hpnv21g.b10c
 File: qca/hpnv21g.b111
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5557,7 +5557,7 @@ File: liquidio/lio_410nv_nic.bin
 Version: v1.7.2
 
 Licence: Redistributable. See LICENCE.cavium_liquidio for details
-SPDX-License-Identifier: LicenseRef-LICENCE.cavium_liquidio
+SPDX-License-Identifier: LicenseRef-LICENCE.cavium-liquidio
 
 --------------------------------------------------------------------------
 
@@ -6534,7 +6534,7 @@ File: hfi1_sbus.fw
 Version: 0x10130001
 
 Licence: Redistributable. See LICENSE.hfi1_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENSE.hfi1_firmware
+SPDX-License-Identifier: LicenseRef-LICENSE.hfi1-firmware
 
 --------------------------------------------------------------------------
 
@@ -6660,7 +6660,7 @@ Version: 0.0.2_P69
 Link: mt7662_rom_patch.bin -> mediatek/mt7662_rom_patch.bin
 
 Licence: Redistributable. See LICENCE.ralink_a_mediatek_company_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.ralink_a_mediatek_company_firmware
+SPDX-License-Identifier: LicenseRef-LICENCE.ralink-a-mediatek-company-firmware
 
 --------------------------------------------------------------------------
 
@@ -7119,7 +7119,7 @@ File: wil6210.brd
 Version: 5.2.0.18
 
 Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -7247,7 +7247,7 @@ File: imx/sdma/sdma-imx7d.bin
 Version: 4.2
 
 Licence: Redistributable. See LICENSE.sdma_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENSE.sdma_firmware
+SPDX-License-Identifier: LicenseRef-LICENSE.sdma-firmware
 
 --------------------------------------------------------------------------
 
@@ -7929,7 +7929,7 @@ File: dpaa2/mc/mc_10.28.1_ls2088a.itb
 File: dpaa2/mc/mc_10.28.1_lx2160a.itb
 
 Licence: Redistributable. See LICENSE.nxp_mc_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENSE.nxp_mc_firmware
+SPDX-License-Identifier: LicenseRef-LICENSE.nxp-mc-firmware
 
 --------------------------------------------------------------------------
 
@@ -7962,7 +7962,7 @@ File: meson/vdec/sm1_hevc_mmu.bin
 File: meson/vdec/sm1_vp9_mmu.bin
 
 Licence: Redistributable. See LICENSE.amlogic_vdec for details.
-SPDX-License-Identifier: LicenseRef-LICENSE.amlogic_vdec
+SPDX-License-Identifier: LicenseRef-LICENSE.amlogic-vdec
 
 --------------------------------------------------------------------------
 
@@ -7979,7 +7979,7 @@ File: intel/ice/ddp-comms/ice_comms-1.3.55.0.pkg
 File: intel/ice/ddp-wireless_edge/ice_wireless_edge-1.3.23.0.pkg
 
 License: Redistributable. See LICENSE.ice_enhanced for details
-SPDX-License-Identifier: LicenseRef-LICENSE.ice_enhanced
+SPDX-License-Identifier: LicenseRef-LICENSE.ice-enhanced
 
 --------------------------------------------------------------------------
 
@@ -8113,7 +8113,7 @@ File: amphion/vpu/vpu_fw_imx8_enc.bin
 Version: 1.3.4
 
 Licence: Redistributable. See LICENSE.amphion_vpu for details
-SPDX-License-Identifier: LicenseRef-LICENSE.amphion_vpu
+SPDX-License-Identifier: LicenseRef-LICENSE.amphion-vpu
 
 --------------------------------------------------------------------------
 
@@ -11716,7 +11716,7 @@ File: arm/mali/arch14.8/mali_csffw.bin
 Version: arch14.8
 
 License: Redistributable. See LICENCE.mali_csffw_vpu for details
-SPDX-License-Identifier: LicenseRef-LICENCE.mali_csffw_vpu
+SPDX-License-Identifier: LicenseRef-LICENCE.mali-csffw-vpu
 
 --------------------------------------------------------------------------
 Driver: isp - Image Signal Processor (ISP) device
@@ -11869,7 +11869,7 @@ File: intel/vpu/vpu_60xx_v1.bin
 Version: Oct 28 2026*NPU60xx**743046b1a1bd1fb278261547c4b4458172fc3bd0
 
 License: Redistributable. See LICENSE.intel_vpu for details
-SPDX-License-Identifier: LicenseRef-LICENSE.intel_vpu
+SPDX-License-Identifier: LicenseRef-LICENSE.intel-vpu
 
 --------------------------------------------------------------------------
 
@@ -11919,7 +11919,7 @@ Driver: pcie-rcar-gen4 - Renesas R-Car Gen4 PCIe controller
 File: rcar_gen4_pcie.bin
 
 Licence: Redistributable. See LICENCE.r8a779g_pcie_phy for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.r8a779g_pcie_phy
+SPDX-License-Identifier: LicenseRef-LICENCE.r8a779g-pcie-phy
 --------------------------------------------------------------------------
 
 Driver: PCM6240 - Texas Instruments PCM6240 Family Audio ADC/DAC Device
@@ -12014,6 +12014,6 @@ File: arm/mali-vpu/V76/h264dec.fwb
 Version: 1.0.0
 
 License: Redistributable. See LICENCE.mali_csffw_vpu for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.mali_csffw_vpu
+SPDX-License-Identifier: LicenseRef-LICENCE.mali-csffw-vpu
 
 --------------------------------------------------------------------------
-- 
2.56.1
