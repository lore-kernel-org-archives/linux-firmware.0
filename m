Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6506606A31F
	for <linux-firmware@archiver.kernel.org>; Thu, 31 Dec 2026 13:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fxxrnhb+
Received: by smtp.kernel.org (Postfix)
	id 9806A1F000DC; Thu, 31 Dec 2026 13:20:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798723236;
	b=k8Q4Rs95nMg3vFC9z116YCUU/V5rViEIhIThIEln5aZ5TCwj6OFrYeddOctS9BZlDOXq
	 et+EpnggMQbannHWU50vRXUuqdcQ05Vrb2eusk/l5r2MvUyPbSl7ZiAdpRkaQsBSr0D6J
	 z7Ryam1vJBLUqyBYnuU69ud+Y6407Fakrd7XpMgp1WKEMoOf+SSnG7r4D4Wc8zRP8JYz7
	 LkeyD0sREt1G1Vv6VQ7kfyK9tAyrMbgjQzSHyuwaeCjo1bjF998KNwDMm/DiSkeGZecFo
	 I1EViFQFhuYuf0d1azPCdzDiMHqDsnOKWNpX1REB/sYAGnmWILTqxBbXx3sxoyr38YA==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798723236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=YGRDcBVDj/IZ/WoIm2xcM3Jo4bmBOMld8pmhigTfvng=;
	b=muZQyuax8QwD2n/Hwdp3FOIft1Wifj4a2XUdo6uyfPiwXlQO4MbMNDhJC0xTV6w3/JDK
	 AV2/X/W8YjCqkt514RpTBr22qv5TQal3Ibk82BG7a1ghPgwCQoLdCAGfYl/3JvI10l26N
	 MjRb4o4bOF5LPXgqHIfo9y5psmaj8lVBc2oyFFID6IU4FsD2RQwEQ7XdzX8WjffuiKS2q
	 7azRlFieWChvnbtFMnapLGYUCvEnIjKtxcrzYMX94WPt3XBVp281qe4aqTN/q4sKNNTl3
	 3t+dUso5QKj75ujsxV5MhHSVgD+ohTHG8NtX7k2K0r0bHw3o0qMYOvyrWXb0/J9yM/g==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fxxrnhb+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D73DC1F000DA
	for <linux-firmware@kernel.org>; Thu, 31 Dec 2026 13:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org D73DC1F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fxxrnhb+
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c5d07c20a7so4719960e87.1
        for <linux-firmware@kernel.org>; Thu, 31 Dec 2026 05:20:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798723234; cv=none;
        d=google.com; s=arc-20260327;
        b=Jya1IGny2Kf+OqrIzuU2FMtPUKJDqJ3aYTO3zVfFi1IxSf7P2jguTp1G33bFOanFTh
         WIt0I+ED6PFH98imTVBLeaQRfgYEM534SvQ8Y5De+I7RJURH0HPo9gy6ruKn9yBznvhY
         85AUMjA1L70USNBxudPC8Vy0Dt4NaS8cguVxuU+hzFz1JRL/4EwkDzjYyUHDwgCuJO7V
         oyWvOnhw24XkBRSXxDT/sBGzdOTObQh5GA4WBeYyvsuCcN1f6f2n2w4uzDvw09wWUiMA
         mU8swfYK07jgSWmHJ+TyeuAa60hHDt2bqe2KPHiSZTbT32JLvZd3vupQmn0kNfkgD9kB
         P7kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YGRDcBVDj/IZ/WoIm2xcM3Jo4bmBOMld8pmhigTfvng=;
        fh=24trhHvk9lbq+uGF4jN5LKHZqCRR86nVTCqSEBEwNV8=;
        b=qQ36PXudGKBQ89W28c02wOnxyLfcZSOMQMrtsfgq+WPCbho9idG7o9u2OwOEYlC0Wi
         lkhg1laKVvIwZk6pl57bGkttTCjJd0PrynBqtpvAoU6hxJzbz+m4HciqfTmveNgUuTHi
         Zv4f/LTJBOdbQmN2p7HMuFs44BDzYN/P+H1B2NHQo0GrwUAXPqmmBtRfnB6E5WOIGLww
         lrkt6MERRC9QARvhwKm1RZFaQsk1RZr8O433JWjodJNnISBCjkdbGjKwt9j8kVrOKybu
         g1eC5jkP8O1QLK79AzMT6ZRCEZ5NGgCTBoGYK10pKlgGtOTtDwzDDlDCQTkdoNMCaxWp
         FXiw==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798723234; x=1799328034; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YGRDcBVDj/IZ/WoIm2xcM3Jo4bmBOMld8pmhigTfvng=;
        b=Fxxrnhb+3yjB0oBhgci459MWc3q5TjMVeRgPmny2psLjvhUjyMtf5CnkZEy96ymTTV
         qaRCj8+oZgP2VWEM0Bani+um6WsWzETWbH58sxoXXVEsQ9VabvMqwKKVEC9zzIoBGbgM
         j7WPVIvd0SJxnFHOck4yp7ta+A4/9ClnEbsEI7059Hxr0UgzkDIltfY257FJkXgZSKWx
         h9M0fKP1Cl/O1DsbDwEnYED+TQ2cHs3MxAgCrzkC5Wn1LHSJ8+rnHbZQU2IWnlKNOLVM
         cKCRoFy8ofjSnlpN1P6FstB0tmSrzk6kqUkHnkZVvqtpuDx6XE7r05gcg6A+1APtyehs
         EHxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723234; x=1799328034;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YGRDcBVDj/IZ/WoIm2xcM3Jo4bmBOMld8pmhigTfvng=;
        b=NZjnVvOybvozRRU62NvP3bCHJZsJ55OnJdft3S46gfNr92b1sGoz1e3p/MTzqjp+x1
         anJE158g6KSGWvIAqzIBN11f8ykAflS4kw12okTS7HNHoAFKNyy4nORZ3khZ6guW2O/U
         fSZjVVjTynDIZKtfEyq47lZJocufpkq27mZ43iGnTFJ+M+SDet/jN65g5SPbcFvE7tzS
         Zg182GlF5KeGhRj2kcewxunH7IUeaRGLFjARyVCNsSU+7PNUnvbcGVvASOT8+j019x6O
         niZafl1q//EUVm9xCIXht8+Lsugt/FT0TXQjvG0q8ykI5w4KOInj7aaPACk1sjInCcWU
         C9AA==
