Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B11606A31F
	for <linux-firmware@archiver.kernel.org>; Thu, 31 Dec 2026 13:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8jDBB4x
Received: by smtp.kernel.org (Postfix)
	id AE68D1F000DC; Thu, 31 Dec 2026 13:13:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1798722781;
	b=sSSVubx5/LeLSf/4E8O5Nv1jWfMEjSS+5gKQCISiFQPtRCgoxnZVB4ld/8YF5Ud5LdWm
	 WKCIQy8R6/Him3rWsydZnK1b52qcO5hNi6WMDE1o0/NekIaQJGkx4L4Hi4RkAiUtj5WrL
	 3j378yULm3KHb9FzBkc9rVU0FQJIsFigyFj1y9vTpgk/VCiRkKmaQzYLNlr4bokx4WgKl
	 ZDMo7li7/j5mLLsJvHelbTPNxoD99nhStYpdOPJ36bIJSLEaYvCuwC1z/Oy4wbY08WSMf
	 G7wmI9ROD8Tln4223Yls0EdFSDiXFV0J//LrUZh6GGI1AnJ8+hAKNy8ZBlQq/LYkQjQ==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798722781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=e1E96e9mrXJO9H01GF5YD6SfrriI/ujRIo/wjQr0sVw=;
	b=BGdlUGFZdYUJvLKBNBAXrATFe0snBp1GtR5NMZ0+RwMuyVW5JTt6ChGRGVXigUKH1v/h
	 hqHt0rbS2bhAsI7Mmj7LQc6IqWL6mg3t1/IBi6D/HMker9Q3PYID9+Duk0Zwc8YvGJORu
	 IIDFy7uLdhoRZQzKNOWho9dEOXPiPrlIg7HuoiBI33Kx3/pXHAcikq21v9+ZFZtH4S87/
	 Vu2KSDjKa0M8TivdvOeYSXrheslxt6T2HeibdaroIUny3T4+V/IsTE60wxcEpr8b9FPEN
	 UTAgM/KUpiqaAIdsTEDR/9nF/0sWfrufJP+Z/iuTV4+sfyqm+Mfu07lK9Xp6VfVGsjQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8jDBB4x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0FB5B1F000DA
	for <linux-firmware@kernel.org>; Thu, 31 Dec 2026 13:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 0FB5B1F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8jDBB4x
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c568ad69ddso5956105e87.3
        for <linux-firmware@kernel.org>; Thu, 31 Dec 2026 05:13:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798722779; cv=none;
        d=google.com; s=arc-20260327;
        b=MZTTFo7QJpvbanC06iH5ZAIJJec5r9Vz8hc8MZ1qykYQDtAZcM9nimmO9cN/YWVxgm
         bG7Lr348m5Rs321HvOWrreJavw2SK9lhcyZMA8HlxwWS9m0KnU3mxdFJlf9izhD9Lb2R
         ueB5lPXQsByMIW+h+JyczIBRZxLZyI3IS9u+Ul3AW4Z2WoIqAJT1/BNH0dqHXMBuGDzP
         rrUXKNKcp92tRvYmoXnOp8JmfFqybu4614AWhNso+6XJslDo/nWf8KrTOApZM1bOmkRc
         EdY5hPW90WpQtiZog2FmyCpaDHnpfiyxT31iQ3HQbm9yap6FnBBMxl5yQRlebzmqk8/1
         BZQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=e1E96e9mrXJO9H01GF5YD6SfrriI/ujRIo/wjQr0sVw=;
        fh=24trhHvk9lbq+uGF4jN5LKHZqCRR86nVTCqSEBEwNV8=;
        b=ewhFccuh20p5BQ/oHa6wDN+acT1grOKaedSEU2CVGBR+AlTLEzZQQUbuN07s+qqGxb
         /iic5ZMz1E+EiY7R1qj+cF0jdDuW2NXYPB2dnXmEk/nynpS38uWGNpB8FUOSmf1J1Pqo
         fFNtKuIgEMxc19zqWw4UkXtoWt3XkzQ16l0pVi2K/m2mmE6/XpO6my6mr/46JBFFC9Pu
         wgfnNgpptG4IVfYTCIwj0+FvcuRK4Dqvc4To/aZGGeq3CYg1ie4bvOxtl5c57Buq1bM0
         rByh/XQbusAOxKY6ztqal2TbD1JBQaLXVl1jwM38kiSMqY2UeRabpPbqOkJBlJ1sWJR1
         IXDA==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798722779; x=1799327579; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e1E96e9mrXJO9H01GF5YD6SfrriI/ujRIo/wjQr0sVw=;
        b=S8jDBB4xvqzaU3ncSEQnhRfebNJDQ5iuOIin4uChHVktKnSiIGL5fIdhUT/te83fRR
         DtT3n3CMRjEdqBU9m7EmnuWtu/Ze0Bow3HV6si9QH4GPHWcaFxZli4QMEKhicNldfyEZ
         BjyrNPNm2C7R0KIEjMV+bw6fPkEWc/dveefVzbtZub0C1r/9PgaYurNRI5VBA9/KgkG7
         9LnCI2w8E/ED/CNAaH1fDk5WLVhUO7Tx6GJnxdPsQ9m51KK4F4b7UiY6xGKzmnR0ZM30
         ZSxSBGO0JTsVGfp3wEnJC/TZJvDN+J1a45cC8H4AUfTmFNPpDfmx7DJ2fnIRenpkyPvZ
         UCxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798722779; x=1799327579;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e1E96e9mrXJO9H01GF5YD6SfrriI/ujRIo/wjQr0sVw=;
        b=hKDBz3EhnpA9uPv9ODkz/1vfxbUPS/8FPUOX2HYBcZ4lsNoLU3ZwxGswax4ye5DD+C
         ftnUYALJq8f2/wEQbchCY3x3P0dfiXrtGramvFZi3Zwg+HgSXCITET7sxdR5m5Rfj97c
         9U40bTG/1QC1gnZN9F0hT4diLVN7KhowBV9CDIWPjBA7gX49KUV2csychCo5dww960Ji
         N1uL2SDg+X83PQxnlYqMMXrytNU5eC51XpxhbfNVO5kAutZn6Knb6GLMhl2AMfBkJk4+
         LSU3LNDBe6gdkFdp5bQwrNy92pTbN06KNVBULw0Zw1kenhQsVoWEXfNSjV0YndvDMdW3
         jV9A==
