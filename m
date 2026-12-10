Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6016D606A688
	for <linux-firmware@archiver.kernel.org>; Thu, 10 Dec 2026 19:47:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id 515FD1F0092B; Thu, 10 Dec 2026 19:47:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796932064;
	b=O8S/TmDrmz1cCefBr0x0QVI8tRXx26WuG2TxykjAhwrPwP55Q4imvAHneGgAaSoEmr45
	 7w+T/lsZGdkXv+oUvI6ef+RKdAmdOVR1bi3GW50iIKXJsxpaChJhRgGay4wyBMZxGeZKU
	 /myrxitCcvGDN/sHPg+93WRMtDapVCx4fdqZxjMETnlHm7Aowx8FWtWRDOEoI8ozsvKJf
	 QSP7Aq4nfLRUIYsW2xz+zXbWsjeEacwdDYfD34IzVJ4ofJvk9eD11PAZyOTKN6YS27oK+
	 LfaQtqX4Vjn+WIL2BCidrfonmBHBG1r7XbIUfX0r1LJKgeFMIMlRyJRy+S1525rlSVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796932064;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2hW4hciA2l4T0GscnkrlfT/Dt4qQpub2Vh2tupxn1X0=;
	b=hSih7/4TyN3c0p2D+AZUAZaWRkjQ0wE23XI+n1BWAEZH8LHOi1by16xuBcvcfPZLvJJk
	 nv3M74cRstVFP6rt6n6bWLpZgtpsdF+seFG8iWnaIZhgNNS+6UiskNc5XVRZpdzxAkjxi
	 3FeXu350xmXtPd1/z+vEd1YGUwmRCVtLb2wiNVXdIoa2LWCsmMo/NaPEUn3PNh6JACPa4
	 q8RSd7R8swANNfBOib4+O2pIG6vlvw2UMfzS4R6n78ehgAo2yTopgWzo3PNeQ5tRbH0pD
	 04pnH9vU2OgjfxpqWPFuwohvCKkeTkrQqkIbTzS+libbErJ9Z7l/SsHapueOVITTvpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1CE31F00A12
	for <linux-firmware@kernel.org>; Thu, 10 Dec 2026 19:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org C1CE31F00A12
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbiWD-000000006UT-1SQV;
	Thu, 10 Dec 2026 19:47:41 +0000
Date: Thu, 10 Dec 2026 19:47:38 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: linux-firmware@kernel.org
Subject: Re: [PATCH v2 0/3] WHENCE: valid LicenseRef identifiers and a
 licence listing
Message-ID: <179693200564.2252815.8715901591275091337@makrotopia.org>
References: <cover.1796930126.git.daniel@makrotopia.org>
 <6d469498-734b-4c78-8d7e-00ab0942b552@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6d469498-734b-4c78-8d7e-00ab0942b552@amd.com>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mario,

On Thu, Dec 10, 2026 at 01:29:10PM -0600, Mario Limonciello wrote:
> Patches 1 and 2 are merged, but they threaded really funny.
> For some reason patch 3 didn't get forwarded to ther robot, maybe
> related.

Thank you for merging them.

Patch 3 depends on patch 2: its diff uses the lines patch 2 adds to
check_whence.py as context. As far as I can tell from
contrib/process_linux_firmware.py, the robot applies each mail on its
own on top of main, so patch 3 did not apply and no merge request was
created. Patch 3 of v1 went the same way. The other patches each became
a merge request of their own, which probably explains the odd
threading.

With patch 2 in main, patch 3 applies as it is. I will resend it on its
own tomorrow, and send dependent patches one at a time in future.
