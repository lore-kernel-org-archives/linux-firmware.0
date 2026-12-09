Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC59606A330
	for <linux-firmware@archiver.kernel.org>; Wed,  9 Dec 2026 11:41:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id 22C2D1F00936; Wed,  9 Dec 2026 11:41:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816518;
	b=aS5V6znCqH//SUQuTnDHznPLhQzbx9rrCy0QJ2ilGLtOPNExNX6h2OaB3L4F7rZa5XUy
	 wtf0FgpTcvZ/SjcTn53rDWrJj7s1wPi1nvv7LFzqkDLdNOkqirHpI/drUjfy/AEZBIMgg
	 NaUg9Wn/Ci61Nhsj2kVogxVm2/gD7/ZKmwBiAdQwA0NCksSn6Ei8aF+f/iADvrDiKvGrc
	 3CyDkLw8PFWy+PdWBCSy9W72YSxqME7lCt0lZvWYsCeFEmnjaN8gBYFWbueZNgzhh2h97
	 U1DBxDfGWpJK/wXHLzDldFq0FgHpM5aGJqhdwmd7L1GAo5lrkaDRU+c8GnAwKOAu/Uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816518;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=bnXwvoW8sgWB/mxp0Lo8055iuCd4N6bUgIEjPFlLCb8=;
	b=d/uP1qooTBL3a5itaqY4SmshDSe6/vc4a+acdX3W+yVPDnjQgibzv74YxLovpFOpXX1d
	 BcgnfPzGWPcF/IvL5ywfJuaMD5hTLj4SVkBwPHm7TPTYvckERNEJ1vThCvjhmrdYcUIqL
	 xTDKoWsCRudCgs2FjUzigMGruWfyLI4BAhrqIvbqTNWj/+qx+WfFeGhmigCTPFJtOVmhq
	 lw2OTdW9zd07yFLhjstgCZsmAaiOsx6yU7Jhb5bb5og0exYAyrl4TB/jPEcAqjfs+aNHU
	 W17RJtpU1KTU3CXSp4kTUo/JmcXncmlHcYStPbhxfU6vgZPyAO6myNm5FqvdiLdtL0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A46DE1F0092B
	for <linux-firmware@kernel.org>; Wed,  9 Dec 2026 11:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org A46DE1F0092B
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbESZ-000000000fb-10t1
	for linux-firmware@kernel.org;
	Wed, 09 Dec 2026 11:41:55 +0000
Date: Wed, 9 Dec 2026 11:41:53 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: linux-firmware@kernel.org
Subject: [PATCH 0/3] WHENCE: valid LicenseRef identifiers and a licence
 listing
Message-ID: <cover.1796600803.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A distribution that splits linux-firmware into many packages wants each
package to carry the licence of exactly the blobs it ships. OpenWrt
builds about 150 packages from the tree and today uses a second parser
for the section rules of WHENCE on the packaging side to get there:
https://github.com/openwrt/openwrt/pull/27269

Review of that work showed that 26 of the LicenseRef identifiers in
WHENCE are not valid SPDX: they contain "_", which SPDX does not allow
after "LicenseRef-", so SPDX expression parsers reject them. Patch 1
replaces "_" with "-" in the identifiers on 74 lines; the licence files
keep their names. Patch 2 makes check_whence.py report such an
identifier.

Patch 3 adds "check_whence.py --list-licenses", which prints the path,
the SPDX identifier and the LICENSES/ files of every File and RawFile
entry, one tab-separated line per file:

brcm/BCM-0bb4-0306.hcd	LicenseRef-LICENCE.cypress	LICENSES/LICENCE.cypress

It reports only what WHENCE says: a file takes the Licence line that
closes its section and the SPDX-License-Identifier line following it.
With this series all 4844 files get at least one of the two fields; 12
files have no SPDX identifier (eight aw88399 files and the
qcdxkmsuc*.mbn files of four laptops), and 340 have an identifier and
name no file under LICENSES/. Link entries are not listed; a link has
the licence of its target. Without the option the script behaves as
before, and it still accepts the file name pre-commit passes.

"make check" (pre-commit, all files) passes every hook on each of the
three patches in the project's CI image
registry.gitlab.com/kernel-firmware/linux-firmware. The listing is
identical for all 4844 files to the one computed by the parser in the
OpenWrt pull request above.

The series was written with an LLM coding agent under my direction and
reviewed by me.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Daniel Golle (3):
  WHENCE: use valid SPDX LicenseRef identifiers
  check_whence.py: check the LicenseRef identifiers
  check_whence.py: add --list-licenses

 AGENTS.md       |   3 +
 WHENCE          | 148 ++++++++++++++++++++++++------------------------
 check_whence.py | 113 +++++++++++++++++++++++++++++-------
 3 files changed, 170 insertions(+), 94 deletions(-)


base-commit: f567178d07c4873df35be4c7ae6bf2f3d289e860
-- 
2.56.1
