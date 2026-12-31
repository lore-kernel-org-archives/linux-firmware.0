Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EE6606A31F
	for <linux-firmware@archiver.kernel.org>; Thu, 31 Dec 2026 13:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aABnksa4
Received: by smtp.kernel.org (Postfix)
	id 169DE1F000DB; Thu, 31 Dec 2026 13:16:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798723019;
	b=tUr4CClDB8aEM/86vipC3h94MZz4bOgeKeG5DxG1KHlcu8UfiEDQI4eYw5SYtNtb6cqo
	 kqM/o+7e5GoQ8g56VIwcskM29rOj2/TELLQR1Wo1UYI63KHY9HtrGU4Lp5QC4cKBEgq0J
	 IrTKlbdXAHK7hSegZ73Ep+XqtaXjEjKq2XSX3Hdn6t4s2kh8bK6ncf6P4rRd2ptmGVLYm
	 fBV8KsjlFTJcLSUzl/ha8i7/KndXEDlxUy9/cRXkDZOrDV4Mw+L+UzSAjAomctcNsTb4H
	 I7hs8shm2a62nKUgHPvVnSocayi4KLGNeKpUneYBBSjyL9SbigM0VSLNN5G1aRXCQ1A==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798723019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=nAxhu1QcDTqOKqGLil6D09DzQPC1/FhRYAcABeYTd8I=;
	b=d/B4zdzVnn/ZSpWJqKoNTUqlHKWta8x6aihsyZ8AqLk+JFabffI4K2PXn0zNAmctcK1g
	 vwT09C0dUxUvrNapbIEU/U0/cDyw+ENGzA1Mxyg+ymeNczbdQku50zlqdtM27906taG12
	 kNff6WwfSqs8bpW7hpJBZFQQy/lfCllCSZN9c/sCce38aEu2z3UcJbFCmgn5nChXeBq0q
	 peNQEhxlOyn4gemejEfO8kR8bdsFbVW9pvD7zDDESBE4M4fQgyHsqwuUNeTjOJ3Qr/Eh/
	 RmcsNqFG9YWgfjyLm96MqH4ViaehrCA6VmnGjtaoaS5wVo4uD5Jkc8eHBYldvH9uZyw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aABnksa4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 68FCD1F000DA
	for <linux-firmware@kernel.org>; Thu, 31 Dec 2026 13:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 68FCD1F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aABnksa4
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5c110dab9so7071328e87.0
        for <linux-firmware@kernel.org>; Thu, 31 Dec 2026 05:16:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798723017; cv=none;
        d=google.com; s=arc-20260327;
        b=avXIJvpx61erpDOnhu9Ra7iGN1zdsukF5pTZwJVvukbO/LKmAh4LooiwPwlzT0cpDU
         pXDq6aGi9oVSR/W4Tzoe8H2VALJCGPjLgsThyv6xLB9EkYq7rxM0hang6AJXTcVZi45n
         nqFZIwXjcxjZWOkZGj6xaA3kM162JIoXQSHICU7X6NmqTcznEBGbxcYDdl4HZPfT8FPg
         xwegWi84/DN07SVOal6RjBjaRX3H58vNEPzJUb5DbSiawXPPmx+Z3aXWWNRLlKr810th
         BlkeHfcjhZZ7XyOqBJp3TKICo7Rl21t45fVCAv8Qu/yjLc0TvWNB8So74rvqtqjEZe2w
         JxdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=nAxhu1QcDTqOKqGLil6D09DzQPC1/FhRYAcABeYTd8I=;
        fh=24trhHvk9lbq+uGF4jN5LKHZqCRR86nVTCqSEBEwNV8=;
        b=UUtYTPNtL47naV7tXNUJfXptbNooORv74RiKqvmWuLwtwA1LZkVMphZryYFX4yuyT9
         Q7I0S/wJfkN3cdpTNzHBK6Su1MxT7ys0oDy9URKAp/Q6yrTIgcjYQU/i9q80nWsZssuN
         sFEQOxrGF+Rnt5W0pJENfIWAikA4GJveI64GJKfz0pliXiCwDCfWELCP+oMyClyV5pYu
         3zL9E7uJS3bGNegKtsdLuMZsc5Wxx0TM4y1EQQAcqzEu5zOOHiZNScxT/nubdHk9O1cG
         i9tORA6/aZ52AIyDiLrBWKj+DmhH9C5ln4kvq1Lcvxo+Ek5dKF5esLEjW/agEkg365n0
         ntIw==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798723017; x=1799327817; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nAxhu1QcDTqOKqGLil6D09DzQPC1/FhRYAcABeYTd8I=;
        b=aABnksa413sh48C5WapRX9AWaiBAE2YBJ308sOBcgHKdNOWEomODn74eSOeL48hhhv
         mnLTUT0m5YdY0IPXDfVvGEffw1wmTg+hZqUQN77ml5uiCo6muam5gxSxj2PbiFwhnUs9
         gsDh5WG+Io0DGwwRCFZ8FO4i/7dOMrqXBFKmztiKLNLwjcoC3U8rkkR1uIPmjLVf8/mq
         iq6XooaSmFUWSvWU9Dd9p5LwcI7Li8WmtMEfJjbDGrNtsZC/Uilg/ZFjzWZvBA3G6GUh
         JlGLBPRbyxtccr30GrlwBpQa68PdVVx+/B+WHQ2AU5SuKZLoFMWp2vsNNksoY8kfMXLu
         Soxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723017; x=1799327817;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nAxhu1QcDTqOKqGLil6D09DzQPC1/FhRYAcABeYTd8I=;
        b=ved0o5lzXlCy0hjnZapn9UC3Z3MKlm70n4IJAAQYCoKI4yFUJYjMh44YzT4oHAZ6at
         CZtlr9QaU2GCihDcWI0lKG/EOTp3ZWzEW+4mXJAvz8PJmZp37j1gviLtPuB2MItX/yQH
         XIrYgaaub5YtFZ1AfBcBUUl4RYUqFE/nPZtOXmoJA0VGvW5dpltSZCoZhEHWzLz9ykc+
         g/PCcuZX9kuU/4f4vxOwGvtuu4r2RyobL/0kx5FsT1pqM23xKvQdkk/JeCVHPDrH/2bT
         yYPE/dIBw/E70BAsjeLezJJoyNMRFaHzYkb6Exoyk6p+nWGxZAH0loDhaIrNByYkDQGT
         dvZw==
