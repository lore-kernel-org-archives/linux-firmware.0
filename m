Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722B0606A31F
	for <linux-firmware@archiver.kernel.org>; Tue, 29 Dec 2026 19:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWqD/l1U
Received: by smtp.kernel.org (Postfix)
	id 6CECC1F000D9; Tue, 29 Dec 2026 19:34:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798572847;
	b=R7sryHh5ZCmAjrY2T2ILQFybBiEf/A1t3qcs+3vgKWu5Meh65VU3mRhpYxFWNm1p2bjC
	 GjsqVV1kleYLq7WSYA4+NST9hbwM/TpFV7H7sZaVA1BWCk9hQpttAahdrKu4xKqfmLcD+
	 Nj/Cq9V9m0Z+VN4oq7PKjoidhhMrARlhZMGwN4aLTI/VJDKqhkcQVNBFqEFIzcOBqVxxb
	 zy028qtOR4yj4WOczfHFLKcvLD/6gpRNURuNEToGVVm91kNJuqyc90df36mC2ZBlooMb3
	 eO6dCLKNjmfMKnKCj+hw36womfgDr9n2JbHqj86Iow7Cba2gOi+WciuLdxbktHq3StA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798572847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FB2UujaZnx7xyqFt7QkdctGkqDVAqLl//m4Z7OPD7lI=;
	b=ik/VDdXSDit4z5TQSc0mX+NFIBTqwitIz7EFqGhCM5WAE/DmhlRpSq3IILZDxPG1c8Ir
	 ZFgVAUrupjI0D1N+m+vAhzUlLLnRgeZa/mCKf9faGupviuXrQ/MUy9zP+lf9FsQA2eb0Z
	 YVpdjShTe/HMSyPXtEiICANB7K1Kze/igJsyQDq1oa0tUAeHmzCk61vqWflfFbvCbd8yX
	 1t2w9gbU6o/htahGAvniohHT3ssiLOa9CShr8a1s62wANOHLwqWWUz22RYIRO2fIdpHbI
	 Mlgk338z/AiUAwmHLsWwUWI2VQ2y7w6aCc4Bc7GFkEA2pHamGdfcIURAUh8U9IZXLRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EWqD/l1U";
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DCAE91F000DA
	for <linux-firmware@kernel.org>; Tue, 29 Dec 2026 19:34:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWqD/l1U
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org DCAE91F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so60655895e9.1
        for <linux-firmware@kernel.org>; Tue, 29 Dec 2026 11:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572845; x=1799177645; darn=kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FB2UujaZnx7xyqFt7QkdctGkqDVAqLl//m4Z7OPD7lI=;
        b=EWqD/l1UoEpiboExDA9cytCxo80ieLB77wJvsz7FwxoYBoRwTKe8nWemU6w1T6IN1z
         RDEAlaajZTWpUkZZFIkgN1xx/xNdbZ19rV4siqHmru4mtZcVdLy476nqEA6L7Q+k2iRi
         iWeUEzbyctLLieN3sq6Gh6IySj19RARHbOe3CqXUe8Dhr/6FPnAJbNa9N+n4SnA2fo2p
         Zd+ohmsgEVGsd+8ZMMgraxUnjZ7ET+tD8umQ9oTE++Y7xPqjiQ7ejX1FwQlZ7yS0fuDq
         JbGjWhL1Q4+3AJ9WYI/uSMBHKhWY/JdS2R7VcG68G1hd7gLwjHEoPuNawYj8mIU9oJRi
         qAIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572845; x=1799177645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FB2UujaZnx7xyqFt7QkdctGkqDVAqLl//m4Z7OPD7lI=;
        b=kRch2AOf7Lw47/9W7pBRf1uc1xcgn1YeaZcvSZIrCLkv8nZVOj9aN/G58xv5KGvuF1
         yOkJyvWamRA3kg3Mp51Izr3XuBJ4v2uPmJHUD1RKNc+fmEqNHxEE2zlSumAMCxKqYYoj
         j715R04uWiFJs1r3zN/LRINQAQPBJTzeuENLQIfq/MsICYaXmRTnmAUnnOXx//OQhWaV
         iA/79XfLdxLC+uVjtWdiaTEaMfpNsg6eGJ0DyvWg/y5JqEeSDQCQr32FZKIKlZreHUcB
         zDYH9cInnEYrQs+AhJ+RdXfYL+DlR1OIayKaExPXZgDx8vkwgFZflQOOqAcl0Y7WfIkV
         JAeQ==
