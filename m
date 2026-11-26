Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8080D606A31C
	for <linux-firmware@archiver.kernel.org>; Thu, 26 Nov 2026 04:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2jeb5i0
Received: by smtp.kernel.org (Postfix)
	id 7B35B1F000D0; Thu, 26 Nov 2026 04:41:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1795668107;
	b=hPCBGfmrywey4lOr7BbVIeO/VKzN90WmpLtc+rWn+el6RIi5Ds10E2FYSvgyP6euY6lj
	 aCX/px29vsroDFf9kNxHmhCVy8BkZ1uFo2RQ+VYPaRRi9Uy+46CLqv25xV/jk+Z17XcZw
	 BaM0cxtAdFf5ulJEDA+G+qRl/xTqkGNtYc1Vuv3rpHJ6qmeUHHlKYWZ/14bMDUZDtIms+
	 CTfwTF4xV8YN0N/M5O3lBwoH9TwASM3HxkOa8E2gpJd0Di/sukFyGn4yEC8N00H8+60r+
	 CFYE4UCmAOt54oOhuM2U5qjxrtfnCvOfgXqIPJL0CW1ULbPm21hI6HVwGPe4k3lmG1A==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795668107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hqzhedqVjs7AkXTxF1XLG+olsBlVNMfAb/HS/OJ7ybc=;
	b=BeRsO/Ee5gYwBi8gMjhC1oGbwjuafTFxhqCx5nZHGEDvXrb+BnVl6Nf9sxx6OqsrUplD
	 I0CWj+ztmvfH55n67kpgsxy/4oz2ba6vU54hpD43hxzfs66IiFfCdRUq5sZUJGnI19/ov
	 zpbu8mlHIYQQuj8Zwor2LaNFU+5ErS4HNYF/FG1CaZPbTm2hb1sVUf0y10d6GdI69jjHG
	 OtLt/xtBVMvsWRqNUaoLEgVhCvvNSaMpracI6J5TFqdJs9F3yITwQrFG/ePcSPUf5AqcZ
	 Tbl+wh8NgYARQTce/RCetJFOxquiYm11ESReMXt0R4XWg7yXi7WUg8yNSSPyys4k9LA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2jeb5i0;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7944E1F000C0
	for <linux-firmware@kernel.org>; Thu, 26 Nov 2026 04:41:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2jeb5i0
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 7944E1F000C0
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so66672775e9.3
        for <linux-firmware@kernel.org>; Wed, 25 Nov 2026 20:41:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795668102; cv=none;
        d=google.com; s=arc-20260327;
        b=UL5SARSDK/5moM220NEq//sByJ/NvPrpZ5rVBiIEPKgII5Eagh+gW+DCxXgW7XEcdp
         iAGX3Bs2vBTtk5MtRYo2dCJbKLEDVK9A38ci/58DrWXaox8ao0rkS7L5OO4JY+mxsEiA
         Rd/Z/zl3pCtx/yqjrdZhSp0jfpb4UjDmDI1Bgr3oN0+fR4oUkkY73raZaf+19Sy4hbVb
         +gibi8QSMsiQ3exZwnZROEFT7A+exp/Z5BeDecHRuUYbbmkmob/9sdrq3YgleB05yNqj
         ODgA9C6CujHXqNCIBMGZk7eqXZnU8hEv7Sba6U260MKTHx1g6a/KoB/o3hzPkaggtCz1
         FRFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hqzhedqVjs7AkXTxF1XLG+olsBlVNMfAb/HS/OJ7ybc=;
        fh=yR9Pz3LgbmHu5SNpNmlQqUic7h462GJifmzEafFSIPE=;
        b=cNGLO/ycIG6RUnP0UKLi2pJhX23WQ1tadlM4ZYpbbk2VsKHr0KaMnnshQ/Z0WhfRgD
         uLGTwTFpcB/4D19TSE/A3696f9OCDzG6GC9y0OMF3G4pfElDVmovN0/vAZCOeFx8egfB
         M5M8A2RQUm7AkQhjtBd6GZfvbXX8b4pejld0Le3IZWi4A6ekZXefC6G0IFopwxKph3WW
         1dFh45AIyk2kZTUZLrpZr2W5hW/DNh1WzheurlzAGQdto36SHEnBfEmsBJpOrnqKJ1a7
         vmv5iihOb6iBTqPk84ImBMEC+0b9p3epZ1FdvFGbXxJiGgeFxz/cF2qSi9y2Qre8zW1A
         N/1A==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795668102; x=1796272902; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hqzhedqVjs7AkXTxF1XLG+olsBlVNMfAb/HS/OJ7ybc=;
        b=k2jeb5i0LjtP6eqcks9hf4kFIMWqS6Mdl45KHstLBME5azmPEsRWtleS+2nH4MD8Ao
         YcFzamfRP9TwYWIfhTxVgKG3MH5M1i9LlbKG2TZw9obJ1E6A4UL07AOZiCa6/I5FYSqk
         GF6NQsWdYoWgauDjLfrDaNqzjJfoKbKRaxzqWo0IAd9Ge8+6EIruCFZAp01JoXJtrFWM
         4+2qViRU9lfv4SIS1C07j9KQLn/IJ2Gebiruw7Ae7OpHm5Vl24GO2tPOJoDPPOqDzNcd
         rWEd/dyQEOGISNXPhgNF2AD1UhfHya6Hy7JsoqSa4dyv9gcFr6FVpMua4sv063shAIOX
         QImw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795668102; x=1796272902;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hqzhedqVjs7AkXTxF1XLG+olsBlVNMfAb/HS/OJ7ybc=;
        b=BZ9NkmMDZ1aTfhsjb3KTQnwyiDPyiPNi8I1DV9Wq5p09e6F2G5PfU8kBeYduKn26mG
         944LwXIejfZ8jCbvBYyECR8m0pZEOHzLGZv1x+0i0F4gf192XUtKgatSwjdjw06S3bzu
         dvVwWCv3jR8U1lcoWzKvrQtoWHbmFEI6HEra9mjJe3jGtZSbmzRAfIm78P3gR9X0loWy
         CAn19uL6RX1qtt2OrexOxTQgSFpUrFlUccRe+UhS3WAaFX3vKnn8aUFgF8st+fAYX7Yf
         NgSrav5f1EtGQwSXRx3iHI7eRALmH+67TDds+3FyipVhmFuAOpZ/FJ/34ynivBkp5NQw
         tikQ==
