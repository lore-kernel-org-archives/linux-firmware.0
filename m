Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC76606A31D
	for <linux-firmware@archiver.kernel.org>; Tue,  8 Dec 2026 17:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bYIYmQn9
Received: by smtp.kernel.org (Postfix)
	id 95FDA1F00A04; Tue,  8 Dec 2026 17:07:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796749620;
	b=mObsEHO7OXOS6pO7pBNi9R2cZyEJZODgbmjAM98SxRENuuYUZBA9MLQg8B0OeZuEI4mp
	 zywZdrHaHYHrNo2Ctf7+Ox9xpXKNp6lM5Ew12xgcty6KNdVh086TlK3+uuenOFYhxO2Si
	 zGJWCK/y606XYNnMVXu3onowJuMW+ZZtW7AMPLOYSrCILuzbqcyOVcHOzKa755Bi4ThMN
	 FhrHOxLqVum6k8aazKdkeGlBDApsVOGLFTFoaRwFdR99ORIvbxx8wctPfg+Kw1bPOwIJq
	 0f0M9uPkn8LKxPMJecrPua5DK1D2k118Ggorjhy+grv2I4OHCgTprx42/ITxSkhiGKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796749620;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AYvoLkIgjsz2nLFzDsTItABExJrwvGuG+7f/Z4zk0nw=;
	b=uNz4uhl30f97k5pPqWV/coyuQDfNsCbEg4U6nAf6XzZucc/zUXf2OgZVhvLDYS9wzAXC
	 9PAWcFtbor4TE/yX9YwVHI7RsngrxtzhRe+PYXC+9L9CfYdF5oG5lmaG3Y/eSvY1N+RZ7
	 Yt1Bi7PYG0WaOBmhDbvtqpiqLDLWUiXS2SXOUuNf9O1bCn/+PQOqR80ghbmNca66P6bKM
	 iqO44qF8bZjo2PvHZCjVuSnVXCRzt7dJX3aYOXa1HbtsI2IsRn7TyiUbJ+oo5w8S/wEmk
	 Kn1A1ExpEJTEQ3/NtSvplkirfPpod4NuVz5tF2iGhhTd5ACaD66rxafU1bWDlcXl5Ww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bYIYmQn9;
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B5C731F0092B
	for <linux-firmware@kernel.org>; Tue,  8 Dec 2026 17:06:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bYIYmQn9
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B5C731F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796749620; x=1828285620;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=AYvoLkIgjsz2nLFzDsTItABExJrwvGuG+7f/Z4zk0nw=;
  b=bYIYmQn93hUXErQQs/1RTzvnETq7AJL6bMB7L5VaZ47ExS1zZJ1hqYoO
   1Mt/R00EXRm40ptLvekeNUk2559n1l3/PUuy/trRlrR/hrRde+jATh8F2
   4F02jfqc/4MagP81ZXwi2LGmnPcLAfxROoU5L1+/1jXnkhpW2N57PXO0f
   uFYkESu+jtwetzrI4jrlmuIrm4KO3K5SPW+oxFwZp3FDwafOr6+mTGVGc
   +3Z3aCcXzYIk+BNsZ1m1dBmEfsVb1zvzeBRmQhrhHNO0ZyGoLhoxViJM9
   rteQ7nZq56j0HtxMCb9RFu2ueLWjkQRFLE7WtLmhnyDA4TY5kHXYnVYzi
   A==;
X-CSE-ConnectionGUID: 3LqRypp2TnC+cjmFRFvi6Q==
X-CSE-MsgGUID: QjMblR+BRJO00OH2Sb1h8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5710349"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5710349"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:06:59 -0800
X-CSE-ConnectionGUID: SYxf8w4xTjygvjBjfWjjHg==
X-CSE-MsgGUID: 086n7SFGRgazj3eRIa/BLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15638957"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa010.fm.intel.com with ESMTP; 08 Dec 2026 09:06:59 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: linux-firmware@kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	marcin.szycik@linux.intel.com
Subject: [linux-firmware][pull request] Intel Wired LAN Firmware Updates 2026-12-8
Date: Tue,  8 Dec 2026 09:06:42 -0800
Message-ID: <20261208170644.2541614-1-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the ice DDP package to the latest version.

Changes include:
* Add switch profiles for ICMP/ICMPv6
* Minor fix for FDIR rejecting certain rules

The following changes since commit a77c4f614c21734cc2463ba4a17403858c0fa001:

  Merge branch 'robot/patch-0-1796283210' into 'main' (2026-12-07 22:00:49 +0000)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/firmware.git dev-queue

for you to fetch changes up to 61e99770c0fe8ff4d56c8ab4ed8213a0ee9168f6:

  ice: update DDP package to 1.3.59.0 (2026-12-08 08:49:18 -0800)

----------------------------------------------------------------
Marcin Szycik (1):
      ice: update DDP package to 1.3.59.0

 WHENCE                                             |   4 ++--
 .../ice/ddp/{ice-1.3.43.0.pkg => ice-1.3.59.0.pkg} | Bin 1352580 -> 1360772 bytes
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename intel/ice/ddp/{ice-1.3.43.0.pkg => ice-1.3.59.0.pkg} (96%)
