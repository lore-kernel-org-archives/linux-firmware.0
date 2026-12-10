Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DE2606A325
	for <linux-firmware@archiver.kernel.org>; Thu, 10 Dec 2026 19:18:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id 274AB1F0092B; Thu, 10 Dec 2026 19:18:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796930329;
	b=QePMQOf7CyYidd6gsCVDNJgwUNu8ToYtlDPWJkMPj8X0smL8Mj9uR/OPI1HlhxP5v8MZ
	 FffE3j16jxs5hAjtP/2gTTYd+oqJCMJrHFr7lDfGWuhSFwd2CJG0Epu/2NcoWgV+H7YCP
	 JbyASOHuXiik+aPBcjpFp/xe3rsHtB4InLcGvzM09PBH8FX6pzm0kUbyzOsW3YMu050Je
	 BJjvM7mHrqwNOrLOGf5u3OYDECPmSGNa4pr/YIGxbo7kF3dTZhiHFSrOIGttbD1eJLmvI
	 NTF2DsMXkjJ/XTEs1qbueULzIf263bfcO0Icf6aeCoAMNUOymMzls0WXMm4OG7l2qVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796930329;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qtVQQjRAnUM6jvXpeiud94g7p2/88Bkaj0WW+xKUnJ8=;
	b=WDdilWCzT3GziCS3KLCbNUCnvOsMWzUa/Otkzi1J8B4PXiaN6PAHK+CyGDMH6ZV7yj7J
	 pnGK5YnYIJ1UThucfwVQWKM2fl86AyQZBj+PYk7QQzH3cLODzQoYgMoD9EteEAPVGOFvr
	 M6VV05Fkqs+M9LI1dfKufCOtQ5WEQv78PKeEqXbfeUFdJClMnx3kkN9jp9NlWLnsuVjfN
	 e2X2ugNdcI5yKW/NJVLJ4ThgJePACYIYZtjuLOZuKlFjqXzyF+N9QX5fV8iZEOoDNMKQc
	 15lzUbHQWMfpvK2TfS4nolWK6Hk+74PNPp5DCLlDgwyflfC8z06MVCa3sJ7pRe6r8CQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A3B61F00A04
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 19:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 9A3B61F00A04
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbi4B-000000006FR-32LZ;
	Thu, 10 Dec 2026 19:18:43 +0000
Date: Thu, 10 Dec 2026 19:18:41 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: linux-firmware@kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH v2 1/3] WHENCE: use valid SPDX LicenseRef identifiers
Message-ID: <8e675386464ae0abfe627d83f2122013703d434e.1796930126.git.daniel@makrotopia.org>
References: <cover.1796930126.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796930126.git.daniel@makrotopia.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SPDX allows only letters, digits, "-" and "." after "LicenseRef-". 26
of the identifiers in WHENCE contain "_", taken over from the name of
the licence file, and SPDX expression parsers reject them. Rename these
26 files under LICENSES/, replacing "_" with "-", and change the
Licence: lines and the identifiers on 148 lines of WHENCE to match.
Every LicenseRef identifier is then valid and is the name of its file.
Packaging that refers to one of the old paths has to follow.