X-Gm-Message-State: AB4q+uEzSDwqCo2GsdJXJnV983RsGI2uGApWHJC0FyBghCjT3xAS6x5U
	97Cw9Xthg4Eg3+OoDeQ1Q6ZznG7bRPQxXQdWqRKHTm4W1mDtSq5glDRAJBWytklH6y24v8OzY2U
	5awHRff5EXhsatqi3sqFWhk0ehFzWJ2h4ORN0
X-Gm-Gg: AZFdTZeS6Iov0DQBx2reIjXFODX7Jcp1/T2keAxLM/tEJZ8aaMe+TVHkaBjgHwTMDtw
	Na2iGPdgIK5EYvZi2I2PcF0bnBsVxVfzbmvshBBnpJF5rIGJlkLI/839Rg4xXCYjPjMoTg6bLpV
	Hl09SirB2Y2610cOi0jnx7rnJVK4yktDDC/0nFMTfSsEvxF0ocxx+o2z+MbuhZWutlUSQkQF6yx
	TfuV7JMWCBdZB/+JQ+waSpUwhgZRDO+c4Oyj/qPdxCSE5uCbcGHPpaYZo+8xQnlF+eUVVY76hhi
	M1ravCI+hfevF3HneHnUKuss+xBWsnv8oXdzIJJDY4+17+K2v1XqnkwE9d+pC7mjQX2y2LDnwwo
	ZTuvd7pGLGfyeHqXAIVeAY4BMn3AWnqD2rm1+0BjtYh4rZx6FsBdvxQg9/EYvaJAJmoVAdeCIkw
	hFdgYdWqn2KtggILvnApQtEcEnu1bei3iI/mA8T8678eRrM5Az+/NWdyzaDkTf4T1VoHmE1g==
X-Received: by 2002:a05:6512:1292:b0:5c5:8110:fd07 with SMTP id
 2adb3069b0e04-5c5a3f1b277mr6255915e87.67.1798723016304; Thu, 31 Dec 2026
 05:16:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?UGF0cmlrIEhyxb5pxI0=?= <patrik.hrzic.sk@gmail.com>