X-Gm-Message-State: AB4q+uGaDURPGNsHDxsV6bOJt/AV1R7U+x8/iBHYOOQl6bSEz96O0aib
	18yFF9n+/xN1ENkMN8O1+60kz8+CrPOIfbZ8JLVqVVTxUHhUd9+zEvwZkBjltRtO2bLpHKw0lGS
	pMDI7SBju6xfuupDJG4VcfQsJII3CwiobRy4W
X-Gm-Gg: AZFdTZd93h8YFKz7YPLFEEdMF9H3v25XKsCDkWMxSKfu2sGEqb8CJ9/BDkhw1WCYoeF
	NKHh3KIOsY3POBIPG4O1r8EDTocGjpsJXsRvZOV0zUGcxVGmxcCNte7WWb6AnneATpvEhKki/5y
	lKToine6d1QZbYaDCaUwn91ATy+Gr/RR05RW9fnQhI6F0VL0lkks7ofHgz7tcPw6HmF7wOjz7wX
	rM8DMEoNn5Ti3pyjfqBOhUmlUmwfxQhuR1GUz29Bv9K5JkD/KChVAlAAHByB7UjwAvFlVYHwFTM
	g1Lzj4V9RTcoikZYZcR7ltFRBGk+YmlXN77RbDCgFSDnYy+hZ4odjsUw3mmts3otLa4/YsK3E2j
	Hbd3gB6McoWc3pNvXpfVbVtSgGnDyd81S6U7Rdxj6rJFXSSBz1dZswOfXsDf1qjrhBCsYHCpq+h
	IX8x4gwYRZLSUf7GgxZP/PQnrfREVHsBYCPsvye+lPrqfIapJf
X-Received: by 2002:a05:6512:1310:b0:5c7:51d3:8664 with SMTP id
 2adb3069b0e04-5c751d386d8mr2307168e87.10.1798722778759; Thu, 31 Dec 2026
 05:12:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?UGF0cmlrIEhyxb5pxI0=?= <patrik.hrzic.sk@gmail.com>
Date: Thu, 31 Dec 2026 14:12:47 +0100
X-Gm-Features: Aa3M54pkAr4l4qCTxML2Ae-YQfjnjkXKulDvDrVRCQsxdqsQGDcC5HkPTZ158vQ
Message-ID: <CAGJg5VckVQLYL36770Vf1ZT_NnP_pJ2Hy6c0UEfGAvgYaG3r7Q@mail.gmail.com>
Subject: [REGRESSION] mt7925e: Wi-Fi throughput collapses to ~20 Mbps with
 linux-firmware 20261224 (MT7925 build 20261126113102), fine with 20261124
To: linux-wireless@vger.kernel.org
Cc: linux-firmware@kernel.org
Content-Type: multipart/alternative; boundary="0000000000004708810663edc89b"
X-Spam-Status: No, score=1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000004708810663edc89b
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

--0000000000004708810663edc89b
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
<br>Thanks,<br>Patrik<br></div>

--0000000000004708810663edc89b--
