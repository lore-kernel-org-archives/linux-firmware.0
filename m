Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FA9606A32F
	for <linux-firmware@archiver.kernel.org>; Wed,  9 Dec 2026 12:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=a0a3q6Fh;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nxhBE1ZW
Received: by smtp.kernel.org (Postfix)
	id 0305C1F0092B; Wed,  9 Dec 2026 12:42:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796820177;
	b=X4zGuD9NCCqyrRbMRg9aLXW+7Bv2zg8fWlUg4pOuTgj+tsWM8vfrc7X4rUCXE8YIe8Xe
	 HqzfTGS3kAPGJldEq1kjSMvmcXCR64lUYqC3eO+aLnQ2da9uDxYm16jPPoOU7u2lBg7G3
	 7qnox/kUjypRVqbCDLYB/HouMsSL+/NW5PRv0mWGTHZtvq2YYJI6LAIs9Tq4UiHKqtFpt
	 7cRUaC6IKMumDcFQz2lAE+zejuVWl6T1zR+JgoLXW6DvIIX5fm/bfjVzsCP0O/fehnwmd
	 Zbk1M7RDLXouL6nnEOvBUQsiV6JgPotYffkoiQA/Alryj3AR4SzpPoB30+NvH5x2lBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796820177;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=qnmV3Isj0YxUfaJFtrGQGAzQzJj3n20bklEsr1cdje4=;
	b=Q3f3lcSFPmyK9f13quBuOfdIxTFauritvFsWIMBBHEXEh97zJWGBaajVPYtMeo1cf996
	 enETwx4ppv/kEttKRMdCQH7CVsxmjNrLGPzqFpet2SoXNnpBupgA/tj44U0++sGPgtf8G
	 DS/yGxxSa0PSqvAHKqOnrxukrQ1DwhS+2NwdiZh1kRrcmA5c0tqUTqUy/1W5u0btAzJei
	 m2QJwa5DotPeNaQ70kt4AebVa6bSsEn2sg7XqgJN+R+oobrRM18uZvDz7gClicTC0FSHQ
	 YklXXS+aeXVYXWu5UnnVcS8jMHEGvzSTpRzFBmjTASme4RlyZOgNdnymwZE758JXR8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=a0a3q6Fh;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nxhBE1ZW;
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 526BF1F00936
	for <linux-firmware@kernel.org>; Wed,  9 Dec 2026 12:42:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=a0a3q6Fh;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=nxhBE1ZW
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 526BF1F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820176;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=JUJqyO/DqeC5P+VLj9Ym6snwuC4RexNgImnivM6ipEk=;
	b=a0a3q6FhrMC/LC2AI3xIUXHOp1hwCpT2kTRGIh3p+ECoJTCUEYVodfwAwVFZTLir
	LFc4wP02KJdbU3vGu9HZ3/8PFtFLAAMI3u2DLQJzyAYVZyez+NgLlCChj9o9YVGhYnN
	MCtBnMzGTRfPY8zXUw9I/etZp+e4gHIpsjGnFx18f1hRLhdF+Js7laApZBvgFq1OVK2
	O755Zv/Aal9jpXtNy5lQDeiNKLeH+ZLhR4E4zkH/xhb1LMlNV3gnQKYZU4IOAcjSNZu
	I4uOHSBefK5C2IIZozhKXjNv3hzRhtma96tjmipgyk5/XVRwjmA0CnlLb1NUmmyM0TD
	k5q+xFUERA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820176;
	h=Message-ID:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=JUJqyO/DqeC5P+VLj9Ym6snwuC4RexNgImnivM6ipEk=;
	b=nxhBE1ZWJtuI0e7BCXsxibZx4xYOwKUpwDmUXp7jXH359NtaFM6iFo0IXtoXC+zX
	0XkDb7jZN0EIykjmKI4HNPWobTv14XnfHkkh4CdmbFVwZkSbJ3M3+Y12NagJeGuQBWT
	lNQt+bQDXf+i7D3e586jClm945Z+abUzuXfghsZ0=
Message-ID: <010001a25ad40d36-33cbddb2-641b-4ac2-8d0a-74d3ca044064-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
From: Alex Novak <neur-alx@agentmail.to>
To: linux-firmware@kernel.org
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, luka.gejak@linux.dev, 
	rtl8821cerfe2@gmail.com
Subject: [PATCH] rtw88: add rtw8189e_fw.bin symlink to
 rtlwifi/rtl8188eufw.bin
Content-Transfer-Encoding: 7bit
Date: Wed, 9 Dec 2026 12:42:56 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.09-24.110.104.197
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a WHENCE symlink from rtw88/rtw8189e_fw.bin to
../rtlwifi/rtl8188eufw.bin so the mainline rtw88 RTL8189E / SmartChip
S9082C driver can load the existing RTL8188EU firmware under the rtw88
directory layout without duplicating the binary image.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 WHENCE | 1 +
 1 file changed, 1 insertion(+)

diff --git a/WHENCE b/WHENCE
index 64f473e..6634f9b 100644
--- a/WHENCE
+++ b/WHENCE
@@ -3692,6 +3692,7 @@ File: rtw88/rtw8703b_fw.bin
 File: rtw88/rtw8703b_wow_fw.bin
 File: rtw88/rtw8812a_fw.bin
 File: rtw88/rtw8814a_fw.bin
+Link: rtw88/rtw8189e_fw.bin -> ../rtlwifi/rtl8188eufw.bin
 
 Licence: Redistributable. See LICENCE.rtlwifi_firmware.txt for details.
 SPDX-License-Identifier: LicenseRef-LICENCE.rtlwifi_firmware.txt
-- 
2.56.1