Date: Thu, 31 Dec 2026 14:16:45 +0100
X-Gm-Features: Aa3M54qXsHKBZalm_wpi22UDFzCUSlRkmHJkU4vy-4qfZOyPEXvd873iDBtsSP0
Message-ID: <CAGJg5Vd-5gaij5v+H5TpXmRg3YxB35LLCPnxyT6=AJfdi0cYvw@mail.gmail.com>
Subject: [REGRESSION] mt7925e: Wi-Fi throughput collapses to ~20 Mbps with
 linux-firmware 20261224 (MT7925 build 20261126113102), fine with 20261124
To: linux-wireless@vger.kernel.org
Cc: linux-firmware@kernel.org
Content-Type: multipart/alternative; boundary="0000000000006fac800663edd645"
X-Spam-Status: No, score=1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000006fac800663edd645
Content-Type: text/plain; charset="UTF-8"

Hi,

I bisected a severe Wi-Fi throughput regression on a MediaTek MT7925
(MT7925E PCIe, 802.11be 2x2, "Filogic 360", PCI 63:00.0) down to the
MT7925 firmware blobs shipped in linux-firmware 20261224 (the
"linux-firmware: update firmware for MT7925 WiFi device" commit of
2026-12-01 by JB Tsai, plus the BT blob from 2026-12-01).

Firmware build times (from mt7925e probe, kernel log):
  BAD : HW/SW Version 0x8a108a10, Build Time 20261126112940a
        WM Firmware Version: ____000000, Build Time 20261126113102
  GOOD: HW/SW Version 0x8a108a10, Build Time 20261016232915a
        WM Firmware Version: ____000000, Build Time 20261016233029

Files replaced in linux-firmware-mediatek 1:20261224-3 (all three changed):
  mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
    20261124: sha256 67ff85f1a39d1a10...  ->  20261224: c880a125a2928087...
  mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
    20261124: 329c0e27f7805507... (1390712 B) -> 968a760775503fdc...
(1391224 B)
  mediatek/mt7925/BT_RAM_CODE_MT7925_1_1_hdr.bin
    20261124: 39cab322443450a0... (448367 B) -> 0216cdfa5661c354... (448559
B)
(full hashes available on request)

Environment:
  - Laptop ASUS ROG (AMD Strix Halo), MEDIATEK MT7925, mt7925e
  - kernels tested: 7.4.0-6-cachyos (7.4.0-6), 6.18.69-1-cachyos-lts
  - AP: TP-Link Archer AX20 in Access Point mode (L2 bridge, no QoS),
    SSID Wifi25-5G, 5 GHz ch36, 80 MHz, HE, WPA2-PSK/AES
  - upstream: Huawei HG8145X6 ONT, Orange SK (DS-Lite), wired LAN
  - signal -45..-51 dBm, link stays at rx 960-1200 MBit/s HE-MCS 9-11,
    80 MHz, NSS 2; txpower 22 dBm; powersave off
  - no errors logged: tx_failed 0, rx_dropped 0, rx_dup 0, beacon loss 0;
    tx retries normal (~2-8%)

Symptom with 20261224 firmware:
  Link negotiates at full rate (HE-MCS 9-11, 80 MHz, 2 streams) and
  iw reports expected throughput ~600-980 Mbps, but actual TCP
  throughput is ~20 Mbps down / ~40 Mbps up.  A phone on the same AP
  gets 600+ Mbps (so the AP/ISP side is fine).

Measured (same LAN test both times: 20 MB over SSH from a wired host):
  kernel       firmware      LAN down        LAN up     internet up
  7.4.0-6      20261224     23.0 / 22.9 M   50 M       ~41 M
  6.18.69-lts  20261224     11.1 / 10.3 M   38 M       -
  6.18.69-lts  20261124    189 / 335 M      284 M      108 M
  7.4.0-6      20261124    265.8 / 349.3 M  324 M      115 M

i.e. firmware is the variable; kernel is not (fast on both kernels
with the old firmware, slow on both with the new one).  Throughput
drops by an order of magnitude, with no error counters, and in the
"bad" case upload is ~2x download (asymmetric), which hints at the
firmware's TX aggregation/BA/block-ack handling or rate control.

