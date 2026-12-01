Received: from smtp.kernel.org (ip-10-30-226-227.us-west-2.compute.internal [10.30.226.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5B7606A32E
	for <linux-firmware@archiver.kernel.org>; Tue,  1 Dec 2026 03:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ft2OdlSA
Received: by smtp.kernel.org (Postfix)
	id C60151F00897; Tue,  1 Dec 2026 03:09:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=79.135.106.102
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796094560;
	b=hKpRsJFu4po9gwFOtqWDzE1j+ebF+utHGXF8M1MzsZXw6nSdCPGJHOw9gW3AWz/N398u
	 Ekt+OfnxyNJdmpWTsaJ9/9L6CMR3bA7ljCfIPhkXE1Y6NY8ixe9Kivy4nHi2Yv3rIdilT
	 CmjnvvT4Ncti98N7K9Kgp7nA8SIscaj6eS9Bi+dXQm2CdQvJo4na1Y0fDirGi6S3xONT1
	 jvNF8YaSxzMc9ORd5+3vH3FhTUh418c9drpts64I3bqJ8RRkDP1cU+PJXDFvDuTuuljNR
	 cuxhw8hdro3gwSr+MDn0pwjJKRgnz4OOYrWG9HmzU9VLgV/zimPxy14NDx4PqfUQhyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796094560;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PGw4AhjBQ0wJ4WjcggVgmN4YmzU7j4CFvlUXNwkEbjs=;
	b=CYhuQWK3pyD2/tdVt4pOh7rXvYf0wO3CjU2e75HCTd2qAjI+hJdW8ZbuexPYC7WuFBoj
	 YZ1mPsnOJB1QYxMJi/1AHiLiOESvRGfK4exQu/gjLYpI9Uq9xm2BVxVeqRoliwJuSeCPh
	 9IHSTUZ8hcTka63jf5AA2jQ12T0Rw9zqaFQrbFKE+l34TIAEJ1fmfNFvb0zeanCF+rVlO
	 BITEfz57WEIIaQDrQoB+wpAf68ihN3zX0ro6BUZR1tNZB/qLKH6vsvUWYlxmgi3ipFhQi
	 AGfBA08jw5r1exYT9i900XVnRSegAK+Zj8GT7xSChKX+zdZQgktuKfnCg3YKA3XOTHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ft2OdlSA;
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	arc=none smtp.remote-ip=79.135.106.102
Received: from mail-106102.protonmail.ch (mail-106102.protonmail.ch [79.135.106.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F3171F000C1
	for <linux-firmware@kernel.org>; Tue,  1 Dec 2026 03:09:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ft2OdlSA
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 3F3171F000C1
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=protonmail.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796094555; x=1796353755;
	bh=PGw4AhjBQ0wJ4WjcggVgmN4YmzU7j4CFvlUXNwkEbjs=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ft2OdlSAuEJ0A+1QU3pKg1voFH1fpq40HdDi1PEsaBHLDAHn00gohhoxYy2VEgok9
	 zklrAR9orU6em3cHsnvUhmt3fkFF0Lgf3+P+aAuS1BXhMNOR1xWmscevr5N3JMXZRa
	 XWcb6mPhqbnQkZs+wGeL4tncDEGC7oMw7yRBPWSg1lvVaaC91S/zCgqGp5mQCoze88
	 spA1zLZRo2/3aUit7rDoeCr//Jvr8wOUzNXCvUOnAv18L9yiRwm28UdGzSS9JOWgyx
	 iyQOMLNG9idUKoCWlyrLVgGSzYSCM/SuHO3Y/JGmKm0zbJZL+4naAXAUzpwvBKIE/0
	 h8VoqYHKIoinw==
Date: Tue, 01 Dec 2026 03:09:09 +0000
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
From: Cristian <cristianpacheco@protonmail.com>
Cc: "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, "linux-firmware@kernel.org" <linux-firmware@kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>, "nbd@nbd.name" <nbd@nbd.name>, "lorenzo@kernel.org" <lorenzo@kernel.org>, "ryder.lee@mediatek.com" <ryder.lee@mediatek.com>, "shayne.chen@mediatek.com" <shayne.chen@mediatek.com>, "sean.wang@mediatek.com" <sean.wang@mediatek.com>, "cristianpacheco@fastmail.com" <cristianpacheco@fastmail.com>
Subject: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
Message-ID: <hH7Nnr6W9EhCwq2SF8HddxIKbaTLK4eC9IaTwiKyOGg6QZ9PPPNgQNJw2HVjwHgePGwsG8WLU86CW0XdP-j1aO6-T7jbtNk9Ge5mktmNxsI=@protonmail.com>
Feedback-ID: 5024784:user:proton
X-Pm-Message-ID: 89675ccd3519bd02551993d813a14fafb6c5b92b
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

After updating linux-firmware (MediaTek) from 20261019 to 20261124, my
MT7925 can no longer transmit reliably: on 6 GHz it associates and
completes the 4-way handshake but never gets an IP (almost every TX frame
is retried/fails), and on 5 GHz TX rate collapses to MCS0/1 NSS1 with
heavy retries. Downgrading only the firmware fixes it on the same
kernels. The same new firmware works fine with the 6.18 LTS driver.

Hardware / software
-------------------
  Laptop:    Lenovo ThinkPad T16 Gen 4 (21QQCTO1WW), BIOS R2XET35W (1.15)
  Device:    c2:00.0 MEDIATEK Corp. MT7925 802.11be 160MHz 2x2 PCIe
             [Filogic 360] [14c3:7925], subsystem Lenovo [17aa:e025]
  Driver:    mt7925e
  Distro:    Arch Linux
  Userspace: NetworkManager 1.58.1, wpa_supplicant 2.12
  Regdomain: MX (6 GHz LPI, 12 dBm)
  AP:        Ubiquiti U7 Pro, fw 8.8.14, 6 GHz 160 MHz (ch 37 and ch 85),
             WPA3-SAE, MLO off, 802.11r off. Other 6 GHz clients
             (WiFi 6E and WiFi 7) work fine on the same APs.

Firmware versions (as reported by the driver)
---------------------------------------------
  linux-firmware 20261019 (good):
    HW/SW Version: 0x8a108a10, Build Time: 20260813113015a
    WM Firmware Version: ____000000, Build Time: 20260813113118
  linux-firmware 20261124 (bad):
    HW/SW Version: 0x8a108a10, Build Time: 20261016232915a
    WM Firmware Version: ____000000, Build Time: 20261016233029

  Files: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin,
         mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin

Test matrix (6 GHz, same AP, same location, signal -44 dBm)
-----------------------------------------------------------
  kernel           firmware   result
  7.3.5-arch1-1    20261019   OK
  7.3.5-arch1-1    20261124   BROKEN
  7.3.6-arch1-2    20261019   OK
  7.3.6-arch1-2    20261124   BROKEN
  6.18.65 (LTS)    20261124   OK

Broken case (7.3.6 + fw 20261124), 6 GHz, 6375 MHz, 160 MHz:
  signal: -44 dBm
  tx packets: 21   tx retries: 210   tx failed: 15
  tx bitrate: 6.0 MBit/s   rx bitrate: 6.0 MBit/s
  NetworkManager stuck in "getting IP configuration".
  Packet capture on wlan0: DHCP Discover/Request frames are sent,
  zero DHCP replies and zero incoming ARP. (Same numbers on 7.3.5.)

Broken case, 5 GHz (control, 5785 MHz):
  Association and DHCP succeed, but TX is degraded:
  7.3.6: tx bitrate 17.2 MBit/s 40MHz EHT-MCS 0 EHT-NSS 1,
         rx bitrate 1080.6 MBit/s 80MHz EHT-MCS 10 EHT-NSS 2,
         tx packets 53 / tx retries 305 / tx failed 7
  7.3.5: tx bitrate 34.4 MBit/s 40MHz EHT-MCS 1 EHT-NSS 1,
         tx packets 45 / tx retries 247 / tx failed 4, RTT up to ~1 s

Good case (7.3.6 + fw 20261019), 6 GHz, 6135 MHz, 160 MHz:
  tx/rx bitrate: 2401.9 MBit/s 160MHz EHT-MCS 11 EHT-NSS 2
  tx failed: 0, ping to gateway 0% loss, ~3 ms
Good case (7.3.5 + fw 20261019), 6 GHz, 6375 MHz:
  tx bitrate: 2882.3 MBit/s 160MHz EHT-MCS 13 EHT-NSS 2
  tx packets 45 / tx retries 29 / tx failed 0
Good case (6.18.65 LTS + fw 20261124), 6 GHz, 6375 MHz:
  tx bitrate: 2882 MBit/s EHT-MCS 13, tx packets 25 / tx retries 2

Since the receive side works and only TX is affected, and since the
6.18 driver copes with the new firmware while the 7.3.x driver does not,
this looks like an incompatibility between the 20261124 firmware and the
mt7925 driver in recent mainline (possibly TX power / rate control,
given that 6 GHz LPI at 12 dBm fails completely while 5 GHz degrades).

Full logs (iw link, station dump, kernel firmware lines) and the DHCP
packet captures are available on request.

#regzbot introduced: linux-firmware 20261019..20261124

Thanks,
Cristian Pacheco