X-Gm-Message-State: AB4q+uHu5YPQ/Kt8TGDEUHqV2rCgLMy3EaIkvjdoFy6FLFYS91nAVBtZ
	XJwaltvNKBFY8f5cADDdQkR1o7PTOO/LT9s984DoJUFDMYQwOVsJe8Ydh5OcHoOS/NCTLGiR3XM
	wy0IcbaMxYOWjwHaJdOl5pmGSm8zLhEwz2xS/Imc=
X-Gm-Gg: AZFdTZeJAxx/VtcXcJmxiDWRxslrR60MOi1+eMaKPrK9W4GmWgschHeKkyiI7J/wftG
	rfSFwz/FfJB/yfVd1IHBwfqqx+6l4S11huiqjay8V2gJZofKzJMJaSQReMPm4oa/P1ruzxDDOhL
	+aTaDEZObvMHj0lC/LkGsexiGrSMZGaJ88t8IUrxUYz1/r/C9EFLydOgJueH/OK615NWLytKfAF
	0nw+pqtTaWMPlIUii17vF0CIbBZ3QRYdxIhnzxkG8Uyvcoy1EVJIVagkhjGBh5eqsXZVDV47M4G
	pHTkVuZzQ9tM1ZgUCmg8TWAL/fWOxZ28HcdQqqauZrEpQrYzx5J/iJD1e1TLjKaAKUTas7Onu8x
	45ykoJ/f/J72IsXI5+MDb6nHtNVJ8At+VrvKKji0PBRaZmmQYCQtlrBGZpX8bycxLDht7jni/me
	bJOR8EQt2ggIbL9E8gJCdzI9IZ4hXPJ/ih+dJWA2bSL97qEMbS
X-Received: by 2002:a05:6512:1192:b0:5c5:8b09:7db2 with SMTP id
 2adb3069b0e04-5c5a3d02025mr6209228e87.11.1798723233705; Thu, 31 Dec 2026
 05:20:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?UGF0cmlrIEhyxb5pxI0=?= <patrik.hrzic.sk@gmail.com>
Date: Thu, 31 Dec 2026 14:20:21 +0100
X-Gm-Features: Aa3M54pWh4lpl4Y6ZAHm79uSRUuMHq2rmN36Utd8waktTgUVczWt_SLECSOumA4
Message-ID: <CAGJg5VdEgOC2CuUiBQzYvnV-daUggv7m-QfVLxFR32TFoRWQrg@mail.gmail.com>
Subject: [REGRESSION] mt7925e: Wi-Fi throughput collapses to ~20 Mbps with
 linux-firmware 20261224 (MT7925 build 20261126113102), fine with 20261124
To: linux-wireless@vger.kernel.org
Cc: linux-firmware@kernel.org
Content-Type: multipart/alternative; boundary="00000000000064f5a60663ede379"
X-Spam-Status: No, score=1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000064f5a60663ede379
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
  6.18.69-lts  20261124    189 / 335 M      284 M     108 M
  7.4.0-6      20261124    265.8 / 349.3 M  324 M     115 M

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

--00000000000064f5a60663ede379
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
=C2=A0 =C2=A0265.8 / 349.3 M =C2=A0324 M=C2=A0 =C2=A0 =C2=A0115 M<br><br>i.=
e. firmware is the variable; kernel is not (fast on both kernels<br>with th=
e old firmware, slow on both with the new one).=C2=A0 Throughput<br>drops b=
y an order of magnitude, with no error counters, and in the<br>&quot;bad&qu=
ot; case upload is ~2x download (asymmetric), which hints at the<br>firmwar=
e&#39;s TX aggregation/BA/block-ack handling or rate control.<br><br>Ruled =
out:<br>=C2=A0 - WAN/ONT/ISP: LAN-only transfer (no uplink) equally slow<br=
>=C2=A0 - kernel: see matrix above (7.4.0-6 and 6.18.69 behave the same)<br=
>=C2=A0 - signal/PHY: link rate is 80 MHz HE-MCS 10/11 even when slow;<br>=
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

--00000000000064f5a60663ede379--
