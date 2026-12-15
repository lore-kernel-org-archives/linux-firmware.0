Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CA3606A32F
	for <linux-firmware@archiver.kernel.org>; Tue, 15 Dec 2026 13:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3ce5S0Q
Received: by smtp.kernel.org (Postfix)
	id 81E2E1F01567; Tue, 15 Dec 2026 13:38:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=fail smtp.remote-ip=209.85.221.182
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=fail;
	t=1797341925;
	b=uJMFRJDhbtI0WuYWDATfadUGyBpt+4M/D5lO32rkmPevefuQlRT5PlIvepDA438z/uE1
	 jiBxFSSvMKprNKOcAkhzPRHoQKhXGtBsbprn+xSetMlaVT9R1MAsjLf6XtkosXwpv0a3w
	 XN40M6lNJExpHUfYGyPwZV2OaTaSdBqDDFHlnhiPqWXWzaLcBhDhL2ZlT0BhWKITNjY3+
	 DNt/U4t8TfkE0SpYBdL2OHOkNY/t6R1tgo4JcaknIBUM5NSQnqMmMH0G3VDufVrKR16P4
	 3JZMmsE+GTZbC/R+zqFaKqiEX9C9bKnuxbX8vDpFIyspWjqYogXmyUwY4XlDhHOEvFg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797341925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=m2/Mx97PQjaO+HYK1YQntc7iOdyxfngoegOziTTVWpg=;
	b=vmn88QcYUGQWalC0GQ2sihQv0bRwPPe/PurD6P97MwcdIJSZOFaUVTcXT5Yjy65qmCFT
	 rPFR8r5hyuO7FyTfeGR0hqrtZV8dWuzvNPVUfRrNSXw1sZp3HDS2jFdP0qOMW7Fizzuo5
	 OroU2hVWzX5RoAOTKJyPJTxUS1VZg2P+GXHx+a8nYVdRpoRHzaxWNOc5xXzq7rXBZLCvx
	 ZZvp/bASmf0nlg+mFVVXQNYsOdT9g+8quoDxXbgwgCvTord/7Ijfc4qP8mYwqIcqCyp9+
	 /MWF2hJTxBxvfq0gNOuyAtm8JkmS5S4rnZdcTkqrQHe5x3zOOnBuVrL1hu1y9tKWCuw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3ce5S0Q;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=fail smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 36BBD1F0156A
	for <linux-firmware@kernel.org>; Tue, 15 Dec 2026 13:38:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3ce5S0Q
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 36BBD1F0156A
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f03f54a003so424122e0c.1
        for <linux-firmware@kernel.org>; Tue, 15 Dec 2026 05:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341923; cv=none;
        d=google.com; s=arc-20260327;
        b=f21iQogTVzd+NMP+O9GPDMmUf9lhMhbgeR0Ip+sW/TQkVfRyCcvhu/Fh2Izs3HgDgF
         6pjUTu6Bav9oNc39UhKH8iEDMoQM2v4peLxuZentpq7W/sStpY9sQgNzarVY3LRfcoYT
         sEhoajkMMxnzbgDLKQ9oEwn0+bztgNtPlXJmfO2GBaMYQtvjps2njsmognkPAsld8UUA
         aykEQ1BUsdxnjUqllGBEv31VFrH2YK4JBzjoYsZ4uZOOzSkQGpYg26NRd0E6OI97zFjo
         339yB70+MaOGie1rJmqyeVQilnwzj/0Mj2adZQeO8MSqqsfOxDpaHa71EdEhrQJtrwgI
         KG9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=m2/Mx97PQjaO+HYK1YQntc7iOdyxfngoegOziTTVWpg=;
        fh=MnL4ZmTUlhn9MXnOKJ8rysJ5jNkjPtrm/o2wkKBRCTE=;
        b=nkb5cv5usWzECj37dIXKgy9lXzdXTbxUq51n90UQNR4mu6rJeERLt+CLCKp3E79lid
         ZrW8FQ79eX4QMNVCnGa4hQ2DQH+qy/a/YcTyOpPi9VfIQEvDxbJe85adf2KQwsKRg0KK
         16ukb17CVNPkwFoCuCsoi+YLHQVxVtpASgcLHT5Oa9lAXFiTKj/pa7EZAHHU3OQCYFOB
         z/Xk/Ye5uc2dLJPeBay/f7R/t3aF3l3NkrA0WEZu5iYK4uU8N3wA2rPnmcVOmxNYqD/t
         FAd9ZchS04zYxeUY2tuWEG2LZYI3NbA9+prF6GJAYyhwSsdhn4HslRz8IGF772G716Lp
         q/Og==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341923; x=1797946723; darn=kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2/Mx97PQjaO+HYK1YQntc7iOdyxfngoegOziTTVWpg=;
        b=C3ce5S0QxSJGLGRzh1SRbRUiA3D0+fF8vHoNKwIuifFrGQdLPh/hkDGwc18r3m3lrb
         /cWDeTMPCV+W/eO5ApggEXm5/Vt7fXxcGtKbilK0LxSf+R1lJdvbynIx/DAFqwbXRG3U
         BFDoqvKU4/5dIlwnxWkIyeUEEIJ4anSKIbIw7B1J/XvjjzFmZKygg21BMDbCUIgOb4OR
         9oVSjogsulopUNOb/p6CGMkfINgpsyIHwhdNqjUO5CtFXgSuLCuSRp1075naVD9maH4z
         s1mWxDdxQ2jQg9FbLCfZQ5/XsBfUsXFOQUB8+owcM0FircpCj5v5wG8CcQwMe2MUsR6O
         aL1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341923; x=1797946723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m2/Mx97PQjaO+HYK1YQntc7iOdyxfngoegOziTTVWpg=;
        b=edpOuhIuWIIF2Wt4R6EQTHiFNRTC4N85q4qjzHplNnRXHoB7QB1GqUh8xKwyojXKSM
         qYzlI9YFxyAwB2gYFAKZ40WhFiPOQPtAK7W/2uXu3uE1qQU86RJTLpViYd/cDO3BSPFE
         iUtFOgt+BKXPTQS74ZHvATOJI4fXqOVdWksJeIr406ywKiBXw7/QJ/zFV2VB8j6bCARP
         P26DDJzvmYafuzqTNVBuuF+2aMvlmFV4HaGV5n8gVSYs6ZzbRu1zJ8oTtQtA8UhUcQGl
         TeZNFv5R39doW6vI3XoxndE2JbAya2ikK+Pma/eo5/OzrTPJJyTTHjZXg+zrInJu4yL6
         A9Ug==
