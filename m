Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79359606A335
	for <linux-firmware@archiver.kernel.org>; Mon, 28 Dec 2026 17:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=HPz2pKp5
Received: by smtp.kernel.org (Postfix)
	id 723931F000DA; Mon, 28 Dec 2026 17:36:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=91.218.175.159
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798479394;
	b=xMp0Za5orZmKAXGym2O6HYgPUBS8H4MK2V9sdaGqYoy4HAhR6QuQQ8W39bjTFrY1VMfw
	 aUYHdFEkSZR2jzTQ3oEhpVZrSDfVxgq7CdI1a6ERLe6G03+3niT28AbSIqDB7kaIm2Vua
	 Cxi3hkU4lOtjYPbWYv58DpUFhh5cGx9B6JjghMFEI0xbDAbtTlHWqclWpmWIAGCf6o/Mj
	 r05NCT52hhY9KPDFnQ9qw6vdTU6Hcc4iKtlD8FTCIQSOQ0EUOl2T0v6mHsTbhZ8crlMwJ
	 kx3hwcLcdud9dRgdo1q41dnee1zSqd/5VAY/sEV7vPhjzBR8Bvyc6qaeqZwKP+g/t1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798479394;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zi88tGNl1aarLOYZFfohOQZJd95vC27FNyRgmPmzsec=;
	b=EgFQ+3Sl/yqIm1rAEGd34/o84AA8fWMVAETxpdw0WFe3/qqPkvBVgIwLpTMZukzDpZWa
	 kbYAfJNLsBMbBnuWO0imTUC5J3rywOiKuYUDi5z6Qx0Ek3+EXMD7yj0hWLRZ9N61f5bLu
	 o1+xSJQusRdYNyLPNNEFqyojE0OGRj/ev1G/ti7J4Nqd29F2msLQ3yMmSIo8oKkOo5erA
	 nXM8Q8voRf7ctXonjT/wiuMJ+oSynNJx5o/0rgZv3k0r1HOFBamrhM1+7WjjNI/Mkhi1I
	 4S9ghDzJOFn48BBWCehIrnY3tsYMugSANFIPiXrS1np7F0M9nMxWUeJ2KtkhpKFBQEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=HPz2pKp5;
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	arc=none smtp.remote-ip=91.218.175.159
Received: from out-159.mta0.migadu.com (out-159.mta0.migadu.com [91.218.175.159])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C1AE1F000D9
	for <linux-firmware@kernel.org>; Mon, 28 Dec 2026 17:36:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=HPz2pKp5
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 0C1AE1F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
X-Envelope-To: linux-firmware@kernel.org
DKIM-Signature: a=rsa-sha256; bh=j88uhdoUYN34DUlFbSRqxhrjVpANGd1xkrBJK3J5ZoI=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798479390; v=1; x=1799084190;
 b=HPz2pKp5Qf/3yAePtpR2eMS89ZYCmNEjtVaY1e5HNQAE6NLESr/yeis6G+I+n3QhK5KHMqln
 I9JnrP2u6Pe9RhKxrSRNA+Xx3fW5yxBfeRBT5Cj5WFmzfoT1xwQEdgiBZqalsrX6YCRf4xFQ/L4
 r7rSgrYNODAwK9Z0f4f4vDUlFJRAciewkCyWZiutXK0C8qrbhZyU9gJZeJhn1KhBI0IT4ySVRkc
 IEirQrtGpowae/s5/wWZNcTM8b+s4CnuKUCxr1SQ3TmJVrc7xiWEECPZ6+jKqXLRhCssOsqvAxz
 i8PDY0auViG6EV8UuojOS11Lp+zIEdTnPPDHHkdWNd1PA==
X-Envelope-To: linux-firmware@kernel.org
Received: by smtp.migadu.com with ESMTPS id f142cd7ef700d3d7;
	Mon, 28 Dec 2026 17:36:30 +0000
X-Mizu-Trace-ID: f142cd7ef700d3d7
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Drew Noel <drewmnoel@gmail.com>
Cc: linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-firmware@kernel.org
Subject: Re: [REGRESSION] mt7925e: ~100ms latency stalls with firmware 20261126113102
Date: Mon, 28 Dec 2026 10:36:23 -0700
Message-ID: <20261228173623.9144-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228035800.92610-1-lucid_duck@justthetip.ca>
References: <20261228035800.92610-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Drew,

If you haven't tried the patch yet, please don't put the whole 20261224
firmware package back for it. You noticed it changes the Bluetooth
firmware too, and two people have lost Bluetooth with the new one [1].

Stay on the older package and add just the two new Wi-Fi files:

  sudo mkdir -p /lib/firmware/updates/mediatek/mt7925
  cd /lib/firmware/updates/mediatek/mt7925
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
  cd ~

Then reboot. Linux looks in that folder first, and your Bluetooth
firmware stays as it is. To go back, run this and reboot:

  sudo rm -r /lib/firmware/updates/mediatek/mt7925

If you've already lost Bluetooth, go back to the older package and shut
the laptop right down before turning it on again. That got theirs back.

Devin

[1] https://lore.kernel.org/linux-firmware/CAEu19-TQCOLcb_=4WgADC3PGcUdg1G=KaS9LJxJb=z0_Ms7_xw@mail.gmail.com/
