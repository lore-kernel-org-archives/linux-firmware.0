Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9989606A31A
	for <linux-firmware@archiver.kernel.org>; Thu, 10 Dec 2026 19:18:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id A3CB61F00A04; Thu, 10 Dec 2026 19:18:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796930302;
	b=YaXieCS9QFHXQ0zkqy0x7WedAqV1HmtPazhy1zDQp64ytpQDWd85GEcMR2Y1dA1Re8sc
	 Afa6Vhpx012g3nLah/dZEgifLoEykEgsl1dwxGe8fpoZNNWKZmL2EpxxOPC4Iu/fxIcNm
	 XHbjQf1uh3cXP6REIonciqhLl3IZ7Fp8gZEK1duyGzBSiODc75KunTyc8zO82o5wBcpjO
	 /X4ovb4AaHPh858s5PwzU2SOgfo3qfmCabO6+E7oNa8SZAFj7SxTvLiHwDZZUXHkokZNP
	 kAMNsb9tM/EX4v3HvS4PtgCfLdWsoVz8yvYsH5okTOjIdm3qrZPpInV/B/ELucw0Tjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796930302;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=kVWDT28QaaGGv9kQSIE2MVgA6mm7R35bO56E+gYRe78=;
	b=oXriGnbpuWDzZudqirrv0cgCpbxCbStBeZ56XlhxULay8AqNqr5+s20T37vi2kPS4cH7
	 tPJ4o5VxVa57Dx8fyNpSWmO6Gbp/iwwuY0e5of1Kbz1xW7urIlxH+ca37O+qLACKu3YGo
	 8BgvBVrfn8cOvPoOZb3X+MJ/rim/JJO1Dsx8usYCrL4ol8B6cTrE1fmCSpiyf9dDb20c6
	 xebRubE/pCp1v9/ip+VZ3q+ZJYn1qH4LtD+Hk/oL2y1NLHyyov3jV9Dtoqi5aygqjfJNp
	 rpZZBXdYAZ3me5VrXsBH4iE9YmqczTD+Od2SggSiVyxoUMJssrnP0hcisrfKdSr535A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06AEA1F0092B
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 19:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 06AEA1F0092B
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbi3n-000000006FC-2p9d;
	Thu, 10 Dec 2026 19:18:19 +0000
Date: Thu, 10 Dec 2026 19:18:17 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: linux-firmware@kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>
Subject: [PATCH v2 0/3] WHENCE: valid LicenseRef identifiers and a licence
 listing
Message-ID: <cover.1796930126.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,TO_NO_BRKTS_PCNT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A distribution that splits linux-firmware into many packages wants each
package to carry the licence of exactly the blobs it ships. OpenWrt
builds about 150 packages from the tree and today uses a second parser
for the section rules of WHENCE on the packaging side to get there:
https://github.com/openwrt/openwrt/pull/27269

Review of that work showed that 26 of the LicenseRef identifiers in
WHENCE are not valid SPDX: they contain "_", which SPDX does not allow
after "LicenseRef-", so SPDX expression parsers reject them. Every
LicenseRef identifier in WHENCE is the name of its file under LICENSES/,
so patch 1 renames these 26 files, "_" becoming "-", and changes the
Licence: lines and the identifiers on 148 lines of WHENCE to match.
WHENCE is the only place in the tree that names these files; the
scripts, the Makefile, the Dockerfile, the CI configuration, the
documentation and contrib/ do not. Four more files under LICENSES/ have
"_" in their names (LICENCE.ene_firmware, LICENCE.myri10ge_firmware,
LICENCE.via_vt6656, LICENSE.qcom_yamato); their sections carry standard
SPDX identifiers, and they keep their names.

Patch 2 makes check_whence.py report a LicenseRef identifier that
contains a character SPDX does not allow, and one that names no file
under LICENSES/.

Patch 3 adds "check_whence.py --list-licenses", which prints the path,
the SPDX identifier and the LICENSES/ files of every File and RawFile
entry, one tab-separated line per file:

brcm/BCM-0bb4-0306.hcd	LicenseRef-LICENCE.cypress	LICENSES/LICENCE.cypress

It reports only what WHENCE says: a file takes the Licence line that
closes its section and the SPDX-License-Identifier line following it.
With this series all 4850 files get at least one of the two fields; 12
files have no SPDX identifier (eight aw88399 files and the
qcdxkmsuc*.mbn files of four laptops), and 340 have an identifier and
name no file under LICENSES/. Link entries are not listed; a link has
the licence of its target. Without the option the script behaves as
before, and it still accepts the file name pre-commit passes.

"make check" (pre-commit, all files) passes every hook on each of the
three patches in the project's CI image
registry.gitlab.com/kernel-firmware/linux-firmware.

The series was written with an LLM coding agent under my direction and
reviewed by me.

Changes since v1:
- patch 1: rename the 26 licence files and change the Licence: lines as
  well, so that each identifier still names its file, as Mario
  Limonciello asked for on merge request 1437, the robot's import of
  patch 1 of v1:
  https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1437
- patch 2: also report an identifier that names no file under LICENSES/
- patch 3: no change
- rebased onto current main

v1: https://lore.kernel.org/linux-firmware/cover.1796600803.git.daniel@makrotopia.org/

Cc: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Daniel Golle (3):
  WHENCE: use valid SPDX LicenseRef identifiers
  check_whence.py: check the LicenseRef identifiers
  check_whence.py: add --list-licenses

 AGENTS.md                                     |   3 +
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
 check_whence.py                               | 116 +++++--
 29 files changed, 247 insertions(+), 168 deletions(-)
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


base-commit: d01aa34535fc64cd711bae618bd8edbc2b6c1e06
-- 
2.56.1
