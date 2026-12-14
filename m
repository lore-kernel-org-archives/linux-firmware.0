Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF84606A329
	for <linux-firmware@archiver.kernel.org>; Mon, 14 Dec 2026 09:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nCvO9uDA
Received: by smtp.kernel.org (Postfix)
	id 0089F1F0156A; Mon, 14 Dec 2026 09:42:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797241325;
	b=HwvoV4RNEDyD+dLQOgUEriK512wSuGCQaOgw0DEOprJ10q/0gTusrjGrpL7xLCoGoYsg
	 tKmUQKtU+9q82AgbYjXxfnDo25od5jd3hJYLApX3XqFdEylZGk1ymDyw3N1t1aAllzegs
	 ThMUFIkfC6vJRSmJ23j0Ms71McSQ+DAJ74gF0jWeaNvfOnBSil/JzMXTMw7Ll3nGKnG/e
	 +EGb2pgx9YNocb2rbG//QgTJokSPw9s7RH2nYaono7wfw38r4MsJuNHYnzbtBemu3/E9c
	 cJZNx6JPH2rHkwL2GjWNmd0SGEhyf2NSdpgN6ZpUB28OeagUvsE8GAw56O6/9mg+l3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797241325;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=KkNH4kFJ5BZSYgTweY0cycqCsQdpfC34D8Jbmqi1dw8=;
	b=ZwEkAxfNMDEI++YwU2O/0QiVqugbiN1khAkRARLDl+u9BEyqXwpUDXHuJEEdSCOXwIcZ
	 u0gi1GvOiycBsQfWKamlunfRdxI+Txnn3ImhKjmZg3ey6GStZYPk0w1RMQZPBVwG8w+Ow
	 xP02ZK/D33p2cY8028+YjkFF45/s8S+So0/5f1jmcWZk9Z+fw2w1/xIAVA+rByWUQ+Uzs
	 43JojuR6kI13XCaf7H+48p11eVUaciOsyNvV+QZT9W7hqwoqX8h2kS6ZNkMLJGfujNK5M
	 7pzJyRS6yBu3J1+qLuyi42mxFuDqZ6RQJYqFuJNqxdnYaf4SckM/LQvmquE71JXZnVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nCvO9uDA;
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 70B3F1F01565;
	Mon, 14 Dec 2026 09:42:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nCvO9uDA
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 70B3F1F01565
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=realtek.com
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BE9fxddF2979276, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797241319; bh=KkNH4kFJ5BZSYgTweY0cycqCsQdpfC34D8Jbmqi1dw8=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=nCvO9uDAcxfRiEduLsm0wv4xHZN9HrXHjj+25GsSGVC3ig+RPRt+/S0oOUI9+Qoc6
	 F7vrpz9ZMiqXj3vpkDsDMMrd2mJlkCKa41RV5x1+2TU2y6NKWTq7AlWUyK551xvvAZ
	 z8IpE0LvWHo9YsA3M1Y6/Io/0DO3HguvpBbMQHl/P7NKmcG0CmL0PsXpnxzkOokh0p
	 0pePbGTRxl98DT7kU2qsBe3d/S+7IqALE6nSrxJu3BkOhRhncKOY6jbixIPbOSNePS
	 uqmaFAJVo6d1Px76ShCsgpDRv/BaOF0XZUzvfed3kG97qZ86p8YMGGFa5Yic/Q8S6b
	 UuIR9Hvo19s/w==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BE9fxddF2979276
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 17:41:59 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:42:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:41:59 +0800
Received: from rtkbt-D520MT-K.realtek.com.tw (172.24.54.67) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 17:41:59 +0800
From: Max Chou <max.chou@realtek.com>
To: Josh Boyer <jwboyer@kernel.org>, <linux-firmware@kernel.org>
CC: Hilda Wu <hildawu@realtek.com>, alex_lu <alex_lu@realsil.com.cn>, Max Chou
	<max.chou@realtek.com>
Subject: [PATCH 2/2] rtl_bt: Add firmware and config files for RTL8723D BT UART
Date: Mon, 14 Dec 2026 17:41:59 +0800
Message-ID: <20261214094159.454829-1-max.chou@realtek.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,LOTS_OF_MONEY,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware and config files are for RTL8723D BT UART.

Release Version: 0xBAB8_07C7

Signed-off-by: Max Chou <max.chou@realtek.com>
---
 WHENCE                      |   2 ++
 rtl_bt/rtl8723ds_config.bin | Bin 0 -> 29 bytes
 rtl_bt/rtl8723ds_fw.bin     | Bin 0 -> 59756 bytes
 3 files changed, 2 insertions(+)
 create mode 100644 rtl_bt/rtl8723ds_config.bin
 create mode 100644 rtl_bt/rtl8723ds_fw.bin

diff --git a/WHENCE b/WHENCE
index 6dc7cb66..8af0a063 100644
--- a/WHENCE
+++ b/WHENCE
@@ -4627,6 +4627,8 @@ Link: rtl_bt/rtl8723bs_config-OBDA8723.bin -> rtl8723bs_config.bin
 Link: rtl_bt/rtl8723bs_config-OBDA0623.bin -> rtl8723bs_config.bin
 File: rtl_bt/rtl8723cs_xx_fw.bin
 File: rtl_bt/rtl8723cs_xx_config.bin
+File: rtl_bt/rtl8723ds_fw.bin
+File: rtl_bt/rtl8723ds_config.bin
 File: rtl_bt/rtl8761a_fw.bin
 Link: rtl_bt/rtl8761a_config.bin -> rtl8761bu_config.bin
 File: rtl_bt/rtl8761b_fw.bin
diff --git a/rtl_bt/rtl8723ds_config.bin b/rtl_bt/rtl8723ds_config.bin
new file mode 100644
index 0000000000000000000000000000000000000000..3959485a67ab27f69a976794b387e7ece20367e7
GIT binary patch
literal 29
lcmWGtt=uloz{4QG)G&!9;OHyKhthx7M>8(rzRAGI4*-j4390}9

literal 0
HcmV?d00001

diff --git a/rtl_bt/rtl8723ds_fw.bin b/rtl_bt/rtl8723ds_fw.bin
new file mode 100644
index 0000000000000000000000000000000000000000..3188a56992dc635cde54d93c9bd455c1b14dcaf3
GIT binary patch
literal 59756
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
AcK`qY

literal 0
HcmV?d00001

-- 
2.43.0