Fixes: 185df4e8a45a ("WHENCE: add SPDX license references for non-standard license texts")
Assisted-by: LLM
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2: rename the licence files and change the Licence: lines as well, so
    that each identifier still names its file


 .../{LICENCE.adsp_sst => LICENCE.adsp-sst}    |   0
 ...eros_firmware => LICENCE.atheros-firmware} |   0
 ...adcom_bcm43xx => LICENCE.broadcom-bcm43xx} |   0
 ...avium_liquidio => LICENCE.cavium-liquidio} |   0
 ...lsio_firmware => LICENCE.chelsio-firmware} |   0
 ...ICENCE.fw_sst_0f28 => LICENCE.fw-sst-0f28} |   0
 ...ENCE.ibt_firmware => LICENCE.ibt-firmware} |   0
 ...wifi_firmware => LICENCE.iwlwifi-firmware} |   0
 ....mali_csffw_vpu => LICENCE.mali-csffw-vpu} |   0
 ...ENCE.qat_firmware => LICENCE.qat-firmware} |   0
 ...779g_pcie_phy => LICENCE.r8a779g-pcie-phy} |   0
 ...ENCE.r8a779x_usb3 => LICENCE.r8a779x-usb3} |   0
 ...ICENCE.ralink-a-mediatek-company-firmware} |   0
 ...mware.txt => LICENCE.rtlwifi-firmware.txt} |   0
 ...eros_ar3k => LICENSE.QualcommAtheros-ar3k} |   0
 ..._ath10k => LICENSE.QualcommAtheros-ath10k} |   0
 LICENSES/{LICENSE.amd_pmf => LICENSE.amd-pmf} |   0
 ...ENSE.amlogic_vdec => LICENSE.amlogic-vdec} |   0
 ...ICENSE.amphion_vpu => LICENSE.amphion-vpu} |   0
 ...SE.hfi1_firmware => LICENSE.hfi1-firmware} |   0
 LICENSES/{LICENSE.ib_qib => LICENSE.ib-qib}   |   0
 ...ENSE.ice_enhanced => LICENSE.ice-enhanced} |   0
 .../{LICENSE.intel_vpu => LICENSE.intel-vpu}  |   0
 ...SE.ipu3_firmware => LICENSE.ipu3-firmware} |   0
 ...xp_mc_firmware => LICENSE.nxp-mc-firmware} |   0
 ...SE.sdma_firmware => LICENSE.sdma-firmware} |   0
 WHENCE                                        | 296 +++++++++---------
 27 files changed, 148 insertions(+), 148 deletions(-)
 rename LICENSES/{LICENCE.adsp_sst => LICENCE.adsp-sst} (100%)
 rename LICENSES/{LICENCE.atheros_firmware => LICENCE.atheros-firmware} (100%)
 rename LICENSES/{LICENCE.broadcom_bcm43xx => LICENCE.broadcom-bcm43xx} (100%)
 rename LICENSES/{LICENCE.cavium_liquidio => LICENCE.cavium-liquidio} (100%)
 rename LICENSES/{LICENCE.chelsio_firmware => LICENCE.chelsio-firmware} (100%)
 rename LICENSES/{LICENCE.fw_sst_0f28 => LICENCE.fw-sst-0f28} (100%)
 rename LICENSES/{LICENCE.ibt_firmware => LICENCE.ibt-firmware} (100%)
 rename LICENSES/{LICENCE.iwlwifi_firmware => LICENCE.iwlwifi-firmware} (100%)
 rename LICENSES/{LICENCE.mali_csffw_vpu => LICENCE.mali-csffw-vpu} (100%)
 rename LICENSES/{LICENCE.qat_firmware => LICENCE.qat-firmware} (100%)
 rename LICENSES/{LICENCE.r8a779g_pcie_phy => LICENCE.r8a779g-pcie-phy} (100%)
 rename LICENSES/{LICENCE.r8a779x_usb3 => LICENCE.r8a779x-usb3} (100%)
 rename LICENSES/{LICENCE.ralink_a_mediatek_company_firmware => LICENCE.ralink-a-mediatek-company-firmware} (100%)
 rename LICENSES/{LICENCE.rtlwifi_firmware.txt => LICENCE.rtlwifi-firmware.txt} (100%)
 rename LICENSES/{LICENSE.QualcommAtheros_ar3k => LICENSE.QualcommAtheros-ar3k} (100%)
 rename LICENSES/{LICENSE.QualcommAtheros_ath10k => LICENSE.QualcommAtheros-ath10k} (100%)
 rename LICENSES/{LICENSE.amd_pmf => LICENSE.amd-pmf} (100%)
 rename LICENSES/{LICENSE.amlogic_vdec => LICENSE.amlogic-vdec} (100%)
 rename LICENSES/{LICENSE.amphion_vpu => LICENSE.amphion-vpu} (100%)
 rename LICENSES/{LICENSE.hfi1_firmware => LICENSE.hfi1-firmware} (100%)
 rename LICENSES/{LICENSE.ib_qib => LICENSE.ib-qib} (100%)
 rename LICENSES/{LICENSE.ice_enhanced => LICENSE.ice-enhanced} (100%)
 rename LICENSES/{LICENSE.intel_vpu => LICENSE.intel-vpu} (100%)
 rename LICENSES/{LICENSE.ipu3_firmware => LICENSE.ipu3-firmware} (100%)
 rename LICENSES/{LICENSE.nxp_mc_firmware => LICENSE.nxp-mc-firmware} (100%)
 rename LICENSES/{LICENSE.sdma_firmware => LICENSE.sdma-firmware} (100%)

