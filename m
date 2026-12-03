Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D587F606A330
	for <linux-firmware@archiver.kernel.org>; Thu,  3 Dec 2026 11:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZeYNjcQ
Received: by smtp.kernel.org (Postfix)
	id C7AA01F00896; Thu,  3 Dec 2026 11:20:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796296833;
	b=UriXMpeWVsH+W9OuLNpQ/DgN9iv1FWapPJaHNadGvdv4QnDqFZaMOaqMZsGPhl4o5zg0
	 ktv+wFP8C7FNq8rjSh3dyV613Ko7VCd/WHBK+ET9tyIvvCxLorIETh5s11R0tiybg+MkV
	 hBW/WbKr/5kpaRKBTQmgw1DPunc80Qt7y0pSUc3yGk581r4BDgkuUwxgvofUBwJ7756c8
	 0P7/KwQHnrW7UnGaT4Y7ar6sTQTTYnn1C9KVcuXw1tewoxA9GLafV1ZToCjg4dNr1xZD2
	 PKOus/PdsYxnvSYye6k893YeEqd2vZWsDN9ePWa061O8N3Xc6mYEFRxClL8gZ9Bmu3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796296833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9MWsHKfpj/tVrCt7O70ENJ15n0MUI2rN4l11VhZ/j4c=;
	b=F8IdF3uf2Bvo7xZImDLmcPKBqvUrCcMwWGuP366NF0VqE8f+J8ZISC0c+2zv0rMLg76K
	 3vYidHHQcp5OV5ceV4blrA2G1pnveMz4KTqv8iEwtg7eriUT1aIJbmz/CJi52THplbgE6
	 E1Zy78fovBwkymH/VfuszGKauG1PbCiGgLtFA2rvk6Mvj/IsQog4+l7xBOMGOEjbUFqWU
	 LyqvB9M3YO7DbzUv/z+sWDNUOUzyh3R7ROaur+Z8PmV2tDDfp7OVeInJnPustyfJcA1kV
	 w9a/MUTGL+qidVeyMmkKZSdpKtoUYcoRyJstnY9JubUV0yLxOtp6uPXWNDUMSm2+ZnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZeYNjcQ;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E5FA11F0089A
	for <linux-firmware@kernel.org>; Thu,  3 Dec 2026 11:20:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZeYNjcQ
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E5FA11F0089A
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso143771425e9.1
        for <linux-firmware@kernel.org>; Thu, 03 Dec 2026 03:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296831; x=1796901631; darn=kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MWsHKfpj/tVrCt7O70ENJ15n0MUI2rN4l11VhZ/j4c=;
        b=dZeYNjcQ7F6ANzBAigS2F9Qs12EX7bQagQ6pSpFwthLgjl6iA5roAl/fph5fpXd6Iw
         szX9U1qAK9/e6XJRPoA9BwBGA75JjbVCvTB/t3Ov4iGU6K+BkpyoevFrGsVwR6FXATAj
         6Uc3JJhPOK5q2RZuPy4Uc3ZaLzDZSRwVVZlgPPuZR2C+p4R+AvviUCku9UlHQyxHt/uR
         5EB+kgz3gINyZPafZVEyRJ/i94tdUpGF1gfKsf4pr3HmwRQ4DqP4PJngZWRWp2BKN2Jf
         v9uiS2Okn1kcaMhIebch4wn3hLlmaAWS2LDBLT0E8SACtXaCochqChbcM2QvizRq1o/F
         QbJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296831; x=1796901631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MWsHKfpj/tVrCt7O70ENJ15n0MUI2rN4l11VhZ/j4c=;
        b=jzH5jtGWx7MNmXINUQgpWrLRrhzxwcXAKvf5ymvSrfAajyfPBw08xXQv34Q9wvon36
         jlaDZS1uEjBzzRCbkGEmGiaRpVtqm4DAmkuMhYCgHze6kcOeSZ/6sWBy2f+zPO+VL0Pq
         H2QZNoEVchR3U0x8B2KN3tj8s5UaE9TEObyyfi0MJ8aWK6MnyJbNAKGJW4EBy9DIrRdB
         uvUL6HjLnONSH7XzzsX8xzkEzGHv3nzNGDQ3G0Ls61GfGI7DRPpU20dX8ik4DSJLzArh
         7ULdwXPJxcpPzODs0sCOtG9IDXZ5Itr3WJeDD7+e8qr9k1x5780Ieb0V9eaL6o0qFs6A
         NGzg==