X-Gm-Message-State: AB4q+uGfQB38fdMmlrG3F3uuS+f1rAfhx5ln6CnvE/na1p01YnrlGnpS
	6dnSFNSxuYr8N5+92ZKVXzSZGSgnQ9zuE1MNZv3B55ow14hjmvOhOEvLZQJxzTrj
X-Gm-Gg: AZFdTZduJJRpY7dKpHf71CWq7ckH3aeh7lljfu4CwPv3mvKUs6lL9lj+0HU6VIs0uoY
	Z8URceybEu8IRxNUUmrBpyM5jr5vdW2qftk/8ZTAXUbB2UQz7tpg0kAk3lMyNxC+bagqf7MCUd6
	NebxaaHeou3pawAGJP2PPK7D6n4Bg+EG8d/Dbme0Am5Mr9H5ajdipIdlQ8FScyxiFMvi5qQ60P+
	GgjE1/PeXyu0QcInEgTDlm1YJESguVxrM0Mzo+LptUOhbeluyjKjQCLC6rvDPLQi1r00o5TS555
	UeuNqHi5P4XreZxDaYog700YGjap8V//YLEXeDuCARnZc4w6IwSZKFQFua7LOiHbG1JgO9fkYdy
	u8u7vNg7orWvkTQiOYX5HgUFDVobII8uMl26susz9WEaG5NYYrFpwzy2LBrXFWSZYnvDRW8Bvqn
	vxqI5LwZmt04SK9mS3uhxLJCV3YogKh05ZDxECdWXxL1szttQnBoRhquzlJiW0JUfEmaAuCRwxb
	b9LJkSApQYE4wrmVpDgBUC5EBDauEef0xfVPqzXPgpY0klSfQaoBb6LQyCp2RON5TJ7a7cWjsaV
	P+y0sL1NO6Of/6fur4bgUZBTkU4K4C9i2nfU0ek70WFfAI29B5O/W61HDRfuiUaU0DEEsv2EkUz
	hd2AgcddvSzU=
X-Received: by 2002:a05:600d:6002:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bdcf8c0407mr361339245e9.34.1798572845212;
        Tue, 29 Dec 2026 11:34:05 -0800 (PST)
Received: from rillian-arch ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm70989769f8f.56.2026.12.29.11.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:34:04 -0800 (PST)
From: Rillian Grant <rillian.grant@gmail.com>
To: linux-firmware@kernel.org
Cc: vsankar@lenovo.com,
	Rillian Grant <rillian.grant@gmail.com>
Subject: [PATCH] intel/ish: Fix CRC32 in Lenovo ThinkPad X9-15 Gen 1 link name
Date: Tue, 29 Dec 2026 19:33:00 +0000
Message-ID: <20261229193343.252132-1-rillian.grant@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The link name should contain the CRC32 of the DMI product_family,
"ThinkPad X9-15 Gen 1", which is 0005a981, not 90ef58cf. As a result,
the driver never finds the Lenovo firmware.

Tested on a ThinkPad X9-15 Gen 1 (21Q6).

Fixes: 934a7b3e16b8 ("Add LENOVO ISH firmware v5.8.0.7720 for X9-15 2025")
Signed-off-by: Rillian Grant <rillian.grant@gmail.com>
---
@Vishnu: was 90ef58cf intentional, e.g. for another X9-15 variant? If so
I can keep it and add 0005a981 alongside it.

 WHENCE | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/WHENCE b/WHENCE
index cac37a39..5f318e42 100644
--- a/WHENCE
+++ b/WHENCE
@@ -11349,7 +11349,7 @@ License: Redistributable. See LICENSE.intel for details
 SPDX-License-Identifier: LicenseRef-LICENSE.intel
 
 File: LENOVO/ish/ish_lnlm_lenovo_X9-14_2025_5.8.36.09092.bin
-Link: intel/ish/ish_lnlm_53c4ffad_a672a235.bin -> ../../LENOVO/ish/ish_lnlm_lenovo_X9-14_2025_5.8.36.09092.bin
+Link: intel/ish/ish_lnlm_53c4ffad_0005a981.bin -> ../../LENOVO/ish/ish_lnlm_lenovo_X9-14_2025_5.8.36.09092.bin
 Info: product_family - "ThinkPad X9-14 Gen 1"
 Version: 5.8.36.09092
 
-- 
2.98.0