diff --git a/LICENSES/LICENCE.adsp_sst b/LICENSES/LICENCE.adsp-sst
similarity index 100%
rename from LICENSES/LICENCE.adsp_sst
rename to LICENSES/LICENCE.adsp-sst
diff --git a/LICENSES/LICENCE.atheros_firmware b/LICENSES/LICENCE.atheros-firmware
similarity index 100%
rename from LICENSES/LICENCE.atheros_firmware
rename to LICENSES/LICENCE.atheros-firmware
diff --git a/LICENSES/LICENCE.broadcom_bcm43xx b/LICENSES/LICENCE.broadcom-bcm43xx
similarity index 100%
rename from LICENSES/LICENCE.broadcom_bcm43xx
rename to LICENSES/LICENCE.broadcom-bcm43xx
diff --git a/LICENSES/LICENCE.cavium_liquidio b/LICENSES/LICENCE.cavium-liquidio
similarity index 100%
rename from LICENSES/LICENCE.cavium_liquidio
rename to LICENSES/LICENCE.cavium-liquidio
diff --git a/LICENSES/LICENCE.chelsio_firmware b/LICENSES/LICENCE.chelsio-firmware
similarity index 100%
rename from LICENSES/LICENCE.chelsio_firmware
rename to LICENSES/LICENCE.chelsio-firmware
diff --git a/LICENSES/LICENCE.fw_sst_0f28 b/LICENSES/LICENCE.fw-sst-0f28
similarity index 100%
rename from LICENSES/LICENCE.fw_sst_0f28
rename to LICENSES/LICENCE.fw-sst-0f28
diff --git a/LICENSES/LICENCE.ibt_firmware b/LICENSES/LICENCE.ibt-firmware
similarity index 100%
rename from LICENSES/LICENCE.ibt_firmware
rename to LICENSES/LICENCE.ibt-firmware
diff --git a/LICENSES/LICENCE.iwlwifi_firmware b/LICENSES/LICENCE.iwlwifi-firmware
similarity index 100%
rename from LICENSES/LICENCE.iwlwifi_firmware
rename to LICENSES/LICENCE.iwlwifi-firmware
diff --git a/LICENSES/LICENCE.mali_csffw_vpu b/LICENSES/LICENCE.mali-csffw-vpu
similarity index 100%
rename from LICENSES/LICENCE.mali_csffw_vpu
rename to LICENSES/LICENCE.mali-csffw-vpu
diff --git a/LICENSES/LICENCE.qat_firmware b/LICENSES/LICENCE.qat-firmware
similarity index 100%
rename from LICENSES/LICENCE.qat_firmware
rename to LICENSES/LICENCE.qat-firmware
diff --git a/LICENSES/LICENCE.r8a779g_pcie_phy b/LICENSES/LICENCE.r8a779g-pcie-phy
similarity index 100%
rename from LICENSES/LICENCE.r8a779g_pcie_phy
rename to LICENSES/LICENCE.r8a779g-pcie-phy
diff --git a/LICENSES/LICENCE.r8a779x_usb3 b/LICENSES/LICENCE.r8a779x-usb3
similarity index 100%
rename from LICENSES/LICENCE.r8a779x_usb3
rename to LICENSES/LICENCE.r8a779x-usb3
diff --git a/LICENSES/LICENCE.ralink_a_mediatek_company_firmware b/LICENSES/LICENCE.ralink-a-mediatek-company-firmware
similarity index 100%
rename from LICENSES/LICENCE.ralink_a_mediatek_company_firmware
rename to LICENSES/LICENCE.ralink-a-mediatek-company-firmware
diff --git a/LICENSES/LICENCE.rtlwifi_firmware.txt b/LICENSES/LICENCE.rtlwifi-firmware.txt
similarity index 100%
rename from LICENSES/LICENCE.rtlwifi_firmware.txt
rename to LICENSES/LICENCE.rtlwifi-firmware.txt
diff --git a/LICENSES/LICENSE.QualcommAtheros_ar3k b/LICENSES/LICENSE.QualcommAtheros-ar3k
similarity index 100%
rename from LICENSES/LICENSE.QualcommAtheros_ar3k
rename to LICENSES/LICENSE.QualcommAtheros-ar3k
diff --git a/LICENSES/LICENSE.QualcommAtheros_ath10k b/LICENSES/LICENSE.QualcommAtheros-ath10k
similarity index 100%
rename from LICENSES/LICENSE.QualcommAtheros_ath10k
rename to LICENSES/LICENSE.QualcommAtheros-ath10k
diff --git a/LICENSES/LICENSE.amd_pmf b/LICENSES/LICENSE.amd-pmf
similarity index 100%
rename from LICENSES/LICENSE.amd_pmf
rename to LICENSES/LICENSE.amd-pmf
diff --git a/LICENSES/LICENSE.amlogic_vdec b/LICENSES/LICENSE.amlogic-vdec
similarity index 100%
rename from LICENSES/LICENSE.amlogic_vdec
rename to LICENSES/LICENSE.amlogic-vdec
diff --git a/LICENSES/LICENSE.amphion_vpu b/LICENSES/LICENSE.amphion-vpu
similarity index 100%
rename from LICENSES/LICENSE.amphion_vpu
rename to LICENSES/LICENSE.amphion-vpu
diff --git a/LICENSES/LICENSE.hfi1_firmware b/LICENSES/LICENSE.hfi1-firmware
similarity index 100%
rename from LICENSES/LICENSE.hfi1_firmware
rename to LICENSES/LICENSE.hfi1-firmware
diff --git a/LICENSES/LICENSE.ib_qib b/LICENSES/LICENSE.ib-qib
similarity index 100%
rename from LICENSES/LICENSE.ib_qib
rename to LICENSES/LICENSE.ib-qib
diff --git a/LICENSES/LICENSE.ice_enhanced b/LICENSES/LICENSE.ice-enhanced
similarity index 100%
rename from LICENSES/LICENSE.ice_enhanced
rename to LICENSES/LICENSE.ice-enhanced
diff --git a/LICENSES/LICENSE.intel_vpu b/LICENSES/LICENSE.intel-vpu
similarity index 100%
rename from LICENSES/LICENSE.intel_vpu
rename to LICENSES/LICENSE.intel-vpu
diff --git a/LICENSES/LICENSE.ipu3_firmware b/LICENSES/LICENSE.ipu3-firmware
similarity index 100%
rename from LICENSES/LICENSE.ipu3_firmware
rename to LICENSES/LICENSE.ipu3-firmware
diff --git a/LICENSES/LICENSE.nxp_mc_firmware b/LICENSES/LICENSE.nxp-mc-firmware
similarity index 100%
rename from LICENSES/LICENSE.nxp_mc_firmware
rename to LICENSES/LICENSE.nxp-mc-firmware
diff --git a/LICENSES/LICENSE.sdma_firmware b/LICENSES/LICENSE.sdma-firmware
similarity index 100%
rename from LICENSES/LICENSE.sdma_firmware
rename to LICENSES/LICENSE.sdma-firmware
diff --git a/WHENCE b/WHENCE
index c0e1d1e4..15facf78 100644
--- a/WHENCE
+++ b/WHENCE
@@ -302,8 +302,8 @@ Driver: ar9170 - Atheros 802.11n "otus" USB
 File: ar9170-1.fw
 File: ar9170-2.fw
 
-Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+Licence: Redistributable. See LICENCE.atheros-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -317,8 +317,8 @@ Version: 1.3.1
 File: htc_7010.fw
 Version: 1.3.1
 
-Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+Licence: Redistributable. See LICENCE.atheros-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 File: ath9k_htc/htc_7010-1.4.0.fw
 Version: 1.4.0
@@ -408,8 +408,8 @@ Link: cxgb4/t4-config.txt -> configs/t4-config-default.txt
 Link: cxgb4/t5-config.txt -> configs/t5-config-default.txt
 Link: cxgb4/t6-config.txt -> configs/t6-config-default.txt
 
-Licence: Redistributable. See LICENCE.chelsio_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.chelsio_firmware
+Licence: Redistributable. See LICENCE.chelsio-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.chelsio-firmware
 
 --------------------------------------------------------------------------
 
@@ -1430,8 +1430,8 @@ File: intel/iwlwifi/iwlwifi-sc2-a0-wh-b0-c109.ucode
 Link: iwlwifi-sc2-a0-wh-b0-c109.ucode -> intel/iwlwifi/iwlwifi-sc2-a0-wh-b0-c109.ucode
 Version: 109.b165461c.0
 