X-Gm-Message-State: AB4q+uF/+F4y15siZtcF9v8udHNOMGntj+fWHIIHtIatBIVzma6RvxnY
	tlA1XLqyw+su7cpRfEx0TINCEoPlozIwhxN/7fqLvNFIacQFTRfotn2zrtLpvEM2/fgsadM/l7p
	wV8F+U4DQfdPvwkyrBSTvJpEe5PhCgTfUiw0sq5A=
X-Gm-Gg: AZFdTZfiX06qT11nHrPG29IOxV0OcpSSX/tUyZV0R5zQpdBCmt9v0Lr2GC1a9T6XHw6
	uAH3gFAM9/3AImUmuncDejOYdzPAJiy54gY28Y00m94get5S0V+76O785QtcavlpaDsj304+lxU
	qkBvyzl17kFGSjOI1ArIt6vB2h3qftp1bGnMmCWr34aSHOZWqbTY5rt/rQlXfCKRbKNaL43KvYV
	d6aCC5/X52Lga0sc7W3SN0z1rU3k+71GjGT1gTByu/EUZ6bI9YMTwgCyKRqB4pacWGH/yXqbCMG
	qesR360k9eFWquyT1MAXYwTOwNK15hVG6Lv+O0Rk8TrT8fAEp8qyzGahzuixmAWXD6NsXu1Vokn
	jH4WQkf/Idr/w76BUyLbsuwRRvqUDYWux5b2JrPZMVq/Kv5wEav2ZDVHaEQ==
X-Received: by 2002:a05:6122:e445:b0:5f0:433b:6ee4 with SMTP id
 71dfb90a1353d-5f18021e03fmr4651864e0c.12.1797341923147; Tue, 15 Dec 2026
 05:38:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?0KHQtdGA0LPQtdC5INCU0LDQvdCw0LXQsg==?= <solderivxii@gmail.com>
Date: Tue, 15 Dec 2026 16:38:31 +0300
X-Gm-Features: Aa3M54ocbMz-v3kkKVXAH7cUcNuInbux5CRjplzkCqy-udPFhJHKR3oupt5eg6U
Message-ID: <CAGFM2118dw8_388LT+aa=3P0UybcALeUkP2T0XEQ_FF_=yeA+Q@mail.gmail.com>
Subject: Regression in mediatek/WIFI_MT7961 firmware (Build Time
 20260224110949): severe RX speed drop on mt7921e
To: linux-firmware@kernel.org
Cc: linux-wireless@vger.kernel.org, lorenzo@kernel.org, sean.wang@mediatek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

There is a severe RX throughput regression on MediaTek MT7921e (ASIC
revision: 79610010) introduced with the newer MT7961 firmware blobs
(Build Time: 20260224110949) shipped in recent linux-firmware releases
(e.g., Arch/CachyOS packages 1:20261019-1 and 1:20261124-1).

Symptoms:
- PHY link connects normally at 720.6 Mbps (Wi-Fi 6 / 802.11ax, 5 GHz,
channel 36, 80 MHz width, WPA3-SAE on an OpenWrt AP).
- Upload (TX) throughput is normal (~140 Mbps).
- Download (RX) throughput drops severely to ~17 Mbps with wave-like
instability.

Affected firmware (broken):
- Files: mediatek/WIFI_MT7961_patch_mcu_1_2_hdr.bin,
mediatek/WIFI_RAM_CODE_MT7961_1.bin
- HW/SW Version: 0x8a108a10, Build Time: 20260224110909a
- WM Firmware Version: ____010000, Build Time: 20260224110949

Last known working firmware (from linux-firmware-mediatek 20251125-2):
- HW/SW Version: 0x8a108a10, Build Time: 20250625153620a
- WM Firmware Version: ____010000, Build Time: 20250625153703

Troubleshooting steps already tested:
- Tested across both stable (7.3) and RC (7.4-rc6) kernels =E2=80=94 the
regression persists on both.
- Properly configured regulatory domain (RU), disabled Wi-Fi
power_save, and set mt7921e.disable_aspm=3D1 =E2=80=94 none of these resolv=
ed
the RX drop.
- Downgrading ONLY the MT7961 firmware blobs back to Build Time
20250625153703 (followed by a cold power cycle) immediately restores
full, stable RX throughput.

Could you please investigate this regression or revert the
mediatek/WIFI_MT7961_* firmware binaries to the working 20250625153703
revision until MediaTek provides a fixed firmware?

Best regards.