X-Forwarded-Encrypted: i=1; AL+hErFWLUMo2VQIqCmF8NMjYvnElUMeNmUcNDPBkB0qpyrNfC4aHb7ucNv/MBlKz+F/jwl9R7+hn8LjY/eztyjFTg==@kernel.org
X-Gm-Message-State: APuU4Z+4cN8z2I/CSlYvvD2+OXZEGFuRiDVtxpyTccXQ4quIODK9fgPc
	arxF+WqZ1C0af27MT26e85yK3iGee7ug7Uan9ktiSyz/ntQLRwiImK7B
X-Gm-Gg: AZFdTZctsiP0SFP5XbQ/cpQqDoT3+ZMB2iVMB5MBk/nuhVukMzLv3w2V0HDaWYBZDXy
	6CxxLP7aNPj8wsh+ke6ods5pGzyE+ws9j4Y8/zvnNmwi5wj5iENkilWO5VQdbM+MwFGEtqq57Q8
	1cvST9O+MWWC1clN7KP4NJ+q56OaErNplyRkMCFrlle5p3Kd+GeqFAzNVBkXncSGFiDa53WGVxx
	L1gD+qDrKTGRRBDJmZbPq4QcmbWRi4r4l6lD1WpP2TS4vWvISHkr8NxivwccSXCdiGX6UgXIXS+
	JKUBWITqJ45MfgmVM894JoMZ1WOgZIm48DLBcNA9q8TmUilh3oRNjleCx1wz4OVNEmooMiK2mk1
	Md/sx8hk7kusZS2Z7iOUhhHNuNRk6/5EK6WAe3APMtljmILg6yOD7u3YtEvTCH+r+zB2kMc33bF
	3r1JKQO2jIy9svsKAHet4yIXVD1AEhHP7zI2b2ETERp/w1p1lC2HFcJgUkihIATNHWCHKGWbsau
	C1bBtk42U7GnaTiYSEtfh3XtipuUaNTWHHksrJ9N1VDtKj40z5Us5xDDBPBlq9qFWZC7MZZnSPi
	gMvl9MSyXPv/hCfC9oC3xVRHwK4NSQdkhLICdqkGDZXPLQfycftLnLBiJw77dfxliuMyaB7A+M9
	PXPWC7bbSGDLGUKrEPdiCuGWa53kX2h88JI/ADwCtOkUxiEezUVzmaJfe0rv/gnVUcyvK9O+WWO
	+AesJQzyvvMGmlDTVuBuzBvsS23unc5N8D1KUsVEHC8kahHSMusQOwcw==
X-Received: by 2002:a05:600c:6296:b0:4bb:c0b7:6caa with SMTP id 5b1f17b1804b1-4bbc0b76d2emr263008165e9.7.1796296831303;
        Thu, 03 Dec 2026 03:20:31 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-44ee-992b-710c-ec8e.ipv6.o2.cz. [2a00:1028:8388:a84e:44ee:992b:710c:ec8e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1180869745e9.2.2026.12.03.03.20.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 03:20:30 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Max Chou <max.chou@realtek.com>,
	Hilda Wu <hildawu@realtek.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-firmware@kernel.org
Subject: rtl_bt: newer RTL8851B BT USB firmware for linux-firmware?
Date: Thu,  3 Dec 2026 12:20:29 +0100
Message-ID: <20261203112029.67332-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Max, hi Hilda,

I have a BrosTrend AX900 Mini USB adapter with an RTL8851BU
(0bda:b851). It is sold as a Bluetooth 5.4 adapter.

With rtl_bt/rtl8851bu_fw.bin from linux-firmware, last updated in
September 2023, the controller reports version 5.3:

  Bluetooth: hci0: RTL: fw version 0x048ad230
  Bluetooth: hci0: RTL: examining hci_ver=0c hci_rev=048a lmp_ver=0c lmp_subver=d230

The Windows driver on the adapter's driver disk is from February 2025
and has a different firmware for this chip. With that one the same
controller reports 5.4:

  Bluetooth: hci0: RTL: fw version 0x01e72405
  Bluetooth: hci0: RTL: examining hci_ver=0d hci_rev=01e7 lmp_ver=0d lmp_subver=2405

I only compared the reported versions on Linux 6.18 with btusb. I did
not test any Bluetooth 5.4 feature.

Could you update the RTL8851B BT USB firmware in linux-firmware?

Thanks,
Josef