-Licence: Redistributable. See LICENCE.iwlwifi_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.iwlwifi_firmware
+Licence: Redistributable. See LICENCE.iwlwifi-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.iwlwifi-firmware
 
 Also available from http://wireless.kernel.org/en/users/Drivers/iwlwifi#Firmware
 
@@ -1458,8 +1458,8 @@ md5sum: 59abc311fce49c5a180b5a8a3917912d
 Link: intel/ipu3-fw.bin -> ipu/irci_irci_ecr-master_20161208_0213_20170112_1500.bin
 Link: intel/irci_irci_ecr-master_20161208_0213_20170112_1500.bin -> ipu/irci_irci_ecr-master_20161208_0213_20170112_1500.bin
 
-Licence: Redistributable. See LICENSE.ipu3_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENSE.ipu3_firmware
+Licence: Redistributable. See LICENSE.ipu3-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENSE.ipu3-firmware
 
 --------------------------------------------------------------------------
 
@@ -1777,8 +1777,8 @@ File: mediatek/mt7601u.bin
 Version: 34
 Link: mt7601u.bin -> mediatek/mt7601u.bin
 
-Licence: Redistributable. See LICENCE.ralink_a_mediatek_company_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.ralink_a_mediatek_company_firmware
+Licence: Redistributable. See LICENCE.ralink-a-mediatek-company-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.ralink-a-mediatek-company-firmware
 
 Downloaded from http://www.mediatek.com/en/downloads/
 
@@ -1887,8 +1887,8 @@ Version: 1.0
 
 Fix EEPROM radio table issue and change PID to 3005
 
-Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+Licence: Redistributable. See LICENCE.atheros-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -3061,8 +3061,8 @@ Link: amdtee/amd_pmf_v3_1.bin -> f29bb3d9-bd66-5441-afb88acc2b2b60d6.bin
 File: amdtee/64ad1cf5-14ea-8947-b6ae89ec7a1b8b94.bin
 Link: amdtee/amd_pmf_v4.bin -> 64ad1cf5-14ea-8947-b6ae89ec7a1b8b94.bin
 
-Licence: Redistributable. See LICENSE.amd_pmf for details.
-SPDX-License-Identifier: LicenseRef-LICENSE.amd_pmf
+Licence: Redistributable. See LICENSE.amd-pmf for details.
+SPDX-License-Identifier: LicenseRef-LICENSE.amd-pmf
 
 --------------------------------------------------------------------------
 
@@ -3124,8 +3124,8 @@ Driver: ib_qib - QLogic Infiniband
 
 File: qlogic/sd7220.fw
 
-Licence: Redistributable. See LICENSE.ib_qib for details.
-SPDX-License-Identifier: LicenseRef-LICENSE.ib_qib
+Licence: Redistributable. See LICENSE.ib-qib for details.
+SPDX-License-Identifier: LicenseRef-LICENSE.ib-qib
 
 SPDX-License-Identifier: GPL-2.0-only OR Linux-OpenIB
 
@@ -3190,8 +3190,8 @@ File: brcm/bcm43xx-0.fw
 File: brcm/bcm43xx_hdr-0.fw
 Version: 610.812
 
-Licence: Redistributable. See LICENCE.broadcom_bcm43xx for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.broadcom_bcm43xx
+Licence: Redistributable. See LICENCE.broadcom-bcm43xx for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.broadcom-bcm43xx
 
 --------------------------------------------------------------------------
 
@@ -3220,8 +3220,8 @@ File: brcm/brcmfmac4366b-pcie.bin
 File: brcm/brcmfmac4366c-pcie.bin
 File: brcm/brcmfmac4371-pcie.bin
 
-Licence: Redistributable. See LICENCE.broadcom_bcm43xx for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.broadcom_bcm43xx
+Licence: Redistributable. See LICENCE.broadcom-bcm43xx for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.broadcom-bcm43xx
 
 File: brcm/brcmfmac4373.bin
 File: cypress/cyfmac43012-sdio.bin
