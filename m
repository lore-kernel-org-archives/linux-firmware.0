Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E71606A682
	for <linux-firmware@archiver.kernel.org>; Mon, 28 Dec 2026 16:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxW2Ur+E
Received: by smtp.kernel.org (Postfix)
	id 5ACA01F000DA; Mon, 28 Dec 2026 16:04:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798473850;
	b=dANh6bvKTxMMFCUZi7J5lgRG9hQeQ1Z5FPv8CKbHOx6mDQEDknb/lI4kzKihCl81Uyoy
	 UQox/gSMOY32F4C+vdXFVAT9XMkIPgN52QEHDTNuDxPAhM3RmhBJbgygx748n0xlitEfk
	 aKdG/VOrT2mnAAE8FNHqKwPczzNrojuvhJz3eVFUnIsXBYI0zArhT8GL9huBxi8xpy64d
	 MwRhiJumCLGl4Z/s89pM0TBwoeEweQRudaDe1USae8IoKIqn0z2svjm1yZ85cuxK+X12n
	 dcMoQhxwB0vWpxwqO6KXOka+ez72HjX4i0zeuPdKQvMSu5c0IyvHDoP6dE4GyVyF0aQ==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798473850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=;
	b=QvkQGCOgIbhJRwll8Pdtkg09dGGxsxA9HmYBYmigMyquoHMA+EJ7Yeu8PtKaFYkmY+/t
	 UR7cloofuYQBmjjd1aAnIImd/OahfW6psQ8ndKySyte5FVXe1m3oiMz3Au2UkiQbnu3go
	 9aFd27SZu9RirUdtes9EAXcIgqluMOHCNkZbu30YHVp5NDka9Sf+blNKrJnAywi0prsTz
	 /ML/FpHTnK4XYrEKYPLdbAKqxuloSLYYxKA/QnZJXzt6vUkjtJS/cZcGWhvQgj2ELbKAK
	 hnvdfC7yFcXGohFasm01ummkJ0P03wirAhxeI5LLa/LkpyP8iEoL1N+Hof0Q3bMT8rw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxW2Ur+E;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B20B81F000D9
	for <linux-firmware@kernel.org>; Mon, 28 Dec 2026 16:04:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxW2Ur+E
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B20B81F000D9
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso10643578c88.0
        for <linux-firmware@kernel.org>; Mon, 28 Dec 2026 08:04:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798473849; cv=none;
        d=google.com; s=arc-20260327;
        b=ZS53tqiGKseKKQlUqVRuCy+NjsteMcnw58eL4pdRYL3XLD9jjkRB7s1cR2oSzBazhm
         dvkLCQWVzpCSLk2bMy4r0dLV7g2TI4c78Rw+S2DY+edbNB3iQvzIbVZ/x+R2hxwVDmq3
         R8lDunsAxFPOLWlQrUMMkS/Z64VeDIdHmApYPwDj/jY6dKWeklRRRfVTNsgthdTFM6KW
         INWYu9ejNwiqg3+I/5stdjvxm8n0TZL7oSyfm8DH5Y0CrXOCv6BGEKA+Jb1GkS/29yOG
         HDE+d1NUx+5IWbuIhPTCpEB0yjW4d1RaH+diPvlqv+dfpEad3I3IVXKZmsuwdNpc+Jcq
         GsEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=;
        fh=RZbPvKAsR6wmDUkOh+WGXuaW14SOI0Q5gCVUQmquvn0=;
        b=VZZDDxkdUUkv2vOxovRoU++Xo6D2jilmVDS8vUxGB4QOIIwmAH+DF/lzArKYIF0tjy
         EJ/HcBGFm8gNFtpFmg1g+hCGMT+sotI72a3QurOv1m647wIczckdKu03yE0S9lf0+4xJ
         JZifTfGmKSXPRV8q62EmQQjEoVdPE9RXlWpHT6zAYu+X6mzgT6aqxZtRPZcYqUorqv9Y
         qcBlMEn5rnwPIcFlHM7jPW6rfZgLCQgj1oHgk26489xwvpruju3T9Vcj0Sf0na35i8Z7
         0O61f54Q6sFCl7cBP1ohW+LT5w4h4hwHJMjDtqDN0P/Bbud6dlQuwpIRNmp3XC8Gnqyx
         2NfQ==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473849; x=1799078649; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=;
        b=CxW2Ur+EGWGa4Ra/F40eXkHSbjJ0ytLsrUY59oE4sem1+UMK10IadsXC9nQyW/oOId
         FBAw94d34fiJ/xqk6yWee4qOurKN8JOzrMzxuLLW/lfHcbUyhejYMqhMfC/2fc3oDSQL
         W8y9sY9L6Wh1ucmYPhqjKFEcovgfUu57N4qC5n+ZsGSrhHla+pDMFfWeX5wId+tCqK2j
         mAjHaotuqD4hjNBA4noLRmsyN5UMDMmUFrxzknFog5OTng+SsVyBxCi9qSE+1Sg36moE
         8RH0Wgb7OuomSs9nwrw+RPTdKx7JY3OFJNVO/Jw4rv5jHiGv0JeY87PryhIHh1eidNH/
         U/nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473849; x=1799078649;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=;
        b=h/RrN0d5vX/HkpC/MZ91dHn6dNF8TZGhGs7yXG3QhZKu5zDXfY+wyMg1cTybWwTtJD
         /yqXnqB0igrv8/NkaWmiBVYXFSsHpsBEuuXrdQrAjP38B/ucM6wbSZRj9nXz15IqawuV
         OPuTD47u6cZrLgbzAhuFwne/6lqbDiesw0/Wf4LdPlxL5KwnkNLtz3NiBKZwdYo9kvOh
         TkO6HIp6DGYw0uZMdgOk7B5FYKNAwfDYcUNg7oscZk/aA7govPpo79cTP0EMnvp1dlWE
         ssMcAlZjmPslBPYnGh0b4ozKqynJ6Bau0EwydRotQolf7prwatsqRYdzmc48IHXqyL0h
         XkRg==