Ruled out:
  - WAN/ONT/ISP: LAN-only transfer (no uplink) equally slow
  - kernel: see matrix above (7.4.0-6 and 6.18.69 behave the same)
  - signal/PHY: link rate is 80 MHz HE-MCS 10/11 even when slow;
    rx rate got even better (-40 dBm, 1080 Mbps) on the LTS kernel
    while throughput stayed ~10 Mbps
  - CPU/softirq: max 6% on busiest core during transfer
  - AP config: bridge mode, WMM on, airtime fairness on, high power,
    auto 80 MHz, ch36; neighbor 5 GHz APs on ch40/60/64/100 only
  - powersave: off; no shaper (tc qdisc noqueue); no proxy/WARP tunnel

Current workaround (Arch/CachyOS):
  downgrade linux-firmware* to 1:20261124-1 (packages still in caches)
  and hold with "IgnorePkg = linux-firmware linux-firmware-*".

Could the firmware team (JB Tsai / MediaTek) please look at the
2026-12-01 MT7925 WiFi blob update?  If the regression is confirmed,
a revert of that commit (or a fixed build) would be appreciated.
Happy to run more tests (different AP, 160 MHz, 2.4 GHz, hostapd,
sniffer captures, specific firmware builds) if useful.

Thanks,
Patrik

--0000000000006fac800663edd645
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<br><br>I bisected a severe Wi-Fi throughput regression=
 on a MediaTek MT7925<br>(MT7925E PCIe, 802.11be 2x2, &quot;Filogic 360&quo=
t;, PCI 63:00.0) down to the<br>MT7925 firmware blobs shipped in linux-firm=
ware 20261224 (the<br>&quot;linux-firmware: update firmware for MT7925 WiFi=
 device&quot; commit of<br>2026-12-01 by JB Tsai, plus the BT blob from 202=
6-12-01).<br><br>Firmware build times (from mt7925e probe, kernel log):<br>=
=C2=A0 BAD : HW/SW Version 0x8a108a10, Build Time 20261126112940a<br>=C2=A0=
 =C2=A0 =C2=A0 =C2=A0 WM Firmware Version: ____000000, Build Time 202611261=
13102<br>=C2=A0 GOOD: HW/SW Version 0x8a108a10, Build Time 20261016232915a<=
br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 WM Firmware Version: ____000000, Build Time =
20261016233029<br><br>Files replaced in linux-firmware-mediatek 1:20261224-=
3 (all three changed):<br>=C2=A0 mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_=
hdr.bin<br>=C2=A0 =C2=A0 20261124: sha256 67ff85f1a39d1a10... =C2=A0-&gt; =
=C2=A020261224: c880a125a2928087...<br>=C2=A0 mediatek/mt7925/WIFI_RAM_CODE=
_MT7925_1_1.bin<br>=C2=A0 =C2=A0 20261124: 329c0e27f7805507... (1390712 B) =
-&gt; 968a760775503fdc... (1391224 B)<br>=C2=A0 mediatek/mt7925/BT_RAM_CODE=
_MT7925_1_1_hdr.bin<br>=C2=A0 =C2=A0 20261124: 39cab322443450a0... (448367 =
B) -&gt; 0216cdfa5661c354... (448559 B)<br>(full hashes available on reques=
t)<br><br>Environment:<br>=C2=A0 - Laptop ASUS ROG (AMD Strix Halo), MEDIAT=
EK MT7925, mt7925e<br>=C2=A0 - kernels tested: 7.4.0-6-cachyos (7.4.0-6), 6=
.18.69-1-cachyos-lts<br>=C2=A0 - AP: TP-Link Archer AX20 in Access Point mo=
de (L2 bridge, no QoS),<br>=C2=A0 =C2=A0 SSID Wifi25-5G, 5 GHz ch36, 80 MHz=
, HE, WPA2-PSK/AES<br>=C2=A0 - upstream: Huawei HG8145X6 ONT, Orange SK (DS=
-Lite), wired LAN<br>=C2=A0 - signal -45..-51 dBm, link stays at rx 960-120=
0 MBit/s HE-MCS 9-11,<br>=C2=A0 =C2=A0 80 MHz, NSS 2; txpower 22 dBm; power=
save off<br>=C2=A0 - no errors logged: tx_failed 0, rx_dropped 0, rx_dup 0,=
 beacon loss 0;<br>=C2=A0 =C2=A0 tx retries normal (~2-8%)<br><br>Symptom w=
