Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD8C606A32D
	for <linux-firmware@archiver.kernel.org>; Mon, 14 Dec 2026 09:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=hADVbWXp
Received: by smtp.kernel.org (Postfix)
	id 482A61F00936; Mon, 14 Dec 2026 09:41:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797241278;
	b=MDGz4z1WxGUSMPV7z+GkbvDbPOysZ97AI9eYYFEufx1d4+R4uENDDPkqJtqlW5x3hGRs
	 vKDefgL/1I5d2TxWk2dZxuKenC9ttmTiGZwkWqYCUvhdLdLRwO/k7ymGI7dgBNYXX+OFO
	 cOFEG6GUCikM0BuQjq92yJyqB2IDLFapL+7/ejvuwalqA+ih653nrMXrGmxyzUeTD2BX8
	 7KkXOmnjKf0WqsSOgJcjROI9v4/6xPowLLecVCMt/apVaIRU/tzCh5KaIxShMko3YNRF1
	 cSSuGWLwP/isf5eZRTMmFUzDEtQaQIR+tasB84pSk4U0cNh82w29CUpnOxkIwQ2E9HQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797241278;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=5uBYDwRrMezmkJQokOB1f9TZCneEoVaPL7+NU8Jjyzw=;
	b=WalIak6ihK5ZjeyRFnEthw5OY2/AuhSQ8YkhM92zzqKI/TgjMjLzGja6YDcXIrVeSmfT
	 dU8vgrIUK/XNst6yDOdKCz5cAyCjcR4aElVaYeA9uA9p1Che8uStiF8UZ88pXLiDJ89jE
	 kroTpxY34dl+tXfdkHX5rHJa0D+OXJVXVgM/9G44spOS2BOUgmUtLWcxHD5mVv1CvtLs9
	 RluzO0sHZm40fsfrtOKNXgxCEWwRYwdh46MqYzDM5zlG6cRqJ8YFXnRu+8IdeaBxHcvQR
	 TquKY8K4ETIWb0b9SijQfgqCB5HbRSBhOcopuie7/fLyUrcgVaa1KpZNMTwNAzVtiYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=hADVbWXp;
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 192DE1F01566;
	Mon, 14 Dec 2026 09:41:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=hADVbWXp
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 192DE1F01566
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=realtek.com
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BE9f9iN52978841, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797241269; bh=5uBYDwRrMezmkJQokOB1f9TZCneEoVaPL7+NU8Jjyzw=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=hADVbWXpwFvkJnENJ5AxIeCJwNNPkxfeP8iSu4DLKJN8DrHFGp4lKLRvT2JdoSDTq
	 ufM5MIFcHHTYWeQKZElVzYNhE2Ai0FzL/xhSeISAa+4xzkR39Hx1l5U5MG66WtQsUI
	 FwgX/9114tnrHvd01xx6mc5n9i57xgB9ngUOOGF/O3ieb5V+yGBhZOQwrNs8f847I0
	 yYWRlKG17v7wlpqJpIClKIcryM0QpZtdajdYxztt77I68BsMhfWfexhxSdjH76wi8B
	 /r+Jla+jWX1O1c1Zix13mFdady9QTLK9Jn+rx2xb8QIX/VB22ovRphqGLQISOX8EdI
	 RIhIAqiPO3HhA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BE9f9iN52978841
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 17:41:09 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:41:09 +0800
Received: from rtkbt-D520MT-K.realtek.com.tw (172.24.54.67) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 17:41:09 +0800
From: Max Chou <max.chou@realtek.com>
To: Josh Boyer <jwboyer@kernel.org>, <linux-firmware@kernel.org>
CC: Hilda Wu <hildawu@realtek.com>, alex_lu <alex_lu@realsil.com.cn>, Max Chou
	<max.chou@realtek.com>
Subject: [PATCH 1/2] rtl_bt: Update RTL8723D BT USB firmware to 0x92B8_07C7
Date: Mon, 14 Dec 2026 17:41:08 +0800
Message-ID: <20261214094109.454765-1-max.chou@realtek.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This firmware patch update for Realtek RTL8723D BT USB.

Release Version: 0x92B8_07C7

Signed-off-by: Max Chou <max.chou@realtek.com>
---
 rtl_bt/rtl8723d_fw.bin | Bin 52080 -> 55956 bytes
 1 file changed, 0 insertions(+), 0 deletions(-)

diff --git a/rtl_bt/rtl8723d_fw.bin b/rtl_bt/rtl8723d_fw.bin
index 0997fd766c2a25beea7b74d1c09d14ffdbfa6cf9..0aaae42f5995e7a760ce4d443c7fb8adec119a0f 100644
GIT binary patch
delta 13175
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

delta 9238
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

-- 
2.43.0