X-Forwarded-Encrypted: i=1; AL+hErHYaVc2snfgnKz387cLk676MnW3UIvvxNl1YVxf2FP0GmIiJJNpTLoRCHjlh/AUJ4UWWV9SFxem5oS0R1v40Q==@kernel.org
X-Gm-Message-State: AB4q+uES5CEJDQ+zOK0iJ1YsvxUCQAAPT39SlRu1oz7+3rCqkGmwBfus
	cXaYyaAKVr8oKZO39X2Qi0zv/v/SnCbljtLulZFDq1n7XpwhAzsLLLpkDBqgrKydGo/qE+PdH4F
	IQgZnmITBJY+5MSLS8iNxJg8oB5qjR64=
X-Gm-Gg: AZFdTZcZL2IgrGbn5WVwzUpqDSFCIcsGNnfpu/0UTszNjUr88eu1UPoWnJiCJ0cmRg4
	hvO5YPonhmvCHLyf30vQsZQSNgZeLtYerEXjGG3U2iIS5uHGADXhiRFTyaGPoWlkxIdVIBph1t6
	OLQNZiqD4YZQxVtL2y0bfpngiYHmpmQje/nIz/SOsI7WWlCgug4Wmora0+QSdw97AJjEWHgoZub
	fnu32HCuQP9R4l9KdSTVBMu0p3oNYrBIL4h8pGn7SfpQT9u6vioGoIBpr7lEb7Qoe97yasPJlcc
	EnZN6VnC59lMxPLs1XCWgZq9gG54gVBUOoYdG2p8Iab6CdHhsaONG3Dq49E9F7KM7dPRqOx8mXp
	QXn+w0Nu7kKHfcPL3PqEXkBpH+jO8Lroc/lnzDezE2yWsqN+/3MrdVUz57xqxdVYqiRT0/XO5Ea
	iCGEDY1CKODiRiGuprhVw4CL0PvJYubQLamQ==
X-Received: by 2002:a05:701a:6952:20b0:196:e2d0:129 with SMTP id
 a92af1059eb24-1c9b28bb8c2mr19055924c88.2.1798473848636; Mon, 28 Dec 2026
 08:04:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dennis Soong <dso2ng@gmail.com>
Date: Tue, 29 Dec 2026 00:03:56 +0800
X-Gm-Features: Aa3M54qMoHyk-DhQNxj01B8KDDrkxftSHfzqHG13RyFiRFnssTFOjgc0C4lwWJs
Message-ID: <CAEu19-TQCOLcb_=4WgADC3PGcUdg1G=KaS9LJxJb=z0_Ms7_xw@mail.gmail.com>
Subject: [REGRESSION] MT7925 Bluetooth WMT timeout on Framework Laptop 13 Pro
 with firmware 20261126113256
To: felipebustillo@outlook.com
Cc: linux-bluetooth@vger.kernel.org, linux-firmware@kernel.org, 
	linux-mediatek@lists.infradead.org, chris.lu@mediatek.com, 
	sean.wang@mediatek.com, Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Felipe and all,

I'm following up on this report:
https://lore.kernel.org/r/DU5PR02MB10474BABE37E0F77974BEAB42D924A@DU5PR02MB10474.eurprd02.prod.outlook.com

I saw the same WMT timeout on a Framework Laptop 13 Pro with a different
MT7925 USB ID. After two warm reboots the controller was still missing.
It came back after I switched only the Bluetooth firmware to the older
build and shut the laptop down fully before powering it on again.

  Framework Laptop 13 Pro (AMD Ryzen AI 300), BIOS 04.02
  MediaTek MT7925 (RZ717), USB 0e8d:0717, PCI 14c3:0717
  CachyOS, 7.4.0-6-cachyos throughout, BlueZ 5.88-1.1

The first failing boot showed:

  Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build Time: 20261126113256
  Bluetooth: hci0: Execution of wmt command timed out
  Bluetooth: hci0: Failed to send wmt func ctrl (-110)
  Bluetooth: hci0: Failed to read uhw reg(-110)

Cycling the USB port and unbinding/rebinding the xHCI controller did
not recover the device. On subsequent warm boots, USB enumeration
failed before btusb could load the firmware:

  usb 3-5: device descriptor read/64, error -110
  usb 3-5: device not accepting address 5, error -62
  usb usb3-port5: unable to enumerate USB device

I verified that the decompressed Bluetooth firmware is identical in
linux-firmware-mediatek 1:20261224-2 and 1:20261224-3. I left -3
installed and put only BT_RAM_CODE_MT7925_1_1_hdr.bin from
1:20261124-1 under /lib/firmware/updates/7.4.0-6-cachyos/mediatek/mt7925/.
The Wi-Fi firmware was unchanged for this test.

After the full shutdown and power-on, the kernel reported:

  Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build Time: 20261016233221
  Bluetooth: hci0: Device setup in 1660005 usecs

bluetoothctl showed Powered: yes. I haven't tested a full shutdown
with the newer build still in place, so I can't separate the effect
of the power cycle from that of the firmware change on this machine.

Thanks!
Dennis Soong