ith 20261224 firmware:<br>=C2=A0 Link negotiates at full rate (HE-MCS 9-11,=
 80 MHz, 2 streams) and<br>=C2=A0 iw reports expected throughput ~600-980 M=
bps, but actual TCP<br>=C2=A0 throughput is ~20 Mbps down / ~40 Mbps up.=C2=
=A0 A phone on the same AP<br>=C2=A0 gets 600+ Mbps (so the AP/ISP side is =
fine).<br><br>Measured (same LAN test both times: 20 MB over SSH from a wir=
ed host):<br>=C2=A0 kernel =C2=A0 =C2=A0 =C2=A0 firmware =C2=A0 =C2=A0 =C2=
=A0LAN down =C2=A0 =C2=A0 =C2=A0 =C2=A0LAN up =C2=A0 =C2=A0 internet up<br>=
=C2=A0 7.4.0-6 =C2=A0 =C2=A0 =C2=A020261224 =C2=A0 =C2=A0 23.0 / 22.9 M =C2=
=A0 50 M =C2=A0 =C2=A0 =C2=A0 ~41 M<br>=C2=A0 6.18.69-lts =C2=A020261224 =
=C2=A0 =C2=A0 11.1 / 10.3 M =C2=A0 38 M =C2=A0 =C2=A0 =C2=A0 -<br>=C2=A0 6.=
18.69-lts =C2=A020261124 =C2=A0 =C2=A0189 / 335 M =C2=A0 =C2=A0 =C2=A0284 M=
 =C2=A0 =C2=A0 =C2=A0108 M<br>=C2=A0 7.4.0-6 =C2=A0 =C2=A0 =C2=A020261124 =
=C2=A0 =C2=A0265.8 / 349.3 M =C2=A0324 M =C2=A0 =C2=A0 =C2=A0115 M<br><br>i=
.e. firmware is the variable; kernel is not (fast on both kernels<br>with t=
he old firmware, slow on both with the new one).=C2=A0 Throughput<br>drops =
by an order of magnitude, with no error counters, and in the<br>&quot;bad&q=
uot; case upload is ~2x download (asymmetric), which hints at the<br>firmwa=
re&#39;s TX aggregation/BA/block-ack handling or rate control.<br><br>Ruled=
 out:<br>=C2=A0 - WAN/ONT/ISP: LAN-only transfer (no uplink) equally slow<b=
r>=C2=A0 - kernel: see matrix above (7.4.0-6 and 6.18.69 behave the same)<b=
r>=C2=A0 - signal/PHY: link rate is 80 MHz HE-MCS 10/11 even when slow;<br>=
=C2=A0 =C2=A0 rx rate got even better (-40 dBm, 1080 Mbps) on the LTS kerne=
l<br>=C2=A0 =C2=A0 while throughput stayed ~10 Mbps<br>=C2=A0 - CPU/softirq=
: max 6% on busiest core during transfer<br>=C2=A0 - AP config: bridge mode=
, WMM on, airtime fairness on, high power,<br>=C2=A0 =C2=A0 auto 80 MHz, ch=
36; neighbor 5 GHz APs on ch40/60/64/100 only<br>=C2=A0 - powersave: off; n=
o shaper (tc qdisc noqueue); no proxy/WARP tunnel<br><br>Current workaround=
 (Arch/CachyOS):<br>=C2=A0 downgrade linux-firmware* to 1:20261124-1 (packa=
ges still in caches)<br>=C2=A0 and hold with &quot;IgnorePkg =3D linux-firm=
ware linux-firmware-*&quot;.<br><br>Could the firmware team (JB Tsai / Medi=
aTek) please look at the<br>2026-12-01 MT7925 WiFi blob update?=C2=A0 If th=
e regression is confirmed,<br>a revert of that commit (or a fixed build) wo=
uld be appreciated.<br>Happy to run more tests (different AP, 160 MHz, 2.4 =
GHz, hostapd,<br>sniffer captures, specific firmware builds) if useful.<br>=
<br>Thanks,<br>Patrik</div>

--0000000000006fac800663edd645--