X-Forwarded-Encrypted: i=1; AL+hErHWStzo9ujBt2QckNp2f5n5zOl/MTebU0+no7AldUfEENBoyLWRSppWe27VINQnYOYQUTcL8tOGT6AcDqIklQ==@kernel.org
X-Gm-Message-State: APuU4Z9Y04asNFOD88Q4nN9f+cnm7zjAEWF/aUxNHv6M3Gi5tkU83eDp
	BbBMVpRbJEXpXeYqBVDvqZKr54kYX4qEyK0XUuf/flV7/plGv740+hyWsfIg/4fsXESA/W3NHBW
	hjLVaHOuF5pRdY65n3QcwzGYYZN5fQmM=
X-Gm-Gg: AZFdTZfnb/Kta02i3M22124cdaQQt6X8EWl3OYJvEp8ovQS94wPnM5UXvAmhwmXompP
	07eyAoLdyobIc0PPis2gBrzFoUL2x54HEUnmk5NYptnOTMU4yH7OgLZkQZwYRe7W+lBSbeNwaOm
	p+3dyye18bRMWY8lu3BkbYCqT78RWUkVREraN7bQ3hYm826pwC5PLaVyVupe+v4DvHAhkJDJyDb
	J1PTGjhbaG3wQoZ2H6ZTYHArl0oDrVCPwrKYkwxlUg4rqMsuTknZKK0OFWJbyO3/57tih9V7Ka2
	RCoACxIjdhg0QvFC23C8g3JwiTyOoDhqsxqhX+F4Re4ZHALOEJckaDL8HjU/plwOYPEAxtX/UUa
	FxwHi200N6J1IcZhwAovA77kMTpL+U9hbYHu2VtKWfL7rUYVY6gMuUJyQ+c5Ev3ya2h+8rkF3JJ
	I0fTzAqjt+yOLtnZDPOg==
X-Received: by 2002:a05:600c:1c28:b0:4bb:867b:f0f0 with SMTP id
 5b1f17b1804b1-4bb88810708mr459749095e9.15.1795668101526; Wed, 25 Nov 2026
 20:41:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Karol Adamiak <karol.kosciany@gmail.com>
Date: Thu, 26 Nov 2026 05:41:27 +0100
X-Gm-Features: Aa3M54qtYOoLCQuxFLQghM_P3dcTq6Jbq3OUf1u0grHn0z5sS4QOAoicBrRfwgs
Message-ID: <CAOUCBqp44oaRa5bBv6XOPs8+Uf0xvQJ4nfdsF9YeX19FHevphg@mail.gmail.com>
Subject: mt7921e (MT7921K/RZ608): since linux-firmware a80dabbc, Wi-Fi RX
 loses ~40% of packets after a scan while A2DP is streaming
To: allan.wang@mediatek.com
Cc: linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-firmware@kernel.org, nbd@nbd.name, lorenzo@kernel.org, 
	sean.wang@mediatek.com, ryder.lee@mediatek.com
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I am seeing a regression after a Wi-Fi firmware update on a MediaTek
MT7921K (RZ608, ASIC revision 79610010). Wi-Fi is on PCIe (mt7921e),
Bluetooth on USB (0e8d:0608, btusb), so both share the same chip.