@@ -3534,8 +3534,8 @@ File: rtlwifi/rtl8712u.bin
 Info: From Vendor's rtl8712_8188_8191_8192SU_usb_linux_v7_0.20100831
       Reverted rtl8188C_8192C_8192D_usb_linux_v3.4.2_3727.20120404
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3546,8 +3546,8 @@ File: rtlwifi/rtl8192cfwU.bin
 File: rtlwifi/rtl8192cfwU_B.bin
 Info: From Vendor's realtek/rtlwifi_linux_mac80211_0019.0320.2014V628 driver
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3564,8 +3564,8 @@ Info: From Vendor's rtl8188C_8192C_usb_linux_v4.0.1_6911.20130308 driver
         - rtlwifi/rtl8192cufw_B.bin: Rtl8192CUFwUMCBCutImgArray
         - rtlwifi/rtl8192cufw_TMSC.bin: Rtl8192CUFwTSMCImgArray
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3574,8 +3574,8 @@ Driver: rtl8192se - Realtek 802.11n WLAN driver for RTL8192SE
 Info: updated from rtl_92ce_92se_92de_linux_mac80211_0004.0816.2011 driver version
 File: rtlwifi/rtl8192sefw.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3584,8 +3584,8 @@ Driver: rtl8192de - Realtek 802.11n WLAN driver for RTL8192DE
 Info: Updated from Realtek version rtl_92ce_92se_92de_8723ae_linux_mac80211_0007.0809.2012
 File: rtlwifi/rtl8192defw.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3595,8 +3595,8 @@ Info: Extracted from Realtek driver version v4.0.10_25039.20171107.
 File: rtlwifi/rtl8192dufw.bin
 Version: 39.0
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3606,8 +3606,8 @@ Info: Taken from Realtek version rtl_92ce_92se_92de_8723ae_linux_mac80211_0007.0
 File: rtlwifi/rtl8723fw.bin
 File: rtlwifi/rtl8723fw_B.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3618,8 +3618,8 @@ File: rtlwifi/rtl8723befw.bin
 Info: Update to version 36 - Sent by Realtek
 File: rtlwifi/rtl8723befw_36.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3628,8 +3628,8 @@ Driver: rtl8723de - Realtek 802.11ac WLAN driver for RTL8723DE
 Info: Supplied by Vendor at https://github.com/pkshih/rtlwifi_rtl8723de
 File: rtlwifi/rtl8723defw.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3638,8 +3638,8 @@ Driver: rtl8188ee - Realtek 802.11n WLAN driver for RTL8188EE
 Info: Taken from Realtek version rtl_92ce_92se_92de_8723ae_88ee_linux_mac80211_0010.0109.2013
 File: rtlwifi/rtl8188efw.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3649,8 +3649,8 @@ Info: From Vendor's realtek/rtlwifi_linux_mac80211_0019.0320.2014V628 driver
 File: rtlwifi/rtl8812aefw.bin
 File: rtlwifi/rtl8812aefw_wowlan.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3662,8 +3662,8 @@ File: rtlwifi/rtl8821aefw_wowlan.bin
 Info: Update to version 29 - Sent by Realtek
 File: rtlwifi/rtl8821aefw_29.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3672,8 +3672,8 @@ Driver: rtl8822be - Realtek 802.11n WLAN driver for RTL8822BE
 Info: Sent to Larry Finger by Realtek engineer Ping-Ke Shih <pkshih@realtek.com>
 File: rtlwifi/rtl8822befw.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3694,8 +3694,8 @@ File: rtw88/rtw8812a_fw.bin
 File: rtw88/rtw8814a_fw.bin
 Link: rtw88/rtw8189e_fw.bin -> ../rtlwifi/rtl8188eufw.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 Info:
     These firmware should be put under /lib/firmware/rtw88/
@@ -3733,8 +3733,8 @@ File: rtw89/rtw8922ds_fw.bin
 File: rtw89/rtw8922ds_fw-1.bin
 File: rtw89/board_elm.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
    These firmware support 802.11ax chips including RTL8851B, RTL8852A,
    RTL8852B, RTL8852BT and RTL8852C and 802.11be chip including RTL8922A.
@@ -3750,8 +3750,8 @@ Info: Initial version taken from Realtek version
       Same firmware rtl8192eu_nic.bin so just link them
 Link: rtlwifi/rtl8192eefw.bin -> rtl8192eu_nic.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3764,8 +3764,8 @@ Link: rtlwifi/rtl8723bs_nic.bin -> rtl8723bu_nic.bin
 Link: rtlwifi/rtl8723bs_ap_wowlan.bin -> rtl8723bu_ap_wowlan.bin
 Link: rtlwifi/rtl8723bs_wowlan.bin -> rtl8723bu_wowlan.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3823,8 +3823,8 @@ Info: rtl8192fu taken from Realtek driver version
 File: rtlwifi/rtl8192fufw.bin
 Version: 7.3
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3941,8 +3941,8 @@ File: rtl_nic/rtl8153c-1.fw
 File: rtl_nic/rtl8156a-2.fw
 File: rtl_nic/rtl8156b-2.fw
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 --------------------------------------------------------------------------
 
@@ -3994,8 +3994,8 @@ File: ar3k/ramps_0x11020100_40.dfu
 File: ar3k/AthrBT_0x31010100.dfu
 File: ar3k/ramps_0x31010100_40.dfu
 
-Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+Licence: Redistributable. See LICENCE.atheros-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4004,8 +4004,8 @@ Driver: DFU Driver for Atheros bluetooth chipset AR3012
 File: ar3k/AthrBT_0x01020201.dfu
 File: ar3k/1020201coex/ramps_0x01020201_26_HighPriority.dfu
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ar3k for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ar3k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ar3k for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ar3k
 
 --------------------------------------------------------------------------
 
@@ -4023,8 +4023,8 @@ File: ar3k/30000/ar3kbdaddr.pst
 File: ar3k/30000/PS_ASIC.pst
 File: ar3k/30000/RamPatch.txt
 
-Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+Licence: Redistributable. See LICENCE.atheros-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4060,8 +4060,8 @@ File: ath6k/AR6002/eeprom.bin
 File: ath6k/AR6002/athwlan.bin.z77
 File: ath6k/AR6002/data.patch.hw2_0.bin
 
-Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+Licence: Redistributable. See LICENCE.atheros-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4134,8 +4134,8 @@ Link: qcom/shikra/wlanmdsp.mbn -> ../../ath10k/WCN3990/hw1.0/shikra/wlanmdsp.mbn
 Version: WLAN.HL.3.3.7.c5-00282-QCAHLSWMTPL-1
 File: ath10k/WCN3990/hw1.0/shikra/notice.txt_wlanmdsp
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 File: ath10k/WCN3990/hw1.0/qcm2290/wlanmdsp.mbn
 Version: WLAN.HL.3.3.7.c2-00931-QCAHLSWMTPLZ-1
@@ -4258,8 +4258,8 @@ File: ath11k/QCA6698AQ/hw2.1/m3.bin
 Version: WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1
 File: ath11k/QCA6698AQ/hw2.1/Notice.txt
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 File: ath11k/WCN6750/hw1.0/qcm6490/wpss.mbn
 Version: WLAN.MSL.2.0.c2-00204-QCAMSLSWPLZ-1
