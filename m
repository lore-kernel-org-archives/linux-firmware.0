Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF5C606A31F
	for <linux-firmware@archiver.kernel.org>; Mon, 28 Dec 2026 17:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=o0VhfoML
Received: by smtp.kernel.org (Postfix)
	id 407221F000DB; Mon, 28 Dec 2026 17:36:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=91.218.175.159
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798479400;
	b=iwA5KgoIYt3ZlrQQjQlNUlNYxgpqfMplVR3d0d68Etk4n78U1iCFHSgR61kyvKUlf1hy
	 4lE0juaJzYid0bSatEnhqRvHTPGL33NslkNaWcHoqpuDaTdnuUjAP+TUtM+qtpBfFgi6j
	 lFDNoWDa9MJthtTwOJ+Ld5x/rHfBbho6cx9cCP8iuTHXX8EfbVF5ceh1f1hIC+s8zg2yf
	 WCs2V/l2Nxzhjtdm9fvSL+wyjUdYmMUxFw89Oed6ViH8ISpj/zeuO2dJWR4FI4LdHvAnY
	 C9edpVVkzFOw2Z7g1Yf2yewBNZZZxkFOR8XREkvfTLCLIcuNbeyAPZ75UdmPgjyJi6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798479400;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5zRP/P6RF18HImKdWD+cOXxwHytsx62ZjKrubTSmcKk=;
	b=KZWMJdqSI8m3J/bNWvjdmxfjwAeREwc9M9BoAP7jf5tf+h0j7nIAAsMxBX3sKfXEdwTL
	 czdBKtTxOhznIxxrG0LpTWR02uMJdFrdyJIUaJ5lSAM4fS83eK8x+nnh9I/HSAnzXRWU2
	 dglNL5QrkHKiB1BD0IZO50mEHpwbbQsnddJL4SrtIcKTBOh90rN65Cdupn060e2xFGfNc
	 jf4PwD2Ubjyu8h7XVaVg1WInzxku4n1261Sj9SEH4kd97uRzzmni7QMh6dPqhy6k/O+Jp
	 PIK82KGfo9vQBQsGGigLZ1jQm1JGff5f61dTevfnGRINs6nkD+52k/SAFjQCA7b8m4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=o0VhfoML;
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	arc=none smtp.remote-ip=91.218.175.159
Received: from out-159.mta0.migadu.com (out-159.mta0.migadu.com [91.218.175.159])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 39B4A1F000DA
	for <linux-firmware@kernel.org>; Mon, 28 Dec 2026 17:36:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=o0VhfoML
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 39B4A1F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
X-Envelope-To: linux-firmware@kernel.org
DKIM-Signature: a=rsa-sha256; bh=tBbZeOiTwr33rzqJEKcyunmCRE6fBPzTSlot/+PjwD8=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798479398; v=1; x=1799084198;
 b=o0VhfoMLd6OYX/hhNCvPfiTORLgjwEYqDxe9x7RBHw4cjnft3M0CAKUOQk0SpRhFIqke0Mjp
 m2WZ+gy/rsGyPpEcOy6jbde5mOuY8/5alzyPHqYWnr4Kwqsqzx/jP2khi/EYn3FRBRsgGsbFlT3
 uyEvwhoyBmiFDZu6vJPL6WH7P2YnAmcpoVC1ne9POVGiHIj4955kMevjeSDZj+fIyjcq0qwo+is
 Id0tI6m9KQ3MBotvvrW496SNCxZLaN++Drw5eL8iR1YhrG7oDK02uCGWuB1eYeXHh/XtEYC3Bsx
 dibggV5ZhYaHeb0LIUEsqz6LMXfCklTCzXf8s0W2rnsOA==
X-Envelope-To: linux-firmware@kernel.org
Received: by smtp.migadu.com with ESMTPS id bd91137c4b3b9f72;
	Mon, 28 Dec 2026 17:36:38 +0000
X-Mizu-Trace-ID: bd91137c4b3b9f72
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Jared Cole <jaredcole@umass.edu>
Cc: jb.tsai@mediatek.com,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-firmware@kernel.org
Subject: Re: [REGRESSION] mt7925e (14c3:0717) Wi-Fi connection failures and slow downloads with linux-firmware 20261224
Date: Mon, 28 Dec 2026 10:36:31 -0700
Message-ID: <20261228173631.9158-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228053625.95448-1-lucid_duck@justthetip.ca>
References: <20261228053625.95448-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jared,

If you haven't tried the patch yet, please don't go back to 20261224-1
for it like I said last night. It has new Bluetooth firmware in it too,
and two people have lost Bluetooth with that [1]. Sorry, I should have
caught that before I wrote to you.

Stay on 20261124-1 and add just the two new Wi-Fi files:

  sudo mkdir -p /lib/firmware/updates/mediatek/mt7925
  cd /lib/firmware/updates/mediatek/mt7925
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
  sudo curl -fLO https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261224/mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
  cd ~

Then reboot. Linux looks in that folder first, and your Bluetooth
firmware stays as it is. To go back, run this and reboot:

  sudo rm -r /lib/firmware/updates/mediatek/mt7925

If you've already lost Bluetooth, put 20261124-1 back and power the
computer right off before turning it on again. That got theirs back.

Devin

[1] https://lore.kernel.org/linux-firmware/CAEu19-TQCOLcb_=4WgADC3PGcUdg1G=KaS9LJxJb=z0_Ms7_xw@mail.gmail.com/