Symptom:
With a BT headset connected and A2DP streaming (aptX HD; the same
happens when streaming silence), every Wi-Fi scan leaves the link
degraded. The scan can be the periodic NetworkManager background scan
(every 300 s) or a manual "nmcli device wifi rescan". For as long as
the stream runs, downlink (AP to client) loses a steady ~40% of UDP
packets at 100 Mb/s. TCP drops from ~600 to ~100 Mb/s with thousands
of retransmissions. About 2 s after the A2DP stream stops, the loss
disappears, with no reassociation. Without A2DP streaming, a scan
causes only 4-5 s of loss and then 0% again. Uplink is almost
unaffected. Ping shows 0% loss during the same window, so the problem
is invisible to ping and shows up only under sustained UDP/TCP load
(in practice: a brief lag in online games every few minutes).

Bisection:
Same kernel (7.0.0-44-generic, Ubuntu 26.04.1) throughout. Wi-Fi and
BT firmware were swapped independently via /lib/firmware/updates/.

Wi-Fi firmware (linux-firmware commit, build) Result (3 scans while streaming)
------------------------------------------------------------------------------------------------
3b128b60 (2024-03, patch 20240219110958a) good (4-10 s loss)
1d4c88ee (patch 20241106151007a) good
5cf85776 (2025-07-03, patch 20250625153620a) good (5-9 s)
a80dabbc (2026-01-19, patch 20251223091050a, WM 20251223091148) bad:
99-100 s of loss after every scan
ced02591 (2026-03-13, patch 20260224110909a) bad (bit-identical to
Ubuntu's linux-firmware 20260319)

Between 5cf85776 and a80dabbc the only changes to
WIFI_RAM_CODE_MT7961_1.bin and WIFI_MT7961_patch_mcu_1_2_hdr.bin are
in that one commit, so a80dabbc is the first bad commit. BT firmware
is irrelevant: new Wi-Fi + old BT (20240219111427) is bad, old Wi-Fi +
new BT (20260224111243) is good. An external USB BT adapter (Realtek
RTL8761B) under the same conditions does not trigger the problem.

Where the packets are lost:
Measured on the new firmware (ced02591), 5 GHz, A2DP streaming, UDP
100 Mb/s downlink, scan at 10:40:37. Counters from the AP (OpenWrt,
MT7915, client station entry) and from the card, sampled about every 3
s:

Phase AP sent AP retries / failed Card received
------------------------------------------------------------------------------------------
before BT streaming 8913 pkt/s 250/s 8913 pkt/s
streaming ON, before scan 8599 pkt/s 53/s 8600 pkt/s
after scan, streaming ON (205 s) 8687 pkt/s 125/s 5161 pkt/s (-40%)
after stopping the stream 8580 pkt/s 295/s 8581 pkt/s

The AP keeps sending the same rate and sees no extra failures (so the
frames are being ACKed by the card), yet the card hands ~40% fewer
packets to the host. On the host side nothing is dropped: "ip -s link"
RX dropped 0 / missed 0, "iw station" rx drop misc 0, beacon loss 0,
rates unchanged (rx 1200.9 / tx 960.7 Mb/s). In debugfs mt76, BA miss
count climbs 0 -> 29 -> 36 -> 56 during the bad window and stops when
the stream stops. My working interpretation: after a scan the firmware
receives and acknowledges frames but does not deliver them to the host
while A2DP is active (RX reorder / BA scoreboard, or coex gating).
This points inside the card firmware, not at the host driver or the
radio link.

Band pinning does not help:
Pinned to 5 GHz (band=a), the new firmware fails identically (365 s
and 205 s of ~41% loss in two independent runs, ended only by stopping
the stream). The nl80211 scan still covers all 2.4 GHz channels
(2412-2472) and all 5 GHz including DFS, so pinning does not shorten
the scan.

Reproducibility:
3 of 3 scans bad with a80dabbc and newer, 0 of 3 with 5cf85776 and
older; repeated many times. AP: OpenWrt (MT7915), channel 36, 80 MHz,
HE; client on 5 GHz, signal about -55 dBm.

Environment:
Kernel 7.0.0-44-generic, bluez 5.85, PipeWire 1.6.2, WirePlumber
0.5.13, in-kernel mt7921e with default parameters.

Separate observation (may be known coex behavior):
On 2.4 GHz with the older firmware, A2DP streaming alone cuts Wi-Fi
capacity heavily: UDP downlink loss without streaming at 10/20/50/100
Mb/s is 0%/0%/0.13%/0.02%, with streaming 0.17%/11%/31%/38%
(throughput 10/17.7/34.7/62 Mb/s). A 20 min run at 50 Mb/s shows a
flat 31% loss from the first second. On 5 GHz this does not occur.

Workaround in use:
Staying on the 5cf85776 Wi-Fi blobs (placed in
/lib/firmware/updates/mediatek/). With them, a 25 min test (A2DP on, 5
forced + 5 natural scans) gave 1.61% total loss, longest burst 5 s,
each returning to 0%.

I can provide raw iperf3 logs (per-second loss), mt76 debugfs dumps, a
btmon capture, and a self-contained reproduction script (bash, iperf3,
nmcli, PipeWire, python3). Could you tell me what changed in
20251223... in the scan handling or BT coexistence path? I am happy to
test patched firmware.

Thanks,
Karol Adamiak