@@ -4298,8 +4298,8 @@ File: ath12k/QCC2072/hw1.0/firmware-2.bin
 Version: WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
 File: ath12k/QCC2072/hw1.0/Notice.txt
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -4330,8 +4330,8 @@ File: ath6k/AR6003.1/hw2.1.1/data.patch.bin
 File: ath6k/AR6003.1/hw2.1.1/endpointping.bin
 File: ath6k/AR6003.1/hw2.1.1/otp.bin
 
-License: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+License: Redistributable. See LICENCE.atheros-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4343,8 +4343,8 @@ File: ar3k/30101coex/PS_ASIC_aclHighPri.pst
 File: ar3k/30101coex/PS_ASIC.pst
 File: ar3k/30101coex/RamPatch.txt
 
-License: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+License: Redistributable. See LICENCE.atheros-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4385,8 +4385,8 @@ Driver: ar5523 - Atheros AR5523 based USB Wifi dongles
 
 File: ar5523.bin
 
-Licence: Redistributable. See LICENCE.atheros_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.atheros_firmware
+Licence: Redistributable. See LICENCE.atheros-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.atheros-firmware
 
 --------------------------------------------------------------------------
 
@@ -4613,8 +4613,8 @@ File: intel/ibt-02a2-01a1.sfi
 File: intel/ibt-02a2-01a1.ddc
 Version: BT_Scorpius2_S_REL92087_24.90.26441.92087
 
-Licence: Redistributable. See LICENCE.ibt_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.ibt_firmware
+Licence: Redistributable. See LICENCE.ibt-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.ibt-firmware
 
 File: rtl_bt/rtl8192ee_fw.bin
 File: rtl_bt/rtl8192eu_fw.bin
@@ -4664,8 +4664,8 @@ Link: rtl_bt/rtl8852btu_config.bin -> rtl8761bu_config.bin
 File: rtl_bt/rtl8922au_fw.bin
 File: rtl_bt/rtl8922au_config.bin
 
-Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
+Licence: Redistributable. See LICENCE.rtlwifi-firmware.txt for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi-firmware.txt
 
 Info:
 Found in vendor driver, linux_bt_usb_2.11.20140423_8723be.rar
@@ -4680,8 +4680,8 @@ Driver: btmtk_usb - Bluetooth USB driver
 File: mediatek/mt7650.bin
 Link: mt7650.bin -> mediatek/mt7650.bin
 
-Licence: Redistributable. See LICENCE.ralink_a_mediatek_company_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.ralink_a_mediatek_company_firmware
+Licence: Redistributable. See LICENCE.ralink-a-mediatek-company-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.ralink-a-mediatek-company-firmware
 
 --------------------------------------------------------------------------
 
@@ -4849,8 +4849,8 @@ Link: qat_420xx.bin -> intel/qat/qat_420xx.bin
 File: intel/qat/qat_420xx_mmp.bin
 Link: qat_420xx_mmp.bin -> intel/qat/qat_420xx_mmp.bin
 
-Licence: Redistributable. See LICENCE.qat_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.qat_firmware
+Licence: Redistributable. See LICENCE.qat-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.qat-firmware
 
 --------------------------------------------------------------------------
 
@@ -4884,8 +4884,8 @@ File: r8a779x_usb3_v1.dlmem
 File: r8a779x_usb3_v2.dlmem
 File: r8a779x_usb3_v3.dlmem
 
-Licence: Redistributable. See LICENCE.r8a779x_usb3 for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.r8a779x_usb3
+Licence: Redistributable. See LICENCE.r8a779x-usb3 for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.r8a779x-usb3
 
 --------------------------------------------------------------------------
 
@@ -4893,8 +4893,8 @@ Driver: snd_soc_sst_acpi
 
 File: intel/fw_sst_0f28.bin-48kHz_i2s_master
 
-License: Redistributable. See LICENCE.fw_sst_0f28 for details
-SPDX-License-Identifier: LicenseRef-LICENCE.fw_sst_0f28
+License: Redistributable. See LICENCE.fw-sst-0f28 for details
+SPDX-License-Identifier: LicenseRef-LICENCE.fw-sst-0f28
 
 --------------------------------------------------------------------------
 
@@ -4946,8 +4946,8 @@ Link: intel/dsp_fw_cnl.bin -> avs/cnl/dsp_basefw.bin
 File: intel/avs/lkf/dsp_basefw.bin
 Version: 10.28.00.12823
 
-License: Redistributable. See LICENCE.adsp_sst for details
-SPDX-License-Identifier: LicenseRef-LICENCE.adsp_sst
+License: Redistributable. See LICENCE.adsp-sst for details
+SPDX-License-Identifier: LicenseRef-LICENCE.adsp-sst
 
 File: intel/avs/da7219-tplg.bin
 File: intel/avs/dmic-tplg.bin
@@ -4977,8 +4977,8 @@ Driver: snd_intel_sst_core
 File: intel/fw_sst_0f28.bin
 File: intel/fw_sst_0f28_ssp0.bin
 
-License: Redistributable. See LICENCE.fw_sst_0f28 for details
-SPDX-License-Identifier: LicenseRef-LICENCE.fw_sst_0f28
+License: Redistributable. See LICENCE.fw-sst-0f28 for details
+SPDX-License-Identifier: LicenseRef-LICENCE.fw-sst-0f28
 
 --------------------------------------------------------------------------
 
@@ -4987,8 +4987,8 @@ Driver: snd_intel_sst_core
 File: intel/fw_sst_22a8.bin
 Version: 01.0B.02.02
 
-License: Redistributable. See LICENCE.fw_sst_0f28 for details
-SPDX-License-Identifier: LicenseRef-LICENCE.fw_sst_0f28
+License: Redistributable. See LICENCE.fw-sst-0f28 for details
+SPDX-License-Identifier: LicenseRef-LICENCE.fw-sst-0f28
 
 --------------------------------------------------------------------------
 
@@ -4999,16 +4999,16 @@ Version: 8.20.00.969
 File: intel/dsp_fw_release_v3402.bin
 Version: 9.21.00.3402_161
 
-License: Redistributable. See LICENCE.adsp_sst for details
-SPDX-License-Identifier: LicenseRef-LICENCE.adsp_sst
+License: Redistributable. See LICENCE.adsp-sst for details
+SPDX-License-Identifier: LicenseRef-LICENCE.adsp-sst
 
 File: intel/dsp_fw_bxtn_v2219.bin
 Version: 9.22.01.2219_64
 File: intel/dsp_fw_bxtn_v3366.bin
 Version: 9.22.01.3366_157
 
-License: Redistributable. See LICENCE.adsp_sst for details
-SPDX-License-Identifier: LicenseRef-LICENCE.adsp_sst
+License: Redistributable. See LICENCE.adsp-sst for details
+SPDX-License-Identifier: LicenseRef-LICENCE.adsp-sst
 
 File: intel/dsp_fw_kbl_v701.bin
 Version: 9.21.00.701
@@ -5025,8 +5025,8 @@ Version: 9.21.00.3420_163
 File: intel/dsp_fw_kbl_v3402.bin
 Version: 9.21.00.3402_161
 
-License: Redistributable. See LICENCE.adsp_sst for details
-SPDX-License-Identifier: LicenseRef-LICENCE.adsp_sst
+License: Redistributable. See LICENCE.adsp-sst for details
+SPDX-License-Identifier: LicenseRef-LICENCE.adsp-sst
 
 File: intel/dsp_fw_glk_v1814.bin
 Version: 9.92.01.1814
@@ -5042,8 +5042,8 @@ Version: 10.00.00.1191
 File: intel/dsp_fw_cnl_v1858.bin
 Version: 10.23.00.1858
 
-License: Redistributable. See LICENCE.adsp_sst for details
-SPDX-License-Identifier: LicenseRef-LICENCE.adsp_sst
+License: Redistributable. See LICENCE.adsp-sst for details
+SPDX-License-Identifier: LicenseRef-LICENCE.adsp-sst
 
 --------------------------------------------------------------------------
 
@@ -5255,8 +5255,8 @@ Link: qca/nvm_usb_00190200_010e.bin -> nvm_usb_00190200.bin
 Link: qca/nvm_usb_00190200_0110.bin -> nvm_usb_00190200.bin
 Link: qca/nvm_usb_00190200_0112.bin -> nvm_usb_00190200.bin
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k and NOTICE.qca for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5324,8 +5324,8 @@ File: qca/nvm_00440302.bin
 File: qca/nvm_00440302_eu.bin
 File: qca/nvm_00440302_i2s_eu.bin
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k and NOTICE.qca for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5338,8 +5338,8 @@ Version: BTFW.ORNE.1.0.1-00155-PATCH-1
 File: qca/ornbcscal10.bin
 Version: BTFW.ORNE.1.0.1-00155-PATCH-1
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k and NOTICE.qca for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5354,8 +5354,8 @@ Version: BTFW.ORNE.1.1.0-00391-PATCH-1
 File: qca/ornbcscal11.bin
 Version: BTFW.ORNE.1.1.0-00391-PATCH-1
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k and NOTICE.qca for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 -------------------------------------------------------------------------
 
@@ -5399,8 +5399,8 @@ Version: BTFM.CHE.3.2.0.c2-00044-QCACHROMZ-1
 File: qca/crnv32.bin
 File: qca/crnv32u.bin
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k and NOTICE.qca for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5417,8 +5417,8 @@ Version: BTFW.MOSELLE.1.1.3-00106-MSL_PATCHZ-1
 File: qca/msnv11.b09
 Version: BTFW.MOSELLE.1.1.3-00106-MSL_PATCHZ-1
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k and NOTICE.qca for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5456,8 +5456,8 @@ Version: BTFM.HSP.1.0.0-00978-QCAHSPROMZ-2
 File: qca/wcnhpnv10.bin
 File: qca/wcnhpnv10.b06
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k and NOTICE.qca for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5499,8 +5499,8 @@ File: qca/hpnv21g.bb8
 File: qca/hpnv21g.b10c
 File: qca/hpnv21g.b111
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k and NOTICE.qca for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k and NOTICE.qca for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -5557,8 +5557,8 @@ Version: v1.7.2
 File: liquidio/lio_410nv_nic.bin
 Version: v1.7.2
 
-Licence: Redistributable. See LICENCE.cavium_liquidio for details
-SPDX-License-Identifier: LicenseRef-LICENCE.cavium_liquidio
+Licence: Redistributable. See LICENCE.cavium-liquidio for details
+SPDX-License-Identifier: LicenseRef-LICENCE.cavium-liquidio
 
 --------------------------------------------------------------------------
 
@@ -6534,8 +6534,8 @@ Version: 0x4755
 File: hfi1_sbus.fw
 Version: 0x10130001
 
-Licence: Redistributable. See LICENSE.hfi1_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENSE.hfi1_firmware
+Licence: Redistributable. See LICENSE.hfi1-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENSE.hfi1-firmware
 
 --------------------------------------------------------------------------
 
@@ -6660,8 +6660,8 @@ File: mediatek/mt7662_rom_patch.bin
 Version: 0.0.2_P69
 Link: mt7662_rom_patch.bin -> mediatek/mt7662_rom_patch.bin
 
-Licence: Redistributable. See LICENCE.ralink_a_mediatek_company_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENCE.ralink_a_mediatek_company_firmware
+Licence: Redistributable. See LICENCE.ralink-a-mediatek-company-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENCE.ralink-a-mediatek-company-firmware
 
 --------------------------------------------------------------------------
 
@@ -7135,8 +7135,8 @@ File: wil6210.fw
 File: wil6210.brd
 Version: 5.2.0.18
 
-Licence: Redistributable. See LICENSE.QualcommAtheros_ath10k for details
-SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros_ath10k
+Licence: Redistributable. See LICENSE.QualcommAtheros-ath10k for details
+SPDX-License-Identifier: LicenseRef-LICENSE.QualcommAtheros-ath10k
 
 --------------------------------------------------------------------------
 
@@ -7263,8 +7263,8 @@ Version: 3.3
 File: imx/sdma/sdma-imx7d.bin
 Version: 4.2
 
-Licence: Redistributable. See LICENSE.sdma_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENSE.sdma_firmware
+Licence: Redistributable. See LICENSE.sdma-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENSE.sdma-firmware
 
 --------------------------------------------------------------------------
 
@@ -7950,8 +7950,8 @@ File: dpaa2/mc/mc_10.28.1_ls1088a.itb
 File: dpaa2/mc/mc_10.28.1_ls2088a.itb
 File: dpaa2/mc/mc_10.28.1_lx2160a.itb
 
-Licence: Redistributable. See LICENSE.nxp_mc_firmware for details
-SPDX-License-Identifier: LicenseRef-LICENSE.nxp_mc_firmware
+Licence: Redistributable. See LICENSE.nxp-mc-firmware for details
+SPDX-License-Identifier: LicenseRef-LICENSE.nxp-mc-firmware
 
 --------------------------------------------------------------------------
 
@@ -7983,8 +7983,8 @@ File: meson/vdec/gxm_h264.bin
 File: meson/vdec/sm1_hevc_mmu.bin
 File: meson/vdec/sm1_vp9_mmu.bin
 
-Licence: Redistributable. See LICENSE.amlogic_vdec for details.
-SPDX-License-Identifier: LicenseRef-LICENSE.amlogic_vdec
+Licence: Redistributable. See LICENSE.amlogic-vdec for details.
+SPDX-License-Identifier: LicenseRef-LICENSE.amlogic-vdec
 
 --------------------------------------------------------------------------
 
@@ -8000,8 +8000,8 @@ SPDX-License-Identifier: LicenseRef-LICENSE.ice
 File: intel/ice/ddp-comms/ice_comms-1.3.55.0.pkg
 File: intel/ice/ddp-wireless_edge/ice_wireless_edge-1.3.23.0.pkg
 
-License: Redistributable. See LICENSE.ice_enhanced for details
-SPDX-License-Identifier: LicenseRef-LICENSE.ice_enhanced
+License: Redistributable. See LICENSE.ice-enhanced for details
+SPDX-License-Identifier: LicenseRef-LICENSE.ice-enhanced
 
 --------------------------------------------------------------------------
 
@@ -8134,8 +8134,8 @@ Version: 1.8.8
 File: amphion/vpu/vpu_fw_imx8_enc.bin
 Version: 1.3.4
 
-Licence: Redistributable. See LICENSE.amphion_vpu for details
-SPDX-License-Identifier: LicenseRef-LICENSE.amphion_vpu
+Licence: Redistributable. See LICENSE.amphion-vpu for details
+SPDX-License-Identifier: LicenseRef-LICENSE.amphion-vpu
 
 --------------------------------------------------------------------------
 
@@ -11737,8 +11737,8 @@ Version: arch13.8
 File: arm/mali/arch14.8/mali_csffw.bin
 Version: arch14.8
 
-License: Redistributable. See LICENCE.mali_csffw_vpu for details
-SPDX-License-Identifier: LicenseRef-LICENCE.mali_csffw_vpu
+License: Redistributable. See LICENCE.mali-csffw-vpu for details
+SPDX-License-Identifier: LicenseRef-LICENCE.mali-csffw-vpu
 
 --------------------------------------------------------------------------
 Driver: isp - Image Signal Processor (ISP) device
@@ -11892,8 +11892,8 @@ Link: intel/vpu/vpu_50xx_v0.0.bin -> vpu_50xx_v1.bin
 File: intel/vpu/vpu_60xx_v1.bin
 Version: Oct 28 2026*NPU60xx**743046b1a1bd1fb278261547c4b4458172fc3bd0
 
-License: Redistributable. See LICENSE.intel_vpu for details
-SPDX-License-Identifier: LicenseRef-LICENSE.intel_vpu
+License: Redistributable. See LICENSE.intel-vpu for details
+SPDX-License-Identifier: LicenseRef-LICENSE.intel-vpu
 
 --------------------------------------------------------------------------
 
@@ -11942,8 +11942,8 @@ Driver: pcie-rcar-gen4 - Renesas R-Car Gen4 PCIe controller
 
 File: rcar_gen4_pcie.bin
 
-Licence: Redistributable. See LICENCE.r8a779g_pcie_phy for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.r8a779g_pcie_phy
+Licence: Redistributable. See LICENCE.r8a779g-pcie-phy for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.r8a779g-pcie-phy
 --------------------------------------------------------------------------
 
 Driver: PCM6240 - Texas Instruments PCM6240 Family Audio ADC/DAC Device
@@ -12037,7 +12037,7 @@ Driver: mali-vpu - Arm Mali video codec accelerator
 File: arm/mali-vpu/V76/h264dec.fwb
 Version: 1.0.0
 
-License: Redistributable. See LICENCE.mali_csffw_vpu for details.
-SPDX-License-Identifier: LicenseRef-LICENCE.mali_csffw_vpu
+License: Redistributable. See LICENCE.mali-csffw-vpu for details.
+SPDX-License-Identifier: LicenseRef-LICENCE.mali-csffw-vpu
 
 --------------------------------------------------------------------------
-- 
2.56.1
